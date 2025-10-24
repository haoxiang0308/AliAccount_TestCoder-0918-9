from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view that demonstrates different ways to handle responses.
    """
    if request.method == 'POST':
        # Handle POST request
        return HttpResponse('POST request received')
    else:
        # Handle GET request
        context = {
            'page_title': 'Home Page',
            'welcome_text': 'Hello, welcome to our site!'
        }
        return render(request, 'home.html', context)