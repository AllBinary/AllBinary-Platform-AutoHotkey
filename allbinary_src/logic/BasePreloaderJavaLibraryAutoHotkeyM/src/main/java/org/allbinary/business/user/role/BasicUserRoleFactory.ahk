; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class BasicUserRoleFactory extends JObject {
    f_INACTIVITYTIMEOUT := 0
    f_CUSTOMERTIMEOUT := 0
    f_CUSTOMERMAXSESSIONTIME := 0
    f_MAXSESSIONTIME := 0
    f_INSTALLER := JNull
    f_ADMINISTRATOR := JNull
    f_CUSTOMER := JNull
    f_SUBSCRIBERCUSTOMER := JNull
    f_WHOLESALECUSTOMER := JNull
    f_STOREMANAGER := JNull
    f_PRODUCTMANAGER := JNull
    f_CUSTOMERMANAGER := JNull
    f_PAYMENTMANAGER := JNull
    f_ORDERMANAGER := JNull
    f_WEBMANAGER := JNull
    f_REVIEWER := JNull
    f_SHIPPING := JNull
    f_ADJUSTER := JNull
    f_WORKFLOWEDITOR := JNull
    f_WIZARD := JNull
    f_VIEWEDITOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicUserRoleFactory")
            return
        BasicUserRoleFactory.f_instance := BasicUserRoleFactory().jinit_BasicUserRoleFactory_0()
    }

    initFields_BasicUserRoleFactory() {
        this.f_INACTIVITYTIMEOUT := 360000000
        this.f_CUSTOMERTIMEOUT := 360000000
        this.f_CUSTOMERMAXSESSIONTIME := 360000000
        this.f_MAXSESSIONTIME := 360000000
        this.f_INSTALLER := BasicUserRole().jinit_BasicUserRole_4("Installer", 16, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_ADMINISTRATOR := BasicUserRole().jinit_BasicUserRole_4("Administrator", 0, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_CUSTOMER := BasicUserRole().jinit_BasicUserRole_5("CustomerUser", "Customer User", 1, this.f_CUSTOMERTIMEOUT, this.f_CUSTOMERMAXSESSIONTIME)
        this.f_SUBSCRIBERCUSTOMER := BasicUserRole().jinit_BasicUserRole_5("SubscriberUser", "Subscriber User", 2, this.f_CUSTOMERTIMEOUT, this.f_CUSTOMERMAXSESSIONTIME)
        this.f_WHOLESALECUSTOMER := BasicUserRole().jinit_BasicUserRole_5("WholesaleUser", "Wholesale User", 3, this.f_CUSTOMERTIMEOUT, this.f_CUSTOMERMAXSESSIONTIME)
        this.f_STOREMANAGER := BasicUserRole().jinit_BasicUserRole_5("StoreManager", "Store Manager", 4, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_PRODUCTMANAGER := BasicUserRole().jinit_BasicUserRole_5("ProductManager", "Product Manager", 5, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_CUSTOMERMANAGER := BasicUserRole().jinit_BasicUserRole_5("UserManager", "User Manager", 6, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_PAYMENTMANAGER := BasicUserRole().jinit_BasicUserRole_5("PaymentManager", "Payment Manager", 7, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_ORDERMANAGER := BasicUserRole().jinit_BasicUserRole_5("OrderManager", "Order Manager", 8, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_WEBMANAGER := BasicUserRole().jinit_BasicUserRole_5("WebManager", "Web Manager", 9, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_REVIEWER := BasicUserRole().jinit_BasicUserRole_4("Reviewer", 10, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_SHIPPING := BasicUserRole().jinit_BasicUserRole_4("Shipping", 11, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_ADJUSTER := BasicUserRole().jinit_BasicUserRole_4("Adjuster", 12, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_WORKFLOWEDITOR := BasicUserRole().jinit_BasicUserRole_5("WorkFlowEditor", "WorkFlow Editor", 13, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_WIZARD := BasicUserRole().jinit_BasicUserRole_5("WizardUser", "Wizard User", 14, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
        this.f_VIEWEDITOR := BasicUserRole().jinit_BasicUserRole_5("ViewEditor", "View Editor", 15, this.f_MAXSESSIONTIME, this.f_INACTIVITYTIMEOUT)
    }

    jinit_BasicUserRoleFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicUserRoleFactory()
        return this
    }
    static getInstance_0() {
        return BasicUserRoleFactory.f_instance
    }
}


