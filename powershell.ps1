# PowerShell Practice Script (.ps1)
# Run: Right-click → Run with PowerShell OR: powershell -File script.ps1

Write-Host "--- BASICS ---"
Write-Host "Current directory: $(Get-Location)"
Write-Host ""

# Listing files
Write-Host "Listing files:" 
Get-ChildItem -Force
Write-Host ""

# --- VARIABLES ---
Write-Host "--- VARIABLES ---"
$name = "Wealth"
Write-Host "Your name is: $name"
Write-Host ""

# --- ARRAYS ---
Write-Host "--- ARRAYS ---"
$colors = @("red", "blue", "green", "yellow")
Write-Host "Colors: $colors"
Write-Host "Third color: $($colors[2])"
Write-Host ""

# --- LOOPS ---
Write-Host "--- LOOPS ---"
foreach ($c in $colors) {
    Write-Host "Color: $c"
}
Write-Host ""

# --- FUNCTIONS ---
Write-Host "--- FUNCTIONS ---"
function Greet($who) {
    Write-Host "Yo $who, welcome to PowerShell!"
}
Greet "Wealth"
Write-Host ""

# --- IF STATEMENT ---
Write-Host "--- CONDITIONALS ---"
$age = 20
if ($age -ge 18) {
    Write-Host "You're grown — script approved."
} else {
    Write-Host "Bruh you're too young for this script."
}
Write-Host ""

# --- COMMAND SUBSTITUTION ---
Write-Host "--- COMMAND SUBSTITUTION ---"
$today = (Get-Date).DayOfWeek
Write-Host "Today is: $today"
Write-Host ""

# --- SWITCH ---
Write-Host "--- SWITCH ---"
$animal = "cat"
switch ($animal) {
    "cat" { Write-Host "Meow mode 🐱" }
    "dog" { Write-Host "Woof squad 🐶" }
    Default { Write-Host "Unknown creature detected" }
}
Write-Host ""

# --- USER INPUT ---
Write-Host "--- USER INPUT ---"
$lang = Read-Host "Your favorite programming language"
Write-Host "You picked: $lang"
Write-Host ""

# --- FILE OPERATIONS ---
Write-Host "--- FILE OPERATIONS ---"
Set-Content -Path "hello.txt" -Value "Hello from PowerShell!"
Write-Host "Created hello.txt"
Write-Host "File contents:"
Get-Content "hello.txt"
Write-Host ""

# --- NETWORKING ---
Write-Host "--- NETWORKING (Ping) ---"
Test-Connection -Count 1 -ComputerName "google.com" -ErrorAction SilentlyContinue
Write-Host ""

# END
Write-Host "PowerShell script complete!"