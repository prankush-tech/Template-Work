using my.dashboard as db from '../db/schema';

service DashboardService {
  @readonly
  entity OktaTokenData as projection on db.OktaTokenData;
}