from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    Django view that renders a homepage template
    """
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our website!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'home.html', context)

def about_view(request):
    """
    Django view that renders an about page template
    """
    about_data = {
        'page_title': 'About Us',
        'description': 'This is the about page of our Django application'
    }
    return render(request, 'about.html', about_data)