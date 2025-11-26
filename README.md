# TabMaster - Firefox Tab Search & Duplicate Remover

A Firefox browser extension that helps you manage your tabs efficiently. Search through all open tabs instantly and remove duplicate tabs with one click.

## Features

### 🔍 Tab Search
- **Fast Search** - Real-time search through all open tabs by title or URL
- **Flexible Scope** - Search in current window or across all windows
- **Instant Navigation** - Click any result to immediately switch to that tab
- **Smart Highlighting** - Search terms are highlighted in results

### 🗑️ Duplicate Tab Management
- **Automatic Detection** - Duplicate tabs are automatically identified and marked
- **Visual Indicators** - Duplicates are highlighted with a red badge and border
- **One-Click Cleanup** - Remove duplicate tabs in current window or all windows
- **Smart Protection** - Automatically skips pinned tabs and protected URLs

## Installation

### From Firefox Add-ons (Recommended)
Once approved, the extension will be available on [addons.mozilla.org](https://addons.mozilla.org).

### For Development/Testing

1. Open Firefox and navigate to `about:debugging#/runtime/this-firefox`
2. Click "Load Temporary Add-on"
3. Navigate to this folder and select `manifest.json` or `tabmaster.xpi`

The extension will be loaded and active until Firefox is closed.

### Building from Source

```bash
# Install web-ext globally (if not already installed)
npm install -g web-ext

# Build the extension
bash package.sh
```

This creates `tabmaster.xpi` for temporary installation and the official package in `web-ext-artifacts/`.

## Usage

### Searching Tabs

1. Click the TabMaster icon in your Firefox toolbar
2. Type keywords to search through your tabs
3. Select search scope:
   - **Current Window** - Search only tabs in the active window
   - **All Windows** - Search across all Firefox windows
4. Click any result to switch to that tab

### Removing Duplicate Tabs

1. Open the TabMaster extension
2. Duplicate tabs are automatically highlighted with a red "Duplicate" badge
3. Click one of the "Close Duplicates" buttons:
   - **Current Window** - Remove duplicates in the active window only
   - **All Windows** - Remove duplicates across all windows
4. The first occurrence of each URL is kept; subsequent duplicates are closed

**Note:** Pinned tabs and protected URLs (`about:`, `chrome://`, etc.) are never closed.

## Keyboard Shortcuts

- `Escape` - Close the popup

## Screenshots

![TabMaster Search Interface](screenshots/search.png)
![Duplicate Detection](screenshots/duplicates.png)

## Technical Details

### File Structure

```
TabMaster/
├── manifest.json           # Extension configuration
├── package.sh             # Build script
├── popup/
│   ├── popup.html         # Popup interface
│   ├── popup.css          # Styling
│   └── popup.js           # Tab search and deduplication logic
├── icons/
│   ├── icon.svg           # SVG icon source
│   ├── icon-48.png        # 48x48 icon
│   └── icon-96.png        # 96x96 icon
├── web-ext-artifacts/     # Built packages
└── README.md              # This file
```

### Permissions

This extension requires the `tabs` permission to:
- Query and access open tabs
- Switch focus to tabs when clicked
- Close duplicate tabs
- Access tab titles and URLs for searching

**Privacy:** This extension does NOT collect or transmit any data. All operations are performed locally in your browser.

### Browser Compatibility

- **Firefox**: 58.0 or later
- Built with Manifest V2 and WebExtensions API

## Development

### Building

```bash
# Build extension package
web-ext build --overwrite-dest

# Or use the convenience script
bash package.sh
```

### Testing

```bash
# Run in a temporary Firefox instance
web-ext run

# Or load temporarily via about:debugging
```

### Project History

TabMaster combines functionality from two separate extensions:
- Tab search and navigation
- Duplicate tab detection and removal (from [TabsDedup](https://github.com/justinqpham/TabsDedup))

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT License - feel free to use and modify as needed.

## Author

Created by Justin Pham

## Support

If you encounter any issues or have suggestions, please [open an issue](https://github.com/justinqpham/TabMaster/issues) on GitHub.
