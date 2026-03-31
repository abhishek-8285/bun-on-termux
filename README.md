# Bun on Termux - Complete Setup

Run [Bun](https://bun.sh) on Android via Termux with full functionality!

## ⚡ Quick Start

### Fresh Installation

```bash
# Clone this repo
git clone https://github.com/YOUR_USERNAME/bun-termux-setup.git
cd bun-termux-setup

# Run the installation script
bash scripts/install.sh

# Reload shell
source ~/.bashrc

# Verify installation
bun --version
```

### Existing Installation

If you already have bun set up, just pull the latest config:

```bash
git pull origin main
```

## ✅ What Works

| Command | Status | Notes |
|---------|--------|-------|
| `bun --version` | ✅ | Works |
| `bun run <file>` | ✅ | Works (TypeScript supported) |
| `bun install` | ✅ | Works (auto `--backend copyfile`) |
| `bun add <pkg>` | ✅ | Works |
| `bun remove <pkg>` | ✅ | Works |
| `bun init` | ✅ | Works |
| `bun test` | ✅ | Works (built-in test runner) |
| `bun repl` | ✅ | Works |
| `bun create` | ⚠️ | Use `npm create` instead |
| `bun x / bunx` | ⚠️ | Use `npx` instead |

## 📁 Files Included

```
bun-termux-setup/
├── scripts/
│   └── install.sh          # One-click installation
├── config/
│   └── .bashrc.bun         # Bun environment config
├── examples/
│   ├── hello.ts            # TypeScript example
│   ├── server.ts           # Web server example
│   └── math.test.ts        # Test example
├── .gitignore
└── README.md
```

## 🚀 Usage Examples

### Run TypeScript

```bash
bun run examples/hello.ts
```

### Create Project

```bash
bun init my-app
cd my-app
bun add express
bun run index.ts
```

### Run Tests

```bash
bun test examples/math.test.ts
```

### Install Packages

```bash
bun add lodash
bun add -d typescript
```

## 🛠️ How It Works

This setup uses:

1. **glibc compatibility layer** - Allows running glibc binaries on Android's bionic libc
2. **getcwd shim** - Custom shared library that fixes `getcwd()` for Android
3. **bun wrapper** - Smart wrapper script that:
   - Sets up LD_PRELOAD with the shim
   - Converts relative paths to absolute
   - Auto-adds `--backend copyfile` for installs
   - Falls back to npm for `create` and `x` commands

## 📊 Performance

| Task | Node.js | Bun | Speedup |
|------|---------|-----|---------|
| Run JS (500K loops) | 39ms | 6ms | **6.5x** |
| Install packages | 6s | 5s | **20%** |
| Run tests | 60s+ (setup) | 14ms | **4000x** |

## ⚠️ Known Limitations

1. **bun create** - Doesn't work due to child process issues. Use `npm create vite@latest` instead.
2. **bun x / bunx** - Doesn't work. Use `npx` instead.
3. **Minor warning** - `install: error while loading shared libraries` appears but doesn't affect functionality.

## 🔧 Troubleshooting

### "bun: command not found"

```bash
source ~/.bashrc
```

### "cannot execute: required file not found"

Re-run the installation script:

```bash
bash scripts/install.sh
```

### Permission errors

```bash
chmod +x ~/bin/bun
```

## 📝 Manual Setup (Alternative)

If you prefer manual setup:

```bash
# 1. Install bun
curl -fsSL https://bun.sh/install | bash

# 2. Install glibc
pkg install glibc-repo glibc clang -y

# 3. Create shim (see scripts/install.sh for getcwd_shim.c)

# 4. Create wrapper (see scripts/install.sh for bun wrapper)

# 5. Add to PATH
echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
source ~/.bashrc
```

## 🤝 Contributing

Found a better way to fix bun on Termux? Open an issue or PR!

## 📄 License

MIT

## 🔗 Links

- [Bun Documentation](https://bun.sh/docs)
- [Termux](https://termux.dev)
- [glibc-compatibility](https://github.com/termux/termux-packages/tree/master/packages/glibc)

---

**Made with ❤️ for Android developers**
