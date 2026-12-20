set(QC_EYES_SRC
	qc_eyes.cpp
	qc_eyes.rc
	qc_eyesdlg.cpp
	stdafx.cpp
)

add_executable(qc_eyes ${QC_EYES_SRC})

set_exe_entry(qc_eyes)