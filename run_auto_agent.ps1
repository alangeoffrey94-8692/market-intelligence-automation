Clear-Host

# 1. Langflow Connection Settings
$uri = "http://localhost:7860/api/v1/run/8d30a155-7818-44e2-b98a-cc018250ccc5?stream=false"
$apiKey = "YOUR_API_KEY"

# 2. Email Settings (Fill these in)
$smtpServer   = "smtp.gmail.com"
$smtpPort     = 587
$senderEmail  = "YOUR_EMAIL"
$receiverEmail = "YOUR_EMAIL"
$appPassword  = "your respective google pw" # Use a 16-character Google App Password

# 3. Running the Report & Sending Email
$headers = @{ "Content-Type" = "application/json"; "x-api-key" = $apiKey }
$body = @{
    input_value = "Analyze the impact of global geopolitics on domestic fuel and oil rates in India."
    input_type  = "chat"
    output_type = "chat"
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest -Uri $uri -Method Post -Headers $headers -Body $body -TimeoutSec 60 -UseBasicParsing
    $jsonResponse = ConvertFrom-Json $response.Content
    $outputText = $jsonResponse.outputs.outputs[0].results.message.text
    if (-not $outputText) { $outputText = $jsonResponse.outputs.outputs[0].results.message.data.text }
    
    if ($outputText) {
        $secPassword = ConvertTo-SecureString $appPassword -AsPlainText -Force
        $credentials = New-Object System.Management.Automation.PSCredential ($senderEmail, $secPassword)
        
        Send-MailMessage -From $senderEmail -To $receiverEmail -Subject "Daily Market Intelligence Brief" -Body ($outputText | Out-String) `
                         -SmtpServer $smtpServer -Port $smtpPort -UseSsl -Credential $credentials
    }
} catch {
    Write-Host "Error: $($_.Exception.Message)"
}