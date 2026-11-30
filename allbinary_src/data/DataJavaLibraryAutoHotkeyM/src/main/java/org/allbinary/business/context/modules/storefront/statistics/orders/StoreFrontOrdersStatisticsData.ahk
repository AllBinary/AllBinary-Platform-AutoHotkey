; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.orders

class StoreFrontOrdersStatisticsData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontOrdersStatisticsData")
            return
        StoreFrontOrdersStatisticsData.f_instance := StoreFrontOrdersStatisticsData().jinit_StoreFrontOrdersStatisticsData_0()
    }

    initFields_StoreFrontOrdersStatisticsData() {
        this.f_NAME := "STOREFRONT_ORDERS_STATISTICS_NAME"
    }
    static getInstance_0() {
        return StoreFrontOrdersStatisticsData.f_instance
    }
    jinit_StoreFrontOrdersStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontOrdersStatisticsData()
        return this
    }
}


