const express = require("express");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

let tasks = [
  { id: 1, title: "Learn Docker" },
  { id: 2, title: "Learn Kubernetes" },
  { id: 3, title: "Deploy using Ingress" }
];

app.get("/api/tasks", (req, res) => {
  res.json(tasks);
});

app.post("/api/tasks", (req, res) => {
  const task = {
    id: tasks.length + 1,
    title: req.body.title
  };

  tasks.push(task);

  res.status(201).json(task);
});

app.delete("/api/tasks/:id", (req, res) => {
  tasks = tasks.filter(task => task.id != req.params.id);

  res.json({
    message: "Deleted Successfully"
  });
});

app.get("/api/health", (req, res) => {
  res.json({
    status: "UP"
  });
});

app.listen(3000, () => {
  console.log("Backend running on port 3000");
});