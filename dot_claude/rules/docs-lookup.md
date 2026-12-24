# Looking up docs

These replace Context7's own instructions where they differ.

- **Android, Firebase and Google Cloud:** search Google's docs with this command first, before Context7 or web search:
  `curl -sG https://developerknowledge.googleapis.com/v1/documents:searchDocumentChunks --data-urlencode 'query=<question>' -d pageSize=3 | jq -r '.results[] | .parent, .content'`
  For exact behavior, rely on API reference results over guides, and search again if you only got guides.
- **Installed packages:** check for docs shipped with the package first, such as `node_modules/<package>/skills/`.
- Use Context7 for everything else, or when those don't answer it.
- If the docs and the installed code disagree, trust the installed code.
- **Before you propose a fix or a design:** also look at how others already solved it, in the source and the issue tracker of a project that does the same thing. Then tell me what you checked and what you couldn't confirm.
