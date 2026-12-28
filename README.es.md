# 🌧️ ARA 5532 · Cronista · Agua de Lluvia

[![CI](https://github.com/allyxzs/ara5532/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5532/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5532/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5532/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5532/)

## Acerca de
Agente local-first y trilingüe para **Agua de Lluvia** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🌧️ Metas de agua de lluvia
- 🌧️ Kit de agua de lluvia
- 🌧️ Calendario de agua de lluvia
- 🌧️ Favoritos de agua de lluvia

## Captura
![ARA 5532 screenshot](docs/screenshot.png)

## Demostración
![ARA 5532 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5532.cr` with specs in `spec/ara5532_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
