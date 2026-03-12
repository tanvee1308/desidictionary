# Admin panel — use without code

After you deploy once, you can use the admin panel from any browser with **no code or local server**.

## One-time setup: deploy the admin panel

From the **desidictionary** project root, run:

```bash
./tools/deploy-admin.sh
```

- This builds the admin app (from `~/Downloads/desi-admin` by default) and deploys it to Firebase Hosting.
- If your admin app is elsewhere, set the path:  
  `ADMIN_SOURCE=/path/to/desi-admin ./tools/deploy-admin.sh`
- When it finishes, it prints the URL (e.g. **https://desidictionary-jxj2tw.web.app**).

## Using the admin panel (no code)

1. Open that URL in your browser (e.g. bookmark it).
2. Sign in with Firebase if prompted.
3. Use the panel to manage content, generate phrases, publish, etc. — no terminal, no Node, no code.

## When to run the script again

Run `./tools/deploy-admin.sh` again only when you change the admin app (e.g. new UI or features in the desi-admin repo) and want those changes live. Day-to-day use is just the URL.
