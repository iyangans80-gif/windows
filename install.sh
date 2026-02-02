#!/bin/bash

# Function to display menu and get user choice
display_menu() {
    echo "Please select the Windows Server or Windows version:"
    echo "1. Windows Server 2016"
    echo "2. Windows Server 2019"
    echo "3. Windows Server 2022"
    echo "4. Windows 10"
    echo "5. Windows 11"
    echo "6. Windows 1021h2"
    echo "7. Windows Server 2025 (latest server LTSC, evaluation ISO)"
    echo "8. Windows 11 25H2 (latest client 2025 Update)"
    read -p "Enter your choice: " choice
}

# Update package repositories and upgrade existing packages
apt-get update && apt-get upgrade -y

# Install QEMU and its utilities
apt-get install qemu -y
apt install qemu-utils -y
apt install qemu-system-x86-xen -y
apt install qemu-system-x86 -y
apt install qemu-kvm -y

echo "QEMU installation completed successfully."

# Get user choice
display_menu

case $choice in
    1)
        # Windows Server 2016
        img_file="windows2016.img"
        iso_link="https://go.microsoft.com/fwlink/p/?LinkID=2195174&clcid=0x409&culture=en-us&country=US"
        iso_file="windows2016.iso"
        ;;
    2)
        # Windows Server 2019
        img_file="windows2019.img"
        iso_link="https://go.microsoft.com/fwlink/p/?LinkID=2195167&clcid=0x409&culture=en-us&country=US"
        iso_file="windows2019.iso"
        ;;
    3)
        # Windows Server 2022
        img_file="windows2022.img"
        iso_link="https://go.microsoft.com/fwlink/p/?LinkID=2195280&clcid=0x409&culture=en-us&country=US"
        iso_file="windows2022.iso"
        ;;
    4)
        # Windows 10
        img_file="windows10.img"
        iso_link="http://152.53.194.161/WIN10.ISO"
        iso_file="windows10.iso"
        ;;
    5)
        # Windows 11
        img_file="windows11.img"
        iso_link="http://152.53.194.161/WIN11.ISO"
        iso_file="windows11.iso"
        ;;
    6)
        # Windows 1021h2
        img_file="windows1021h2.img"
        iso_link="http://152.53.194.161/win1021H2.img"
        iso_file="windows1021h2.iso"
        ;;
    7)
        # Windows Server 2025 (terbaru LTSC, evaluation 180 hari)
        img_file="windows2025.img"
        iso_link="https://go.microsoft.com/fwlink/?linkid=2345730&clcid=0x409&culture=en-us&country=us"
        iso_file="windows2025.iso"
        ;;
    8)
        # Windows 11 25H2 (versi terbaru client, 2025 Update)
        img_file="windows11_25h2.img"
        # Catatan: Link ini bukan direct permanen, gunakan Media Creation Tool di https://www.microsoft.com/en-us/software-download/windows11
        # atau cari direct link terbaru di situs resmi. Contoh placeholder (bisa diganti):
        iso_link="https://www.microsoft.com/en-us/software-download/windows11"  # <- Buka link ini manual lalu download ISO multi-edition
        iso_file="windows11_25h2.iso"
        ;;
    *)
        echo "Invalid choice. Exiting."
        exit 1
        ;;
esac

echo "Selected version: $img_file"

# Create a raw image file with the chosen name
qemu-img create -f raw "$img_file" 40G

echo "Image file $img_file created successfully."

# Download Virtio driver ISO (pakai stable/latest biar selalu versi terbaru stabil)
wget -O virtio-win.iso 'https://fedorapeople.org/groups/virt/virtio-win/direct-downloads/stable-virtio/virtio-win.iso'

echo "Virtio driver ISO (latest stable) downloaded successfully."

# Download Windows ISO with the chosen name
wget -O "$iso_file" "$iso_link"

echo "Windows ISO downloaded successfully."