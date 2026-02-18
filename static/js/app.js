// Global state
let currentQuiz = [];
let userAnswers = {};

// Initialize when page loads
document.addEventListener('DOMContentLoaded', function() {
    initializeApp();
});

function initializeApp() {
    const fileInput = document.getElementById('file-input');
    const uploadArea = document.getElementById('upload-area');
    const processTextBtn = document.getElementById('process-text-btn');
    const textInput = document.getElementById('text-input');

    // File input change handler
    fileInput.addEventListener('change', handleFileSelect);

    // Drag and drop handlers
    uploadArea.addEventListener('dragover', handleDragOver);
    uploadArea.addEventListener('dragleave', handleDragLeave);
    uploadArea.addEventListener('drop', handleDrop);
    uploadArea.addEventListener('click', function(e) {
        if (e.target === uploadArea || e.target.closest('.upload-icon') || e.target.closest('p')) {
            fileInput.click();
        }
    });

    // Process text button
    processTextBtn.addEventListener('click', handleTextProcess);

    // Enter key in textarea
    textInput.addEventListener('keydown', function(e) {
        if (e.ctrlKey && e.key === 'Enter') {
            handleTextProcess();
        }
    });
}

function handleDragOver(e) {
    e.preventDefault();
    e.currentTarget.classList.add('dragover');
}

function handleDragLeave(e) {
    e.currentTarget.classList.remove('dragover');
}

function handleDrop(e) {
    e.preventDefault();
    e.currentTarget.classList.remove('dragover');
    
    const files = e.dataTransfer.files;
    if (files.length > 0) {
        processFile(files[0]);
    }
}

function handleFileSelect(e) {
    const files = e.target.files;
    if (files.length > 0) {
        processFile(files[0]);
    }
}

function handleTextProcess() {
    const text = document.getElementById('text-input').value.trim();
    
    if (!text) {
        alert('Please enter some text to process');
        return;
    }

    if (text.length < 50) {
        alert('Please enter at least 50 characters of text');
        return;
    }

    showLoading();

    fetch('/process-text', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
        },
        body: JSON.stringify({ text: text })
    })
    .then(response => response.json())
    .then(data => {
        hideLoading();
        if (data.success) {
            displayResults(data);
        } else {
            alert('Error: ' + (data.error || 'Unknown error'));
        }
    })
    .catch(error => {
        hideLoading();
        alert('Error processing text: ' + error.message);
    });
}

function processFile(file) {
    const allowedTypes = ['text/plain', 'application/pdf', 'image/png', 'image/jpeg', 'image/jpg', 'image/gif'];
    
    if (!allowedTypes.includes(file.type) && !file.name.match(/\.(txt|pdf|png|jpg|jpeg|gif)$/i)) {
        alert('Please upload a valid file (TXT, PDF, or image)');
        return;
    }

    showLoading();

    const formData = new FormData();
    formData.append('file', file);

    fetch('/upload', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        hideLoading();
        if (data.success) {
            displayResults(data);
        } else {
            alert('Error: ' + (data.error || 'Unknown error'));
        }
    })
    .catch(error => {
        hideLoading();
        alert('Error uploading file: ' + error.message);
    });
}

function showLoading() {
    document.getElementById('loading').style.display = 'block';
    document.getElementById('summary-section').style.display = 'none';
    document.getElementById('quiz-section').style.display = 'none';
}

function hideLoading() {
    document.getElementById('loading').style.display = 'none';
}

function displayResults(data) {
    // Display summary
    displaySummary(data.summary);
    
    // Display quiz
    displayQuiz(data.quiz);

    // Scroll to summary
    document.getElementById('summary-section').scrollIntoView({ behavior: 'smooth' });
}

function displaySummary(summary) {
    const summarySection = document.getElementById('summary-section');
    const summaryText = document.getElementById('summary-text');
    const keyPointsList = document.getElementById('key-points-list');
    const wordCount = document.getElementById('word-count');
    const charCount = document.getElementById('char-count');

    // Update stats
    if (summary.word_count !== undefined) {
        wordCount.textContent = `Words: ${summary.word_count}`;
    }
    if (summary.character_count !== undefined) {
        charCount.textContent = `Characters: ${summary.character_count}`;
    }

    // Update summary text
    if (typeof summary === 'string') {
        summaryText.textContent = summary;
    } else if (summary.summary) {
        summaryText.textContent = summary.summary;
    }

    // Update key points
    keyPointsList.innerHTML = '';
    if (summary.key_points && Array.isArray(summary.key_points)) {
        summary.key_points.forEach(point => {
            const li = document.createElement('li');
            li.textContent = point;
            keyPointsList.appendChild(li);
        });
    }

    summarySection.style.display = 'block';
}

function displayQuiz(quiz) {
    if (!quiz || quiz.length === 0) {
        return;
    }

    currentQuiz = quiz;
    userAnswers = {};

    const quizSection = document.getElementById('quiz-section');
    const quizContainer = document.getElementById('quiz-container');
    const quizResults = document.getElementById('quiz-results');

    // Hide results
    quizResults.style.display = 'none';

    // Clear previous quiz
    quizContainer.innerHTML = '';

    // Create quiz questions
    quiz.forEach((question, index) => {
        const questionDiv = document.createElement('div');
        questionDiv.className = 'quiz-question';
        questionDiv.innerHTML = `
            <h3>Question ${question.id}: ${question.question}</h3>
            <div class="quiz-options" data-question-id="${question.id}">
                ${question.options.map((option, optionIndex) => `
                    <button class="quiz-option" data-question-id="${question.id}" data-option="${option}">
                        ${String.fromCharCode(65 + optionIndex)}. ${option}
                    </button>
                `).join('')}
            </div>
        `;
        quizContainer.appendChild(questionDiv);
    });

    // Add submit button
    const submitBtn = document.createElement('button');
    submitBtn.id = 'submit-quiz-btn';
    submitBtn.className = 'btn btn-primary';
    submitBtn.textContent = 'Submit Quiz';
    submitBtn.onclick = submitQuiz;
    quizContainer.appendChild(submitBtn);

    // Add click handlers to options
    const options = quizContainer.querySelectorAll('.quiz-option');
    options.forEach(option => {
        option.addEventListener('click', handleOptionClick);
    });

    quizSection.style.display = 'block';
}

function handleOptionClick(e) {
    const button = e.currentTarget;
    const questionId = button.dataset.questionId;
    const selectedOption = button.dataset.option;

    // Remove selected class from all options in this question
    const allOptions = document.querySelectorAll(`[data-question-id="${questionId}"].quiz-option`);
    allOptions.forEach(opt => opt.classList.remove('selected'));

    // Add selected class to clicked option
    button.classList.add('selected');

    // Store answer
    userAnswers[questionId] = selectedOption;
}

function submitQuiz() {
    // Check if all questions are answered
    if (Object.keys(userAnswers).length < currentQuiz.length) {
        alert('Please answer all questions before submitting');
        return;
    }

    let correct = 0;
    let total = currentQuiz.length;

    // Check answers and update UI
    currentQuiz.forEach(question => {
        const userAnswer = userAnswers[question.id];
        const isCorrect = userAnswer === question.correct_answer;

        if (isCorrect) {
            correct++;
        }

        // Update option styling
        const allOptions = document.querySelectorAll(`[data-question-id="${question.id}"].quiz-option`);
        allOptions.forEach(option => {
            option.classList.add('disabled');
            const optionValue = option.dataset.option;

            if (optionValue === question.correct_answer) {
                option.classList.add('correct');
            } else if (optionValue === userAnswer && !isCorrect) {
                option.classList.add('incorrect');
            }
        });
    });

    // Calculate score
    const scorePercent = Math.round((correct / total) * 100);

    // Show results
    displayQuizResults(correct, total, scorePercent);

    // Hide submit button
    document.getElementById('submit-quiz-btn').style.display = 'none';
}

function displayQuizResults(correct, total, scorePercent) {
    const quizResults = document.getElementById('quiz-results');
    const scoreText = document.getElementById('score-text');
    const resultsMessage = document.getElementById('results-message');

    scoreText.textContent = `${scorePercent}%`;

    let message = '';
    if (scorePercent >= 90) {
        message = `🎉 Excellent! You got ${correct} out of ${total} correct!`;
    } else if (scorePercent >= 70) {
        message = `👍 Good job! You got ${correct} out of ${total} correct!`;
    } else if (scorePercent >= 50) {
        message = `📚 Not bad! You got ${correct} out of ${total} correct. Keep studying!`;
    } else {
        message = `💪 You got ${correct} out of ${total} correct. Review the material and try again!`;
    }

    resultsMessage.textContent = message;

    quizResults.style.display = 'block';

    // Setup retake button
    document.getElementById('retake-quiz-btn').onclick = retakeQuiz;
    document.getElementById('new-material-btn').onclick = startOver;

    // Scroll to results
    quizResults.scrollIntoView({ behavior: 'smooth' });
}

function retakeQuiz() {
    displayQuiz(currentQuiz);
    document.getElementById('quiz-section').scrollIntoView({ behavior: 'smooth' });
}

function startOver() {
    document.getElementById('summary-section').style.display = 'none';
    document.getElementById('quiz-section').style.display = 'none';
    document.getElementById('text-input').value = '';
    document.getElementById('file-input').value = '';
    document.getElementById('upload-section').scrollIntoView({ behavior: 'smooth' });
}
