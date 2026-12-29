ICON PLACEHOLDER
================

To add your app icon, place your icon file here:

  icons/icon.ico     ← Windows taskbar & title bar icon
                        (recommended: 256×256 px, .ico format)

Then open main.js and uncomment this line (remove the leading //):

  // icon: path.join(__dirname, 'icons', 'icon.ico'),

Save main.js and rebuild the app.

TIPS
----
- You can convert a PNG to ICO at: https://convertio.co/png-ico/
- Use a square image (256×256 or 512×512 works best)
- ICO files can embed multiple sizes — a converter handles this automatically
