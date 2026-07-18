FROM codercom/code-server:latest

# Expose port 8080 for web access
EXPOSE 8080

# Start code-server without a user prompt, binding it to port 8080
CMD ["code-server", "--bind-addr", "0.0.0.0:8080", "."]
