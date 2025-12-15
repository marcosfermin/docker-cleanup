# 🧹 Docker Cleanup Script

A comprehensive, safe, and user-friendly Docker cleanup script for macOS that completely removes all Docker containers, images, volumes, networks, and build cache to free up disk space and reset your Docker environment.

## 📋 Table of Contents

- [Features](#-features)
- [Requirements](#-requirements)
- [Installation](#-installation)
- [Usage](#-usage)
- [What Gets Removed](#-what-gets-removed)
- [Safety Features](#️-safety-features)
- [Output Examples](#-output-examples)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

## ✨ Features

### 🛡️ **Safety First**
- **Interactive confirmation** before performing destructive operations
- **Docker status verification** to ensure Docker is running
- **Clear warnings** about what will be deleted
- **Graceful error handling** with informative messages
- **Step-by-step progress** with colored output

### 🎨 **User Experience**
- **Colored terminal output** for better readability
- **Progress indicators** with emojis and status messages
- **Before/after disk usage comparison**
- **Detailed cleanup statistics**
- **Optional Docker restart guidance**

### 🔧 **Comprehensive Cleanup**
- Stops all running containers
- Removes all containers (running and stopped)
- Removes all Docker images (including base images)
- Removes all volumes (including persistent data)
- Removes all custom networks
- Clears all build cache
- Performs final system-wide cleanup

## 📋 Requirements

- **macOS** (tested on macOS 10.14+)
- **Docker Desktop** installed and running
- **Bash** shell (version 3.2+ - included with macOS)
- **Terminal access** with execution permissions

## 📦 Installation

### Option 1: Clone from GitHub
```bash
# Clone the repository
git clone https://github.com/marcosfermin/docker-cleanup.git

# Navigate to the directory
cd docker-cleanup

# Make the script executable
chmod +x docker-cleanup.sh
```

### Option 2: Direct Download
If you have the script file, simply copy it to your desired location and make it executable:

```bash
# Make the script executable
chmod +x docker-cleanup.sh
```

### Option 3: Add to PATH (Optional)
To run the script from anywhere:

```bash
# Copy to a directory in your PATH
sudo cp docker-cleanup.sh /usr/local/bin/docker-cleanup

# Make it executable
sudo chmod +x /usr/local/bin/docker-cleanup

# Now you can run it from anywhere
docker-cleanup
```

## 🚀 Usage

### Basic Usage

```bash
# Navigate to the cloned repository
cd docker-cleanup

# Run the script
./docker-cleanup.sh
```

### Alternative Methods

```bash
# Run with bash directly
bash docker-cleanup.sh

# If added to PATH
docker-cleanup
```

### What to Expect

1. **Pre-cleanup check**: Script verifies Docker is running
2. **Current usage display**: Shows current Docker disk usage
3. **Confirmation prompt**: Asks for explicit confirmation
4. **Step-by-step cleanup**: Removes items with progress updates
5. **Results summary**: Shows cleanup results and disk space freed
6. **Optional restart**: Offers guidance for restarting Docker

## 🗑️ What Gets Removed

| Item | Description | Impact |
|------|-------------|---------|
| **Running Containers** | All currently running containers | ⚠️ Will stop active services |
| **Stopped Containers** | All containers in stopped state | 💾 Frees container storage |
| **Docker Images** | All downloaded and built images | 🔄 Will need to re-download |
| **Volumes** | All persistent data volumes | ⚠️ **DATA LOSS** - Databases, files |
| **Custom Networks** | User-created Docker networks | 🔗 Network configurations lost |
| **Build Cache** | Docker build layer cache | 🏗️ Slower subsequent builds |

## 🛡️ Safety Features

### Pre-Execution Checks
- ✅ Verifies Docker daemon is running
- ✅ Shows current Docker disk usage
- ✅ Requires explicit "yes" confirmation
- ✅ Lists exactly what will be deleted

### During Execution
- 🔄 Stops containers gracefully before removal
- 🛡️ Uses proper error handling for each step
- 📊 Counts and reports items removed
- 🎯 Provides clear status for each operation

### Post-Execution
- 📈 Shows before/after disk usage comparison
- ✅ Confirms successful completion
- 🔄 Offers optional Docker restart guidance
- 📋 Provides summary of actions taken

## 📸 Output Examples

### Initial Warning
```
🧹 COMPREHENSIVE DOCKER CLEANUP SCRIPT
================================================
This script will completely clean your Docker environment.

🧹 Current Docker system usage:
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          15        5         2.3GB     1.8GB (78%)
Containers      8         2         45MB      43MB (95%)
Local Volumes   3         1         1.2GB     800MB (66%)
Build Cache     25        0         500MB     500MB (100%)

⚠️  WARNING: This will delete ALL Docker data on your system!
This includes:
  • All containers (running and stopped)
  • All images (including downloaded base images)
  • All volumes (including persistent data)
  • All networks (except default networks)
  • All build cache

Are you sure you want to continue? (yes/no):
```

### Cleanup Progress
```
🧹 STARTING DOCKER CLEANUP
================================================

🧹 Step 1: Stopping all running containers...
✅ Stopped 2 running container(s)

🧹 Step 2: Removing all containers...
✅ Removed 8 container(s)

🧹 Step 3: Removing all images...
✅ Removed all Docker images

🧹 Step 4: Removing all volumes...
✅ Removed all Docker volumes

🧹 Step 5: Removing all custom networks...
✅ Removed all custom networks

🧹 Step 6: Removing all build cache...
✅ Removed all build cache

🧹 Step 7: Final comprehensive cleanup...
✅ Final cleanup completed
```

### Completion Summary
```
🎉 CLEANUP COMPLETED
================================================

🧹 Cleanup results:
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          0         0         0B        0B
Containers      0         0         0B        0B
Local Volumes   0         0         0B        0B
Build Cache     0         0         0B        0B

✅ Docker cleanup completed successfully!
✅ All containers, images, volumes, networks, and build cache have been removed.

Your system is now completely clean and ready for fresh Docker deployments.

Would you like to restart Docker to ensure a completely fresh state? (y/n):
```

## 🔧 Troubleshooting

### Common Issues

#### Docker Not Running
```
❌ Docker is not running. Please start Docker and try again.
```
**Solution**: Start Docker Desktop from Applications or menu bar

#### Permission Denied
```
bash: ./docker-cleanup.sh: Permission denied
```
**Solution**: Make the script executable
```bash
chmod +x docker-cleanup.sh
```

#### Script Not Found
```
bash: docker-cleanup.sh: No such file or directory
```
**Solution**: Ensure you're in the correct directory or use the full path
```bash
cd ~/docker-cleanup
./docker-cleanup.sh
```

### Advanced Troubleshooting

#### Containers Won't Stop
If some containers refuse to stop gracefully, you can force-kill them:
```bash
docker kill $(docker ps -q)
```

#### Images Won't Delete
If some images are referenced by containers, ensure all containers are removed first:
```bash
docker rm -f $(docker ps -aq)
docker rmi -f $(docker images -q)
```

#### Volumes Still Exist
Some volumes might be in use. Stop all containers first:
```bash
docker stop $(docker ps -q)
docker volume rm $(docker volume ls -q) --force
```

## 🎯 Use Cases

### 🔄 **Project Switching**
Clean slate when switching between different Docker projects

### 💾 **Disk Space Recovery**
Free up significant disk space by removing unused Docker data

### 🐛 **Troubleshooting**
Reset Docker environment when experiencing issues

### 🚀 **CI/CD Cleanup**
Clean build environments in development workflows

### 🧪 **Development Reset**
Start fresh during development and testing

## ⚠️ Important Warnings

### Data Loss Warning
**🚨 CRITICAL**: This script will permanently delete:
- All database data stored in Docker volumes
- All persistent application data
- All custom configurations
- All downloaded Docker images

### Before Running
- ✅ **Backup important data** stored in Docker volumes
- ✅ **Note down important images** you'll need to re-download
- ✅ **Save any custom network configurations**
- ✅ **Document any running services** you'll need to restart

## 🔄 After Cleanup

### What You'll Need to Do
1. **Re-download base images** (ubuntu, node, python, etc.)
2. **Rebuild custom images** from Dockerfiles
3. **Recreate volumes** with fresh data
4. **Restart services** using docker-compose or run commands
5. **Reconfigure custom networks** if needed

### Typical Recovery Commands
```bash
# Pull commonly used images
docker pull ubuntu:latest
docker pull node:18
docker pull postgres:15

# Rebuild your project
docker-compose build
docker-compose up -d
```

## 📊 Performance Impact

### Disk Space Savings
- **Typical savings**: 2-10 GB for development environments
- **Heavy usage**: Can save 20+ GB on systems with many images
- **Build cache**: Often 500MB - 2GB of additional savings

### Time Considerations
- **Cleanup time**: 1-5 minutes depending on data volume
- **Recovery time**: 10-30 minutes to rebuild common images
- **Network impact**: Re-downloading images uses bandwidth

## 🛠️ Customization

### Environment Variables
You can customize the script behavior by setting environment variables:

```bash
# Skip confirmation (use with extreme caution)
export DOCKER_CLEANUP_SKIP_CONFIRM=true
./docker-cleanup.sh

# Custom colors (if your terminal doesn't support colors)
export DOCKER_CLEANUP_NO_COLOR=true
./docker-cleanup.sh
```

### Script Modifications
The script is modular and easy to customize:
- Modify color schemes in the color variables section
- Add or remove cleanup steps in the main() function
- Customize confirmation prompts
- Add logging to file

## 🤝 Contributing

### Reporting Issues
If you encounter any issues:
1. Check the [Troubleshooting](#-troubleshooting) section
2. Ensure Docker Desktop is running
3. Verify script permissions
4. Check your bash version: `bash --version`

### Suggestions
We welcome suggestions for:
- Additional safety features
- Better error handling
- Cross-platform compatibility
- Performance improvements

## 📝 License

This script is provided as-is for educational and development purposes. Use at your own risk.

## 🏷️ Version Information

- **Script Version**: 1.0.0
- **Tested Environment**: macOS Big Sur+ with Docker Desktop
- **Bash Version**: 3.2+ (macOS default)
- **Last Updated**: September 2024

---

## 🚨 Final Reminder

**This script performs irreversible actions that will delete all your Docker data.**

Always ensure you have backups of important data before running this cleanup script. When in doubt, manually clean up specific containers or images instead of using this comprehensive approach.

**Use responsibly and happy Docker cleaning! 🧹✨**