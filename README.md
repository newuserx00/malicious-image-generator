# Malicious Image Generator

Generate images with various payloads for file upload vulnerability testing.

## Features

### Classic Tests
- **EXIF Injection**: XSS, SSRF, XXE, SQL injection, command injection, etc.
- **Polyglot Files**: JPG+PHP, JPG+JSP, JPG+ASP, JPG+HTML
- **Extension Bypass**: Double extensions, null byte injection
- **Content-Type Mismatch**: Upload JPG as PNG, PDF, HTML, etc.
- **SVG Tests**: XXE, XSS, SSRF
- **DoS Testing**: Large file generation
- **Malformed EXIF**: Parser crash testing

### Advanced Tests (NEW in v2.0)
- **Modern Polyglots**: WebP+PHP, PNG+JSP, GIF+JavaScript
- **Advanced Metadata**: IPTC injection, XMP injection, ICC profile exploitation
- **ImageMagick Exploits**: MVG command injection, MSL file write
- **Burp Collaborator Integration**: Out-of-band detection

## Quick Start

```bash
# Install dependencies
pip3 install -r requirements.txt

# Generate images (interactive mode)
./malicious-image-generator.py

# With Burp Collaborator URL
./malicious-image-generator.py -c https://your-id.oastify.com

# Specify output directory
./malicious-image-generator.py -o output-dir -c https://your-id.oastify.com

# Quiet mode (no output)
./malicious-image-generator.py -o output -c https://burp.oastify.com -q
```

## Usage

```
usage: malicious-image-generator.py [-h] [-o OUTPUT] [-c COLLABORATOR] [-q]

Malicious Image Generator - Generate images with payloads for file upload testing

options:
  -h, --help            show this help message and exit
  -o OUTPUT, --output OUTPUT
                        Output directory (default: malicious-images)
  -c COLLABORATOR, --collaborator COLLABORATOR
                        Burp Collaborator URL (e.g., https://xxx.oastify.com)
  -q, --quiet           Quiet mode (no interactive prompts)
```

## Generated Files

The tool generates **34+ test files**:
- 24 JPG files with various payloads
- 3 SVG files (XXE, XSS, SSRF)
- 3 Modern polyglot files (WebP, PNG, GIF)
- 2-3 Advanced metadata tests (IPTC, XMP, ICC)
- 2 ImageMagick exploit files (MVG, MSL)

### Example Output

```
JPG Tests Generated:
========================================================================================================================
ID | Filename                            | Type                  | Payload                | Instructions                                                             
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
1  | test01_exif_xss.jpg                 | EXIF Injection        | xss                    | Upload normally. Check if EXIF reflected in response                     
2  | test02_exif_ssrf.jpg                | EXIF Injection        | ssrf                   | Upload normally. Check Burp Collaborator for HTTP requests               
3  | test03_exif_xxe.jpg                 | EXIF Injection        | xxe                    | Upload normally. Check Burp Collaborator for DNS/HTTP requests           
...
```

## Test Types

### 1. EXIF Injection (9 tests)
Payloads injected in EXIF metadata:
- XSS payload
- SSRF to Burp Collaborator
- XXE payload
- Command injection
- Path traversal
- SQL injection
- LDAP injection
- PHP code execution
- JSP code execution

### 2. Polyglot Files (4 tests)
Valid JPG + executable code:
- JPG + PHP
- JPG + JSP
- JPG + ASP
- JPG + HTML

### 3. Extension Bypass (5 tests)
Filename manipulation:
- Double extension (`.jpg.php`)
- Null byte injection (`.jpg%00.php`)
- Semicolon bypass (`.jpg;.php`)

### 4. Content-Type Mismatch (4 tests)
Upload with wrong Content-Type:
- JPG as PNG
- JPG as GIF
- JPG as PDF
- JPG as HTML

### 5. DoS Test (1 test)
- Large 5000x5000 image

### 6. Malformed EXIF (1 test)
- Corrupted EXIF data for parser testing

### 7. SVG Tests (3 tests)
- XXE in SVG
- XSS in SVG
- SSRF in SVG

### 8. Modern Polyglots (3 tests) - NEW
- **WebP + PHP**: Valid WebP image with embedded PHP code
- **PNG + JSP**: Valid PNG with JSP in tEXt chunk
- **GIF + JavaScript**: Valid GIF with embedded JavaScript

### 9. Advanced Metadata (2-3 tests) - NEW
- **IPTC Injection**: Malicious payloads in IPTC metadata fields
- **XMP Injection**: XSS, SSRF, and PHP in XMP/RDF metadata
- **ICC Profile Exploit**: Oversized ICC color profile with SSRF

### 10. ImageMagick Exploits (2 tests) - NEW
- **MVG Command Injection**: ImageMagick Vector Graphics RCE attempt (CVE-2016-3714 style)
- **MSL File Write**: Magick Scripting Language arbitrary file write

## Requirements

- Python 3.7+
- Pillow (image processing)
- piexif (EXIF manipulation)
- pillow-heif (HEIF/HEIC support - optional)
- iptcinfo3 (IPTC metadata - optional)

## Installation

```bash
# Clone repository
git clone https://github.com/yourusername/malicious-image-generator.git
cd malicious-image-generator

# Install dependencies
pip3 install -r requirements.txt

# Make executable
chmod +x malicious-image-generator.py
```

## Examples

### Basic Usage
```bash
./malicious-image-generator.py
```

### With Burp Collaborator
```bash
./malicious-image-generator.py -c https://abc123.oastify.com
```

### Custom Output Directory
```bash
./malicious-image-generator.py -o my-tests -c https://abc123.oastify.com
```

### Automated/Scripted Usage
```bash
./malicious-image-generator.py -o tests -c https://abc123.oastify.com -q
```

## Testing Workflow

1. **Generate images** with your Burp Collaborator URL
2. **Upload test files** to target application
3. **Monitor Burp Collaborator** for interactions
4. **Check responses** for errors or reflections
5. **Document findings**

## Detectable Vulnerabilities

- **SSRF** (Server-Side Request Forgery)
- **XXE** (XML External Entity)
- **XSS** (Cross-Site Scripting)
- **Command Injection**
- **SQL Injection**
- **Path Traversal**
- **Arbitrary File Upload**
- **Remote Code Execution**
- **DoS** (Denial of Service)
- **Information Disclosure**

## Output Files

Each run generates:
- Test image files (JPG/SVG)
- `README.md` with detailed test information
- Instructions for each test

## Security Note

⚠️ **For authorized security testing only**

This tool is designed for security professionals to test applications they have permission to test. Unauthorized testing is illegal.

## License

MIT License - See LICENSE file for details

## Contributing

Contributions welcome! Please open an issue or submit a pull request.

## Credits

Inspired by [malicious-pdf](https://github.com/jonaslejon/malicious-pdf)

## Author

Security Research Tool

## Changelog

### v2.0.0 (Latest)
- **Modern Polyglots**: WebP+PHP, PNG+JSP, GIF+JavaScript
- **Advanced Metadata**: IPTC injection, XMP injection, ICC profile exploitation
- **ImageMagick Exploits**: MVG command injection, MSL file write
- Enhanced terminal output with categorized tables
- Improved error handling for optional dependencies
- Updated documentation

### v1.0.0
- Initial release
- EXIF injection support
- Polyglot file generation
- Extension bypass tests
- Content-Type mismatch tests
- SVG tests (XXE, XSS, SSRF)
- DoS testing
- Burp Collaborator integration
- Permission validation
- Terminal table output
