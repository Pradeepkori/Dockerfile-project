const express = require("express");
const app = express();

const PORT = 5050;

app.get("/", (req, res) => {
    res.send({message : 'Hello from Dockerfile project!'});
});

app.listen(PORT, () => console.log(`Server running at http://localhost:${PORT}`));