# Cloud notes
- Run HyperFrames as NODE_USE_ENV_PROXY=1 npx hyperframes, or its downloads fail.

# Skills, plugins and tools: github.com/biotarek/claude-setup
- Every cloud session gets them from install.sh in that public repo. The Default environment's setup script runs it pinned to one commit (C=...).
  The catalog below says what is installed, from where, and when.
- Before you start a task, read the catalog's "On demand" list: those skills are vetted and pinned but not installed. If one fits
  the task better than what is installed, install it with get-skill NAME and tell the user in one line.
- The user does not pick skills, you do. When a task would clearly go better with a skill, plugin or tool that is neither installed nor
  in the library, and nothing installed covers it: find the best one (the maker's official one first, then a well-kept popular one),
  scan it with skillspector (skill-inspector skill), pin a commit or version, install it for this session (a plugin may need a new
  session), and tell the user in one line what you added and why.
- Then keep it for every session: attach biotarek/claude-setup with add_repo (push). A plain skill folder gets a row in library.tsv
  (when: always, or ondemand for one used now and then); anything else gets lines in install.sh. List it in CATALOG.md, test it,
  push to main, and propose the new commit in the setup script with update_environment (the user approves a card). If declined, revert the commit.
- That repo is public: never put secrets there. Keys go in the environment's network secrets.
