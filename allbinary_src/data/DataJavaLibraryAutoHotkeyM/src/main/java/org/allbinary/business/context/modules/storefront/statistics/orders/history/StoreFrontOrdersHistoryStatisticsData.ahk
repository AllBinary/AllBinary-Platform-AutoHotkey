; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.orders.history

class StoreFrontOrdersHistoryStatisticsData extends JObject {
    f_NAME := JNull
    f_NUMBEROFORDERS := JNull
    f_SUBTOTAL := JNull
    f_SHIPPINGCOST := JNull
    f_TAXES := JNull
    f_TOTAL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontOrdersHistoryStatisticsData")
            return
        StoreFrontOrdersHistoryStatisticsData.f_instance := StoreFrontOrdersHistoryStatisticsData().jinit_StoreFrontOrdersHistoryStatisticsData_0()
    }

    initFields_StoreFrontOrdersHistoryStatisticsData() {
        this.f_NAME := "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
        this.f_NUMBEROFORDERS := "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"
        this.f_SUBTOTAL := "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"
        this.f_SHIPPINGCOST := "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"
        this.f_TAXES := "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
        this.f_TOTAL := "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
    }
    static getInstance_0() {
        return StoreFrontOrdersHistoryStatisticsData.f_instance
    }
    jinit_StoreFrontOrdersHistoryStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontOrdersHistoryStatisticsData()
        return this
    }
}


