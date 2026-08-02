cmake_minimum_required(VERSION 3.16)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

project(plasmoid-counter)

find_package(ECM 6.0.0 REQUIRED NO_MODULE)
set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} ${ECM_MODULE_PATH})

include(KDEInstallDirs)
include(KDECMakeSettings)
include(KDECompilerSettings NO_POLICY_SCOPE)
include(ECMQmlModule)

find_package(Qt6 REQUIRED COMPONENTS
    Core
    Qml
)

find_package(KF6 REQUIRED COMPONENTS
    Config
    CoreAddons
    I18n
)

find_package(Plasma REQUIRED)

plasma_install_package(package site.someones.qml_cpp_boilerplate_counter)

add_definitions(-DTRANSLATION_DOMAIN=\"plasma_applet_site.someones.qml_cpp_boilerplate_counter\")

ecm_add_qml_module(counterplugin
    URI "site.someones.qml_cpp_boilerplate_counter"
    GENERATE_PLUGIN_SOURCE
)

target_sources(counterplugin PRIVATE
   plugin/counter.h
   plugin/counter.cpp
)

target_include_directories(counterplugin PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/plugin"
)

target_link_libraries(counterplugin
    PRIVATE
    Qt6::Core
    Qt6::Qml
    KF6::ConfigCore
    KF6::CoreAddons
    KF6::I18n
    Plasma::Plasma
)

ecm_finalize_qml_module(counterplugin)

install(TARGETS counterplugin DESTINATION ${KDE_INSTALL_QMLDIR}/site/someones/qml_cpp_boilerplate_counter)

