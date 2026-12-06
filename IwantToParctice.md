## Download & Setup

Download the Debian `.qcow2` image directly to your machine:

```bash
wget -O debian.qcow2 "https://cdimage.debian.org/cdimage/cloud/trixie/latest/debian-13-nocloud-arm64.qcow2"
```

*(Or [click here to download via browser](https://cdimage.debian.org/cdimage/cloud/trixie/latest/debian-13-nocloud-arm64.qcow2).)*

---

### 1. KVM / QEMU (Native)

KVM uses `.qcow2` natively. You can import and boot the image directly using `virt-install`:

```bash
virt-install \
  --name debian-vm \
  --memory 2048 \
  --vcpus 2 \
  --disk path=./debian.qcow2,format=qcow2,bus=virtio \
  --os-variant debian12 \
  --network network=default,model=virtio \
  --import \
  --noautoconsole
```

### 2. VMware (Workstation / Fusion)

VMware requires the disk to be converted to `.vmdk` format first.

1. **Convert the image** (requires `qemu-utils`):

   ```bash
   qemu-img convert -f qcow2 -O vmdk debian.qcow2 debian.vmdk
   ```

2. ```
   VMwareOpen VMware and click **Create a New Virtual Machine** > **Custom (Advanced)**.
   ```

3. Select **I will install the operating system later**, then choose **Linux** > **Debian 64-bit**.

4. On the **Select a Disk** screen, choose **Use an existing virtual disk** and browse to your `debian.vmdk` file.

5. Finish the wizard and power on the VM.

### 3. Oracle VirtualBox

VirtualBox requires the disk to be converted to `.vdi` format first.

1. **Convert the image** (requires `qemu-utils`):

   ```bash
   qemu-img convert -f qcow2 -O vdi debian.qcow2 debian.vdi
   ```

2. Open VirtualBox and click **New**.

3. Name your VM (e.g., `Debian`), set Type to **Linux**, and Version to **Debian (64-bit)**.

4. Set your desired **Base Memory** and **Processors**.

5. Under **Hard Disk**, select **Use an Existing Virtual Hard Disk File**, click the folder icon, and select `debian.vdi`.

6. Click **Finish** and start the VM.
