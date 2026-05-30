from django import forms
from django.contrib.auth.forms import UserCreationForm
from .models import User, StudentProfile, FacultyProfile


class StudentRegistrationForm(UserCreationForm):
    enrollment_no = forms.CharField(max_length=50)
    semester = forms.CharField(max_length=10)
    phone = forms.CharField(max_length=15, required=False)

    class Meta:
        model = User
        fields = ['username', 'first_name', 'last_name', 'email']

    def save(self, commit=True):
        user = super().save(commit=False)
        user.role = 'student'
        if commit:
            user.save()
            StudentProfile.objects.create(
                user=user,
                enrollment_no=self.cleaned_data['enrollment_no'],
                semester=self.cleaned_data['semester'],
                phone=self.cleaned_data['phone'],
            )
        return user


class FacultyRegistrationForm(UserCreationForm):
    department = forms.CharField(max_length=100)
    phone = forms.CharField(max_length=15, required=False)

    class Meta:
        model = User
        fields = ['username', 'first_name', 'last_name', 'email']

    def save(self, commit=True):
        user = super().save(commit=False)
        user.role = 'faculty'
        if commit:
            user.save()
            FacultyProfile.objects.create(
                user=user,
                department=self.cleaned_data['department'],
                phone=self.cleaned_data['phone'],
            )
        return user
