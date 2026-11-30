; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.users

class StoreFrontUsersStatisticsData extends JObject {
    f_NAME := JNull
    f_NUMBEROFUSERS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontUsersStatisticsData")
            return
        StoreFrontUsersStatisticsData.f_instance := StoreFrontUsersStatisticsData().jinit_StoreFrontUsersStatisticsData_0()
    }

    initFields_StoreFrontUsersStatisticsData() {
        this.f_NAME := "STOREFRONT_USERS_STATISTICS_NAME"
        this.f_NUMBEROFUSERS := "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
    }
    jinit_StoreFrontUsersStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontUsersStatisticsData()
        return this
    }
    static getInstance_0() {
        return StoreFrontUsersStatisticsData.f_instance
    }
}


