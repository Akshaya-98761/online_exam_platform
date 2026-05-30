from django.contrib import admin
from .models import Exam, Question, ExamAttempt, ExamAnswer, CheatingLog

@admin.register(Exam)
class ExamAdmin(admin.ModelAdmin):
    list_display = ('title', 'duration_minutes', 'total_marks', 'passing_marks', 'is_active', 'created_by', 'start_datetime')
    list_filter = ('is_active', 'created_by')
    readonly_fields = ('created_at',)

@admin.register(Question)
class QuestionAdmin(admin.ModelAdmin):
    list_display = ('exam', 'question_text', 'marks', 'correct_answer')
    list_filter = ('exam',)

admin.site.register([ExamAttempt, ExamAnswer, CheatingLog])
