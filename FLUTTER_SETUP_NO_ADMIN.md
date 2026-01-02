# 🚀 DocLense - Quick Setup Without Admin

Since you don't have admin access for Chocolatey, here's how to get running:

## Option 1: Use Portable Flutter (No Installation Needed) ⭐

**Step 1: Download Flutter Portable**
- Go to: https://flutter.dev/docs/get-started/install/windows
- Download the ZIP file manually
- Extract to: `C:\development\flutter` (or any folder you have access to)

**Step 2: Add to User PATH (No Admin Needed)**
```powershell
# In PowerShell:
$flutterPath = "C:\development\flutter\bin"
$userPath = [Environment]::GetEnvironmentVariable("PATH", "User")
if ($userPath -notlike "*$flutterPath*") {
    [Environment]::SetEnvironmentVariable("PATH", "$userPath;$flutterPath", "User")
}

# Close and reopen PowerShell
flutter --version
```

**Step 3: Run the App**
```powershell
cd c:\Users\hp\Downloads\DocLense-main
flutter pub get
flutter run
```

---

## Option 2: Use System PATH for Current Session Only

If PATH changes are problematic:

```powershell
# Set PATH for this session only
$env:PATH = "C:\development\flutter\bin;$env:PATH"

# Verify
flutter --version

# Run app
cd c:\Users\hp\Downloads\DocLense-main
flutter pub get
flutter run
```

---

## Option 3: Direct Python/Dart Development

If Flutter is still not available, you can:
1. Use **VS Code Remote Development** to run on another machine
2. Use **Docker** for containerized environment
3. Use **Web version** of the app (if available)

---

## Troubleshooting

**"Flutter command not found"**
- Verify extraction path matches the one in PATH
- Restart PowerShell completely
- Check PATH with: `echo $env:PATH`

**"Permission denied"**
- Run as normal user (not elevated)
- Ensure folder is in user's home directory

**"Download incomplete"**
- Use a download manager like IDM or Free Download Manager
- Or download on another computer and transfer via USB

---

## Next Steps

1. **Manually download Flutter** from the link above
2. **Extract to C:\development\flutter**
3. **Add to PATH** using the PowerShell commands above
4. **Come back here** and run the app

Once Flutter is set up, I can help you:
- ✅ Run the app
- ✅ Build APK/IPA
- ✅ Add features
- ✅ Optimize performance
- ✅ Deploy to stores

---

**Need help?** Let me know the exact error and I'll troubleshoot! 🎯
