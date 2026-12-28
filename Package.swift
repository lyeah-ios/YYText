// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "YYText",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "YYText", targets: ["YYText"]),
    ],
    targets: [
        // SwiftPM 要求 ObjC target 的公开头文件平铺在 publicHeadersPath 下，且 target 目录内
        // 不允许出现与模块同名头文件 + 兄弟子目录的布局（umbrella header 校验）。
        // 因此公开头通过 include/YYText/ 下的相对符号链接暴露，保持 `#import <YYText/xxx.h>`
        // 与源码目录结构不变；新增公开头时需同步在 include/YYText/ 中添加符号链接。
        .target(
            name: "YYText",
            path: "YYText",
            exclude: ["include"],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("."),
                .headerSearchPath("Component"),
                .headerSearchPath("String"),
                .headerSearchPath("Utility"),
            ]
        ),
    ]
)
