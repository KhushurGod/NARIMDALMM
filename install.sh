#!/bin/bash

################################################################################
# Zorin OS School Software Installer
# Installs educational software for 26+ school computers
################################################################################

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Progress tracking
TOTAL_STEPS=8
CURRENT_STEP=0

print_header() {
    clear
    echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║      Zorin OS School Software Installer v1.0              ║${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_step() {
    CURRENT_STEP=$((CURRENT_STEP + 1))
    echo -e "${GREEN}[Step $CURRENT_STEP/$TOTAL_STEPS]${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    print_error "Please do not run as root. Run as regular user (script will ask for sudo when needed)"
    exit 1
fi

print_header

echo "This script will install:"
echo "  • Graphics tools (Pinta, Krita, GIMP)"
echo "  • Office suite (LibreOffice)"
echo "  • Animation tools (Pencil2D, Synfig)"
echo "  • Audio/Video editors (Audacity, Kdenlive, OpenShot)"
echo "  • Programming tools (Python Turtle, Wine for Windows apps)"
echo "  • Windows programs (Flowgorithm, Small Basic, Pivot, Unfreez)"
echo ""
echo "Estimated time: 10-15 minutes"
echo "Required space: ~2GB"
echo ""
read -p "Continue? (y/n): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 0
fi

print_header
print_step "Updating package lists..."
sudo apt update -qq

print_step "Installing graphics tools..."
sudo apt install -y pinta krita gimp > /dev/null 2>&1 && print_success "Graphics tools installed" || print_warning "Some graphics tools failed"

print_step "Installing office suite..."
sudo apt install -y libreoffice-writer libreoffice-calc libreoffice-impress libreoffice-draw > /dev/null 2>&1
print_success "LibreOffice installed (Word, Excel, PowerPoint alternatives)"

print_step "Installing publishing and animation tools..."
sudo apt install -y scribus pencil2d synfig > /dev/null 2>&1
print_success "Scribus (Publisher alternative) and animation tools installed"

print_step "Installing audio and video editors..."
sudo apt install -y audacity kdenlive openshot-qt > /dev/null 2>&1
print_success "Audacity, Kdenlive, and OpenShot installed"

print_step "Installing programming environments..."
sudo apt install -y python3-tk python3-turtle idle3 > /dev/null 2>&1
print_success "Python with Turtle graphics installed"

print_step "Installing Wine for Windows programs..."
sudo dpkg --add-architecture i386 > /dev/null 2>&1
sudo apt update -qq
sudo apt install -y wine wine32 wine64 winetricks > /dev/null 2>&1
print_success "Wine installed"

print_step "Setting up Windows programs directory..."

# Create directories
mkdir -p ~/WindowsPrograms
mkdir -p ~/Desktop

# Download Windows programs
cd ~/WindowsPrograms

echo "  Downloading Flowgorithm..."
if wget -q --show-progress -O Flowgorithm-setup.exe "http://www.flowgorithm.org/downloads/Flowgorithm-3.5.1.exe" 2>/dev/null; then
    print_success "Flowgorithm downloaded"
else
    print_warning "Flowgorithm download failed - visit http://www.flowgorithm.org/ to download manually"
fi

echo "  Downloading Small Basic..."
if wget -q --show-progress -O SmallBasic.msi "https://download.microsoft.com/download/4/0/6/4067D2E5-EFBF-4BF5-9E3C-3F3BF3F2E48E/SmallBasic.msi" 2>/dev/null; then
    print_success "Small Basic downloaded"
else
    print_warning "Small Basic download failed - visit Microsoft's site to download manually"
fi

echo "  Downloading Pivot Animator..."
if wget -q --show-progress -O Pivot.exe "https://pivotanimator.net/Files/Pivot5Beta.exe" 2>/dev/null; then
    print_success "Pivot Animator downloaded"
else
    print_warning "Pivot download failed - visit http://pivotanimator.net/ to download manually"
fi

echo "  Downloading Unfreez..."
if wget -q --show-progress -O Unfreez.zip "http://www.whitsoftdev.com/unfreez/unfreez.zip" 2>/dev/null; then
    sudo apt install -y unzip > /dev/null 2>&1
    unzip -q Unfreez.zip
    print_success "Unfreez downloaded"
else
    print_warning "Unfreez download failed"
fi

# Create launcher script
cat > ~/Desktop/Windows-Programs-Launcher.sh <<'EOF'
#!/bin/bash

choice=$(zenity --list --title="Windows Programs Launcher" \
    --text="Select a program to run:" \
    --column="Program" --column="Description" \
    "Flowgorithm" "Flowchart programming tool" \
    "Small Basic" "Microsoft programming language" \
    "Pivot Animator" "Stick figure animation" \
    "Unfreez" "GIF animation creator" \
    --height=300 --width=500 2>/dev/null)

case $choice in
    "Flowgorithm")
        cd ~/WindowsPrograms
        wine Flowgorithm-setup.exe
        ;;
    "Small Basic")
        cd ~/WindowsPrograms
        wine msiexec /i SmallBasic.msi
        ;;
    "Pivot Animator")
        cd ~/WindowsPrograms
        wine Pivot.exe
        ;;
    "Unfreez")
        cd ~/WindowsPrograms
        wine Unfreez.exe
        ;;
esac
EOF

chmod +x ~/Desktop/Windows-Programs-Launcher.sh
gio set ~/Desktop/Windows-Programs-Launcher.sh metadata::trusted true 2>/dev/null

# Create desktop file for launcher
cat > ~/Desktop/windows-programs.desktop <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Windows Programs
Comment=Launch Windows educational software
Exec=bash ~/Desktop/Windows-Programs-Launcher.sh
Icon=applications-other
Terminal=false
Categories=Education;
EOF

chmod +x ~/Desktop/windows-programs.desktop
gio set ~/Desktop/windows-programs.desktop metadata::trusted true 2>/dev/null

print_success "Windows programs ready in ~/WindowsPrograms"

# Create quick reference guide
cat > ~/Desktop/SOFTWARE-GUIDE.txt <<EOF
INSTALLED SOFTWARE GUIDE
========================

GRAPHICS & PAINTING:
- Pinta: Simple paint program (Paint.NET alternative)
- Krita: Advanced digital painting
- GIMP: Professional image editing

OFFICE SUITE:
- LibreOffice Writer: Word alternative
- LibreOffice Calc: Excel alternative  
- LibreOffice Impress: PowerPoint alternative
- LibreOffice Draw: Publisher alternative

ANIMATION:
- Pencil2D: 2D animation
- Synfig Studio: Advanced 2D animation

AUDIO & VIDEO:
- Audacity: Audio recording and editing
- Kdenlive: Professional video editor
- OpenShot: Simple video editor

PROGRAMMING:
- Python IDLE: Python programming with Turtle graphics
- Flowgorithm: Flowchart programming (Windows/Wine)
- Small Basic: Microsoft programming language (Windows/Wine)

WINDOWS PROGRAMS:
Click "Windows Programs" icon on desktop to launch:
- Flowgorithm
- Small Basic
- Pivot Animator
- Unfreez

All programs can be found in the Applications menu.
EOF

print_header
echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║                 Installation Complete! ✓                   ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Software installed successfully!"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "  1. Check Applications menu for all installed programs"
echo "  2. Click 'Windows Programs' icon on Desktop for Windows apps"
echo "  3. Read SOFTWARE-GUIDE.txt on Desktop for full program list"
echo ""
echo -e "${YELLOW}First-time Wine setup:${NC}"
echo "  The first time you run a Windows program, Wine will configure itself."
echo "  This is normal and only happens once."
echo ""
echo "Questions? Check: https://github.com/YOUR-USERNAME/zorin-school-installer"
echo ""