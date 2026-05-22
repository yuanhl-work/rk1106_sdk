cmake_minimum_required(VERSION 3.5.1)

project(rockauto)

if(CMAKE_SIZEOF_VOID_P EQUAL 8)
set (TARGET_LIB_ARCH lib64)
else()
set (TARGET_LIB_ARCH lib)
endif()

set(ROCKAUTO_LIB_DIR librockauto/rockauto-${TARGET_SOC}-Linux)
set(ROCKAUTO_DATA_DIR models/rockauto_data_${TARGET_SOC})

install(DIRECTORY ${ROCKAUTO_LIB_DIR}/include/ DESTINATION include/rockauto)
install(DIRECTORY ${ROCKAUTO_LIB_DIR}/${TARGET_LIB_ARCH}/ DESTINATION lib)

install(DIRECTORY ${ROCKAUTO_DATA_DIR}/ DESTINATION lib)