# Homebrew OpenLeash

Homebrew tap for [OpenLeash](https://github.com/tchamp1912/openleash) - a security-first privilege and access management system for AI agents.

## Installation

```bash
# Add the tap
brew tap tchamp1912/openleash

# Install OpenLeash (builds from source)
brew install openleash
```

## What Gets Installed

- `openleash` - CLI tool for task management, approvals, and audit queries
- `openleashd` - The trusted daemon that runs outside the agent's sandbox

## Requirements

The formula will automatically install these build dependencies:
- Rust (via `brew install rust`)
- Protocol Buffers (via `brew install protobuf`)

## Updating

```bash
brew update
brew upgrade openleash
```

## Troubleshooting

If installation fails:

1. Ensure Rust is installed: `brew install rust`
2. Ensure Protocol Buffers is installed: `brew install protobuf`
3. Check build logs: `brew install --verbose openleash`
4. For issues, check Homebrew logs: `brew gist-logs openleash`

## Building from Source

If you prefer to build directly from the source repository:

```bash
git clone https://github.com/tchamp1912/openleash.git
cd openleash
cargo build --release
```

## License

OpenLeash is released under the [Apache License 2.0](https://github.com/tchamp1912/openleash/blob/main/LICENSE).
