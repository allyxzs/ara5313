# 📔 ARA 5313 · Guide · Emotional Journal

[![CI](https://github.com/allyxzs/ara5313/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5313/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5313/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5313/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5313/)

## About
A local-first, trilingual mind agent for **Emotional Journal** in the **Guide** role. Record moments and build the retrospective.

- 📔 Emotional Journal goals
- 📔 Emotional Journal kit
- 📔 Emotional Journal calendar
- 📔 Emotional Journal favorites

## Screenshot
![ARA 5313 screenshot](docs/screenshot.png)

## Demo
![ARA 5313 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational well-being content only: it does not diagnose and does not replace therapy or professional care. If you are in crisis, seek professional or emergency help.

## Development
Crystal is the primary language: the tested core lives in `src/ara5313.cr` with specs in `spec/ara5313_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
