from django.shortcuts import render, redirect
from django.contrib.auth import login, authenticate, logout
from django.contrib import messages
from django.contrib.auth.decorators import login_required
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
            messages.success(request, 'Student account created and logged in.')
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
            messages.success(request, 'Faculty account created and logged in.')
            return redirect('dashboard')
    else:
        form = FacultyRegistrationForm()
    return render(request, 'accounts/register.html', {'form': form, 'role': 'faculty'})


@login_required
def dashboard(request):
    # Simple redirect based on role; you can replace with real dashboards later
    if request.user.role == 'student':
        return render(request, 'student/dashboard.html')
    elif request.user.role == 'faculty':
        return render(request, 'faculty/dashboard.html')
    return render(request, 'accounts/profile.html')


@login_required
def profile(request):
    return render(request, 'accounts/profile.html')


def user_logout(request):
    logout(request)
    return redirect('login')
