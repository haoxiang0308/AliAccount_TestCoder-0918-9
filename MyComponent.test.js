import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the correct name', () => {
    const testName = 'John';
    render(<MyComponent name={testName} onClick={() => {}} />);
    
    expect(screen.getByText(`Hello, ${testName}!`)).toBeInTheDocument();
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick handler when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Jane" onClick={mockOnClick} />);
    
    const button = screen.getByText('Click me');
    fireEvent.click(button);
    
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays different names correctly', () => {
    const { rerender } = render(<MyComponent name="Alice" onClick={() => {}} />);
    
    expect(screen.getByText('Hello, Alice!')).toBeInTheDocument();
    
    rerender(<MyComponent name="Bob" onClick={() => {}} />);
    
    expect(screen.getByText('Hello, Bob!')).toBeInTheDocument();
  });
});