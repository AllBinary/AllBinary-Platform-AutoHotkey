; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.address.shipping

class ShippingAddressesEntity extends StreetAddressesEntity {
    f_TABLENAME := JNull

    initFields_ShippingAddressesEntity() {
        this.f_TABLENAME := "shipping"
    }
    jinit_ShippingAddressesEntity_1(l_userName) {
        this.jinit_StreetAddressesEntity_1(l_userName)
        this.initFields_ShippingAddressesEntity()
        this.setTableName_1(this.f_TABLENAME)
        return this
    }
}


