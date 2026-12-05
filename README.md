# oneAI Android v0.5.1

- Restores the compact home header: sidebar, logo, gradient oneAI wordmark, settings.
- Adds project workspaces with separate Chats and Sources tabs.
- Each project can contain multiple independent chat threads; threads and user messages are stored locally in WebView storage.
- Existing v0.4.x project list is migrated from `oneai.projects.v1` to `oneai.projects.v2`.
- Project chats are local conversation containers. A real AI inference engine and source-file ingestion are not connected in this release.

Build in Termux: `bash build-termux.sh`


## v0.5.3
- Preserves the v0.5.2 home chat and project workspace structure.
- Adds project rename and delete actions.
- Adds JSON workspace backup export and restore in Settings.
- Keeps the native Android status-bar inset implementation unchanged.


## v0.6.0 — Project Sources
- Added per-project source file picker and file list.
- Source file bytes are stored in IndexedDB on-device, separate from chat/project JSON metadata.
- Supports multi-select; 50 MB per-file limit; download and remove actions.
- PDF/DOCX/etc. text extraction and AI ingestion are not included yet. JSON backup does not include source binary files.
