import { peso } from '../utils/money.js'
import { escape } from '../utils/escape.js'

export function priceTag({ name, price }) {
	return `<p class="price-tag"><span>${escape(name)}</span> <b>${peso(price)}</b></p>`
}
