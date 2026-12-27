#!/bin/bash
 export PATH=/home/user/热防护预示不确定分析软件(新基线)/Linux-version-20261223/install/bin:/home/user/热防护预示不确定分析软件(新基线)/Linux-version-20261223/install/third_party/mpich/bin:$PATH
 export LD_LIBRARY_PATH=/home/user/热防护预示不确定分析软件(新基线)/Linux-version-20261223/install/third_party/Qt/qt_libs:$LD_LIBRARY_PATH
 export LD_LIBRARY_PATH=/home/user/热防护预示不确定分析软件(新基线)/Linux-version-20261223/install/third_party/Qt/qt_libs/platforms:$LD_LIBRARY_PATH
 export LD_LIBRARY_PATH=/home/user/热防护预示不确定分析软件(新基线)/Linux-version-20261223/install/third_party/gmsh:$LD_LIBRARY_PATH
 export MPICH_SMP_COPY_MODE=OFF
 export MPICH_SHM_DISABLE=1
 export MPIDI_POSIX_DISABLE_SHM=1
 export MPICH_NO_LOCAL=1
 export MPICH_CH3_NETMOD=tcp
 export MPICH_INTERFACE_HOSTNAME=127.0.0.1
