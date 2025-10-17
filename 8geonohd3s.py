from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with more functionality
def enhanced_view(request):
    """
    An enhanced Django view with more functionality.
    """
    if request.method == 'POST':
        # Handle POST request
        user_input = request.POST.get('user_input', '')
        context = {
            'title': 'Enhanced View',
            'content': f'You submitted: {user_input}',
            'method': 'POST'
        }
    else:
        # Handle GET request
        context = {
            'title': 'Enhanced View',
            'content': 'Please submit some data using the form.',
            'method': 'GET'
        }
    
    return render(request, 'enhanced_template.html', context)