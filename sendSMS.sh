#!/usr/bin/env bash

# Exit on error
set -e

# --- Configuration ---
FROM_NUMBER="+18556340345"  
MESSAGE_BODY="This is your invite to join a conference, please call back on this number!"

# --- Environment variables ---
if [ -z "$TWILIO_ACCOUNT_SID" ] || [ -z "$TWILIO_AUTH_TOKEN" ]; then
  echo "Error: TWILIO_ACCOUNT_SID and TWILIO_AUTH_TOKEN must be set as environment variables."
  echo "Example:"
  echo "  export TWILIO_ACCOUNT_SID='ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxx'"
  echo "  export TWILIO_AUTH_TOKEN='your_auth_token_here'"
  exit 1
fi

ACCOUNT_SID="$TWILIO_ACCOUNT_SID"
AUTH_TOKEN="$TWILIO_AUTH_TOKEN"

# --- Check arguments ---
if [ -z "$1" ]; then
  echo "Usage: $0 <to_number>"
  echo "Example: $0 +15555551234"
  exit 1
fi

TO_NUMBER="$1"

# --- API URL ---
URL="https://api.twilio.com/2010-04-01/Accounts/${ACCOUNT_SID}/Messages.json"

# --- Send the message ---
response=$(curl -s -X POST $URL \
  --data-urlencode "From=${FROM_NUMBER}" \
  --data-urlencode "To=${TO_NUMBER}" \
  --data-urlencode "Body=${MESSAGE_BODY}" \
  -u "${ACCOUNT_SID}:${AUTH_TOKEN}")

# --- Print response ---
echo "$response" | jq
