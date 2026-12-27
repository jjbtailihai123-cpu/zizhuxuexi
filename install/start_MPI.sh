#!/bin/bash
 env > full_dump.log
 export MPICH_SMP_COPY_MODE=OFF
 export MPICH_SHM_DISABLE=1
 export MPIDI_POSIX_DISABLE_SHM=1
 export MPICH_NO_LOCAL=1
 export MPICH_CH3_NETMOD=tcp
 ulimit -l 65536
 ulimit -v unlimited
 ulimit -n 65536
 SCRIPT_PATH=$(readlink -f "$0")
 INSTALL_ROOT=$(dirname "$SCRIPT_PATH")
 export INSTALL_ROOT
 env | grep MPICH >> solver_run.log
 source "${INSTALL_ROOT}/bin/setup_env.sh"
 exec > >(tee -a solver_run.log) 2>&1
 echo "====MPI任务启动日志 $(date)===="
 echo "传入全部参数: $*"
 echo "当前工作目录: $PWD"
 echo "当前锁定内存上限(KB): $(ulimit -l)"
 exec mpiexec.hydra "$@"
