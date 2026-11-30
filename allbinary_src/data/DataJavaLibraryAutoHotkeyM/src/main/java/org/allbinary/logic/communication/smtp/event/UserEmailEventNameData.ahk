; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event

class UserEmailEventNameData extends JObject {
    f_eventNameId := 0
    f_eventHandlerName := JNull
    static f_userNameEvenNameHashMap := JNull
    static f_nextId := 0
    static f_INSTALLER := JNull
    static f_EXCEPTION := JNull
    static f_LOGGEDEXCEPTION := JNull
    static f_ERROR := JNull
    static f_OUTOFMEMORY := JNull
    static f_ADMINGENERATINGSTATICPAGES := JNull
    static f_STOREERROROCCURRED := JNull
    static f_STOREOUTOFMEMORY := JNull
    static f_STORECREATED := JNull
    static f_STOREOPENED := JNull
    static f_STORECLOSED := JNull
    static f_STOREGENERATINGSTATICPAGES := JNull
    static f_PRODUCTISOUT := JNull
    static f_PRODUCTISAVAILABLE := JNull
    static f_PRODUCTISOLD := JNull
    static f_PRODUCTISONSALE := JNull
    static f_PRODUCTSALEISOVER := JNull
    static f_ORDERPREPROCESSING := JNull
    static f_ORDERPROCESSING := JNull
    static f_ORDERCANCELLED := JNull
    static f_ORDERPARTIALLYSHIPPED := JNull
    static f_ORDERSHIPPED := JNull
    static f_QUOTEREQUEST := JNull
    static f_NEWPASSWORD := JNull

    static __New() {
        if (this.Prototype.__Class != "UserEmailEventNameData")
            return
        UserEmailEventNameData.f_userNameEvenNameHashMap := StdUtil.getInstance_0().createHashMap_0()
        UserEmailEventNameData.f_INSTALLER := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Installer")
        UserEmailEventNameData.f_EXCEPTION := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Exception")
        UserEmailEventNameData.f_LOGGEDEXCEPTION := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Logged Exception")
        UserEmailEventNameData.f_ERROR := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Error")
        UserEmailEventNameData.f_OUTOFMEMORY := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Out Of Memory Error")
        UserEmailEventNameData.f_ADMINGENERATINGSTATICPAGES := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Admin Generating Static Pages")
        UserEmailEventNameData.f_STOREERROROCCURRED := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Error Occurred")
        UserEmailEventNameData.f_STOREOUTOFMEMORY := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Out Of Memory Error")
        UserEmailEventNameData.f_STORECREATED := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Created")
        UserEmailEventNameData.f_STOREOPENED := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Opened")
        UserEmailEventNameData.f_STORECLOSED := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Closed")
        UserEmailEventNameData.f_STOREGENERATINGSTATICPAGES := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Store Generating Static Pages")
        UserEmailEventNameData.f_PRODUCTISOUT := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is Out")
        UserEmailEventNameData.f_PRODUCTISAVAILABLE := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is Available")
        UserEmailEventNameData.f_PRODUCTISOLD := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is Old")
        UserEmailEventNameData.f_PRODUCTISONSALE := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Is On Sale")
        UserEmailEventNameData.f_PRODUCTSALEISOVER := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Product Sale Is Over")
        UserEmailEventNameData.f_ORDERPREPROCESSING := UserEmailEventNameData().jinit_UserEmailEventNameData_1(OrderHistoryData.f_PREPROCESSING)
        UserEmailEventNameData.f_ORDERPROCESSING := UserEmailEventNameData().jinit_UserEmailEventNameData_1(OrderHistoryData.f_PROCESSING)
        UserEmailEventNameData.f_ORDERCANCELLED := UserEmailEventNameData().jinit_UserEmailEventNameData_1(OrderHistoryData.f_CANCELLED)
        UserEmailEventNameData.f_ORDERPARTIALLYSHIPPED := UserEmailEventNameData().jinit_UserEmailEventNameData_1(OrderHistoryData.f_PARTIALLYSHIPPED)
        UserEmailEventNameData.f_ORDERSHIPPED := UserEmailEventNameData().jinit_UserEmailEventNameData_1(OrderHistoryData.f_SHIPPED)
        UserEmailEventNameData.f_QUOTEREQUEST := UserEmailEventNameData().jinit_UserEmailEventNameData_1("Quote Request")
        UserEmailEventNameData.f_NEWPASSWORD := UserEmailEventNameData().jinit_UserEmailEventNameData_1("New Password")
    }

    initFields_UserEmailEventNameData() {
    }
    jinit_UserEmailEventNameData_1(l_eventHandlerName) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventNameData()
        this.f_eventHandlerName := l_eventHandlerName
        this.initNextId_0()
        UserEmailEventNameData.f_userNameEvenNameHashMap.put_2(this.f_eventHandlerName, this)
        return this
    }
    initNextId_0() {
        this.f_eventNameId := UserEmailEventNameData.f_nextId
        UserEmailEventNameData.f_nextId++
    }
    isEvent_1(l_userEmailEventNameString) {
        return UserEmailEventNameData.f_userNameEvenNameHashMap.containsKey_1(l_userEmailEventNameString)
    }
    static getInstance_1(l_userEmailEventNameString) {
        l_userEmailEventNameData := UserEmailEventNameData.f_userNameEvenNameHashMap.get_1(l_userEmailEventNameString)
        if ((l_userEmailEventNameData == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_0())
        } else {
            return l_userEmailEventNameData
        }
    }
    toString_0() {
        return this.f_eventHandlerName
    }
}


