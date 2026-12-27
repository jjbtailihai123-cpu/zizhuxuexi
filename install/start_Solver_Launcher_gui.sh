#!/bin/bash
 SCRIPT_PATH=$(readlink -f "$0")
 INSTALL_ROOT=$(dirname "$SCRIPT_PATH")
 export INSTALL_ROOT
 source "${INSTALL_ROOT}/bin/setup_env.sh"
 exec "Solver_Launcher"
