# Server Virtualization Lab (QEMU/KVM on Fedora KDE)

---

### Environment

* **Host OS:** Fedora KDE Workstation(43)
* **Hypervisor:** QEMU/KVM + virt-manager
* **Server VM IP:** `192.168.122.251`
* **Client VM IP:** `192.168.122.75`
* **Networking:** NAT (libvirt `virbr0`) and Bridge (`br0`)

---

## 2. Host Machine Commands

### Verify Network Connections

```bash
nmcli connection show
```

### Verify Bridge Interface

```bash
ip a
```

### Start Wireshark (Packet Capture)

```bash
sudo wireshark
```

Capture Interface:

* `virbr0` (for NAT traffic)

Save capture as:

```
vm-webserver-capture.pcap
```

---

## 3. Server VM Commands (Web Server)

### Check Network Configuration

```bash
ip a
ifconfig
hostname -I
```

### Test Connectivity (Server ↔ Client)

```bash
ping 192.168.122.75
```

### Install and Start Apache

```bash
sudo dnf install -y httpd
sudo systemctl enable --now httpd
```

### Allow HTTP Through Firewall

```bash
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload
```

### Modify Apache Web Page

```bash
echo "<!DOCTYPE html>
<html>
<head><title>VM Web Server</title></head>
<body>
<h1>This is a Web Server from VM</h1>
<p>Served from Apache running inside a Virtual Machine</p>
<p>IP Address: 192.168.122.251</p>
</body>
</html>" | sudo tee /var/www/html/index.html
```

### Test Locally

```bash
curl localhost
```

---

## 4. Client VM Commands

### Check Network Configuration

```bash
ip a
ifconfig
hostname -I
```

### Ping Server VM

```bash
ping 192.168.122.251
```

### Access Web Server

```bash
curl http://192.168.122.251
```

Or via browser:

```
http://192.168.122.251
```

### SSH Into Server VM

```bash
ssh liveuser@192.168.122.251
```

(Successful login confirms SSH connectivity)

---

## 5. SSH Verification (Proof)

After SSH login, the following message confirms success:

```text
Activate the web console with: systemctl enable --now cockpit.socket
```

This message indicates a **successful SSH session**.

---

## 6. Packet Capture (Wireshark)

While capturing on `virbr0`, generate traffic:

From Client VM:

```bash
ping 192.168.122.251
curl http://192.168.122.251
```

Captured traffic includes:

* ICMP (Ping)
* TCP (HTTP – port 80)

Saved file:

```
vm-webserver-capture.pcap
```

---

