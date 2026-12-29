import Foundation

public struct RegistryLockfile: Codable, Equatable {
    public typealias Lockfile = [String: SourceData]

    public struct PackageData: Codable, Equatable {
        public var hash: String?
        public var version: PackageVersion

        public init(hash: String? = nil, version: PackageVersion) {
            self.hash = hash
            self.version = version
        }

    }

    @frozen
    public enum SourceType: String, Codable {
        case api
        case gitRepo
        case git
        case local
        case published
    }

    public struct SourceData: Codable, Equatable {
        public var type: SourceType
        public var ref: String?
        public var packages: [String: PackageData]

        public init(type: SourceType, ref: String? = nil, packages: [String: PackageData]) {
            self.type = type
            self.ref = ref
            self.packages = packages
        }
    }

    public var packagesBySource: Lockfile

    public init(packagesBySource: Lockfile) {
        self.packagesBySource = packagesBySource
    }
}
