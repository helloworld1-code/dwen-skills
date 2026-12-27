import { escape } from '../utils/escape.js'

export function stockLabel({ name, count }) {
	return `<p class="stock-label">${escape(name)}: ${count > 0 ? `${count} left` : 'sold out'}</p>`
}
