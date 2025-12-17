FROM ollama/ollama:latest

# Set working directory
WORKDIR /app

# Copy the training data, modelfile, build script, and initialization script
COPY TRAINING-DATA.md /app/
COPY Modelfile /app/
COPY build_modelfile.sh /app/
COPY init.sh /app/

# Make the scripts executable
RUN chmod +x /app/init.sh /app/build_modelfile.sh

# Expose Ollama port
EXPOSE 11434

# Set environment variable
ENV OLLAMA_HOST=0.0.0.0

# Override entrypoint and run initialization script
ENTRYPOINT ["/bin/bash"]
CMD ["/app/init.sh"]
