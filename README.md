# ReconFlow

Automated reconnaissance workflow for bug bounty and web security.

---

## Features

- Subdomain Enumeration
- Live Host Detection
- URL Crawling
- Organized Output

---

## Workflow

```bash
subfinder → httpx → katana
```

---

## Requirements

- subfinder
- httpx
- katana

---

## Usage

```bash
chmod +x reconflow.sh

./reconflow.sh target.com
```

---

## Output Structure

```text
output/
└── target.com/
    ├── subdomains.txt
    ├── alive.txt
    └── urls.txt
```

---

## Notes

ReconFlow is designed to simplify and organize recon workflows for learning and automation.
