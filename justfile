# Lima VM management

seed_name := "lima-seed"

# Create the seed VM with all devtools installed (builds as germ, promotes to seed)
reseed:
    ./scripts/reseed.sh

# Sprout a bean from the seed with a project mount
# Usage: just sprout ~/git/scala-wt1
sprout path:
    #!/usr/bin/env bash
    name=$(basename "{{path}}")
    limactl clone {{seed_name}} "bean-$name" --mount-only "{{path}}":/home/barsae.linux/project:w

# Start a bean
start name:
    limactl start bean-{{name}}

# Stop a bean
stop name:
    limactl stop bean-{{name}}

# Shell into a bean
shell name:
    limactl shell bean-{{name}}

# Delete a bean
delete-bean name:
    limactl delete bean-{{name}}

# List all VMs
list:
    limactl list
