from django.db import models
from online_exam.accounts.models import User


# ===================== EXAM =====================

class Exam(models.Model):
    title = models.CharField(max_length=200)
    description = models.TextField(blank=True)
    duration_minutes = models.PositiveIntegerField(default=60)
    total_marks = models.PositiveIntegerField(default=100)
    passing_marks = models.PositiveIntegerField(default=40)

    start_datetime = models.DateTimeField()
    end_datetime = models.DateTimeField()

    is_active = models.BooleanField(default=True)
    created_by = models.ForeignKey(User, on_delete=models.CASCADE)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.title


# ===================== QUESTION =====================

class Question(models.Model):
    exam = models.ForeignKey(
        Exam,
        related_name='questions',
        on_delete=models.CASCADE
    )
    question_text = models.TextField()

    option_a = models.CharField(max_length=200)
    option_b = models.CharField(max_length=200)
    option_c = models.CharField(max_length=200, blank=True)
    option_d = models.CharField(max_length=200, blank=True)

    correct_answer = models.CharField(
        max_length=1,
        choices=[
            ('A', 'A'),
            ('B', 'B'),
            ('C', 'C'),
            ('D', 'D'),
        ]
    )

    marks = models.PositiveIntegerField(default=1)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.question_text[:50]


# ===================== EXAM ATTEMPT =====================

class ExamAttempt(models.Model):
    student = models.ForeignKey(
        User,
        on_delete=models.CASCADE
    )
    exam = models.ForeignKey(
        Exam,
        related_name='attempts',
        on_delete=models.CASCADE
    )

    started_at = models.DateTimeField(auto_now_add=True)
    submitted_at = models.DateTimeField(null=True, blank=True)

    obtained_marks = models.IntegerField(default=0)
    total_marks = models.PositiveIntegerField(default=0)
    is_passed = models.BooleanField(default=False)

    status = models.CharField(
        max_length=20,
        default='in_progress'
    )

    # 🔒 REQUIRED FOR DB CONSISTENCY
    session_id = models.CharField(max_length=255, default='')
    device_fingerprint = models.CharField(max_length=255, default='')

    class Meta:
        unique_together = ('exam', 'student')

    def __str__(self):
        return f"{self.student.username} - {self.exam.title}"


# ===================== EXAM ANSWER =====================

class ExamAnswer(models.Model):
    attempt = models.ForeignKey(
        ExamAttempt,
        related_name='answers',
        on_delete=models.CASCADE
    )
    question = models.ForeignKey(
        Question,
        on_delete=models.CASCADE
    )

    selected_answer = models.CharField(max_length=1)
    is_correct = models.BooleanField(default=False)

    class Meta:
        unique_together = ('attempt', 'question')


# ===================== CHEATING LOG =====================

class CheatingLog(models.Model):
    attempt = models.ForeignKey(
        ExamAttempt,
        related_name='cheating_logs',
        on_delete=models.CASCADE
    )
    timestamp = models.DateTimeField(auto_now_add=True)
    violation_type = models.CharField(max_length=100)
    details = models.TextField(blank=True)

    def __str__(self):
        return f"{self.attempt} - {self.violation_type}"
