# Flask Local Development

This directory contains the Flask web application.

## Local Testing with Virtual Environment

### Quick Start

1. **Automated Setup and Test:**
   ```bash
   # From project root
   ./scripts/test_local.sh
   ```
   This will:
   - Create virtual environment (if needed)
   - Install dependencies
   - Start Flask on http://localhost:8000
   - Press Ctrl+C to stop
   
   **Note:** Uses port 8000 to avoid macOS AirPlay Receiver conflict (port 5000) and disables Flask's auto-reloader for script compatibility.

2. **Manual Setup:**
   ```bash
   # Create virtual environment
   python3 -m venv ../venv
   
   # Activate it
   source ../venv/bin/activate
   
   # Install dependencies
   pip install -r requirements.txt
   
   # Run Flask (use_reloader=False required when running from scripts)
   python -c "
   from flask import Flask, render_template
   app = Flask(__name__)
   @app.route('/')
   def home():
       return render_template('index.html')
   if __name__ == '__main__':
       app.run(debug=True, port=8000, host='0.0.0.0', use_reloader=False)
   "
   ```

3. **Test in Browser:**
   - Open http://localhost:8000
   - You should see the DevOps/Cloud books page

4. **Deactivate Virtual Environment:**
   ```bash
   deactivate
   ```

## Files

- `app.py` - Flask application (runs on port 80 for production)
- `requirements.txt` - Python dependencies
- `templates/index.html` - HTML template

## Development Tips

### Using Flask CLI

```bash
# Activate venv
source ../venv/bin/activate

# Set Flask app
export FLASK_APP=app.py
export FLASK_ENV=development

# Run with Flask CLI
flask run --port=8000 --host=0.0.0.0

# Or with debug mode
flask run --debug --port=8000
```

### Testing Changes

1. Edit `templates/index.html` or `app.py`
2. Flask will auto-reload (in debug mode)
3. Refresh browser to see changes

### Installing Additional Packages

```bash
source ../venv/bin/activate
pip install package-name
pip freeze > requirements.txt  # Update requirements
```

## Production vs Development

| Aspect | Production (AWS) | Development (Local) |
|--------|------------------|---------------------|
| Port | 80 | 8000 |
| Host | 0.0.0.0 | 0.0.0.0 |
| Debug | False | True |
| Auto-reload | N/A | False (script mode) |
| Privileges | sudo | No sudo needed |

### Port Selection

**Why Port 8000?**
- macOS uses port 5000 for AirPlay Receiver (System Settings > General > AirDrop & Handoff)
- Port 8000 is commonly used for local development
- No special privileges required (ports < 1024 need sudo)

### Auto-Reloader Disabled

**Why `use_reloader=False`?**
- Flask's debug reloader spawns a child process to watch for file changes
- When running from a shell script (especially with here-documents), the reloader can't properly restart the process
- This causes connection refused errors or the server to stop unexpectedly
- For interactive development, use Flask CLI directly (which supports reloading)

## Troubleshooting

**Issue:** `Permission denied` on port 80
- **Solution:** Use port 8000 for local testing (no sudo required)

**Issue:** Port 5000 already in use (macOS AirPlay)
- **Solution:** The scripts use port 8000 by default. To use a different port, edit the scripts or disable AirPlay Receiver in System Settings > General > AirDrop & Handoff

**Issue:** "Connection refused" in browser
- **Solution:** Ensure `use_reloader=False` is set when running Flask from scripts. The auto-reloader doesn't work properly with here-documents or programmatic execution.

**Issue:** Server stops after "Restarting with stat" message
- **Solution:** This happens when `use_reloader=True` (default). Either set `use_reloader=False` or run Flask app directly with `python app.py` instead of through a script.

**Issue:** `ModuleNotFoundError: No module named 'flask'`
- **Solution:** Activate venv and install: `source ../venv/bin/activate && pip install -r requirements.txt`

**Issue:** Virtual environment not activating
- **Solution:** Use full path: `source /path/to/venv/bin/activate`

**Issue:** Template not found
- **Solution:** Ensure you're running from the `app/` directory or Flask can find the templates folder
