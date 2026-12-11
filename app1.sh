#!/bin/bash

cat > index.html << 'EOF'
<html><body>
<h2>Enter Your Name</h2>
<form onsubmit="showWelcome(); return false;">
<input type="text" id="name" placeholder="Your Name">
<br><br>
<button type="submit">Submit</button>
</form>
<h2 id="result"></h2>
<script>
function showWelcome() {
var name = document.getElementById("name").value;
document.getElementById("result").innerText = "Welcome " + name;
}
</script>
</body></html>
EOF

echo "Running on http://localhost:8000"
python3 -m http.server 8000
