add_compile_definitions(TIER1_STATIC_LIB)

set(TIER1_SRC
	bitbuf.cpp
	byteswap.cpp
	characterset.cpp
	checksum_crc.cpp
	checksum_md5.cpp
	convar.cpp
	datamanager.cpp
	diff.cpp
	generichash.cpp
	interface.cpp
	jobthread.cpp
	keyvalues.cpp
	mempool.cpp
	memstack.cpp
	netadr.cpp
	processor_detect.cpp
	rangecheckedvar.cpp
	stringpool.cpp
	strtools.cpp
	tier1.cpp
	tokenreader.cpp
	utlbuffer.cpp
	utlstring.cpp
	utlsymbol.cpp
	xboxstubs.cpp
)

add_library(tier1 ${TIER1_SRC})