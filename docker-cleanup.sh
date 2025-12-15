#!/bin/bash

# Docker Cleanup Script
# This script completely removes all Docker containers, images, volumes, networks, and build cache
# Use with caution - this will delete ALL Docker data on your system

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Function to print colored output
print_header() {
    echo -e "${PURPLE}=================================================${NC}"
    echo -e "${PURPLE}$1${NC}"
    echo -e "${PURPLE}=================================================${NC}"
}

print_step() {
    echo -e "${BLUE}🧹 $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Function to check if Docker is running
check_docker() {
    if ! docker info >/dev/null 2>&1; then
        print_error "Docker is not running. Please start Docker and try again."
        exit 1
    fi
}

# Function to show current Docker usage before cleanup
show_docker_usage() {
    print_step "Current Docker system usage:"
    docker system df
    echo ""
}

# Function to ask for confirmation
confirm_cleanup() {
    echo -e "${RED}⚠️  WARNING: This will delete ALL Docker data on your system!${NC}"
    echo "This includes:"
    echo "  • All containers (running and stopped)"
    echo "  • All images (including downloaded base images)"
    echo "  • All volumes (including persistent data)"
    echo "  • All networks (except default networks)"
    echo "  • All build cache"
    echo ""
    read -p "Are you sure you want to continue? (yes/no): " confirm
    
    if [[ $confirm != "yes" ]]; then
        print_warning "Cleanup cancelled by user."
        exit 0
    fi
}

# Function to stop all running containers
stop_containers() {
    print_step "Step 1: Stopping all running containers..."
    
    running_containers=$(docker ps -q)
    if [[ -n "$running_containers" ]]; then
        docker stop $running_containers
        print_success "Stopped $(echo $running_containers | wc -w) running container(s)"
    else
        print_success "No running containers to stop"
    fi
}

# Function to remove all containers
remove_containers() {
    print_step "Step 2: Removing all containers..."
    
    all_containers=$(docker ps -aq)
    if [[ -n "$all_containers" ]]; then
        docker rm $all_containers
        print_success "Removed $(echo $all_containers | wc -w) container(s)"
    else
        print_success "No containers to remove"
    fi
}

# Function to remove all images
remove_images() {
    print_step "Step 3: Removing all images..."
    
    all_images=$(docker images -q)
    if [[ -n "$all_images" ]]; then
        docker rmi $all_images --force
        print_success "Removed all Docker images"
    else
        print_success "No images to remove"
    fi
}

# Function to remove all volumes
remove_volumes() {
    print_step "Step 4: Removing all volumes..."
    
    # First prune unused volumes
    docker volume prune --force >/dev/null 2>&1
    
    # Then remove any remaining volumes
    all_volumes=$(docker volume ls -q)
    if [[ -n "$all_volumes" ]]; then
        docker volume rm $all_volumes --force 2>/dev/null || true
        print_success "Removed all Docker volumes"
    else
        print_success "No volumes to remove"
    fi
}

# Function to remove all networks
remove_networks() {
    print_step "Step 5: Removing all custom networks..."
    
    docker network prune --force >/dev/null 2>&1
    print_success "Removed all custom networks"
}

# Function to remove build cache
remove_build_cache() {
    print_step "Step 6: Removing all build cache..."
    
    docker builder prune --all --force >/dev/null 2>&1
    print_success "Removed all build cache"
}

# Function to perform final system cleanup
final_cleanup() {
    print_step "Step 7: Final comprehensive cleanup..."
    
    docker system prune --all --volumes --force >/dev/null 2>&1
    print_success "Final cleanup completed"
}

# Function to show results after cleanup
show_cleanup_results() {
    print_step "Cleanup results:"
    docker system df
    echo ""
    
    # Calculate and show space saved
    print_success "Docker cleanup completed successfully!"
    print_success "All containers, images, volumes, networks, and build cache have been removed."
    echo ""
    echo -e "${GREEN}Your system is now completely clean and ready for fresh Docker deployments.${NC}"
}

# Function to offer to restart Docker (optional)
offer_docker_restart() {
    echo ""
    read -p "Would you like to restart Docker to ensure a completely fresh state? (y/n): " restart_docker
    
    if [[ $restart_docker == "y" || $restart_docker == "Y" ]]; then
        print_step "Instructions for restarting Docker:"
        echo "1. On macOS: Click Docker icon in menu bar → Restart"
        echo "2. On Linux: sudo systemctl restart docker"
        echo "3. On Windows: Right-click Docker icon in system tray → Restart Docker Desktop"
    fi
}

# Main execution function
main() {
    print_header "🧹 COMPREHENSIVE DOCKER CLEANUP SCRIPT"
    echo "This script will completely clean your Docker environment."
    echo ""
    
    # Check if Docker is running
    check_docker
    
    # Show current usage
    show_docker_usage
    
    # Ask for confirmation
    confirm_cleanup
    
    echo ""
    print_header "🧹 STARTING DOCKER CLEANUP"
    
    # Execute cleanup steps
    stop_containers
    remove_containers
    remove_images
    remove_volumes
    remove_networks
    remove_build_cache
    final_cleanup
    
    echo ""
    print_header "🎉 CLEANUP COMPLETED"
    
    # Show results
    show_cleanup_results
    
    # Offer to restart Docker
    offer_docker_restart
}

# Execute main function
main "$@"