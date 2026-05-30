from django.shortcuts import render, redirect
from django.contrib.auth import login, authenticate, logout
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from .forms import StudentRegistrationForm, FacultyRegistrationForm


def user_login(request):
    if request.method == 'POST':
        username = request.POST.get('username', '').strip()
        password = request.POST.get('password', '').strip()
        user = authenticate(request, username=username, password=password)
        if user is not None:
            login(request, user)
            return redirect('dashboard')
        messages.error(request, 'Invalid username or password')
    return render(request, 'accounts/login.html')


def student_register(request):
    if request.method == 'POST':
        form = StudentRegistrationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            return redirect('dashboard')
    else:
        form = StudentRegistrationForm()
    return render(request, 'accounts/register.html', {'form': form, 'role': 'student'})


def faculty_register(request):
    if request.method == 'POST':
        form = FacultyRegistrationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            return redirect('dashboard')
    else:
        form = FacultyRegistrationForm()
    return render(request, 'accounts/register.html', {'form': form, 'role': 'faculty'})


@login_required
def dashboard(request):
    if request.user.role == 'faculty':
        return redirect('exams:faculty_dashboard')
    elif request.user.role == 'student':
        return redirect('exams:student_dashboard')
    return render(request, 'accounts/profile.html')


@login_required
def profile(request):
    return render(request, 'accounts/profile.html')


@login_required
def user_logout(request):
    logout(request)
    return redirect('login')
