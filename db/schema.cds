using {
    cuid,
    managed
} from '@sap/cds/common';

namespace my.dashboard;


entity OktaTokenData : cuid, managed {

    subscriptionId        : String(100)  @mandatory  @title: 'SubscriptionID';
    customerId            : String(100)  @mandatory  @title: 'CustomerID';
    thirdPartyId          : String(100)  @mandatory  @title: 'ThirdPartyID';
    accessTokenExpiresAt  : Timestamp    @mandatory  @title: 'AccessTokenExpiry';
    accessTokenLastUsedAt : Timestamp    @title: 'AccessTokenLastUsed';  
    refreshTokenExpiresAt : Timestamp    @title: 'RefreshTokenExpiry';
    refreshTokenLastUsedAt: Timestamp    @title: 'RefreshTokenLastUsed';
    acessTokenStatus      : String(20)   @title: 'AccessTokenStatus';
    refreshTokenStatus    : String(20)   @title: 'RefreshTokenStatus';

}


