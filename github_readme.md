# Automated Geopolitical Intelligence Pipeline

A hands-free, scheduled intelligence gathering tool designed to deliver daily market insights directly to your inbox.

## The Problem Statement
As a professional in a fast-paced environment, keeping track of volatile geopolitical trends affecting domestic markets is time-consuming. I needed an automated, reliable system that processes raw data into structured, executive-ready briefs without manual intervention.

## The Architecture
- **Langflow:** Powers the AI logic, processing complex queries into concise insights.
- **PowerShell:** Handles the API execution, payload parsing, and email dispatching via SMTP.
- **Windows Task Scheduler:** Automates execution, ensuring reports arrive consistently twice a day.

## How It Works
1. **The Engine:** Langflow receives an analysis request, processes the geopolitical context, and returns a formatted brief.
2. **The Courier:** A PowerShell script triggers the Langflow API, fetches the output, and formats it for email.
3. **The Dispatcher:** The script uses an App-specific password to securely authenticate with Gmail and send the report.
4. **The Schedule:** Windows Task Scheduler runs the PowerShell script hidden in the background twice daily.

## Setup Instructions
1. **Configure Langflow:** Set up your workflow with an API endpoint.
2. **Generate Credentials:** Obtain a 16-character Google App Password via your account security settings.
3. **Deploy the Script:** Update the PowerShell script (`run_private_agent.ps1`) with your endpoint, API key, and email credentials.
4. **Schedule:** Create a new task in Windows Task Scheduler, set to trigger twice daily, running `powershell.exe` with your script path as an argument.
