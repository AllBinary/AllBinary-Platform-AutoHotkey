; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class StoreRoleFactory extends JObject {
    f_roles := JNull
    f_subscriberRoles := JNull
    f_wholesaleRoles := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreRoleFactory")
            return
        StoreRoleFactory.f_instance := StoreRoleFactory().jinit_StoreRoleFactory_0()
    }

    initFields_StoreRoleFactory() {
        this.f_roles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_subscriberRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_wholesaleRoles := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return StoreRoleFactory.f_instance
    }
    jinit_StoreRoleFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StoreRoleFactory()
        l_basicUserRoleFactory := BasicUserRoleFactory.getInstance_0()
        this.f_roles.add_1(l_basicUserRoleFactory.f_CUSTOMER)
        this.f_roles.add_1(l_basicUserRoleFactory.f_SUBSCRIBERCUSTOMER)
        this.f_roles.add_1(l_basicUserRoleFactory.f_WHOLESALECUSTOMER)
        this.f_subscriberRoles.add_1(l_basicUserRoleFactory.f_SUBSCRIBERCUSTOMER)
        this.f_wholesaleRoles.add_1(l_basicUserRoleFactory.f_WHOLESALECUSTOMER)
        return this
    }
    getRoles_0() {
        return this.f_roles
    }
    getSubscriberRoles_0() {
        return this.f_subscriberRoles
    }
    getWholesaleRoles_0() {
        return this.f_wholesaleRoles
    }
}


