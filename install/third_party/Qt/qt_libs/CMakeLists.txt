cmake_minimum_required(VERSION 3.16)
set(CMAKE_CXX_FLAGS "")
set(CMAKE_C_FLAGS "")
set(CMAKE_EXE_LINKERS_FLAGS "")
set(CMAKE_SHARED_LINKER_FLAGS "")
project(Qt-Runtime LANGUAGES NONE)
# 当前子CMake所在目录作为源
set(SRC_QT ${CMAKE_CURRENT_SOURCE_DIR})
# 目标：安装前缀下的 bin/Qt 目录
set(DST_QT_FULL ${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_BINDIR}/third_party/Qt)
# 拷贝 Qt_lib 整个目录
install (CODE "execute_process(COMMAND mkdir -p \"${DST_QT_FULL}\"
COMMAND rsync -ru --copy-links --exclude=\"lost+found\" \"${SRC_QT}\" \"${DST_QT_FULL}/\"
RESULT_VARIABLE RSYNC_RESULT)
if(NOT RSYNC_RESULT EQUAL 0)
message(FATAL_ERROR \"Qt库 rsync同步失败\")
endif()")
