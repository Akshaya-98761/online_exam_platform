import hashlib
import uuid
from django.contrib.auth import logout
from django.contrib.sessions.models import Session
from django.http import HttpResponseForbidden
from django.utils.deprecation import MiddlewareMixin

class SingleSessionMiddleware(MiddlewareMixin):
    def process_request(self, request):
        if request.user.is_authenticated:
            session_key = request.session.session_key
            user = request.user
            
            # Generate device fingerprint
            user_agent = request.META.get('HTTP_USER_AGENT', '')
            ip = request.META.get('REMOTE_ADDR', '')
            fingerprint = hashlib.md5(f"{user_agent}:{ip}".encode()).hexdigest()
            
            if user.current_session_id and user.current_session_id != session_key:
                # Log out previous sessions
                old_sessions = Session.objects.filter(session_key=user.current_session_id)
                old_sessions.delete()
            
            user.current_session_id = session_key
            user.last_device_fingerprint = fingerprint
            user.save(update_fields=['current_session_id', 'last_device_fingerprint'])
        
        return None

class ExamSecurityMiddleware(MiddlewareMixin):
    def process_request(self, request):
        if 'exam_attempt' in request.path:
            if not request.user.is_authenticated or request.user.role != 'student':
                return HttpResponseForbidden("Access Denied")
        return None
