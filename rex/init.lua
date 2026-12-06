-- Rex server config. Source of truth: ~/dotfiles/rex/init.lua
-- Apply: rex config reload    Check: rex config check

-- omp reports how to resume itself (OSC 7577) as
--   omp --restore <session file> [launch flags]
-- but Rex ships no rule for it, so after a server restart every omp tab came
-- back as a bare shell (untrusted_reason: no_rule). Trust it only for session
-- files under omp's own session store: --restore replays the file it is given.
-- omp reports itself by the path it was launched as, /opt/homebrew/bin/omp,
-- and a bare name never matches a path (a name list can't hold a path), so
-- the rule names the Homebrew path.
--
-- No `flags` table: with one, Rex 0.1.0-preview.39 reads --restore itself as
-- an unlisted flag and refuses every omp record (flag_not_listed), and
-- listing --restore as a flag drops the session-dir check. So only a plain
-- `omp` launch resumes; one started with --model and the like comes back as
-- a shell.
rex.set("resume.trust.omp", {
  command = { "/opt/homebrew/bin/omp", "--restore", rex.match.under("~/.omp/agent/sessions") },
})
