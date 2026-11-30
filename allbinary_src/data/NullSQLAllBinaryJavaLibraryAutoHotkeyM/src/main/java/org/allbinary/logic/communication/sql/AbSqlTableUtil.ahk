; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlTableUtil extends JObject {
    f_TABLE_LABEL := JNull
    f_stringUtil := JNull
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_sqlStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbSqlTableUtil")
            return
        AbSqlTableUtil.f_instance := AbSqlTableUtil().jinit_AbSqlTableUtil_0()
    }

    initFields_AbSqlTableUtil() {
        this.f_TABLE_LABEL := "Table: "
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_sqlStrings := SqlStrings.getInstance_0()
    }

    jinit_AbSqlTableUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AbSqlTableUtil()
        return this
    }
    static getInstance_0() {
        return AbSqlTableUtil.f_instance
    }
    backupTable_1(l_abSqlTable) {
        l_tableName := l_abSqlTable.getTableName_0()
        return ((this.f_TABLE_LABEL . l_tableName) . " Backup Failed")
    }
    restoreTable_2(l_abSqlTable, l_portion) {
        l_tableName := l_abSqlTable.getTableName_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_TABLE_LABEL)
        l_stringBuffer.append_1(l_tableName)
        l_stringBuffer.append_1(" Restoration Failed")
        return l_stringBuffer.toString_0()
    }
}


