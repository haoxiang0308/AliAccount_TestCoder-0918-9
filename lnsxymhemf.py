from django.shortcuts import render
from django.http import HttpResponse
import random

def my_django_view(request):
    """
    A Django view that renders a template with dynamic content
    """
    # Generate some dynamic data
    numbers = [random.randint(1, 100) for _ in range(5)]
    
    context = {
        'title': 'Dynamically Generated Page',
        'description': 'This page was rendered by a Django view with random data',
        'random_numbers': numbers,
        'current_view_file': 'lnsxymhemf.py'
    }
    
    return render(request, 'dynamic_template.html', context)

def simple_view(request):
    """
    A simple Django view that renders a basic template
    """
    context = {
        'page_title': 'Simple View',
        'content': 'This is a simple page rendered by Django.'
    }
    
    return render(request, 'simple.html', context)