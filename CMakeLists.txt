cmake_minimum_required(VERSION 3.20)
project(TFS04 CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Boost REQUIRED COMPONENTS filesystem system regex thread)
find_package(OpenSSL REQUIRED)
find_package(ZLIB REQUIRED)
find_package(LibXml2 REQUIRED)
find_package(unofficial-lua REQUIRED)

# gmp y libmariadb no exportan un config de CMake fiable/estable entre
# versiones de vcpkg, así que se localizan con find_library/find_path.
# El toolchain de vcpkg (vcpkg.cmake) ya agrega automáticamente
# installed/<triplet>/include e installed/<triplet>/lib a las rutas de
# búsqueda, por lo que NO hace falta ninguna ruta absoluta a C:/vcpkg.
find_path(GMP_INCLUDE_DIR gmp.h)
find_library(GMP_LIBRARY NAMES gmp mpir)

find_library(MARIADB_CLIENT_LIBRARY NAMES mariadbclient libmariadb)
find_path(MARIADB_INCLUDE_DIR mysql.h PATH_SUFFIXES mysql mariadb)

if(NOT GMP_LIBRARY)
    message(FATAL_ERROR "No se encontro gmp. Instala con: vcpkg install gmp")
endif()

if(NOT MARIADB_CLIENT_LIBRARY)
    message(FATAL_ERROR "No se encontro mariadbclient. Instala con: vcpkg install libmariadb[mariadbclient]")
endif()

file(GLOB SOURCES src/*.cpp)

add_executable(tfs ${SOURCES})

target_include_directories(tfs PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/src
    ${GMP_INCLUDE_DIR}
    ${MARIADB_INCLUDE_DIR}
)

target_link_libraries(tfs PRIVATE
    Boost::filesystem
    Boost::system
    Boost::regex
    Boost::thread
    OpenSSL::SSL
    OpenSSL::Crypto
    ZLIB::ZLIB
    LibXml2::LibXml2
    unofficial::lua::lua
    ${GMP_LIBRARY}
    ${MARIADB_CLIENT_LIBRARY}
)

target_compile_definitions(tfs PRIVATE
    __USE_MYSQL__
    BOOST_BIND_GLOBAL_PLACEHOLDERS
    _CRT_SECURE_NO_WARNINGS
    _WINSOCK_DEPRECATED_NO_WARNINGS
)

if(MSVC)
    target_compile_options(tfs PRIVATE
        /W3
        /bigobj
        /Zc:__cplusplus
    )

    target_compile_definitions(tfs PRIVATE
        _SILENCE_CXX17_CODECVT_HEADER_DEPRECATION_WARNING
    )
endif()
