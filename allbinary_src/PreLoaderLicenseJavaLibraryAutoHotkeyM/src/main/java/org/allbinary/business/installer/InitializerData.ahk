; Generated Code Do Not Modify
; package org.allbinary.business.installer

class InitializerData extends JObject {
    f_DBUSER := JNull
    f_DBPASSWORD := JNull
    f_ADMINJDBCDRIVER := JNull
    f_ADMINSCHEMA := JNull
    f_ADMINSERVER := JNull
    f_ADMINPORT := JNull
    f_CUSTOMERJDBCDRIVER := JNull
    f_CUSTOMERNAME := JNull
    f_CUSTOMERUSERNAME := JNull
    f_CUSTOMERPASSWORD := JNull
    f_CUSTOMERSCHEMA := JNull
    f_CUSTOMERSERVER := JNull
    f_CUSTOMERPORT := JNull
    f_HISTORYJDBCDRIVER := JNull
    f_HISTORYNAME := JNull
    f_HISTORYUSERNAME := JNull
    f_HISTORYPASSWORD := JNull
    f_HISTORYSCHEMA := JNull
    f_HISTORYSERVER := JNull
    f_HISTORYPORT := JNull
    f_LOGJDBCDRIVER := JNull
    f_LOGNAME := JNull
    f_LOGUSERNAME := JNull
    f_LOGPASSWORD := JNull
    f_LOGSCHEMA := JNull
    f_LOGSERVER := JNull
    f_LOGPORT := JNull
    f_INVENTORYJDBCDRIVER := JNull
    f_INVENTORYNAME := JNull
    f_INVENTORYUSERNAME := JNull
    f_INVENTORYPASSWORD := JNull
    f_INVENTORYSCHEMA := JNull
    f_INVENTORYSERVER := JNull
    f_INVENTORYPORT := JNull
    f_STATICPAGESJDBCDRIVER := JNull
    f_STATICPAGESNAME := JNull
    f_STATICPAGESUSERNAME := JNull
    f_STATICPAGESPASSWORD := JNull
    f_STATICPAGESSCHEMA := JNull
    f_STATICPAGESSERVER := JNull
    f_STATICPAGESPORT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InitializerData")
            return
        InitializerData.f_instance := InitializerData().jinit_InitializerData_0()
    }

    initFields_InitializerData() {
        this.f_DBUSER := "DBUSER"
        this.f_DBPASSWORD := "DBPASSWORD"
        this.f_ADMINJDBCDRIVER := "ADMIN_JDBCDRIVER"
        this.f_ADMINSCHEMA := "ADMINSCHEMA"
        this.f_ADMINSERVER := "ADMINSERVER"
        this.f_ADMINPORT := "ADMINPORT"
        this.f_CUSTOMERJDBCDRIVER := "CUSTOMER_JDBCDRIVER"
        this.f_CUSTOMERNAME := "CUSTOMERNAME"
        this.f_CUSTOMERUSERNAME := "CUSTOMERUSERNAME"
        this.f_CUSTOMERPASSWORD := "CUSTOMERPASSWORD"
        this.f_CUSTOMERSCHEMA := "CUSTOMERSCHEMA"
        this.f_CUSTOMERSERVER := "CUSTOMERSERVER"
        this.f_CUSTOMERPORT := "CUSTOMERPORT"
        this.f_HISTORYJDBCDRIVER := "HISTORY_JDBCDRIVER"
        this.f_HISTORYNAME := "HISTORYNAME"
        this.f_HISTORYUSERNAME := "HISTORYUSERNAME"
        this.f_HISTORYPASSWORD := "HISTORYPASSWORD"
        this.f_HISTORYSCHEMA := "HISTORYSCHEMA"
        this.f_HISTORYSERVER := "HISTORYSERVER"
        this.f_HISTORYPORT := "HISTORYPORT"
        this.f_LOGJDBCDRIVER := "LOG_JDBCDRIVER"
        this.f_LOGNAME := "LOGNAME"
        this.f_LOGUSERNAME := "LOGUSERNAME"
        this.f_LOGPASSWORD := "LOGPASSWORD"
        this.f_LOGSCHEMA := "LOGSCHEMA"
        this.f_LOGSERVER := "LOGSERVER"
        this.f_LOGPORT := "LOGPORT"
        this.f_INVENTORYJDBCDRIVER := "INVENTORY_JDBCDRIVER"
        this.f_INVENTORYNAME := "INVENTORYNAME"
        this.f_INVENTORYUSERNAME := "INVENTORYUSERNAME"
        this.f_INVENTORYPASSWORD := "INVENTORYPASSWORD"
        this.f_INVENTORYSCHEMA := "INVENTORYSCHEMA"
        this.f_INVENTORYSERVER := "INVENTORYSERVER"
        this.f_INVENTORYPORT := "INVENTORYPORT"
        this.f_STATICPAGESJDBCDRIVER := "STATICPAGES_JDBCDRIVER"
        this.f_STATICPAGESNAME := "STATICPAGESNAME"
        this.f_STATICPAGESUSERNAME := "STATICPAGESUSERNAME"
        this.f_STATICPAGESPASSWORD := "STATICPAGESPASSWORD"
        this.f_STATICPAGESSCHEMA := "STATICPAGESSCHEMA"
        this.f_STATICPAGESSERVER := "STATICPAGESSERVER"
        this.f_STATICPAGESPORT := "STATICPAGESPORT"
    }

    jinit_InitializerData_0() {
        this.jinit_JObject_0()
        this.initFields_InitializerData()
        return this
    }
    static getInstance_0() {
        return InitializerData.f_instance
    }
    getJdbcDriverSolutionInfo_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        l_stringBuffer.append_1("1. A JDBC driver you specified is not in your classpath.<br/>")
        l_stringBuffer.append_1("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        l_stringBuffer.append_1("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        l_stringBuffer.append_1("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        l_stringBuffer.append_1("2. The JDBC driver you specified does not exit.<br/>")
        l_stringBuffer.append_1("Solution: Get a JDBC driver. <br/>")
        l_stringBuffer.append_1("3. The JDBC driver you specified is not valid.<br/>")
        l_stringBuffer.append_1("Solution: Use a valid JDBC driver.<p/>")
        return l_stringBuffer.toString_0()
    }
}


