#!/bin/bash

# Set ATTOM API key as Firebase secret
echo "Setting ATTOM API key as Firebase secret..."
firebase functions:secrets:set ATTOM_API_KEY

# When prompted, enter: REDACTED_ATTOM_API_KEY

echo "Secret set successfully!"
echo "Now redeploy functions:"
echo "firebase deploy --only functions"
