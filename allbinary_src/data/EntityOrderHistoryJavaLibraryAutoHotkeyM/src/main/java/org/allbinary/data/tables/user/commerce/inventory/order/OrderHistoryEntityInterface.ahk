; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.order

class OrderHistoryEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_OrderHistoryEntityInterface_0() {
        return this
    }
    insert_2(l_userName, l_order) {
        throw JR.abstractMethod("insert")
    }
    setStatus_2(l_orderId, l_status) {
        throw JR.abstractMethod("setStatus")
    }
    setPaymentMethod_2(l_orderId, l_status) {
        throw JR.abstractMethod("setPaymentMethod")
    }
    getStoreOrders_1(l_storeFrontInterface) {
        throw JR.abstractMethod("getStoreOrders")
    }
    getOrders_1(l_userName) {
        throw JR.abstractMethod("getOrders")
    }
    getOrders_3(l_status, l_fromDate, l_toDate) {
        throw JR.abstractMethod("getOrders")
    }
    getOrder_1(l_id) {
        throw JR.abstractMethod("getOrder")
    }
    update_2(l_whereHashMap, l_orderHashMap) {
        throw JR.abstractMethod("update")
    }
}


