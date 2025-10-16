const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
  res.send('Hello World! Express server is running on port 3000');
});

app.listen(port, () => {
  console.log(`Server listening at http://localhost:${port}`);
});