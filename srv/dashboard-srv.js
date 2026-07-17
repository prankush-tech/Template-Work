const cds = require('@sap/cds')

module.exports = cds.service.impl(async function () {
    
  this.before(['CREATE','UPDATE'], 'OktaTokenData', (req) => {
    const { accessTokenExpiresAt } = req.data
    if (accessTokenExpiresAt) {
      const hoursLeft = (new Date(accessTokenExpiresAt) - new Date()) / 36e5
      req.data.tokenStatus = hoursLeft <= 0 ? 'expired'
        : hoursLeft <= 24 ? 'expiringSoon'
        : 'active'
    }
  })
})