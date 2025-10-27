from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view with different context.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is content from another view.',
        'data': {
            'name': 'John Doe',
            'age': 30,
            'city': 'New York'
        }
    }
    
    return render(request, 'another_template.html', context)