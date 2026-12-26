//
//  LlamaConfig.swift
//  LlamaSwift
//
//  Created by Piotr Gorzelany on 05/11/2024.
//

public struct LlamaConfig: Equatable, Sendable {
    public let batchSize: UInt32
    public let maxTokenCount: UInt32
    public let useGPU: Bool

    /// CPU threads used for token decode. Defaults to 1, matching the previous
    /// hardcoded behavior (fewer threads measured faster for decode).
    public let nThreads: Int32

    /// CPU threads used for batched prompt prefill. Defaults to 1.
    public let nThreadsBatch: Int32

    public init(
        batchSize: UInt32,
        maxTokenCount: UInt32,
        useGPU: Bool = true,
        nThreads: Int32 = 1,
        nThreadsBatch: Int32 = 1
    ) {
        self.batchSize = batchSize
        self.maxTokenCount = maxTokenCount
        self.useGPU = useGPU
        self.nThreads = nThreads
        self.nThreadsBatch = nThreadsBatch
    }
}
