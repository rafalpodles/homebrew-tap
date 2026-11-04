cask "board-planner-worker" do
  version "1.13.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/rafalpodles/board-planner/releases/download/v#{version}/board-planner-menubar-#{version}.zip"
  name "Board Planner Worker"
  desc "Menu bar app that runs Board Planner tasks with a coding agent on this Mac"
  homepage "https://board-planner.com/docs/ai/execution-workers/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "node"
  depends_on macos: ">= :sonoma"

  app "Board Planner Worker.app"

  # Quitting the app leaves its worker running; SIGTERM makes the worker hand any run back to the board
  uninstall quit:   "com.boardplanner.menubar",
            script: {
              executable:   "/usr/bin/pkill",
              args:         ["-TERM", "-f", "#{appdir}/Board Planner Worker.app/Contents/Resources/worker/main.js"],
              must_succeed: false,
            }

  zap trash: "~/Library/Preferences/com.boardplanner.menubar.plist"

  caveats <<~EOS
    Open Board Planner Worker from Applications; it lives in the menu bar.
    The machine's credential and checkouts are kept in ~/.boardplanner,
    which neither uninstall nor zap removes.
  EOS
end
