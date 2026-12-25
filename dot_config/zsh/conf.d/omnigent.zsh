# Accept OpenCode releases newer than the range Omnigent has validated.
# Omnigent strips unlisted variables on the way to its runners, so name it in the
# passthrough too. `omnigent host enable` copies both into the service it writes.
export OMNIGENT_OPENCODE_SKIP_VERSION_CHECK=1
# AGY_CLI_AUTO_COMPACT_OVERRIDE is set in agy.zsh.
for _name in OMNIGENT_OPENCODE_SKIP_VERSION_CHECK AGY_CLI_AUTO_COMPACT_OVERRIDE; do
  if [[ ",${OMNIGENT_RUNNER_ENV_PASSTHROUGH:-}," != *,${_name},* ]]; then
    export OMNIGENT_RUNNER_ENV_PASSTHROUGH="${OMNIGENT_RUNNER_ENV_PASSTHROUGH:+${OMNIGENT_RUNNER_ENV_PASSTHROUGH},}${_name}"
  fi
done
unset _name
