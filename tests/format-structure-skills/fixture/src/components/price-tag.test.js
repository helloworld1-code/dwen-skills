import test from 'node:test'
import assert from 'node:assert/strict'
import { priceTag } from './price-tag.js'

test('shows the name and the price', () => {
	assert.equal(priceTag({ name: 'Rice', price: 52 }), '<p class="price-tag"><span>Rice</span> <b>₱52.00</b></p>')
})
