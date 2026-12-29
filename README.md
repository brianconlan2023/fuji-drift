# Manifest Drift Skyline GTR

![Manifest Drift Skyline GTR drifting above the lake at Mount Fuji](public/og.jpg)

**Manifest Drift Skyline GTR** — Take a Nissan Skyline GT-R R34 around a 3.56 km dirt circuit at the foot of Mount Fuji (North Shore). Climb the cedar switchbacks, slide through the rice terraces, and follow the cherry trees back to the lake at 120 Hz physics precision.

- **GitHub Repository:** `https://github.com/brianconlan2023/fuji-drift`
- **Production Deployment Target:** Coolify (`https://panel.wallverse.live`) on Hetzner (`204.168.138.61`) · `https://manifest-drift.204.168.138.61.sslip.io`
- **Awesome-REA Clean-Room Spec:** `C:\Users\babar\Documents\REA-Analysis\fuji-drift-cleanroom\clean-room-spec\SPEC.md`

## Play

Open **Manifest Drift Skyline GTR** in a desktop browser and press **Enter** to start at the yellow marker. To practice a corner, click the road just before it and hold **W** to drive.

| Action | Keyboard | Gamepad |
| --- | --- | --- |
| Accelerate | W or ↑ | Right trigger |
| Steer | A / D or ← / → | Left stick |
| Brake or reverse | S or ↓ | Left trigger |
| Handbrake | Space | Bottom face button |
| Nitro | Shift | Right bumper |

Press **R** to recover, **Shift + R** to retry from your start, **M** to return to the map, **H** to toggle HUD, and **N** to toggle audio.

## Local Development & Production Docker Build

```bash
npm ci
npm run dev      # http://127.0.0.1:5173/
npm run build    # outputs dist/client + dist/server
```

## Coolify on Hetzner Deployment (`DEPLOY-COOLIFY.md`)
- Build Pack: **Dockerfile** (root `/Dockerfile`, Node 22 Alpine → Nginx 1.27 Alpine)
- Exposed Port: **80**
- Health Check: `GET /health` → `200 OK` (`{"ok":true,"app":"manifest-drift-skyline-gtr"}`)

MIT License — Built on open-source Three.js & TypeScript simulation architecture, customized and deployed by **Manifest AI Solutions (Babar Q.)**.
