const express = require("express");
const mysql = require("mysql2");
const bodyParser = require("body-parser");
const app = express();

app.set("view engine", "ejs");
app.use(bodyParser.urlencoded({ extended: true }));

const db = mysql.createConnection({
  host: "127.0.0.1",
  user: "nichi",
  password: "Celmaijmek1!", // <--- PUNE PAROLA TA
  database: "pibd_herciu_172",
});

db.connect((err) => {
  if (err) throw err;
  console.log("Conectat la MySQL!");
});

// RUTA PRINCIPALA
app.get("/", (req, res) => {
  const sql = `SELECT MailingLists.*, COUNT(Member_List_Subscriptions.member_id) as total_subscribers 
                 FROM MailingLists 
                 LEFT JOIN Member_List_Subscriptions ON MailingLists.list_id = Member_List_Subscriptions.list_id
                 GROUP BY MailingLists.list_id`;
  db.query(sql, (err, results) => {
    if (err) throw err;
    res.render("index", { liste: results });
  });
});

// ADD
app.post("/add", (req, res) => {
  const { nume_lista, descriere } = req.body;
  db.query(
    "INSERT INTO MailingLists (list_name, description) VALUES (?, ?)",
    [nume_lista, descriere],
    (err) => {
      if (err) throw err;
      res.redirect("/");
    }
  );
});

// DELETE
app.get("/delete/:id", (req, res) => {
  db.query(
    "DELETE FROM MailingLists WHERE list_id = ?",
    [req.params.id],
    (err) => {
      if (err) throw err;
      res.redirect("/");
    }
  );
});

// EDIT (GET form)
app.get("/edit/:id", (req, res) => {
  db.query(
    "SELECT * FROM MailingLists WHERE list_id = ?",
    [req.params.id],
    (err, result) => {
      if (err) throw err;
      res.render("edit", { lista: result[0] });
    }
  );
});

// EDIT (POST action)
app.post("/update/:id", (req, res) => {
  const { nume_lista, descriere } = req.body;
  db.query(
    "UPDATE MailingLists SET list_name = ?, description = ? WHERE list_id = ?",
    [nume_lista, descriere, req.params.id],
    (err) => {
      if (err) throw err;
      res.redirect("/");
    }
  );
});

app.listen(3000, () => console.log("Server Node pe port 3000"));
