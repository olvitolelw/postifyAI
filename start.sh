#!/bin/bash
# Start script to run both the landing page server and Streamlit app

echo "Starting postifyAI services..."

# Start the landing page server in the background
python3 serve_landing.py &
LANDING_PID=$!

# Start Streamlit
streamlit run app.py --server.port=8501 --server.address=0.0.0.0 --browser.gatherUsageStats=false --client.toolbarMode=viewer &
STREAMLIT_PID=$!

echo "Landing page server started (PID: $LANDING_PID) - http://localhost:80"
echo "Streamlit app started (PID: $STREAMLIT_PID) - http://localhost:8501"

# Wait for any process to exit
wait -n

# Exit with status of process that exited first
exit $?
