# Railway Baserow Template
# This is a simple wrapper that uses the official Baserow image
FROM baserow/baserow:2.0.3

# Set labels for Railway
LABEL maintainer="Railway Template"
LABEL description="Baserow - No-Code Database & Airtable Alternative"

# The Baserow image already includes everything needed
# This Dockerfile is mainly for Railway build process compatibility