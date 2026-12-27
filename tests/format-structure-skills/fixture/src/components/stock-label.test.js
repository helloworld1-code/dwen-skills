import test from 'node:test'
import assert from 'node:assert/strict'
import { stockLabel } from './stock-label.js'

test('says when nothing is left', () => {
	assert.equal(stockLabel({ name: 'Eggs', count: 0 }), '<p class="stock-label">Eggs: sold out</p>')
})
