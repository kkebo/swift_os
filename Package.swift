// swift-tools-version: 6.5

import PackageDescription

let package = Package(
    name: "swift_os",
    defaultSwiftSettings: [
        .enableExperimentalFeature("Lifetimes"),
        .enableExperimentalFeature("Extern"),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("InferIsolatedConformances"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableUpcomingFeature("ImmutableWeakCaptures"),
        .strictMemorySafety(),
        .treatAllWarnings(as: .error),
        .treatWarning("HeapAllocation", as: .error),
    ],
    defaultCSettings: [
        .enableWarning("all"),
        .enableWarning("extra"),
        .treatAllWarnings(as: .error),
    ],
    products: [
        .executable(name: "Kernel", targets: ["Kernel"])
    ],
    traits: [
        .default(enabledTraits: ["RASPI4"]),
        .trait(name: "RASPI4", enabledTraits: ["RASPI"]),
        .trait(name: "RASPI3", enabledTraits: ["RASPI"]),
        .trait(name: "RASPI2", enabledTraits: ["RASPI"]),
        .trait(name: "RASPI1", enabledTraits: ["RASPI"]),
        .trait(name: "RASPI"),
    ],
    targets: [
        .executableTarget(
            name: "Kernel",
            dependencies: [
                .target(name: "Boot"),
                .target(name: "EarlyKernelCore"),
                .target(name: "EarlyArchAArch64"),
                .target(name: "KernelCore"),
                .target(name: "KernLibc"),
                .target(name: "EmbeddedPlatform"),
                .target(name: "AsmSupport"),
                .target(name: "ArchAArch64"),
                .target(name: "RaspberryPi", condition: .when(traits: ["RASPI"])),
            ],
        ),
        .target(
            name: "EarlyKernelCore",
            dependencies: [
                .target(name: "LinkerSupport")
            ],
            swiftSettings: [
                .defaults,
                .unsafeFlags(["-Xcc", "-mno-unaligned-access"]),
            ],
        ),
        .target(
            name: "KernelCore",
            dependencies: [
                .target(name: "Hardware")
            ],
        ),
        .target(
            name: "ArchAArch64",
            dependencies: [
                .target(name: "AsmSupport"),
                .target(name: "Hardware"),
            ],
            swiftSettings: [
                .defaults,
                .enableExperimentalFeature("Volatile"),
            ],
        ),
        .target(
            name: "EarlyArchAArch64",
            dependencies: [
                .target(name: "AsmSupport"),
                .target(name: "LinkerSupport"),
            ],
            swiftSettings: [
                .defaults,
                .unsafeFlags(["-Xcc", "-mno-unaligned-access"]),
            ],
        ),
        .target(
            name: "Hardware",
            swiftSettings: [
                .defaults,
                .enableExperimentalFeature("Volatile"),
            ],
        ),
        .target(name: "LibcHeader"),
        .target(name: "KernLibc", dependencies: [.target(name: "LibcHeader")]),
        .target(name: "EmbeddedPlatform"),
        .target(
            name: "RaspberryPi",
            dependencies: [
                .target(name: "Hardware"),
                .target(name: "AsmSupport"),
                .target(name: "LinkerSupport"),
                .target(name: "ArchAArch64"),
            ],
            swiftSettings: [
                .defaults,
                .enableExperimentalFeature("Volatile"),
            ],
        ),
        .target(name: "LinkerSupport"),
        .target(name: "Boot"),
        .target(name: "AsmSupport"),
        .target(name: "AppLibc", dependencies: [.target(name: "LibcHeader")]),
    ],
)
