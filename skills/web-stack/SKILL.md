---
name: web-stack
description: Preferred libraries for 3D, shader and glass effects on the web (react-three-fiber, Paper shaders, shaders.com, ShaderGradient, liquid-glass-react) plus the public-apis list for free data sources. Use when picking a library for a 3D scene, animated gradient, shader background, glass effect, or a free API.
---

# Web stack picks

Check what the project already has first. Add a dependency only after asking.

| Need | Library | Notes |
|---|---|---|
| 3D scene in React | `@react-three/fiber` (pmndrs/react-three-fiber) + `@react-three/drei` | Default for three.js in React. |
| Shader backgrounds, no deps | `@paper-design/shaders` / `@paper-design/shaders-react` (paper-design/shaders) | Canvas shaders, zero dependencies, light. |
| WebGPU shader components | shaders.com (shader-effects-inc/shaders) | React/Vue/Svelte/JS. WebGPU: check browser support and give a fallback. |
| Animated mesh gradients | `@shadergradient/react` (ruucm/shadergradient) | Uses three.js; heavy for a plain background. |
| Apple liquid-glass look | `liquid-glass-react` (rdev/liquid-glass-react) | Unmaintained since mid-2025; effect varies by browser. Test Safari/Firefox. |
| Free data APIs | github.com/public-apis/public-apis | Check licence, rate limits, and whether a key is needed. |

Phones: prefer the lightest option, cap device pixel ratio, pause offscreen animation.
