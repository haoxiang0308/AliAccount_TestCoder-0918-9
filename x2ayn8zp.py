from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'My Template Page',
        'content': 'This is content passed to the template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'my_template.html', context)


def simple_view(request):
    """
    A simple view that returns an HttpResponse.
    """
    return HttpResponse("Hello, this is a simple Django view!")