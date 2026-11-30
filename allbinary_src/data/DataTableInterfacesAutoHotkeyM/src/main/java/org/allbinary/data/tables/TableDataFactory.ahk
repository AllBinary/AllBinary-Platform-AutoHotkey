; Generated Code Do Not Modify
; package org.allbinary.data.tables

class TableDataFactory extends JObject {
    f_INTEGER_MAX_VALUE_STRING := JNull
    f_ZERO_STRING := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TableDataFactory")
            return
        TableDataFactory.f_instance := TableDataFactory().jinit_TableDataFactory_0()
    }

    initFields_TableDataFactory() {
        this.f_INTEGER_MAX_VALUE_STRING := JInteger.toString_1(JInteger.f_MAX_VALUE)
        this.f_ZERO_STRING := CommonPhoneStrings.getInstance_0().f_ZERO
    }

    jinit_TableDataFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TableDataFactory()
        return this
    }
    static getInstance_0() {
        return TableDataFactory.f_instance
    }
}


