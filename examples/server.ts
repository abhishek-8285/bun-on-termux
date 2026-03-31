// Web Server Example with Hono
// Run: bun add hono
// Then: bun run server.ts

import { Hono } from 'hono'

const app = new Hono()

// Home route
app.get('/', (c) => {
    return c.json({
        message: 'Welcome to Bun + Hono on Termux!',
        timestamp: new Date().toISOString(),
        runtime: 'Bun',
        version: Bun.version
    })
})

// API route
app.get('/api/users', (c) => {
    return c.json({
        users: [
            { id: 1, name: 'Alice', email: 'alice@example.com' },
            { id: 2, name: 'Bob', email: 'bob@example.com' },
            { id: 3, name: 'Charlie', email: 'charlie@example.com' }
        ]
    })
})

// Health check
app.get('/api/health', (c) => {
    return c.json({ status: 'ok', uptime: process.uptime() })
})

// Start server
const port = 3000
console.log(`🚀 Server starting on http://localhost:${port}`)
console.log(`📝 Endpoints:`)
console.log(`   GET /           - Welcome message`)
console.log(`   GET /api/users  - User list`)
console.log(`   GET /api/health - Health check`)

app.fire({ port })
