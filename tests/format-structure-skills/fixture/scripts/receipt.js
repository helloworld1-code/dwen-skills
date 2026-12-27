// Prints an example receipt. The folder comes from a setting, so that the shop can swap the helpers.
const helpers = process.env.SHOP_HELPERS ?? 'utils'
const { peso } = await import(`../src/${helpers}/money.js`)

console.log(`Rice ${peso(52)}`)
