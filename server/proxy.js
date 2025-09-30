const express = require("express");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

// Ignorer les certificats SSL auto-signés (nécessaire pour l'API LoL)
process.env.NODE_TLS_REJECT_UNAUTHORIZED = "0";

app.use("/api", async (req, res) => {
    const lolPath = req.path;
    const url = `https://127.0.0.1:2999${lolPath}${
        req.url.includes("?") ? "?" + req.url.split("?")[1] : ""
    }`;

    try {
        const fetch = (await import("node-fetch")).default;
        const response = await fetch(url, {
            method: req.method,
            headers: { Accept: "application/json" },
        });

        const data = await response.json();
        res.json(data);
    } catch (err) {
        console.error("Erreur :", err.message);
        res.status(500).json({ error: err.message });
    }
});

app.listen(3001, () => {
    console.log("✅ Proxy LoL actif sur http://localhost:3001");
    console.log("📡 Redirige vers https://127.0.0.1:2999");
    console.log("🎮 Assurez-vous qu'une partie LoL est en cours !");
});
