# 🎓 Smart Study with AI

Transform your study materials into clear summaries and interactive quizzes powered by AI. Perfect for students and professionals who want smarter revision, quicker comprehension, and effective self-assessment.

## ✨ Features

- **📄 Multi-Format Support**: Upload text files, PDFs, or images
- **🤖 AI-Powered Summaries**: Automatically extract key points and generate concise summaries
- **🧠 Interactive Quizzes**: Test your understanding with AI-generated multiple-choice questions
- **📊 Progress Tracking**: See your quiz scores and track your learning
- **🎨 Beautiful UI**: Clean, modern interface with smooth animations
- **📱 Responsive Design**: Works perfectly on desktop, tablet, and mobile devices

## 🚀 Quick Start

### Prerequisites

- Python 3.8 or higher
- pip (Python package manager)
- Tesseract OCR (for image text extraction)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/followhassan/SmartStudyWithAi.git
   cd SmartStudyWithAi
   ```

2. **Install Python dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Install Tesseract OCR** (for image processing)
   
   **Ubuntu/Debian:**
   ```bash
   sudo apt-get install tesseract-ocr
   ```
   
   **macOS:**
   ```bash
   brew install tesseract
   ```
   
   **Windows:**
   Download and install from [Tesseract GitHub](https://github.com/UB-Mannheim/tesseract/wiki)

4. **Create environment variables** (optional)
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

### Running the Application

1. **Start the Flask server**
   ```bash
   python app.py
   ```

2. **Open your browser**
   Navigate to `http://localhost:5000`

3. **Start learning!**
   - Upload a file (PDF, image, or text)
   - Or paste text directly
   - Get instant summaries and quizzes

## 📖 How It Works

1. **Upload**: Choose your study material - text files, PDFs, or images
2. **AI Processing**: The app extracts text and uses AI to identify key concepts
3. **Summary Generation**: Get a concise summary with highlighted key points
4. **Quiz Creation**: AI generates relevant questions to test your understanding
5. **Active Recall**: Answer questions and get immediate feedback
6. **Learn & Improve**: Review results and strengthen your knowledge

## 🛠️ Technology Stack

- **Backend**: Python, Flask
- **Frontend**: HTML5, CSS3, JavaScript
- **AI Processing**: Natural Language Processing algorithms
- **File Processing**: PyPDF2, Pillow, pytesseract
- **Deployment**: Can be deployed on any Python-compatible platform

## 📁 Project Structure

```
SmartStudyWithAi/
├── app.py                 # Main Flask application
├── requirements.txt       # Python dependencies
├── templates/
│   └── index.html        # Main HTML template
├── static/
│   ├── css/
│   │   └── style.css     # Stylesheet
│   └── js/
│       └── app.js        # Frontend JavaScript
└── README.md             # This file
```

## 🔧 Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
SECRET_KEY=your-secret-key-here
FLASK_ENV=development
```

### File Upload Limits

Default maximum file size is 16MB. To change this, edit `app.py`:

```python
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024  # Change size here
```

## 🌟 Usage Examples

### Example 1: Study from a PDF
1. Upload your lecture notes PDF
2. Review the AI-generated summary
3. Take the quiz to test retention
4. Retake if needed

### Example 2: Quick Text Review
1. Paste your study notes directly
2. Get instant key points
3. Practice with generated questions

### Example 3: Image-based Learning
1. Upload a photo of handwritten notes
2. OCR extracts the text
3. Get summaries and quizzes instantly

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

- Built with Flask and modern web technologies
- AI-powered text processing for smart learning
- Designed for students and lifelong learners

## 📞 Support

For issues, questions, or suggestions, please open an issue on GitHub.

---

**Happy Learning! 🎓📚**