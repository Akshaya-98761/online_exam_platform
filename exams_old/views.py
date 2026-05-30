from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.http import HttpResponseForbidden
from django.utils import timezone
from .models import Exam, Question, ExamAttempt, CheatingLog


@login_required
def faculty_dashboard(request):
    if request.user.role != 'faculty':
        return HttpResponseForbidden('Only faculty can access this page')
    exams = Exam.objects.filter(created_by=request.user).order_by('-created_at')
    return render(request, 'faculty/dashboard.html', {'exams': exams})


@login_required
def create_exam(request):
    if request.user.role != 'faculty':
        return HttpResponseForbidden('Only faculty can create exams')
    if request.method == 'POST':
        Exam.objects.create(
            title=request.POST.get('title'),
            description=request.POST.get('description', ''),
            duration_minutes=int(request.POST.get('duration') or 0),
            total_marks=int(request.POST.get('total_marks') or 0),
            passing_marks=int(request.POST.get('passing_marks') or 0),
            start_datetime=timezone.now(),
            end_datetime=timezone.now(),
            created_by=request.user,
        )
        return redirect('exams:faculty_dashboard')
    return render(request, 'faculty/create_exam.html')


@login_required
def manage_questions(request, exam_id):
    if request.user.role != 'faculty':
        return HttpResponseForbidden('Only faculty can manage questions')
    exam = get_object_or_404(Exam, id=exam_id, created_by=request.user)
    questions = exam.questions.all()
    if request.method == 'POST':
        Question.objects.create(
            exam=exam,
            question_text=request.POST.get('question_text'),
            option_a=request.POST.get('option_a'),
            option_b=request.POST.get('option_b'),
            option_c=request.POST.get('option_c'),
            option_d=request.POST.get('option_d'),
            correct_answer=request.POST.get('correct_answer'),
            marks=int(request.POST.get('marks') or 1),
        )
        return redirect('exams:manage_questions', exam_id=exam.id)
    return render(request, 'faculty/manage_questions.html', {'exam': exam, 'questions': questions})


@login_required
def exam_results(request, exam_id):
    if request.user.role != 'faculty':
        return HttpResponseForbidden('Only faculty can view results')
    exam = get_object_or_404(Exam, id=exam_id, created_by=request.user)
    attempts = exam.attempts.select_related('student').all()
    return render(request, 'faculty/results.html', {'exam': exam, 'attempts': attempts})


@login_required
def cheating_logs(request):
    if request.user.role != 'faculty':
        return HttpResponseForbidden('Only faculty can view logs')
    attempts = ExamAttempt.objects.filter(exam__created_by=request.user).prefetch_related('cheating_logs')
    return render(request, 'faculty/cheating_logs.html', {'attempts': attempts})


@login_required
def student_dashboard(request):
    if request.user.role != 'student':
        return HttpResponseForbidden('Only students can access this page')
    exams = Exam.objects.filter(is_active=True)
    return render(request, 'student/dashboard.html', {'exams': exams})
