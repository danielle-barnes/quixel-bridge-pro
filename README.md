<h1 align="center">Quixel Bridge Pro - Megascans Asset Manager and Exporter on Windows 10/11</h1>

<p align="center"><i>Quixel Bridge Pro is a desktop asset library and export tool that brings the Megascans collection into a single browsable catalog on Windows. It handles downloading, organizing, and pushing scanned materials, textures, and 3D assets straight into the engines and DCC applications that environment artists and generalists already use.</i></p>

<p align="center"><img src="https://img.shields.io/badge/Status-Working-44cc11?style=flat" alt="Status Working">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Windows-10%20%7C%2011-0a65c2?style=flat&logo=windows&logoColor=white" alt="Windows 10 | 11">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Type-Reference-7c3aed?style=flat" alt="Type Reference">&nbsp;&nbsp;<img src="https://img.shields.io/badge/License-MIT-1f6feb?style=flat" alt="License MIT">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Release-2026-06b6d4?style=flat" alt="Release 2026"></p>

<p align="center"><img src="./assets/cover.png" alt="Quixel Bridge Pro on Windows, reference page banner" width="100%"></p>

<p align="center">
  <a href="https://danielle-barnes.github.io/quixel-bridge-pro/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/Click-dark.svg">
      <img src="./assets/Click-light.svg" alt="Open reference page" width="300">
    </picture>
  </a>
</p>

## About Quixel Bridge Pro

Quixel Bridge Pro is an asset management and export application from Quixel, the studio behind the Megascans scan library. Unlike a plain file browser or a generic asset store downloader, it keeps the entire scanned library indexed by category, tags, and metadata, then packages each asset for a specific target engine with the correct texture set, LOD, and material parameters already wired up.

The program was built for people who work with heavy scan-based content on Windows: environment artists building large scenes, 3D generalists moving assets between Unreal Engine, Unity, Blender, and other tools, and anyone who needs consistent material setups without rebuilding shaders by hand. It runs alongside your modeling and engine software rather than replacing it, acting as the staging area where assets are chosen, configured, and exported before they land in a project folder.

## Requirements

| Spec | Minimum | Recommended |
|---|---|---|
| OS | Windows 10 (64-bit, version 1903 or later) | Windows 11 (64-bit, latest build) |
| CPU | Quad-core Intel or AMD, 2.5 GHz | Eight-core Intel or AMD, 3.5 GHz or faster |
| RAM | 8 GB | 16 GB or more |
| GPU or network | DirectX 11 capable GPU, broadband connection | DirectX 12 capable GPU, wired broadband |
| Storage | 20 GB free for application and cache | 250 GB or more on an SSD for local asset library |
| Engine integration | One supported target engine or DCC installed | Unreal Engine, Unity, or Blender with current export plugins |

## What It Does

* Browses the Megascans library by category, tag, scan type, and metadata without leaving the desktop app.
* Downloads selected assets and stores them in a local library folder you control.
* Exports assets into Unreal Engine, Unity, Blender, and other supported targets with matching texture sets.
* Writes material blend parameters so surfaces respond correctly to layered blending in the target engine.
* Lets you pick the LOD level to export so heavy scan meshes do not overload a scene.
* Resolves texture resolution and format on export to match the target engine's expectations.
* Tracks download and export history so you can find previously used assets again.

## Why It's Useful

Scan libraries are enormous, and the raw files are often awkward to use on their own. A single Megascans surface may arrive as a dozen separate texture maps in formats and channel packing that no engine reads correctly out of the box. Bridge Pro takes that pile and delivers a ready-to-use material, which saves the hours normally spent repacking channels and rebuilding shader graphs by hand.

Moving assets between tools is the other daily friction it removes. If you are prototyping in Blender and later finishing in Unreal, the same asset can be exported twice with the right settings for each, instead of being manually reimported and reconfigured each time. The LOD selection matters here too: dropping a full-resolution scan into a large environment can tank performance, and choosing the right level at export time prevents that mistake before it reaches the engine.

It also keeps the library itself manageable. Without a catalog, downloaded assets scatter across drives and get duplicated or lost, and finding a specific moss or concrete scan again becomes a search problem. Bridge Pro indexes what you have downloaded and lets you re-export it without going back to the source.

## Getting Started

1. Download the installer from the Quixel site, run it, and complete setup, signing in with your Quixel account when prompted.
2. Open Quixel Bridge Pro and go to Settings > Library to set the local library folder to a path on your fastest drive.
3. In Settings > Export, choose your default target engine so new exports go to the right place.
4. Browse the library, pick one simple surface such as a basic concrete material, and click Download.
5. With the asset selected, press Export and confirm the target engine path, then check that the material appears in your engine's content browser.

## Common Tasks

**Send a material to Unreal Engine.** Select the asset in the library, open the Export panel, choose Unreal Engine as the target, set the LOD and texture resolution, and click Export. The material and its textures arrive in the project's content folder with blend parameters applied.

**Export the same asset to Blender.** With the asset still selected, change the export target to Blender and export again to a separate folder. Both versions stay in your library history, so you can revisit either one later.

**Reduce scene cost with a lower LOD.** Before exporting a heavy scan mesh, open the LOD dropdown in the export panel and select a lower level. Export the reduced mesh into the environment scene instead of the full-resolution version.

**Reuse an asset you downloaded months ago.** Open the Local tab to see everything already in your library, search by name or tag, and export it again without downloading it a second time.

## FAQ

### Does Quixel Bridge Pro work without an internet connection?
You can browse and export assets that are already downloaded to your local library while offline, but searching and downloading new assets from the Megascans collection requires a connection.

### Can I export the same asset to more than one engine?
Yes. Each asset can be exported multiple times with different targets, and export history keeps track of where each version went so you can repeat or adjust a previous export.

### Where does Quixel Bridge Pro store downloaded assets?
They go into the library folder you set under Settings > Library. The default location is on the system drive, so moving it to a larger or faster drive is worth doing early.

### Does changing the LOD affect the texture resolution?
LOD selection controls the mesh detail, while texture resolution is set separately in the export panel. Both settings are chosen per export, so you can pair a low LOD with high-resolution textures if a scene needs that.

## Notes

Quixel, Megascans, and Quixel Bridge are trademarks of Epic Games. Unreal Engine, Unity, and Blender are trademarks of their respective owners. This page describes the Windows edition of the application; feature availability may differ in other versions.