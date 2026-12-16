#!/usr/bin/env bash
set -euo pipefail

exec java @user_jvm_args.txt @libraries/net/neoforged/neoforge/21.1.268/unix_args.txt nogui