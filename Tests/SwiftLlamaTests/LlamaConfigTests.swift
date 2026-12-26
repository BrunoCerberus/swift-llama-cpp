//
//  LlamaConfigTests.swift
//  swift-llama-cpp
//

import Testing
@testable import SwiftLlama

@Suite
struct LlamaConfigTests {

    @Test("Default thread counts preserve single-thread decode behavior")
    func testDefaultThreadCounts() {
        let config = LlamaConfig(batchSize: 512, maxTokenCount: 8192, useGPU: true)
        #expect(config.nThreads == 1)
        #expect(config.nThreadsBatch == 1)
        #expect(config.batchSize == 512)
        #expect(config.maxTokenCount == 8192)
        #expect(config.useGPU == true)
    }

    @Test("Explicit thread counts are carried through")
    func testExplicitThreadCounts() {
        let config = LlamaConfig(
            batchSize: 512,
            maxTokenCount: 8192,
            useGPU: false,
            nThreads: 3,
            nThreadsBatch: 6
        )
        #expect(config.nThreads == 3)
        #expect(config.nThreadsBatch == 6)
        #expect(config.useGPU == false)
    }

    @Test("Equality distinguishes configurations by thread counts")
    func testEqualityIncludesThreadCounts() {
        let base = LlamaConfig(batchSize: 512, maxTokenCount: 8192, useGPU: true)
        let same = LlamaConfig(batchSize: 512, maxTokenCount: 8192, useGPU: true)
        let multithreaded = LlamaConfig(
            batchSize: 512,
            maxTokenCount: 8192,
            useGPU: true,
            nThreads: 4,
            nThreadsBatch: 4
        )
        #expect(base == same)
        #expect(base != multithreaded)
    }
}
