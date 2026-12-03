cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.121-0"
  sha256 arm:          "2fb6674f59b8d1e894d963b3a725f36d559cb9370ec06ec3eee162bbc8e3a1c3",
         intel:        "e752e06886b6db9f8cc608b486901a5860b3fb64f901befecafaa2d0e81854ae",
         arm64_linux:  "42a386fcc98b60c4226883799bc689be30b81f5f75bdf8f35bd78c5d19e7d9a6",
         x86_64_linux: "614d233d4817e217698b2a04d91110e5d9dba45a86cab2c69b6ddcd3135ca573"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "copilot-cli"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
