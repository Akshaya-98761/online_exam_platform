# Online Examination Platform

A secure, robust, and user-friendly web-based application designed to conduct academic and competitive examinations efficiently. Built using the Django framework and powered by a MySQL database backend.

## 🚀 Key Features

- User Authentication & Role Management: Secure login and registration flows tailored for both Students and Administrators.
- Comprehensive Exam Management: Administrative controls to seamlessly create, update, configure, and manage diverse exam blueprints and question banks.
- Real-time Automated Evaluation: Instant assessment and grading of student submissions immediately upon test completion.
- Interactive Responsive Dashboards: Modern, intuitive user interfaces for students to track available schedules, review performance history, and view active scores.

## 🛠️ Tech Stack & Tools

- Backend Framework: Python, Django
- Database Management: MySQL (via XAMPP Control Panel)
- Frontend Interface: HTML5, CSS3, Bootstrap (for fully responsive design layouts)
- Development Environment: VS Code

## 💻 Installation & Local Setup Guide

Follow these sequential steps to configure and execute the project within your local development environment:

1. Clone the Repository:
   git clone https://github.com/YOUR_GITHUB_USERNAME/online_exam_platform.git
   cd online_exam_platform

2. Install Project Dependencies:
   pip install -r requirements.txt

3. Database Configuration:
   - Initialize the Apache and MySQL modules inside your XAMPP Control Panel.
   - Launch phpMyAdmin in your web browser and create a new database schema named: online_exam_db.
   - Validate database credentials inside your core configurations layout (settings.py).

4. Apply Database Migrations:
   python manage.py migrate

5. Launch the Development Server:
   python manage.py runserver
   - Once executed, navigate to http://127.0.0.1:8000/ in your local browser workspace.
