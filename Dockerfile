# Use mermaid-cli as the base (Alpine-based)
FROM minlag/mermaid-cli:latest

# Switch to root to install python
USER root

# 1. Install Python and basic tools
RUN apk update && \
	apk add --no-cache \
	python3 \
	py3-pip \
	bash \
	chromium \
	nss \
	freetype \
	harfbuzz \
	ca-certificates \
	ttf-freefont


# 2. Install only the Neo4j Python Driver
# This allows Python to talk to your remote DB via the Bolt protocol
RUN pip install --no-cache-dir neo4j --break-system-packages

# Create your workspace
WORKDIR /schretzi-home/python-scripts
USER 1001:1001

# (Optional) Copy your python script into the image if you have one
# COPY my_script.py .

ENTRYPOINT ["tail", "-f", "/dev/null"]
