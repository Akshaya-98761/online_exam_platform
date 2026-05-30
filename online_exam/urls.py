from django.contrib import admin
from django.urls import path, include
from django.conf import settings
from django.conf.urls.static import static

urlpatterns = [
    path('admin/', admin.site.urls),

    # Accounts (NO namespace)
    path('', include('online_exam.accounts.urls')),
    path('accounts/', include('online_exam.accounts.urls')),

    # Exams (WITH namespace)
    path(
        'exams/',
        include(('online_exam.exams.urls', 'exams'), namespace='exams')
    ),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
    urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
