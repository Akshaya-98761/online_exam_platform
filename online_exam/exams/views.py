import csv
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.views.decorators.http import require_POST
from django.http import HttpResponseForbidden, JsonResponse, HttpResponse
from django.utils import timezone

from .models import Exam, Question, ExamAttempt, ExamAnswer, CheatingLog


# =================================================
# FACULTY VIEWS
# =================================================

@login_required
def faculty_dashboard(request):
    if request.user.role != 'faculty':
        return HttpResponseForbidden()

    exams = Exam.objects.filter(created_by=request.user)
    return render(request, 'faculty/dashboard.html', {'exams': exams})


@login_required
def create_exam(request):
    if request.user.role != 'faculty':
        return HttpResponseForbidden()

    if request.method == 'POST':
        Exam.objects.create(
            title=request.POST.get('title'),
            description=request.POST.get('description', ''),
            duration_minutes=int(request.POST.get('duration') or 60),
            total_marks=int(request.POST.get('total_marks') or 0),
            passing_marks=int(request.POST.get('passing_marks') or 0),
            start_datetime=timezone.now(),
            end_datetime=timezone.now(),
            created_by=request.user,
            is_active=True,
        )
        return redirect('exams:faculty_dashboard')

    return render(request, 'faculty/create_exam.html')


@login_required
def manage_questions(request, exam_id):
    if request.user.role != 'faculty':
        return HttpResponseForbidden()

    exam = get_object_or_404(Exam, id=exam_id, created_by=request.user)

    if request.method == 'POST':
        Question.objects.create(
            exam=exam,
            question_text=request.POST.get('question_text'),
            option_a=request.POST.get('option_a'),
            option_b=request.POST.get('option_b'),
            option_c=request.POST.get('option_c'),
            option_d=request.POST.get('option_d'),
            correct_answer=request.POST.get('correct_answer').strip().upper(),
            marks=int(request.POST.get('marks') or 1),
        )
        return redirect('exams:manage_questions', exam_id=exam.id)

    return render(request, 'faculty/manage_questions.html', {
        'exam': exam,
        'questions': exam.questions.all()
    })


@login_required
def exam_results(request, exam_id):
    if request.user.role != 'faculty':
        return HttpResponseForbidden()

    exam = get_object_or_404(Exam, id=exam_id, created_by=request.user)
    attempts = exam.attempts.select_related('student')

    return render(request, 'faculty/results.html', {
        'exam': exam,
        'attempts': attempts
    })


@login_required
def export_results(request, exam_id):
    if request.user.role != 'faculty':
        return HttpResponseForbidden()

    exam = get_object_or_404(Exam, id=exam_id, created_by=request.user)
    attempts = exam.attempts.select_related('student')

    response = HttpResponse(content_type='text/csv')
    response['Content-Disposition'] = f'attachment; filename="exam_{exam_id}_results.csv"'

    writer = csv.writer(response)
    writer.writerow(['Student', 'Marks', 'Result', 'Submitted At'])

    for a in attempts:
        writer.writerow([
            a.student.username,
            a.obtained_marks or 0,
            'PASS' if a.is_passed else 'FAIL',
            a.submitted_at
        ])

    return response


@login_required
def cheating_logs(request):
    if request.user.role != 'faculty':
        return HttpResponseForbidden()

    attempts = ExamAttempt.objects.filter(exam__created_by=request.user)
    return render(request, 'faculty/cheating_logs.html', {'attempts': attempts})


# =================================================
# STUDENT VIEWS
# =================================================

@login_required
def student_dashboard(request):
    if request.user.role != 'student':
        return HttpResponseForbidden()

    exams = Exam.objects.filter(is_active=True)
    return render(request, 'student/dashboard.html', {'exams': exams})


@login_required
def start_exam(request, exam_id):
    if request.user.role != 'student':
        return HttpResponseForbidden()

    exam = get_object_or_404(Exam, id=exam_id, is_active=True)

    attempt, _ = ExamAttempt.objects.get_or_create(
        exam=exam,
        student=request.user,
        defaults={
            'started_at': timezone.now(),
            'status': 'in_progress',
            'total_marks': exam.total_marks,
        }
    )

    if attempt.status == 'submitted':
        return redirect('exams:student_result', attempt_id=attempt.id)

    return render(request, 'student/exam_attempt.html', {
        'exam': exam,
        'attempt': attempt,
        'questions': exam.questions.all()
    })


@login_required
def student_result(request, attempt_id):
    attempt = get_object_or_404(
        ExamAttempt,
        id=attempt_id,
        student=request.user
    )
    return render(request, 'student/result.html', {'attempt': attempt})


# =================================================
# ANSWER SAVE & SUBMIT
# =================================================

@require_POST
@login_required
def save_answer(request, attempt_id, question_id):
    attempt = get_object_or_404(
        ExamAttempt, id=attempt_id, student=request.user
    )

    if attempt.status == 'submitted':
        return JsonResponse({'success': False}, status=400)

    question = get_object_or_404(
        Question, id=question_id, exam=attempt.exam
    )

    selected = request.POST.get('answer')

    # 🔥 CRITICAL FIX (NORMALIZATION)
    selected = selected.strip().upper()
    correct = question.correct_answer.strip().upper()

    is_correct = (selected == correct)

    ExamAnswer.objects.update_or_create(
        attempt=attempt,
        question=question,
        defaults={
            'selected_answer': selected,
            'is_correct': is_correct,
        }
    )

    return JsonResponse({
        'success': True,
        'is_correct': is_correct
    })


@require_POST
@login_required
def submit_exam(request, attempt_id):
    attempt = get_object_or_404(
        ExamAttempt, id=attempt_id, student=request.user
    )

    if attempt.status == 'submitted':
        return JsonResponse({'success': True})

    answers = ExamAnswer.objects.filter(
        attempt=attempt
    ).select_related('question')

    obtained = sum(
        a.question.marks for a in answers if a.is_correct
    )

    attempt.obtained_marks = obtained
    attempt.is_passed = obtained >= attempt.exam.passing_marks
    attempt.submitted_at = timezone.now()
    attempt.status = 'submitted'
    attempt.save()

    return JsonResponse({'success': True})


@require_POST
@login_required
def log_violation(request):
    attempt = get_object_or_404(
        ExamAttempt,
        id=request.POST.get('attempt_id'),
        student=request.user
    )

    CheatingLog.objects.create(
        attempt=attempt,
        violation_type=request.POST.get('violation_type', 'UNKNOWN')
    )

    return JsonResponse({'success': True})
