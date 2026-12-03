; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.order

class OrderItemsEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_OrderItemsEntityInterface_0() {
        return this
    }
    setStatus_3(l_orderId, l_groupId, l_status) {
        throw JR.abstractMethod("setStatus")
    }
    isEverythingShipped_1(l_orderId) {
        throw JR.abstractMethod("isEverythingShipped")
    }
    getBasketReview_1(l_orderId) {
        throw JR.abstractMethod("getBasketReview")
    }
    insert_2(l_userName, l_order) {
        throw JR.abstractMethod("insert")
    }
    insert_1(l_values) {
        throw JR.abstractMethod("insert")
    }
}


