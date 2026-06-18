const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3900;

// Serve static files from /public
app.use(express.static(path.join(__dirname, 'public')));

// Directory index for /
app.get('/', (req, res) => {
  res.send(`
    <!DOCTYPE html>
    <html>
    <head><title>SPS Staging</title>
    <style>body{font-family:sans-serif;background:#0d0805;color:#fff;padding:40px;}</style>
    </head>
    <body>
      <h2>🧪 SPS Staging</h2>
      <p style="color:rgba(255,255,255,0.5)">Super Power Studios staging environment.</p>
    </body>
    </html>
  `);
});

app.listen(PORT, () => console.log(`sps-staging running on port ${PORT}`));
