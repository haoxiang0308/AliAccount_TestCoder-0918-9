import React from 'react';

const RandomComponent = ({ name, count = 0 }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
      <p>Count: {count}</p>
    </div>
  );
};

export default RandomComponent;