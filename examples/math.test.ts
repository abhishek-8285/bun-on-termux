// Test Example for Bun
// Run: bun test math.test.ts

import { describe, it, expect } from 'bun:test'

describe('Math Operations', () => {
    it('adds numbers correctly', () => {
        expect(1 + 1).toBe(2)
        expect(2 + 2).toBe(4)
        expect(-1 + 1).toBe(0)
    })

    it('subtracts numbers correctly', () => {
        expect(5 - 3).toBe(2)
        expect(10 - 5).toBe(5)
    })

    it('multiplies numbers correctly', () => {
        expect(2 * 3).toBe(6)
        expect(5 * 5).toBe(25)
    })

    it('divides numbers correctly', () => {
        expect(10 / 2).toBe(5)
        expect(9 / 3).toBe(3)
    })
})

describe('String Operations', () => {
    it('converts to uppercase', () => {
        expect('hello'.toUpperCase()).toBe('HELLO')
        expect('world'.toUpperCase()).toBe('WORLD')
    })

    it('converts to lowercase', () => {
        expect('HELLO'.toLowerCase()).toBe('hello')
        expect('WORLD'.toLowerCase()).toBe('world')
    })

    it('concatenates strings', () => {
        expect('Hello' + ' ' + 'World').toBe('Hello World')
    })
})

describe('Array Operations', () => {
    it('maps array values', () => {
        expect([1, 2, 3].map(x => x * 2)).toEqual([2, 4, 6])
    })

    it('filters array values', () => {
        expect([1, 2, 3, 4].filter(x => x % 2 === 0)).toEqual([2, 4])
    })

    it('reduces array values', () => {
        expect([1, 2, 3, 4].reduce((a, b) => a + b, 0)).toBe(10)
    })
})

describe('Async Operations', () => {
    it('handles promises', async () => {
        const result = await Promise.resolve('done')
        expect(result).toBe('done')
    })

    it('handles timeouts', async () => {
        const start = Date.now()
        await new Promise(resolve => setTimeout(resolve, 10))
        const elapsed = Date.now() - start
        expect(elapsed).toBeGreaterThanOrEqual(10)
    })
})

console.log('✅ All tests defined!')
