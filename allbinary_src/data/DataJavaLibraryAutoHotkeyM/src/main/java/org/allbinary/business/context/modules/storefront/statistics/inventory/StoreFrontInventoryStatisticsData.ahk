; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.inventory

class StoreFrontInventoryStatisticsData extends JObject {
    f_NAME := JNull
    f_NUMBEROFITEMS := JNull
    f_TOTALVALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontInventoryStatisticsData")
            return
        StoreFrontInventoryStatisticsData.f_instance := StoreFrontInventoryStatisticsData().jinit_StoreFrontInventoryStatisticsData_0()
    }

    initFields_StoreFrontInventoryStatisticsData() {
        this.f_NAME := "STOREFRONT_INVENTORY_STATISTICS_NAME"
        this.f_NUMBEROFITEMS := "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
        this.f_TOTALVALUE := "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
    }
    static getInstance_0() {
        return StoreFrontInventoryStatisticsData.f_instance
    }
    jinit_StoreFrontInventoryStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontInventoryStatisticsData()
        return this
    }
}


