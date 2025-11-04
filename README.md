CentOS Hash Converter
A comprehensive Bash script that converts strings to various hash formats supported by different CentOS Linux versions.

Features
🚀 Version-specific hashing - Different algorithms for each CentOS release

🎨 Color-coded output - Easy-to-read formatted results

🔧 Auto-dependency installation - Installs required packages automatically

📊 Multiple hash algorithms - MD5, SHA1, SHA256, SHA512, BLAKE2, SHA3, and more

🔒 Security focused - Supports modern cryptographic hashes

💡 User-friendly - Interactive menu with clear options

Supported CentOS Versions
Version	Supported Hash Algorithms
CentOS 4/5	MD5, DES, SHA1
CentOS 6	SHA512, MD5
CentOS 7	SHA512, SHA256, MD5, SHA1
CentOS 8	SHA512, SHA256, Bcrypt, BLAKE2b
CentOS 9	SHA512, YESCRYPT, BLAKE2, SHA3-256, SHA3-512
Installation
Download the script:

bash
wget https://raw.githubusercontent.com/your-repo/centos-hash-converter/main/centos_hash_converter.sh
Make it executable:

bash
chmod +x centos_hash_converter.sh
Run the script:

bash
./centos_hash_converter.sh
Usage
Interactive Mode
Simply run the script and follow the prompts:

bash
./centos_hash_converter.sh
Command Line Usage (Optional Enhancement)
You can modify the script to accept command-line arguments:

bash
# Example of potential command-line usage
./centos_hash_converter.sh --string "your_text" --version 7
Example Output
text
==========================================
    CentOS String Hash Converter
==========================================

Enter the string you want to hash:
mysecretpassword

Available CentOS Versions:
1.  CentOS 4/5 (Legacy)
2.  CentOS 6
3.  CentOS 7
4.  CentOS 8
5.  CentOS 9 (Latest)
6.  All Versions

Select CentOS version (1-6): 5

=== CentOS 9 Hashes ===
SHA512:     $6$rounds=656000$W1f2p./sdfSDf$...
SHA256:     $5$rounds=656000$sdfSDf2342$...
BLAKE2b:    786a892f2f2f2f2f2f2f2f2f2f2f2f...
BLAKE2s:    234sdf23423sdf234234sdf23423...
SHA3-256:   sdf23423sdf234234sdf23423sdf...
SHA3-512:   234sdf23423sdf234234sdf23423...

Hash conversion completed!
Dependencies
The script automatically installs these dependencies if missing:

openssl - For password hashing algorithms

coreutils - For basic hash utilities (md5sum, sha1sum, etc.)

python3 - For advanced hash algorithms (BLAKE2, SHA3)

perl - For additional Perl-based hashing

Supported Package Managers
✅ dnf (CentOS 8/9, Fedora)

✅ yum (CentOS 6/7)

✅ apt-get (Debian/Ubuntu)

Hash Algorithms Explained
Legacy Algorithms
MD5 - Message Digest (128-bit)

DES - Data Encryption Standard (legacy crypt)

SHA1 - Secure Hash Algorithm 1 (160-bit)

Modern Algorithms
SHA256 - Secure Hash Algorithm 256-bit

SHA512 - Secure Hash Algorithm 512-bit

BLAKE2 - High-speed cryptographic hash

SHA3 - Keccak-based secure hash algorithm

YESCRYPT - Modern password hashing scheme

Security Notes
⚠️ Important Security Considerations:

This tool is for educational and testing purposes only

Never use weak hashes (MD5, DES) for production passwords

For real-world applications, use strong, salted hashes like SHA512 or YESCRYPT

Consider using dedicated password hashing libraries like libsodium or bcrypt

Troubleshooting
Common Issues
Permission Denied

bash
chmod +x centos_hash_converter.sh
Missing Dependencies

Script auto-installs dependencies, but you may need sudo privileges

Python Errors

Ensure Python 3 is installed: sudo dnf install python3

OpenSSL Version

Some algorithms require OpenSSL 1.1.1 or newer

Manual Dependency Installation
bash
# CentOS/RHEL/Fedora
sudo dnf install openssl coreutils python3 perl

# Debian/Ubuntu
sudo apt-get install openssl coreutils python3 perl
Contributing
Fork the repository

Create a feature branch: git checkout -b enhance-feature

Commit your changes: git commit -am 'Add new feature'

Push to the branch: git push origin enhance-feature

Submit a pull request

License
This project is licensed under the MIT License - see the LICENSE file for details.

Version History
v1.0.0 - Initial release

Support for CentOS 4-9

Multiple hash algorithms

Auto-dependency installation

Support
If you encounter any issues or have questions:

Check the Troubleshooting section

Search existing GitHub Issues

Create a new issue with detailed information

Related Projects
Linux Password Security Toolkit

Cryptographic Hash Benchmark

System Administration Utilities

Disclaimer: Use this tool responsibly and only on systems you own or have explicit permission to test.