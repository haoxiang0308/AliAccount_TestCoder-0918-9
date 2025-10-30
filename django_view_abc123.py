from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A simple Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!'
    }
    return render(request, 'sample_template.html', context)

# Alternative view example
def another_view(request):
    """
    Another example of a Django view
    """
    data = {
        'page_title': 'My Django Page',
        'content': 'This is rendered from a Django template'
    }
    return render(request, 'another_template.html', data)