from django.urls import path
from . import views

app_name = 'exams'

urlpatterns = [
    path('faculty/dashboard/', views.faculty_dashboard, name='faculty_dashboard'),
    path('faculty/create-exam/', views.create_exam, name='create_exam'),
    path('faculty/exam/<int:exam_id>/questions/', views.manage_questions, name='manage_questions'),
    path('faculty/exam/<int:exam_id>/results/', views.exam_results, name='exam_results'),
    path('faculty/cheating-logs/', views.cheating_logs, name='cheating_logs'),
    path('student/dashboard/', views.student_dashboard, name='student_dashboard'),
]
