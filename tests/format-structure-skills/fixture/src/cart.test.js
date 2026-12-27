import test from 'node:test'
import assert from 'node:assert/strict'
import { cartTotal, cartLines } from './cart.js'

test('adds up the cart', () => {
	assert.equal(cartTotal([{ name: 'Rice', price: 52, count: 2 }, { name: 'Eggs', price: 9 }]), '₱113.00')
})

test('lists the lines', () => {
	assert.equal(cartLines([{ name: 'Rice', count: 2 }, { name: 'Eggs' }]), 'Rice x2\nEggs x1')
})
