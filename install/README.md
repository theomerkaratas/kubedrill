# Install KubeDrill

The installer and launcher scripts in this folder. You only need **Docker** (Docker Desktop on macOS, Docker Engine on Linux). The first start downloads about 1 GB.

1. Download [install-kubedrill.sh](install-kubedrill.sh).
2. Make sure Docker is running, then run this in a terminal:

    ```bash
    bash ~/Downloads/install-kubedrill.sh
    ```

3. When it says the lab is ready, open [http://localhost:8080](http://localhost:8080).

The installer saves the lab files in `~/.kubedrill`. It runs the lab as Docker containers, and one of them is privileged because it runs Kubernetes inside Docker.

### Everyday commands

```bash
bash ~/.kubedrill/stop.sh      # stop it, your cluster and accounts are kept
bash ~/.kubedrill/start.sh     # start it again
bash ~/.kubedrill/update.sh    # get the latest version and restart
bash ~/.kubedrill/start.sh status
bash ~/.kubedrill/start.sh logs
bash ~/.kubedrill/start.sh destroy   # remove everything, including your accounts
```

Another port: `LAB_PORT=9000 bash ~/.kubedrill/start.sh`.

A lighter lab: `LAB_NODES=1 bash ~/.kubedrill/start.sh` runs one node (a control plane that also runs workloads) instead of two,
about 140 MB less memory. The scenarios which need the worker (cordon, drain, node taints, joining a node, one Pod per
node) are marked "needs the full lab" and don't run. Changing it replaces the cluster on the next start.

### Without the installer

If you prefer, clone the repository and use Docker Compose:

```bash
git clone https://github.com/theomerkaratas/kubedrill.git
cd kubedrill
docker compose up -d
```

The source, the scenarios and how to add your own are in the [kubedrill repository](https://github.com/theomerkaratas/kubedrill).
