#!/bin/bash
# STEP: Simulate a malicious 'BlackSun' signature to test the NIDS
# Run this from your Pi terminal using: bash test-attack.sh

echo "Starting Attack Simulation..."
curl -A "BlackSun" http://1.1.1.1
echo "Done. Now check your Wazuh Dashboard for a Level 13 Alert!"
