; Generated Code Do Not Modify
; package org.allbinary.data.tables.generator

class IdGeneratorEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_IdGeneratorEntityInterface_0() {
        return this
    }
    get_1(l_name) {
        throw JR.abstractMethod("get")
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


