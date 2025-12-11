#!/bin/bash

VM_NAME="jupiter"
VM_MEMORY="8195"
VM_CPU="4"
VM_DISK="50"
VM_NIC="en0"

IMAGE="ghcr.io/cirruslabs/ubuntu:24.04"

# 1. Ensure the image exists locally
/opt/homebrew/bin/tart images | grep -q "$IMAGE"
if [[ $? -ne 0 ]]; then
    /opt/homebrew/bin/tart pull "$IMAGE"
fi

# 2. Ensure the VM exists
/opt/homebrew/bin/tart list | grep -q "^$VM_NAME$"
if [[ $? -ne 0 ]]; then
 /opt/homebrew/bin/tart clone "$IMAGE" "$VM_NAME"
 /opt/homebrew/bin/tart set "$VM_NAME" \
   --memory "$VM_MEMORY" \
   --cpu "$VM_CPU" \
   --disk-size "$VM_DISK" 
fi

# 3. Start the VM headless
/opt/homebrew/bin/tart run "$VM_NAME" \
   --net-bridged "$VM_NIC"
# --no-gui

