# nginx Docker App

A simple nginx container with a custom HTML page and CI/CD pipeline.

## 📁 Project Structure

```
app/
├── dockerfile          # Multi-stage Docker build configuration
├── nginx.conf          # Custom nginx configuration
├── html/
│   └── index.html      # Custom web page
└── .dockerignore       # Files to exclude from Docker context
```

## 🚀 Quick Start

### Local Development

**Option 1: Using the build script**
```bash
./build-and-run.sh
```

**Option 2: Manual Docker commands**
```bash
# Build the image
docker build -t nginx-app:latest -f app/dockerfile ./app

# Run the container
docker run -d -p 8080:80 --name nginx-app-container nginx-app:latest

# Access the app
open http://localhost:8080

# Stop the container
docker stop nginx-app-container && docker rm nginx-app-container
```

## 🔧 Customization

### Edit the HTML page
Modify `app/html/index.html` to change the content displayed.

### Add more static files
Place additional HTML, CSS, or JavaScript files in the `app/html/` directory.

### Configure nginx
Edit `app/nginx.conf` to customize nginx behavior (cache, compression, routes, etc.).

## 🔄 CI/CD Pipeline

The project includes a GitHub Actions workflow (`.github/workflows/docker-build.yml`) that:

1. **Builds** the Docker image on every push to `main` and pull requests
2. **Caches** layers using GitHub Actions cache for faster builds
3. **Scans** the image with Trivy for security vulnerabilities
4. **Reports** scan results in GitHub Security tab

### Enable Docker Image Push (Optional)

To push images to Docker Hub or GitHub Container Registry, update the workflow:

```yaml
- name: Log in to Docker Hub
  uses: docker/login-action@v3
  with:
    username: ${{ secrets.DOCKER_USERNAME }}
    password: ${{ secrets.DOCKER_PASSWORD }}

- name: Push Docker image
  uses: docker/build-push-action@v5
  with:
    context: ./app
    file: ./app/dockerfile
    push: true
    tags: your-username/nginx-app:latest
```

Then add `DOCKER_USERNAME` and `DOCKER_PASSWORD` as secrets in your GitHub repository settings.

## 🛡️ Security Features

- ✅ Trivy vulnerability scanning in CI/CD
- ✅ Non-root nginx user (default nginx image)
- ✅ Minimal attack surface (nginx:latest)
- ✅ Docker build cache for reproducible builds

## 📝 Next Steps

1. Customize `app/html/index.html` with your content
2. Test locally: `./build-and-run.sh`
3. Push to GitHub to trigger CI/CD
4. Monitor security scans in GitHub Security tab
