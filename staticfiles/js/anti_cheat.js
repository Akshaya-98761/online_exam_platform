class ExamAntiCheat {
    constructor(attemptId, examDuration) {
        this.attemptId = attemptId;
        this.examDuration = examDuration * 60 * 1000; // Convert to ms
        this.startTime = Date.now();
        this.violationCount = 0;
        this.isFullscreen = false;
        this.answerInterval = null;
        this.heartbeatInterval = null;
        this.init();
    }

    init() {
        this.lockFullscreen();
        this.disableShortcuts();
        this.setupEventListeners();
        this.startTimer();
        this.autoSaveAnswers();
        this.startHeartbeat();
        this.detectNetwork();
    }

    lockFullscreen() {
        document.addEventListener('fullscreenchange', () => {
            if (!document.fullscreenElement) {
                this.logViolation('fullscreen_exit', 'User exited fullscreen');
            }
        });
        document.documentElement.requestFullscreen().catch(() => {});
    }

    disableShortcuts() {
        document.addEventListener('contextmenu', e => e.preventDefault());
        document.addEventListener('keydown', e => {
            // Disable F5, Ctrl+R, Ctrl+F5, Ctrl+Shift+R
            if (e.key === 'F5' || (e.ctrlKey && e.key === 'r') || 
                (e.ctrlKey && e.key === 'F5') || (e.ctrlKey && e.shiftKey && e.key === 'R')) {
                e.preventDefault();
                this.logViolation('refresh', 'Refresh attempt detected');
                return false;
            }
            // Disable Alt+Tab, Ctrl+Tab
            if ((e.altKey && e.key === 'Tab') || (e.ctrlKey && e.key === 'Tab')) {
                e.preventDefault();
                this.logViolation('tab_switch', 'Tab switch attempt');
            }
        }, true);
    }

    setupEventListeners() {
        // Tab switch detection
        document.addEventListener('visibilitychange', () => {
            if (document.hidden) {
                this.logViolation('tab_switch', 'Tab switched');
            }
        });

        // Window blur (minimize/alt-tab)
        window.addEventListener('blur', () => {
            this.logViolation('minimize', 'Window lost focus');
        });

        // Page unload
        window.addEventListener('beforeunload', () => {
            this.submitExam();
        });

        // Network detection
        window.addEventListener('online', () => console.log('Network restored'));
        window.addEventListener('offline', () => {
            this.logViolation('network_lost', 'Network disconnected');
        });
    }

    startTimer() {
        const timerElement = document.getElementById('exam-timer');
        const endTime = this.startTime + this.examDuration;

        const updateTimer = () => {
            const remaining = Math.max(0, endTime - Date.now());
            const minutes = Math.floor(remaining / 60000);
            const seconds = Math.floor((remaining % 60000) / 1000);
            
            timerElement.textContent = `${minutes}:${seconds.toString().padStart(2, '0')}`;
            
            if (remaining <= 0) {
                this.submitExam();
            }
        };

        updateTimer();
        setInterval(updateTimer, 1000);
    }

    autoSaveAnswers() {
        this.answerInterval = setInterval(() => {
            const answers = {};
            document.querySelectorAll('input[name="answer"]:checked').forEach(input => {
                answers[input.dataset.questionId] = input.value;
            });
            // Auto-save logic here via AJAX
        }, 30000); // Save every 30 seconds
    }

    startHeartbeat() {
        this.heartbeatInterval = setInterval(() => {
            fetch(`/exams/student/exam/heartbeat/`, {
                method: 'POST',
                headers: { 'X-CSRFToken': document.querySelector('[name=csrfmiddlewaretoken]').value },
                body: JSON.stringify({ attempt_id: this.attemptId })
            });
        }, 30000);
    }

    detectNetwork() {
        if (!navigator.onLine) {
            this.logViolation('network_lost', 'No network connection');
        }
    }

    async logViolation(type, details) {
        this.violationCount++;
        
        await fetch('/exams/student/log-violation/', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'X-CSRFToken': document.querySelector('[name=csrfmiddlewaretoken]').value
            },
            body: JSON.stringify({
                attempt_id: this.attemptId,
                violation_type: type,
                details: details,
                warning_count: this.violationCount
            })
        });

        if (this.violationCount === 1) {
            alert('WARNING: Exam violation detected. Next violation will auto-submit exam.');
        } else if (this.violationCount >= 2) {
            this.submitExam();
        }
    }

    async submitExam() {
        clearInterval(this.answerInterval);
        clearInterval(this.heartbeatInterval);
        
        const formData = new FormData();
        formData.append('attempt_id', this.attemptId);
        
        await fetch(`/exams/student/exam/${this.attemptId}/submit/`, {
            method: 'POST',
            body: formData,
            headers: { 'X-CSRFToken': document.querySelector('[name=csrfmiddlewaretoken]').value }
        });
        
        alert('Exam auto-submitted due to violation or time expiry.');
        window.location.href = '/exams/student/dashboard/';
    }
}

// Initialize when exam page loads
document.addEventListener('DOMContentLoaded', () => {
    const attemptId = document.getElementById('attempt-id').value;
    const duration = parseInt(document.getElementById('exam-duration').value);
    new ExamAntiCheat(attemptId, duration);
});
