# LLVM IR Highlight

VS Code / Cursor extension that adds syntax highlighting for LLVM IR (`.ll`).

## Features

- TextMate grammar for LLVM IR
- Language configuration (`;` comments, brackets, auto-close)
- Covers keywords, types, instructions, labels, globals/locals, metadata, attributes, numbers, and strings

## Install (local)

1. Open this folder in Cursor / VS Code
2. Press `F5` to launch an Extension Development Host
3. Open `examples/sample.ll` to verify highlighting

Or package and install:

```bash
npx @vscode/vsce package
code --install-extension lvm-ir-highlight-0.1.0.vsix
```

## File association

Files with the `.ll` extension are recognized as **LLVM IR**.
