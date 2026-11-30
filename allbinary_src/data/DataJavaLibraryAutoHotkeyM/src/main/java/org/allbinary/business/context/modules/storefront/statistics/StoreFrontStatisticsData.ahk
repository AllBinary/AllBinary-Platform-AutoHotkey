; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics

class StoreFrontStatisticsData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontStatisticsData")
            return
        StoreFrontStatisticsData.f_instance := StoreFrontStatisticsData().jinit_StoreFrontStatisticsData_0()
    }

    initFields_StoreFrontStatisticsData() {
        this.f_NAME := "STOREFRONT_STATISTICS_NAME"
    }
    static getInstance_0() {
        return StoreFrontStatisticsData.f_instance
    }
    jinit_StoreFrontStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontStatisticsData()
        return this
    }
}


