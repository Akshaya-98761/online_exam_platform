from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from .models import User, FacultyProfile, StudentProfile

@admin.register(User)
class CustomUserAdmin(UserAdmin):
    list_display = ('username', 'email', 'role', 'is_staff', 'is_active', 'last_login')
    list_filter = ('role', 'is_staff', 'is_active')
    fieldsets = UserAdmin.fieldsets + (
        ('Role Info', {'fields': ('role', 'current_session_id', 'last_device_fingerprint')}),
    )

admin.site.register(FacultyProfile)
admin.site.register(StudentProfile)
