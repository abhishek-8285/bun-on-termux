#!/data/data/com.termux/files/usr/bin/bash
# Bun Installation Script for Termux
# Run this on a fresh Termux installation to set up Bun

set -e

echo "╔══════════════════════════════════════════════════════════╗"
echo "║        Bun Setup for Termux - Installation Script        ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Step 1: Install Bun
echo "📦 Step 1: Installing Bun..."
curl -fsSL https://bun.sh/install | bash

# Add bun to PATH in bashrc
if ! grep -q "BUN_INSTALL" ~/.bashrc; then
    echo "" >> ~/.bashrc
    echo "# bun" >> ~/.bashrc
    echo 'export BUN_INSTALL="$HOME/.bun"' >> ~/.bashrc
    echo 'export PATH="$BUN_INSTALL/bin:$PATH"' >> ~/.bashrc
fi

echo "✅ Bun installed"
echo ""

# Step 2: Install glibc compatibility
echo "📦 Step 2: Installing glibc compatibility layer..."
pkg install glibc-repo -y
pkg install glibc -y
echo "✅ glibc installed"
echo ""

# Step 3: Install clang (for compiling shim)
echo "📦 Step 3: Installing build tools..."
pkg install clang -y
echo "✅ Build tools installed"
echo ""

# Step 4: Create getcwd shim
echo "🔧 Step 4: Creating getcwd shim..."
cat > /tmp/getcwd_shim.c << 'EOF'
// getcwd shim for bun on Android/Termux
#include <unistd.h>
#include <string.h>
#include <stdlib.h>
#include <errno.h>
#include <limits.h>
#include <fcntl.h>

char *getcwd(char *buf, size_t size) {
    char link[PATH_MAX];
    ssize_t len = readlink("/proc/self/cwd", link, sizeof(link) - 1);
    
    if (len > 0) {
        link[len] = '\0';
        if (buf != NULL) {
            strncpy(buf, link, size - 1);
            buf[size - 1] = '\0';
            return buf;
        } else {
            return strdup(link);
        }
    }
    
    const char *home = getenv("HOME");
    if (home && buf != NULL) {
        strncpy(buf, home, size - 1);
        buf[size - 1] = '\0';
        return buf;
    }
    
    errno = ENOENT;
    return NULL;
}

char *__getcwd(char *buf, size_t size) {
    return getcwd(buf, size);
}

__attribute__((constructor(101)))
void _shim_init(void) {}
EOF

clang -shared -fPIC -O2 -o /data/data/com.termux/files/usr/glibc/lib/libgetcwd_shim.so /tmp/getcwd_shim.c
rm /tmp/getcwd_shim.c
echo "✅ getcwd shim created"
echo ""

# Step 5: Create bun wrapper
echo "🔧 Step 5: Creating bun wrapper..."
mkdir -p ~/bin

cat > ~/bin/bun << 'WRAPPER'
#!/data/data/com.termux/files/usr/bin/bash
export LD_PRELOAD="/data/data/com.termux/files/usr/glibc/lib/libgetcwd_shim.so"
export GLRUN_ROOT=/data/data/com.termux/files/usr/glibc
export GLIBC_PREFIX=/data/data/com.termux/files/usr/glibc
export BUN_INSTALL="$HOME/.bun"

CMD="${1:-}"
shift 2>/dev/null || true

run() {
    /data/data/com.termux/files/usr/bin/glibc-runner /data/data/com.termux/files/home/.bun/bin/bun "$@"
}

case "$CMD" in
    --version|-v|version|"") run --version "$@" ;;
    --help|-h|help) run --help "$@" ;;
    run|r)
        if [[ -n "$1" && "$1" != -* && -e "$1" && "$1" != /* ]]; then
            run run "$(realpath "$1")" "$@"
        else
            run run "$@"
        fi
        ;;
    install|i|add|a|remove|rm|unlink|link)
        [[ ! " $* " =~ " --backend " ]] && run "$CMD" "$@" --backend copyfile || run "$CMD" "$@"
        ;;
    init)
        if [[ -n "$1" && "$1" != -* ]]; then
            mkdir -p "$1" && (cd "$1" && run init "$@")
        else
            run init "$@"
        fi
        ;;
    create)
        if [[ "$1" == "vite" ]]; then
            shift; PROJ="$1"; shift
            /data/data/com.termux/files/usr/bin/bash -c "cd ~ && rm -rf \"$PROJ\" && node /data/data/com.termux/files/usr/bin/npm create vite@latest --yes \"$PROJ\" -- $* 2>&1"
        elif [[ -n "$1" && "$1" != -* ]]; then
            PROJ="$1"; shift
            mkdir -p "$PROJ" && (cd "$PROJ" && run create "$@" .)
        else
            run create "$@"
        fi
        ;;
    x|bunx)
        /data/data/com.termux/files/usr/bin/bash -c "cd ~ && node /data/data/com.termux/files/usr/bin/npm exec --yes $* 2>&1"
        ;;
    test|t) run test "$@" ;;
    build|bundle) run build "$@" ;;
    repl|sh) run repl "$@" ;;
    *) run "$CMD" "$@" ;;
esac
WRAPPER

chmod +x ~/bin/bun
echo "✅ bun wrapper created"
echo ""

# Step 6: Add bin to PATH
if ! grep -q 'export PATH=$HOME/bin:$PATH' ~/.bashrc; then
    echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
fi

# Step 7: Reload bashrc
source ~/.bashrc

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                   Installation Complete!                 ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "✅ Bun is now installed and configured!"
echo ""
echo "Usage:"
echo "  source ~/.bashrc    # Load environment"
echo "  bun --version       # Check version"
echo "  bun run file.ts     # Run TypeScript"
echo "  bun add package     # Install packages"
echo "  bun test            # Run tests"
echo ""
echo "Note: For 'bun create' and 'bun x', use npm/npx instead"
echo ""
