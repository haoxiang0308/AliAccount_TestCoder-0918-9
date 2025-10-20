import React from 'react';

const MyButton = ({ onClick, children, disabled = false }) => {
  return (
    <button onClick={onClick} disabled={disabled} data-testid="my-button">
      {children}
    </button>
  );
};

export default MyButton;