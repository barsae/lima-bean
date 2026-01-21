# lima-bean

Linux dev VMs for macOS.

## Prerequisites

```bash
brew install just lima
```

## Usage

```bash
just reseed                           # Build the seed VM
just sprout ~/git/project-wt1         # Sprout bean-project-wt1
just sprout ~/git/project-wt2         # Sprout bean-project-wt2
just start project-wt1                # Start bean-project-wt1
just shell project-wt1                # Shell into bean-project-wt1
just stop project-wt1                 # Stop bean-project-wt1
just delete-bean project-wt1          # Delete bean-project-wt1
```

The seed VM comes with: cargo, just, git, gh, claude.
