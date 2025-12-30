# 🚀 GitHub Repository Setup Instructions

Follow these steps to push your Terraform learning repository to GitHub.

---

## 📋 Prerequisites

- GitHub account (create one at https://github.com if you don't have)
- Git installed on your computer
- Terminal/Command line access

---

## 🔐 Step 1: Configure Git (If Not Already Done)

```bash
# Set your name
git config --global user.name "Your Name"

# Set your email (use your GitHub email)
git config --global user.email "your.email@example.com"

# Verify configuration
git config --list
```

---

## 🌐 Step 2: Create Repository on GitHub

### Option A: Using GitHub Website (Recommended for Beginners)

1. **Go to GitHub**: https://github.com
2. **Sign in** to your account
3. **Click** the `+` icon in the top-right corner
4. **Select** "New repository"
5. **Fill in the details**:
   - **Repository name**: `terraform-30days-learning`
   - **Description**: `Master Infrastructure as Code with Terraform in 30 Days | Complete hands-on learning journey covering IaC fundamentals, AWS provisioning, best practices, and real-world projects`
   - **Visibility**: Choose `Public` (recommended for portfolio) or `Private`
   - **DO NOT** initialize with README, .gitignore, or license (we already have these)
6. **Click** "Create repository"

### Option B: Using GitHub CLI (For Advanced Users)

```bash
# Install GitHub CLI if not installed (macOS)
brew install gh

# Authenticate
gh auth login

# Create repository
gh repo create terraform-30days-learning --public --description "Master Infrastructure as Code with Terraform in 30 Days"
```

---

## 📦 Step 3: Initialize Local Git Repository

Navigate to the repository folder and initialize Git:

```bash
# Navigate to the repository
cd terraform-30days-learning

# Initialize Git repository
git init

# Add all files
git add .

# Create first commit
git commit -m "Initial commit: Day 1 - Introduction to IaC and Terraform

- Add comprehensive Day 1 documentation
- Add professional README with course structure
- Add Terraform commands cheatsheet
- Add setup script for easy initialization
- Add .gitignore for Terraform projects
- Add LICENSE and CONTRIBUTING guidelines"
```

---

## 🔗 Step 4: Connect to GitHub Remote

After creating the repository on GitHub, you'll see a page with repository URL. Use it to connect:

```bash
# Add GitHub as remote (replace YOUR-USERNAME with your actual username)
git remote add origin https://github.com/YOUR-USERNAME/terraform-30days-learning.git

# Verify remote was added
git remote -v
```

**Expected Output**:
```
origin  https://github.com/YOUR-USERNAME/terraform-30days-learning.git (fetch)
origin  https://github.com/YOUR-USERNAME/terraform-30days-learning.git (push)
```

---

## 🚀 Step 5: Push to GitHub

```bash
# Push to GitHub (main branch)
git push -u origin main
```

**If you get an error about branch name**, try:
```bash
# Rename branch to main (if it's called master)
git branch -M main

# Push to GitHub
git push -u origin main
```

**If prompted for credentials**:
- **Username**: Your GitHub username
- **Password**: Use a Personal Access Token (NOT your GitHub password)

### Creating Personal Access Token (If Needed):
1. Go to: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Give it a name: "Terraform Learning Repo"
4. Select scopes: `repo` (all repo permissions)
5. Click "Generate token"
6. **Copy the token** (you won't see it again!)
7. Use this token as your password when pushing

---

## ✅ Step 6: Verify Your Repository

1. **Go to**: https://github.com/YOUR-USERNAME/terraform-30days-learning
2. **You should see**:
   - Professional README with badges
   - Day 1 folder with documentation
   - Resources folder with cheatsheets
   - LICENSE file
   - CONTRIBUTING guidelines

---

## 🎨 Step 7: Customize Your Repository

### Update README.md

Replace placeholder information with your actual details:

```bash
# Open README.md in your editor
code README.md  # Or use nano, vim, etc.
```

**Replace**:
- `[Your Name]` → Your actual name
- `[Your LinkedIn]` → Your LinkedIn profile URL
- `[@YourUsername]` → Your GitHub username
- `[Your Website]` → Your portfolio/blog URL
- `your.email@example.com` → Your email

**Save and commit changes**:
```bash
git add README.md
git commit -m "Update README with personal information"
git push
```

### Update LICENSE

```bash
# Open LICENSE file
code LICENSE

# Replace [Your Name] with your actual name
# Save the file

git add LICENSE
git commit -m "Update LICENSE with personal information"
git push
```

---

## 📊 Step 8: Add Repository Topics (For Discoverability)

1. Go to your repository on GitHub
2. Click the gear icon ⚙️ next to "About" section
3. Add topics:
   - `terraform`
   - `infrastructure-as-code`
   - `iac`
   - `aws`
   - `devops`
   - `cloud-computing`
   - `learning`
   - `30-days-challenge`
   - `hashicorp`
4. Save changes

---

## 🔄 Daily Workflow: Pushing Updates

As you progress through the 30 days, use this workflow:

```bash
# After completing each day's work

# 1. Check what changed
git status

# 2. Add new/modified files
git add .

# 3. Commit with descriptive message
git commit -m "Day 2: Complete Terraform Providers and Version Control

- Add provider configuration examples
- Document version constraints
- Complete hands-on exercises
- Add troubleshooting notes"

# 4. Push to GitHub
git push

# That's it! Your changes are now on GitHub
```

---

## 🌟 Step 9: Make It Stand Out (Optional but Recommended)

### Add a Repository Banner

Create a banner image (1280x640px) with:
- Repository title
- Your name/brand
- Key technologies (Terraform, AWS, IaC)

Upload it to your repo and add to README:
```markdown
![Banner](./assets/banner.png)
```

### Enable GitHub Pages (For Documentation)

1. Go to repository Settings
2. Navigate to "Pages" in sidebar
3. Select source: "Deploy from a branch"
4. Select branch: `main` and folder: `/docs`
5. Save

### Add Social Preview Image

1. Go to repository Settings
2. Find "Social preview" section
3. Upload an image (1280x640px recommended)
4. This appears when sharing your repo

---

## 🐛 Troubleshooting Common Issues

### Issue 1: Permission Denied (publickey)

**Error**: `Permission denied (publickey)`

**Solution**: Set up SSH key or use HTTPS with personal access token

```bash
# Use HTTPS instead of SSH
git remote set-url origin https://github.com/YOUR-USERNAME/terraform-30days-learning.git
```

### Issue 2: Repository Already Exists

**Error**: `remote origin already exists`

**Solution**: Remove and re-add
```bash
git remote remove origin
git remote add origin https://github.com/YOUR-USERNAME/terraform-30days-learning.git
```

### Issue 3: Main vs Master Branch

**Error**: `error: src refspec main does not match any`

**Solution**: Rename branch
```bash
git branch -M main
git push -u origin main
```

### Issue 4: Merge Conflicts

**Error**: `Pull is not possible because you have unmerged files`

**Solution**: Pull first, resolve conflicts
```bash
git pull origin main --rebase
# Resolve any conflicts
git add .
git rebase --continue
git push
```

---

## 📝 Git Commands Quick Reference

```bash
# Check status
git status

# Add files
git add .                    # Add all files
git add filename.txt         # Add specific file
git add folder/              # Add entire folder

# Commit
git commit -m "message"      # Commit with message
git commit -am "message"     # Add and commit (tracked files only)

# Push
git push                     # Push to remote
git push -u origin main      # Push and set upstream

# Pull
git pull                     # Get latest changes
git pull origin main         # Pull from specific branch

# Branch management
git branch                   # List branches
git branch -M main           # Rename current branch
git checkout -b feature      # Create and switch to new branch

# View history
git log                      # View commit history
git log --oneline            # Compact view

# Undo changes
git restore filename.txt     # Discard changes to file
git reset HEAD~1             # Undo last commit (keep changes)
git reset --hard HEAD~1      # Undo last commit (discard changes)
```

---

## 🎉 Success! Your Repository is Live

Your professional Terraform learning repository is now on GitHub!

**Share it**:
- 🔗 Add to LinkedIn profile
- 📧 Share with potential employers
- 💬 Share in developer communities
- 🎓 Add to your resume/portfolio

**Maintain it**:
- ⭐ Keep it updated daily
- 📝 Document your learning journey
- 🐛 Fix issues as you find them
- 💡 Add insights and improvements

---

## 📞 Need Help?

If you run into issues:
1. Check the troubleshooting section above
2. Search GitHub documentation: https://docs.github.com
3. Ask in the course Discord community
4. Open an issue in the course repository

---

**Good luck with your Terraform learning journey! 🚀**
