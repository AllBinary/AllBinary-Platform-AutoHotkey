; Generated Code Do Not Modify
; package org.allbinary.data.tables.workflow

class WorkFlowEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_WorkFlowEntityInterface_0() {
        return this
    }
    get_1(l_storeName) {
        throw JR.abstractMethod("get")
    }
    get_2(l_name, l_storeName) {
        throw JR.abstractMethod("get")
    }
    delete_2(l_name, l_storeName) {
        throw JR.abstractMethod("delete")
    }
    insert_1(l_values) {
        throw JR.abstractMethod("insert")
    }
    update_1(l_updatedValues) {
        throw JR.abstractMethod("update")
    }
}


