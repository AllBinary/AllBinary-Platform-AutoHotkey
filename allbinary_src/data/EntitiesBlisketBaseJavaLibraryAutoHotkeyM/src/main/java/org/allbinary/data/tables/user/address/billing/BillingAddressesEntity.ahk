; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.address.billing

class BillingAddressesEntity extends StreetAddressesEntity {
    f_TABLENAME := JNull

    initFields_BillingAddressesEntity() {
        this.f_TABLENAME := "billing"
    }
    jinit_BillingAddressesEntity_1(l_userName) {
        this.jinit_StreetAddressesEntity_1(l_userName)
        this.initFields_BillingAddressesEntity()
        this.setTableName_1(this.f_TABLENAME)
        return this
    }
}


