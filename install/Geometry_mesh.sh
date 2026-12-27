#!/bin/bash
SCRIPT_PATH=$(readlink -f  "$0")
INSTALL_ROOT=$(dirname "$SCRIPT_PATH")
INI_FILE="${INSTALL_ROOT}/working_folder.ini"
read_ini_value()
{
	local ini_file="$1"
	local section="$2"
	local key="$3"
	awk -F '=' -v sec="${section}" -v k="${key}" '
	/^\[/ {
		line=$0
		gsub(/^[ \t]*\[/,"",line)
		gsub(/\][ \t\r]*$/,"",line)
		if(line == sec){
			flag=1
		}else{
			flag=0
		}
		next
	}
	flag==1 {
	    gsub(/^[ \t\r]+|[ \t\r]+$/, "", $1);
	    if ($1 == k) {
	        gsub(/^[ \t\r]+/, "", $2);
	        sub(/#.*/,"",$2);
	        gsub(/[ \t\r]+$/,"",$2);
	        print $2;
	        exit
	    }
	}' "${ini_file}"
}
WORK_DIR=$(read_ini_value "${INI_FILE}" "PathSetting" "WorkDir")
if [[ -z "${WORK_DIR}" || ! -d "${WORK_DIR}" ]];then
WORK_DIR="${INSTALL_ROOT}"
fi
cd "${WORK_DIR}" || exit
export SALOME_USER_WORKSPACE="${WORK_DIR}"
  export INSTALL_ROOT
 source "${INSTALL_ROOT}/bin/setup_env.sh"
 