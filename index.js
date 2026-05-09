import express from 'express';

const app = express();

const Port = process.env.PORT || 3000;

app.get('/', (req, res) => {
   return res.json({ message: 'Hello World! CI/CD Done' });
});

app.listen(Port, () => {
  console.log(`Server is running on port ${Port}`);
});