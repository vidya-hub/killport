# Killport - Kill Process by Port Number

A simple bash script to kill processes running on a specific port on macOS.

## Installation

1. Make the script executable:
```bash
chmod +x killport.sh
```

2. Create a symbolic link to make it available system-wide (choose one option):

   **Option A: Link to /usr/local/bin (recommended)**
   ```bash
   sudo ln -s "$(pwd)/killport.sh" /usr/local/bin/killport
   ```

   **Option B: Link to a directory in your PATH**
   ```bash
   # Create ~/bin if it doesn't exist
   mkdir -p ~/bin
   
   # Add to PATH if not already (add to ~/.zshrc or ~/.bash_profile)
   echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
   
   # Create symbolic link
   ln -s "$(pwd)/killport.sh" ~/bin/killport
   
   # Reload shell configuration
   source ~/.zshrc
   ```

## Usage

```bash
killport <port_number>
```

### Examples

Kill process on port 3000:
```bash
killport 3000
```

Kill process on port 8080:
```bash
killport 8080
```

## Features

- ✅ Validates port numbers (1-65535)
- ✅ Shows process information before killing
- ✅ Handles multiple processes on the same port
- ✅ Clear error messages
- ✅ No dependencies (uses built-in macOS tools)

## Requirements

- macOS
- `lsof` command (pre-installed on macOS)

## Uninstallation

To remove the symbolic link:
```bash
# If installed in /usr/local/bin
sudo rm /usr/local/bin/killport

# If installed in ~/bin
rm ~/bin/killport
```
