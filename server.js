const express = require("express");
const app = express();

app.use(express.json());

let isLocked = false;
let winner = "";
let activeBuzzers = {}; // Simpan token buzzer yang aktif: { teamId: token }

// Route untuk register buzzer team (dipanggil dari Flutter setelah login)
app.post("/auth/register-buzzer", (req, res) => {
  const { teamId, token } = req.body;

  if (!teamId || !token) {
    return res.json({ 
      success: false,
      message: "Team ID and token required"
    });
  }

  // Simpan token untuk validasi di endpoint buzz
  activeBuzzers[teamId] = token;

  res.json({
    success: true,
    message: "Buzzer registered successfully",
    teamId,
  });
});

app.get("/status", (req, res) => {
  res.json({
    isLocked,
    winner,
  });
});

app.get("/buzz", (req, res) => {
  const team = req.query.team;
  const token = req.query.token;

  if (!team || !token) {
    return res.json({ 
      success: false,
      message: "Team ID and token required"
    });
  }

  // Validasi token
  if (activeBuzzers[team] !== token) {
    return res.json({
      success: false,
      message: "Invalid token for team",
      winner,
    });
  }

  if (!isLocked) {
    isLocked = true;
    winner = team;

    return res.json({
      success: true,
      message: "Buzz registered successfully",
      winner,
    });
  }

  return res.json({
    success: false,
    message: "Buzzer already locked",
    winner,
  });
});

app.get("/reset", (req, res) => {
  isLocked = false;
  winner = "";

  res.json({ success: true });
});

// Route untuk unregister buzzer (saat logout)
app.post("/auth/unregister-buzzer", (req, res) => {
  const { teamId } = req.body;

  if (!teamId) {
    return res.json({ 
      success: false,
      message: "Team ID required"
    });
  }

  delete activeBuzzers[teamId];

  res.json({
    success: true,
    message: "Buzzer unregistered"
  });
});

app.listen(3000, "0.0.0.0", () => {
  console.log("LAN Server running on http://0.0.0.0:3000");
});