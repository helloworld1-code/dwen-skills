const codes = { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }

export function escape(text) {
	return String(text).replace(/[&<>"]/g, (letter) => codes[letter])
}
