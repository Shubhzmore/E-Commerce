# Instructions to Push Code to GitHub

## Steps to Push Your Code

Open **Git Bash**, **VS Code Terminal**, or **Android Studio Terminal** in your project folder and run these commands:

### 1. Navigate to your project directory
```bash
cd C:\Users\Susmita\StudioProjects\E-Commerce\mini_ecommerce
```

### 2. Initialize Git (if not already initialized)
```bash
git init
```

### 3. Add the remote repository
```bash
git remote add origin https://github.com/Shubhzmore/E-Commerce.git
```

If you get an error that remote already exists, use:
```bash
git remote set-url origin https://github.com/Shubhzmore/E-Commerce.git
```

### 4. Add all files to staging
```bash
git add .
```

### 5. Commit your changes
```bash
git commit -m "Initial commit: Mini E-Commerce App with BLoC, Hive, Search, Filter, and Offline Support"
```

### 6. Set the main branch (if needed)
```bash
git branch -M main
```

### 7. Push to GitHub
```bash
git push -u origin main
```

**Note:** If you're asked for credentials:
- Use your GitHub username
- For password, use a **Personal Access Token** (not your GitHub password)
- To create a token: GitHub → Settings → Developer settings → Personal access tokens → Generate new token

## Alternative: Using GitHub Desktop or VS Code

You can also use:
- **GitHub Desktop**: Clone the repo, copy files, commit and push
- **VS Code**: Use the built-in Git features (Source Control panel)

---
After successful push, your code will be available at: https://github.com/Shubhzmore/E-Commerce
