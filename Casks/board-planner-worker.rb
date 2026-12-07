cask "board-planner-worker" do
  version "1.16.0"
  sha256 "18a40c6ba3d4a1280b9fd2aa80dfd69df9921fb3bf9a2e655a4324bb285bc725"

  url "https://github.com/rafalpodles/board-planner/releases/download/v#{version}/board-planner-menubar-#{version}.zip"
  name "Board Planner Worker"
  desc "Menu bar app that runs Board Planner tasks with a coding agent"
  homepage "https://board-planner.com/docs/ai/execution-workers/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "node"
  depends_on macos: :sonoma

  app "Board Planner Worker.app"

  # Quitting the app leaves its worker running; SIGTERM makes the worker hand any run back to the board
  uninstall quit:   "com.boardplanner.menubar",
            script: {
              executable:   "/usr/bin/pkill",
              args:         [
                "-TERM", "-f",
                "node #{appdir}/Board Planner Worker.app/Contents/Resources/worker/main.js$"
              ],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Caches/com.boardplanner.menubar",
    "~/Library/HTTPStorages/com.boardplanner.menubar",
    "~/Library/Preferences/com.boardplanner.menubar.plist",
    "~/Library/Saved Application State/com.boardplanner.menubar.savedState",
  ]

  caveats <<~EOS
    Open Board Planner Worker from Applications; it lives in the menu bar.
    The machine's credential and checkouts are kept in ~/.boardplanner,
    which neither uninstall nor zap removes.
  EOS
end
