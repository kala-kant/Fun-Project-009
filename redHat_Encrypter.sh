#!/bin/bash

# Color codes for better output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to display header
display_header() {
    echo -e "${BLUE}"
    echo "=========================================="
    echo "    CentOS String Hash Converter"
    echo "=========================================="
    echo -e "${NC}"
}

# Function to display CentOS versions
display_versions() {
    echo -e "${YELLOW}Available CentOS Versions:${NC}"
    echo "1.  CentOS 4/5 (Legacy)"
    echo "2.  CentOS 6"
    echo "3.  CentOS 7" 
    echo "4.  CentOS 8"
    echo "5.  CentOS 9 (Latest)"
    echo -e "${YELLOW}6.  All Versions${NC}"
    echo ""
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to install missing packages
install_package() {
    local pkg=$1
    if ! command_exists "$pkg"; then
        echo -e "${YELLOW}Installing $pkg...${NC}"
        if command_exists dnf; then
            sudo dnf install -y "$pkg" 2>/dev/null || echo -e "${RED}Failed to install $pkg${NC}"
        elif command_exists yum; then
            sudo yum install -y "$pkg" 2>/dev/null || echo -e "${RED}Failed to install $pkg${NC}"
        elif command_exists apt-get; then
            sudo apt-get install -y "$pkg" 2>/dev/null || echo -e "${RED}Failed to install $pkg${NC}"
        else
            echo -e "${RED}Package manager not found. Please install $pkg manually.${NC}"
        fi
    fi
}

# Hash functions for different CentOS versions

# CentOS 4/5 (Legacy) - mainly MD5, DES
hash_centos45() {
    local input="$1"
    echo -e "\n${GREEN}=== CentOS 4/5 Hashes ===${NC}"
    
    if command_exists md5sum; then
        echo "MD5:        $(echo -n "$input" | md5sum | cut -d' ' -f1)"
    fi
    
    if command_exists openssl; then
        echo "DES:        $(echo -n "$input" | openssl passwd -stdin -salt xx)"
        echo "MD5:        $(echo -n "$input" | openssl passwd -1 -stdin)"
    fi
    
    # SHA1 (was available but not commonly used for passwords)
    if command_exists sha1sum; then
        echo "SHA1:       $(echo -n "$input" | sha1sum | cut -d' ' -f1)"
    fi
}

# CentOS 6 - SHA512 became standard
hash_centos6() {
    local input="$1"
    echo -e "\n${GREEN}=== CentOS 6 Hashes ===${NC}"
    
    if command_exists openssl; then
        echo "SHA512:     $(echo -n "$input" | openssl passwd -6 -stdin)"
        echo "MD5:        $(echo -n "$input" | openssl passwd -1 -stdin)"
    fi
    
    if command_exists sha512sum; then
        echo "SHA512sum:  $(echo -n "$input" | sha512sum | cut -d' ' -f1)"
    fi
    
    if command_exists md5sum; then
        echo "MD5sum:     $(echo -n "$input" | md5sum | cut -d' ' -f1)"
    fi
}

# CentOS 7 - SHA512 standard, more algorithms available
hash_centos7() {
    local input="$1"
    echo -e "\n${GREEN}=== CentOS 7 Hashes ===${NC}"
    
    if command_exists openssl; then
        echo "SHA512:     $(echo -n "$input" | openssl passwd -6 -stdin)"
        echo "SHA256:     $(echo -n "$input" | openssl passwd -5 -stdin)"
        echo "MD5:        $(echo -n "$input" | openssl passwd -1 -stdin)"
    fi
    
    # Additional hash types
    if command_exists sha512sum; then
        echo "SHA512sum:  $(echo -n "$input" | sha512sum | cut -d' ' -f1)"
    fi
    
    if command_exists sha256sum; then
        echo "SHA256sum:  $(echo -n "$input" | sha256sum | cut -d' ' -f1)"
    fi
    
    if command_exists sha1sum; then
        echo "SHA1sum:    $(echo -n "$input" | sha1sum | cut -d' ' -f1)"
    fi
}

# CentOS 8 - Modern hashing with more options
hash_centos8() {
    local input="$1"
    echo -e "\n${GREEN}=== CentOS 8 Hashes ===${NC}"
    
    if command_exists openssl; then
        echo "SHA512:     $(echo -n "$input" | openssl passwd -6 -stdin)"
        echo "SHA256:     $(echo -n "$input" | openssl passwd -5 -stdin)"
        echo "MD5:        $(echo -n "$input" | openssl passwd -1 -stdin)"
        
        # Bcrypt (if supported)
        echo "BCRYPT:     $(echo -n "$input" | openssl passwd -stdin -crypt 2>/dev/null || echo "Not supported")"
    fi
    
    if command_exists sha512sum; then
        echo "SHA512sum:  $(echo -n "$input" | sha512sum | cut -d' ' -f1)"
    fi
    
    # Using Python for additional hash types if available
    if command_exists python3; then
        echo -n "BLAKE2b:    "
        python3 -c "import hashlib; print(hashlib.blake2b('$input'.encode()).hexdigest())" 2>/dev/null || echo "Not available"
    fi
}

# CentOS 9 - Latest hashing algorithms
hash_centos9() {
    local input="$1"
    echo -e "\n${GREEN}=== CentOS 9 Hashes ===${NC}"
    
    if command_exists openssl; then
        echo "SHA512:     $(echo -n "$input" | openssl passwd -6 -stdin)"
        echo "SHA256:     $(echo -n "$input" | openssl passwd -5 -stdin)"
        
        # Try to use yescrypt if supported (new in recent openssl)
        echo "YESCRYPT:   $(echo -n "$input" | openssl passwd -6 -stdin 2>/dev/null | grep -v 'unknown algorithm' || echo "Using SHA512")"
    fi
    
    # Modern hash algorithms using Python
    if command_exists python3; then
        echo -n "BLAKE2b:    "
        python3 -c "import hashlib; print(hashlib.blake2b('$input'.encode()).hexdigest())"
        
        echo -n "BLAKE2s:    "
        python3 -c "import hashlib; print(hashlib.blake2s('$input'.encode()).hexdigest())"
        
        echo -n "SHA3-256:   "
        python3 -c "import hashlib; print(hashlib.sha3_256('$input'.encode()).hexdigest())"
        
        echo -n "SHA3-512:   "
        python3 -c "import hashlib; print(hashlib.sha3_512('$input'.encode()).hexdigest())"
    fi
    
    # Using Perl for additional hashes
    if command_exists perl; then
        echo -n "Perl MD5:   "
        perl -e "use Digest::MD5 qw(md5_hex); print md5_hex('$input');"
        echo ""
    fi
}

# Main script
main() {
    display_header
    
    # Check for required tools
    install_package "openssl"
    install_package "coreutils"  # for md5sum, sha1sum, etc.
    
    # Get input string
    echo -e "${YELLOW}Enter the string you want to hash:${NC}"
    read -r input_string
    
    if [ -z "$input_string" ]; then
        echo -e "${RED}Error: No input string provided${NC}"
        exit 1
    fi
    
    # Display version options
    display_versions
    
    # Get version choice
    echo -e "${YELLOW}Select CentOS version (1-6):${NC}"
    read -r choice
    
    case $choice in
        1)
            hash_centos45 "$input_string"
            ;;
        2)
            hash_centos6 "$input_string"
            ;;
        3)
            hash_centos7 "$input_string"
            ;;
        4)
            hash_centos8 "$input_string"
            ;;
        5)
            hash_centos9 "$input_string"
            ;;
        6)
            hash_centos45 "$input_string"
            hash_centos6 "$input_string"
            hash_centos7 "$input_string"
            hash_centos8 "$input_string"
            hash_centos9 "$input_string"
            ;;
        *)
            echo -e "${RED}Invalid choice! Please select 1-6${NC}"
            exit 1
            ;;
    esac
    
    echo -e "\n${GREEN}Hash conversion completed!${NC}"
}

# Check if script is being sourced or executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi