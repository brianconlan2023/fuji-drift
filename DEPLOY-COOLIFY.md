# Manifest Drift Skyline GTR — Coolify on Hetzner Deployment Guide

- **Game Title:** Manifest Drift Skyline GTR
- **GitHub Repository:** `brianconlan2023/fuji-drift` (`main`)
- **Coolify Panel:** `https://panel.wallverse.live`
- **Hetzner Server:** `204.168.138.61` (Coolify Server UUID: `um4fjsk7gcns5lfnspu73pcc`)
- **Target HTTPS URL:** `https://manifest-drift.204.168.138.61.sslip.io`
- **Build Pack:** `Dockerfile` (Node 22 Alpine builder → Nginx 1.27 Alpine static WebGL/GLB/WebP server)
- **Port:** `80`
- **Health Endpoint:** `GET /health` → `200 OK` (`{"ok":true,"app":"manifest-drift-skyline-gtr","circuit":"North Shore 3.56km"}`)
- **Shallow Clone:** Recommended (`--depth 1`) for fast Coolify builds.
