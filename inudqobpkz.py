from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view example with more functionality
def dynamic_view(request, param_id=None):
    """
    A Django view with parameters that renders a template
    """
    context = {
        'title': f'Dynamic Page {param_id or "Home"}',
        'page_id': param_id,
        'data': {'name': 'Example', 'value': 42}
    }
    
    return render(request, 'dynamic_template.html', context)