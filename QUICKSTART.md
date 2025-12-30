# ⚡ Quick Start Guide

Get up and running with this Terraform learning repository in 5 minutes!

---

## 🚀 Fast Track (3 Commands)

```bash
# 1. Navigate to the repository
cd terraform-30days-learning

# 2. Run the setup script
chmod +x setup.sh && ./setup.sh

# 3. Start learning!
cd day-01-iac-introduction && cat README.md
```

---

## 📋 What You Have

Your repository includes:

### 📂 Main Files
- `README.md` - Professional repository documentation
- `LICENSE` - MIT license for your work
- `.gitignore` - Prevents committing sensitive Terraform files
- `CONTRIBUTING.md` - Guidelines for contributions
- `GITHUB_SETUP.md` - Step-by-step GitHub push instructions
- `setup.sh` - Automated setup script

### 📁 Day 1 Content
```
day-01-iac-introduction/
├── README.md          # Complete 20-page guide (9,000+ words)
├── notes.md           # Quick reference and key takeaways
└── screenshots/       # Placeholder for visual references
```

### 📚 Resources
```
resources/
├── cheatsheets/
│   └── terraform-commands.md    # All Terraform commands
├── best-practices/              # Coming soon
└── troubleshooting/             # Coming soon
```

---

## 🎯 What to Do First

### 1. Read Day 1 Documentation (30 min)
```bash
cd day-01-iac-introduction
cat README.md  # or open in your markdown viewer
```

**Covers**:
- What is Infrastructure as Code?
- Why Terraform?
- Installation and setup
- Complete hands-on guide

### 2. Review Key Takeaways (5 min)
```bash
cat notes.md
```

**Includes**:
- Quick summary
- Commands learned
- Key insights
- Personal notes template

### 3. Check the Cheatsheet (5 min)
```bash
cd ../resources/cheatsheets
cat terraform-commands.md
```

**Contains**:
- All essential Terraform commands
- Useful aliases
- Environment variables
- Quick tips

---

## 💻 Setup Your Environment

### Verify Terraform Installation
```bash
terraform version
# Expected: Terraform v1.13.x or higher
```

### Set Up Alias (Makes life easier!)
```bash
# For Bash
echo "alias tf='terraform'" >> ~/.bashrc
source ~/.bashrc

# For Zsh
echo "alias tf='terraform'" >> ~/.zshrc
source ~/.zshrc

# Test it
tf version
```

### Enable Autocomplete
```bash
terraform -install-autocomplete
# Restart terminal or run: source ~/.bashrc
```

---

## 📖 Daily Learning Routine

### Every Day (1-2 hours):

**1. Watch Video (15-30 min)**
- Course video for the day
- Take notes in `notes.md`

**2. Read Documentation (15-30 min)**
- This repository's daily README
- Official Terraform docs (if needed)

**3. Hands-On Practice (30-60 min)**
- Follow along with examples
- Complete daily tasks
- Experiment with variations

**4. Document & Commit (10 min)**
```bash
# After each day
git add .
git commit -m "Day X: [Topic] - Complete"
git push
```

---

## 🗂️ How to Navigate

### Structure You'll Build
```
terraform-30days-learning/
├── day-01-iac-introduction/    ✅ Done
├── day-02-providers/            🚧 Today
├── day-03-resources/            ⏳ Coming
├── day-04-variables/            ⏳ Coming
├── ...
└── day-30-capstone-project/    🎯 Goal
```

### Where to Find Things

| What | Where |
|------|-------|
| Daily lessons | `day-XX-topic/README.md` |
| Quick notes | `day-XX-topic/notes.md` |
| Code examples | `day-XX-topic/examples/` |
| Commands reference | `resources/cheatsheets/` |
| Troubleshooting | `resources/troubleshooting/` |
| Best practices | `resources/best-practices/` |

---

## 🔧 Useful Commands

### Navigate Days
```bash
# List all days
ls -la | grep day-

# Go to specific day
cd day-02-providers

# Go back to root
cd ~/terraform-30days-learning
```

### Search Content
```bash
# Find all README files
find . -name "README.md"

# Search for specific term
grep -r "terraform init" .

# Find Terraform files
find . -name "*.tf"
```

### Update from Course
```bash
# If following along with course updates
git pull origin main
```

---

## 📊 Track Your Progress

Update the progress table in main `README.md`:

```markdown
| Week | Days | Status | Completion |
|------|------|--------|------------|
| Week 1 | 1-7 | 🟢 In Progress | ████░░░░░░ 40% |
```

Status Icons:
- ✅ Complete
- 🟢 In Progress  
- ⚪ Not Started
- 🚧 Working On

---

## 💡 Pro Tips

### 1. Use VS Code for Best Experience
```bash
# Open entire repository
code .

# Open specific day
code day-01-iac-introduction
```

### 2. Keep Notes as You Learn
Edit `notes.md` in each day's folder with:
- What you learned
- Challenges faced
- Questions to research
- Personal insights

### 3. Practice, Don't Just Read
```bash
# Create a sandbox for experimentation
mkdir sandbox
cd sandbox
terraform init
# Try things out!
```

### 4. Commit Often
```bash
# Commit after completing each section
git add .
git commit -m "Complete: [Section Name]"
git push
```

### 5. Use the Cheatsheet
Keep `resources/cheatsheets/terraform-commands.md` open in a separate tab for quick reference.

---

## 🎓 Learning Path

### Week 1: Foundations
Focus on understanding concepts and basic commands. Don't worry about memorizing everything—it comes with practice.

### Week 2: Building
Start creating real infrastructure. Make mistakes, break things, learn!

### Week 3: Advanced
Deep dive into state management, modules, and production practices.

### Week 4: Production
Learn enterprise patterns, security, and optimization.

### Week 5: Capstone
Put it all together in a real-world project.

---

## 🆘 Getting Help

### Quick Fixes
1. Check `resources/troubleshooting/`
2. Review day's `notes.md` for common issues
3. Run `terraform validate` for syntax errors
4. Check `terraform.log` if available

### Still Stuck?
1. Discord community (link in course materials)
2. GitHub issues in course repo
3. Stack Overflow (tag: terraform)
4. HashiCorp forums

---

## 🎯 Your Daily Checklist

- [ ] Watch day's video
- [ ] Read day's documentation
- [ ] Complete hands-on exercises
- [ ] Update notes.md
- [ ] Commit and push changes
- [ ] Join/participate in Discord
- [ ] Submit daily task (if required)
- [ ] Update progress tracker
- [ ] Review tomorrow's prep work

---

## 🏆 Success Metrics

### End of Week 1
- [ ] Terraform installed and configured
- [ ] Understand IaC concepts
- [ ] Can run basic commands
- [ ] Created first resources

### End of Week 2
- [ ] Built modular infrastructure
- [ ] Understand state management
- [ ] Using variables effectively
- [ ] Created reusable modules

### End of Week 3
- [ ] Working with remote state
- [ ] Multiple environments setup
- [ ] Advanced resource management
- [ ] Complex architectures

### End of Week 4
- [ ] CI/CD integrated
- [ ] Security best practices applied
- [ ] Cost optimized
- [ ] Production ready

### End of Week 5
- [ ] Capstone project complete
- [ ] Portfolio ready
- [ ] Job interview ready
- [ ] Community contributor

---

## 🚀 Ready to Start?

### Option 1: Guided Path
```bash
cd day-01-iac-introduction
cat README.md | less  # Use spacebar to scroll, 'q' to quit
```

### Option 2: Quick Overview
```bash
cat day-01-iac-introduction/notes.md
```

### Option 3: Jump to Setup
```bash
./setup.sh
```

---

## 📞 Questions?

- 💬 Discord: [Link in course]
- 📧 Email: [Your email]
- 🐛 Issues: GitHub repository issues

---

<div align="center">

**You're all set! Let's start learning Terraform! 🎉**

![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)

[Back to Main README](README.md) | [Day 1 →](day-01-iac-introduction/README.md)

</div>
