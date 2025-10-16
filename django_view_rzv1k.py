from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Welcome to our site',
        'message': 'This is a sample Django view rendering a template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example of a Django view that renders a template.
    """
    context = {
        'page_title': 'About Us',
        'content': 'This is the about page rendered with Django template system.'
    }
    
    return render(request, 'about.html', context)