# PsychologyInsight

Static website for psychologyinsight.org. Hosted on Netlify: every push to `main` deploys automatically.

- `index.html`: home page, store, session booking, pricing, Easypaisa checkout, member area
- `free/`: free scales and notes
- `assessment/`: disorder screening batteries
- `psychotherapy/`: disorder and therapy guides
- `disorders/`: detailed disorder notes with case studies and APA 7 references
- `search-index.json`: page list for the Search button on the home page (rebuilt by the site SEO script)
- `policies/`: privacy, terms, cancellation and refunds
- `visitors.js` and `netlify/functions/visitors/`: visitor counter in the footer of every page (stores one total, no personal details). To start from an earlier total, set `START` in `visitors.mjs`
