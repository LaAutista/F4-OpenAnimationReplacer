-- Linux/xmake build of Open Animation Replacer for Fallout 4. Mirrors CMakeLists.txt and
-- extern/commonlibf4/CMakeLists.txt, which stay the reference on Windows.
set_project("OpenAnimationReplacer")
set_version("1.1.15")
set_license("GPL-3.0-or-later")
set_languages("c++23")
add_rules("mode.release", "mode.releasedbg")
add_defines("COMMONLIB_RUNTIMECOUNT=3", "NOMINMAX", "WIN32_LEAN_AND_MEAN", "_UNICODE", "UNICODE")
add_cxflags("/utf-8", "/EHsc", "/permissive-", "/bigobj")

add_requires("spdlog v1.16.0", { configs = { header_only = false, wchar = true, std_format = true } })
add_requires("nlohmann_json", "minhook")
add_requires("fmt", { configs = { header_only = true } })
add_requires("imgui", { configs = { dx11 = true, win32 = true } })

target("commonlib-shared")
    set_kind("static")
    add_packages("spdlog", { public = true })
    add_files("extern/commonlibf4/lib/commonlib-shared/src/**.cpp")
    add_includedirs("extern/commonlibf4/lib/commonlib-shared/include", { public = true })
    set_pcxxheader("extern/commonlibf4/lib/commonlib-shared/src/REX/PCH.h")
    add_syslinks("advapi32", "bcrypt", "d3d11", "d3dcompiler", "dbghelp", "dxgi", "ole32", "shell32", "user32",
        "version", "ws2_32", { public = true })

target("commonlibf4")
    set_kind("static")
    add_deps("commonlib-shared", { public = true })
    add_files("extern/commonlibf4/src/**.cpp")
    add_includedirs("extern/commonlibf4/include", { public = true })
    set_pcxxheader("extern/commonlibf4/include/F4SE/Impl/PCH.h")

target("OpenAnimationReplacer")
    set_kind("shared")
    add_deps("commonlibf4")
    add_packages("nlohmann_json", "minhook", "imgui", "fmt")
    add_files("src/**.cpp")
    add_includedirs("src")
    set_pcxxheader("src/PCH.h")
    add_defines("OAR_VERSION_MAJOR=1", "OAR_VERSION_MINOR=1", "OAR_VERSION_PATCH=15",
        "_CRT_SECURE_NO_WARNINGS", "IMGUI_DISABLE_OBSOLETE_FUNCTIONS", "OAR_EXPORTS")
