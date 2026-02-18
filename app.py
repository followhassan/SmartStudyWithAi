import os
from flask import Flask, render_template, request, jsonify
import PyPDF2
from PIL import Image
import pytesseract
import json
import re
from werkzeug.utils import secure_filename
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

app = Flask(__name__)
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024  # 16MB max file size
app.config['UPLOAD_FOLDER'] = 'uploads'
app.config['SECRET_KEY'] = os.environ.get('SECRET_KEY', 'dev-secret-key-change-in-production')

# Ensure upload folder exists
os.makedirs(app.config['UPLOAD_FOLDER'], exist_ok=True)

ALLOWED_EXTENSIONS = {'txt', 'pdf', 'png', 'jpg', 'jpeg', 'gif'}

def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

def extract_text_from_pdf(file_path):
    """Extract text from PDF file."""
    try:
        with open(file_path, 'rb') as file:
            pdf_reader = PyPDF2.PdfReader(file)
            text = ''
            for page in pdf_reader.pages:
                text += page.extract_text() + '\n'
            return text.strip()
    except Exception as e:
        return f"Error extracting PDF: {str(e)}"

def extract_text_from_image(file_path):
    """Extract text from image using OCR."""
    try:
        image = Image.open(file_path)
        text = pytesseract.image_to_string(image)
        return text.strip()
    except Exception as e:
        return f"Error extracting text from image: {str(e)}"

def extract_text_from_txt(file_path):
    """Extract text from text file."""
    try:
        with open(file_path, 'r', encoding='utf-8') as file:
            return file.read().strip()
    except Exception as e:
        return f"Error reading text file: {str(e)}"

def generate_summary_simple(text):
    """
    Generate a simple summary by extracting key sentences.
    This is a basic implementation that doesn't require external AI API.
    For production, integrate with OpenAI or similar service.
    """
    if not text or len(text) < 50:
        return "Text is too short to summarize."
    
    # Split into sentences
    sentences = re.split(r'[.!?]+', text)
    sentences = [s.strip() for s in sentences if len(s.strip()) > 20]
    
    # Take first few sentences and some from middle
    summary_parts = []
    if len(sentences) > 0:
        summary_parts.append(sentences[0])
    if len(sentences) > 5:
        summary_parts.append(sentences[len(sentences)//2])
    if len(sentences) > 2:
        summary_parts.append(sentences[-1])
    
    summary = '. '.join(summary_parts)
    
    # Extract key points (lines that might be headings or important)
    lines = text.split('\n')
    key_points = []
    for line in lines:
        line = line.strip()
        if line and (line.isupper() or line.endswith(':') or len(line.split()) < 10):
            if len(line) > 5 and len(line) < 100:
                key_points.append(line)
    
    result = {
        'summary': summary,
        'key_points': key_points[:5] if key_points else ['Key point extraction in progress...'],
        'word_count': len(text.split()),
        'character_count': len(text)
    }
    
    return result

def generate_quiz_simple(text):
    """
    Generate simple quiz questions from text.
    This is a basic implementation that doesn't require external AI API.
    For production, integrate with OpenAI or similar service.
    """
    if not text or len(text) < 100:
        return []
    
    # Split into sentences
    sentences = re.split(r'[.!?]+', text)
    sentences = [s.strip() for s in sentences if len(s.strip()) > 30]
    
    quiz_questions = []
    
    # Generate fill-in-the-blank questions
    for i, sentence in enumerate(sentences[:5]):  # Limit to 5 questions
        words = sentence.split()
        if len(words) > 5:
            # Find important words (nouns, longer words)
            important_words = [w for w in words if len(w) > 5 and w.isalpha()]
            if important_words:
                # Pick a word to blank out
                blank_word = important_words[len(important_words)//2]
                question_text = sentence.replace(blank_word, '______', 1)
                
                # Generate some wrong answers (this is simplified)
                options = [blank_word]
                # Add some random words from text as distractors
                all_words = [w for w in text.split() if len(w) > 5 and w.isalpha() and w != blank_word]
                if len(all_words) >= 3:
                    import random
                    options.extend(random.sample(all_words, min(3, len(all_words))))
                else:
                    options.extend(['Option A', 'Option B', 'Option C'])
                
                random.shuffle(options)
                
                quiz_questions.append({
                    'id': i + 1,
                    'question': question_text,
                    'options': options[:4],  # Limit to 4 options
                    'correct_answer': blank_word,
                    'type': 'multiple_choice'
                })
    
    # If we couldn't generate questions, create a generic one
    if not quiz_questions:
        quiz_questions.append({
            'id': 1,
            'question': 'What is the main topic of this text?',
            'options': ['Topic A', 'Topic B', 'Topic C', 'Topic D'],
            'correct_answer': 'Topic A',
            'type': 'multiple_choice'
        })
    
    return quiz_questions

@app.route('/')
def index():
    """Main page."""
    return render_template('index.html')

@app.route('/upload', methods=['POST'])
def upload_file():
    """Handle file upload and process it."""
    if 'file' not in request.files:
        return jsonify({'error': 'No file part'}), 400
    
    file = request.files['file']
    
    if file.filename == '':
        return jsonify({'error': 'No selected file'}), 400
    
    if file and allowed_file(file.filename):
        filename = secure_filename(file.filename)
        filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
        file.save(filepath)
        
        # Extract text based on file type
        file_ext = filename.rsplit('.', 1)[1].lower()
        
        if file_ext == 'pdf':
            text = extract_text_from_pdf(filepath)
        elif file_ext in ['png', 'jpg', 'jpeg', 'gif']:
            text = extract_text_from_image(filepath)
        elif file_ext == 'txt':
            text = extract_text_from_txt(filepath)
        else:
            text = "Unsupported file type"
        
        # Clean up uploaded file
        try:
            os.remove(filepath)
        except:
            pass
        
        if text.startswith('Error'):
            return jsonify({'error': text}), 500
        
        # Generate summary and quiz
        summary = generate_summary_simple(text)
        quiz = generate_quiz_simple(text)
        
        return jsonify({
            'success': True,
            'text': text[:500] + ('...' if len(text) > 500 else ''),  # First 500 chars
            'summary': summary,
            'quiz': quiz
        })
    
    return jsonify({'error': 'Invalid file type'}), 400

@app.route('/process-text', methods=['POST'])
def process_text():
    """Process text directly without file upload."""
    data = request.get_json()
    
    if not data or 'text' not in data:
        return jsonify({'error': 'No text provided'}), 400
    
    text = data['text']
    
    if len(text) < 50:
        return jsonify({'error': 'Text is too short. Please provide at least 50 characters.'}), 400
    
    # Generate summary and quiz
    summary = generate_summary_simple(text)
    quiz = generate_quiz_simple(text)
    
    return jsonify({
        'success': True,
        'summary': summary,
        'quiz': quiz
    })

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
