from django.urls import path
from . import views

app_name = 'exams'

urlpatterns = [

    # ---------- FACULTY ----------
    path('faculty/dashboard/', views.faculty_dashboard, name='faculty_dashboard'),
    path('faculty/create/', views.create_exam, name='create_exam'),
    path('faculty/exam/<int:exam_id>/questions/', views.manage_questions, name='manage_questions'),
    path('faculty/exam/<int:exam_id>/results/', views.exam_results, name='exam_results'),
    path('faculty/exam/<int:exam_id>/results/export/', views.export_results, name='export_results'),
    path('faculty/cheating-logs/', views.cheating_logs, name='cheating_logs'),

    # ---------- STUDENT ----------
    path('student/dashboard/', views.student_dashboard, name='student_dashboard'),
    path('student/exam/<int:exam_id>/start/', views.start_exam, name='start_exam'),
    path('student/result/<int:attempt_id>/', views.student_result, name='student_result'),

    path('attempt/<int:attempt_id>/submit/', views.submit_exam, name='submit_exam'),
    path('save-answer/<int:attempt_id>/<int:question_id>/', views.save_answer, name='save_answer'),
    path('student/log-violation/', views.log_violation, name='log_violation'),
]
