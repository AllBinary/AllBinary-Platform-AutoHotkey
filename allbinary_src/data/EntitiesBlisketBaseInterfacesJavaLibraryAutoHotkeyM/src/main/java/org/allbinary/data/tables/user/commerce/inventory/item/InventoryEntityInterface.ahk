; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item

class InventoryEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_InventoryEntityInterface_0() {
        return this
    }
    getItem_1(l_id) {
        throw JR.abstractMethod("getItem")
    }
    getItems_1(l_storeFrontInterface) {
        throw JR.abstractMethod("getItems")
    }
    getWeight_1(l_id) {
        throw JR.abstractMethod("getWeight")
    }
    deleteWhere_2(l_key, l_value) {
        throw JR.abstractMethod("deleteWhere")
    }
    insert_1(l_values) {
        throw JR.abstractMethod("insert")
    }
    update_1(l_updatedValues) {
        throw JR.abstractMethod("update")
    }
}


