FROM python:3.11-slim

# Install poetry
RUN pip install poetry==1.8.3

# Set the working directory
WORKDIR /app

# Copy the dependency files
COPY pyproject.toml poetry.lock ./

# Install the dependencies
RUN poetry install --no-root --without dev

# Copy the application code
COPY . .

# Expose the port
EXPOSE 8000

# Set the command to run the application
CMD ["poetry", "run", "uvicorn", "telebirr_client.main:app", "--host", "0.0.0.0", "--port", "8000"]