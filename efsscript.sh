#!/bin/bash

# Check if EFS ID is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <EFS_FILE_SYSTEM_ID>"
  exit 1
fi

EFS_ID="$1"
MOUNT_POINT="/mnt/efs"

# 1. Install Amazon EFS utils
sudo yum install -y amazon-efs-utils 2>/dev/null || \
echo "amazon-efs-utils installed✅"
echo "-------------------------------"
# 2. Create mount point
sudo mkdir -p $MOUNT_POINT
echo "mountfolder created"
echo "-------------------"

# 3. Add entry to /etc/fstab if not already present
FSTAB_LINE="$EFS_ID:/ $MOUNT_POINT efs defaults,_netdev 0 0"
if ! grep -q "$EFS_ID:/" /etc/fstab; then
  echo "$FSTAB_LINE" | sudo tee -a /etc/fstab
  echo "Added EFS to /etc/fstab."
else
  echo "EFS entry already exists in /etc/fstab."
fi

# 4. Mount the EFS
sudo mount -a

# 5. Verify
echo "Current mounts:"
df -h | grep efs
