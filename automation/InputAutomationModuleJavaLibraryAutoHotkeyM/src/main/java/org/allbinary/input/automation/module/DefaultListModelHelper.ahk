; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class DefaultListModelHelper extends JObject {
    f_defaultListModel := JNull
    f_vector := JNull

    initFields_DefaultListModelHelper() {
    }
    jinit_DefaultListModelHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DefaultListModelHelper()
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_defaultListModel := DefaultListModel().jinit_DefaultListModel_0()
        return this
    }
    initDefaultModelList_0() {
        this.f_defaultListModel := DefaultListModel().jinit_DefaultListModel_0()
        l_size := this.f_vector.size_0()
        l_index := 0
        jforN67598 := true
        while ((jforN67598 ? (jforN67598 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_moduleName := this.f_vector.get_1(l_index)
            this.f_defaultListModel.addElement_1(l_moduleName)
        }
    }
    getListModel_0() {
        return this.f_defaultListModel
    }
    add_1(l_string) {
        this.f_vector.add_1(l_string)
    }
    remove_1(l_string) {
        this.f_vector.remove_1(l_string)
    }
}


