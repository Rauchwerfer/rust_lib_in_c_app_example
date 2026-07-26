cmake_minimum_required(VERSION 3.20)

project(some_c_app_uses_rust C)

add_executable(some_c_app main.c)

target_include_directories(some_c_app PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
)

if(MSVC)
    target_link_libraries(some_c_app PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/../some_static_rustlib/target/x86_64-pc-windows-msvc/release/some_static_rustlib.lib
        ${CMAKE_CURRENT_SOURCE_DIR}/../some_shared_rustlib/target/x86_64-pc-windows-msvc/release/some_shared_rustlib.dll.lib
    )

    add_custom_command(TARGET some_c_app POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            ${CMAKE_CURRENT_SOURCE_DIR}/../some_shared_rustlib/target/x86_64-pc-windows-msvc/release/some_shared_rustlib.dll
            $<TARGET_FILE_DIR:some_c_app>
    )
else()
    target_link_libraries(some_c_app PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/../some_static_rustlib/target/x86_64-pc-windows-gnu/release/libsome_static_rustlib.a
        ${CMAKE_CURRENT_SOURCE_DIR}/../some_shared_rustlib/target/x86_64-pc-windows-gnu/release/libsome_shared_rustlib.dll.a
    )

    add_custom_command(TARGET some_c_app POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            ${CMAKE_CURRENT_SOURCE_DIR}/../some_shared_rustlib/target/x86_64-pc-windows-gnu/release/some_shared_rustlib.dll
            $<TARGET_FILE_DIR:some_c_app>
    )
endif()