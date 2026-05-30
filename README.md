# VeriCRM Theme

An EspoCRM extension that applies a minimal, clean look: warm off-white background, pastel accents, and black primary buttons.

No build tools. No npm. No LESS compilation. Just plain CSS.

---

## Design

| Element | Style |
|---|---|
| Background | Warm off-white `#F7F7F5` |
| Cards / panels | White with subtle border |
| Navbar | White, no shadow |
| Primary button | Black `#1A1A1A` |
| Active nav item | Hawkes blue `#E6EDFE` |
| Warning badge | Buttermilk `#FFF8BB` |
| Danger tag | Wisp pink `#FCE5F3` |
| Success label | Soft green `#E2F5EA` |
| Typography | System font stack (Inter / SF Pro / Segoe UI) |

---

## File structure

```
vericrm-theme/
├── manifest.json                         ← extension name, version, EspoCRM compatibility
├── build.sh                              ← packages the installable zip
└── files/
    ├── client/custom/css/
    │   └── vericrm-theme.css             ← all styles live here (edit this to customise)
    └── custom/Espo/Custom/Resources/metadata/
        ├── app/
        │   └── client.json              ← (reserved, currently empty)
        └── themes/
            └── VeriCRM.json             ← registers "VeriCRM" in the theme dropdown
```

**How it fits together:**
- `VeriCRM.json` makes "VeriCRM" appear in Admin → User Interface → Theme
- When selected, EspoCRM loads `vericrm-theme.css` which applies all styles
- Switching to any other theme unloads VeriCRM styles completely — no bleed-over

---

## Install

**1. Build the zip**

```bash
./build.sh
```

This produces `vericrm-theme-v1.0.0.zip` in the project root.

**2. Upload to EspoCRM**

1. Log in as Administrator
2. Go to **Admin → Extensions**
3. Click **Choose File**, select the zip, click **Upload**
4. Click **Install**
5. Go to **Admin → User Interface**, select **VeriCRM** from the Theme dropdown, save
6. Go to **Admin → Clear Cache**

---

## Customise

All styling is in one file: `files/client/custom/css/vericrm-theme.css`.

The color palette is defined in the comment block at the top of that file. Change any value there and rebuild.

To bump the version after changes, edit `manifest.json` → `"version"` before running `build.sh`.

---

## Compatibility

EspoCRM **7.x and 8.x**. The `manifest.json` declares `acceptableVersions: ">=7.0.0"`.
