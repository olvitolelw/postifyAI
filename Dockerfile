# Stage 1: Build dependencies
FROM python:3.11-bullseye as builder

WORKDIR /app

RUN pip install --no-cache-dir pipenv

COPY Pipfile Pipfile.lock ./
RUN pipenv requirements > requirements.txt


# Stage 2: Final image
FROM python:3.11-bullseye

WORKDIR /app

# Copy only the requirements file from the builder stage
COPY --from=builder /app/requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# Make start script executable
RUN chmod +x start.sh

# Expose ports for landing page (80) and Streamlit (8501)
EXPOSE 80 8501

# Run both the landing page server and Streamlit app
CMD ["./start.sh"]