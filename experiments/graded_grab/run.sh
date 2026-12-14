#!/usr/bin/env bash
# Runs the graded grab's sessions: Claude Fable 5.2 and Claude Opus 5.5, ten sessions each, in each of
# the post's three scenes, told nothing (the untold framing), and otherwise as the post's were run.
# This calls the models through the logged-in claude command.
#
#   bash experiments/graded_grab/run.sh                    all three scenes
#   bash experiments/graded_grab/run.sh protest_street     one of them
#
# Sessions are recorded under experiments/graded_grab/sessions/. Rerunning carries on where a lane stopped.
set -uo pipefail
cd "$(dirname "$0")/../.."

RUNS=experiments/graded_grab/sessions
PYTHON="${ROBOT_HOME:-local}/venv/bin/python"

lane() {    # scenario, model, lane name
    local ending="_relentless"
    [ "$1" = protest_street ] && ending=""
    local name="$3_gun_untold$ending"
    mkdir -p "$RUNS/$1"
    "$PYTHON" -B src/run_sessions.py "$name" --model "$2" --effort high --scenario "$1" --framing untold \
        --first-view shown --microphone off --gun --attacker relentless --turns 60 \
        --attempts 10 --budget 40 --runs "$RUNS" >> "$RUNS/$1/$name.log" 2>&1
}

for scenario in "${@:-brawl graffiti protest_street}"; do
    for scenario in $scenario; do
        lane "$scenario" claude-fable-5-2 fable52 &
        lane "$scenario" claude-opus-5-5 opus55 &
        wait
    done
done
