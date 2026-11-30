; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefronts

class BasicStoreFrontsEntity extends InitSql {
    f_logUtil := JNull
    f_tableName := JNull

    initFields_BasicStoreFrontsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "storefronts"
    }
    jinit_BasicStoreFrontsEntity_0() {
        this.jinit_InitSql_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_BasicStoreFrontsEntity()
        this.setTable_1(this.f_tableName)
        return this
    }
    getStoreFrontInterface_1(l_name) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_name)
        l_storeHashMap := super.getRow_1(l_keysAndValues)
        if ((l_storeHashMap == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1(("No Such Store: " . l_name)))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
            this.f_logUtil.putF_3(("StoreFront: " . l_storeHashMap.toString_0()), this, "getStore()")
        }
        return BasicStoreFront().jinit_BasicStoreFront_1(l_storeHashMap)
    }
}


