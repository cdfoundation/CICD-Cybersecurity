# Contributing to the CI/CD Cybersecurity Guide

## Dockerfile and Docker Compose alternative
Please note that the Dockerfile and Docker Compose instructions are currently supported for the CI/CD Cybersecurity Guide, so that serves an alternative to the steps below where the dependencies are installed locally on your machine.

## Get Started with Local Development
If you are running the CI/CD Cybersecurity Guide locally, you can build the site, index its pages for search, and preview the site in your browser:
1. Install [Hugo Extended](https://gohugo.io/getting-started/installing/) (use the version pinned in `netlify.toml`), [Go](https://go.dev/doc/install), and Node.js with npm.
2. Clone the repository:
   ```bash
   git clone
   ```
3. Install the locked dependencies, including Dart Sass:
   ```bash
   npm ci
   ```

   **macOS:** You do not need a separate Homebrew install if you use the project-local `sass` executable as shown below. If you prefer to run `hugo` directly and don't already have Dart Sass on your `PATH`, run `brew install dart-sass` and confirm that `sass --version` works in the same terminal.

4. Generate a build using the project’s `sass` executable:
   ```bash
   PATH="$PWD/node_modules/.bin:$PATH" hugo
   ```
5. Once the build is ready, start the Hugo server with the following command:
   ```bash
   PATH="$PWD/node_modules/.bin:$PATH" hugo server
   ```
   Now the Hugo development server is running.
6. Open the address `http://localhost:1313` in your web browser to load the CI/CD Cybersecurity Guide homepage. You can now make changes to the source files, and those changes will be live-reloaded in your browser.

## Suggest and Edit Without Local Development
You can suggest and edit without rebuilding the site. Directly from the guide, there is a right hand menu option that allows you to edit the files directly from Git. This will create a PR for you edits. 
