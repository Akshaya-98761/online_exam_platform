// static/js/anti_cheat.js
(function () {

    const attemptIdInput = document.getElementById('attempt-id');
    const durationInput = document.getElementById('exam-duration');

    if (!attemptIdInput || !durationInput) return;

    const attemptId = attemptIdInput.value;

    let autoSubmitted = false;
    let manualSubmitting = false;
    let tabSwitchCount = 0;

    // 🔥 CALLED FROM SUBMIT BUTTON
    window.markManualSubmitting = function () {
        manualSubmitting = true;
    };

    function logViolation(reason) {
        if (manualSubmitting) return; // 🚫 ignore during submit

        const formData = new FormData();
        const csrf = document.querySelector('[name=csrfmiddlewaretoken]');
        if (csrf) formData.append('csrfmiddlewaretoken', csrf.value);

        formData.append('attempt_id', attemptId);
        formData.append('violation_type', reason);

        fetch('/exams/student/log-violation/', {
            method: 'POST',
            body: formData
        });
    }

    function autoSubmit(reason) {
        if (autoSubmitted || manualSubmitting) return;

        autoSubmitted = true;
        logViolation(reason);

        const formData = new FormData();
        const csrf = document.querySelector('[name=csrfmiddlewaretoken]');
        if (csrf) formData.append('csrfmiddlewaretoken', csrf.value);

        fetch(`/exams/attempt/${attemptId}/submit/`, {
            method: 'POST',
            body: formData
        }).finally(() => {
            alert('Exam auto-submitted due to rule violation.');
            window.location.href = '/exams/student/dashboard/?status=autosubmitted';
        });
    }

    // ✅ TAB SWITCH LOGIC (SAFE)
    document.addEventListener('visibilitychange', function () {

        if (manualSubmitting) return; // 🔥 KEY FIX

        if (document.visibilityState === 'hidden') {
            tabSwitchCount++;

            if (tabSwitchCount === 1) {
                alert('⚠ Warning: Do not switch tabs again. Next time exam will be auto-submitted.');
                logViolation('TAB_SWITCH_WARNING');
            } else if (tabSwitchCount >= 2) {
                autoSubmit('TAB_SWITCH');
            }
        }
    });

    // ⏱ TIMER
    let remainingSeconds = parseInt(durationInput.value || '0', 10) * 60;
    const timerElement = document.getElementById('exam-timer');

    function updateTimer() {
        if (remainingSeconds <= 0) {
            autoSubmit('TIME_EXPIRED');
            return;
        }

        const m = Math.floor(remainingSeconds / 60);
        const s = remainingSeconds % 60;

        if (timerElement) {
            timerElement.textContent =
                String(m).padStart(2, '0') + ':' +
                String(s).padStart(2, '0');
        }

        remainingSeconds--;
    }

    updateTimer();
    setInterval(updateTimer, 1000);

})();
