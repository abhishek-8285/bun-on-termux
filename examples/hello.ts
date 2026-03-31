// Hello World Example for Bun on Termux

const name = "Termux"
console.log(`👋 Hello from ${name}!`)
console.log(`📦 Bun version: ${Bun.version}`)
console.log(`⚡ TypeScript runs directly - no compilation needed!`)

// Simple math
const numbers = [1, 2, 3, 4, 5]
const doubled = numbers.map(n => n * 2)
console.log(`\n📊 Numbers: ${numbers}`)
console.log(`📊 Doubled: ${doubled}`)

// Async example
async function fetchData() {
    console.log('\n🌐 Fetching data...')
    // Simulated async operation
    await new Promise(resolve => setTimeout(resolve, 100))
    console.log('✅ Done!')
}

await fetchData()
