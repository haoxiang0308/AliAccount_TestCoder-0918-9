import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyButton from './MyButton';

describe('MyButton Component', () => {
  test('renders children correctly', () => {
    render(<MyButton>Click me</MyButton>);
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<MyButton onClick={handleClick}>Button</MyButton>);
    
    fireEvent.click(screen.getByTestId('my-button'));
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<MyButton disabled={true}>Disabled Button</MyButton>);
    const button = screen.getByTestId('my-button');
    expect(button).toBeDisabled();
  });

  test('is enabled by default', () => {
    render(<MyButton>Enabled Button</MyButton>);
    const button = screen.getByTestId('my-button');
    expect(button).not.toBeDisabled();
  });
});