; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class UserRoleFactory extends JObject {
    f_basicUserRoleFactory := JNull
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
        if (this.Prototype.__Class != "UserRoleFactory")
            return
        UserRoleFactory.f_instance := UserRoleFactory().jinit_UserRoleFactory_0()
    }

    initFields_UserRoleFactory() {
        this.f_basicUserRoleFactory := BasicUserRoleFactory.getInstance_0()
        this.f_INSTALLER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_INSTALLER, JNull)
        this.f_ADMINISTRATOR := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_ADMINISTRATOR, AdminUserFactory().jinit_AdminUserFactory_0())
        this.f_CUSTOMER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_CUSTOMER, UserFactory().jinit_UserFactory_0())
        this.f_SUBSCRIBERCUSTOMER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_SUBSCRIBERCUSTOMER, SubscriberUserFactory().jinit_SubscriberUserFactory_0())
        this.f_WHOLESALECUSTOMER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_WHOLESALECUSTOMER, WholesaleUserFactory().jinit_WholesaleUserFactory_0())
        this.f_STOREMANAGER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_STOREMANAGER, StoreAdminUserFactory().jinit_StoreAdminUserFactory_0())
        this.f_PRODUCTMANAGER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_PRODUCTMANAGER, ProductStoreAdminUserFactory().jinit_ProductStoreAdminUserFactory_0())
        this.f_CUSTOMERMANAGER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_CUSTOMERMANAGER, CustomerStoreAdminUserFactory().jinit_CustomerStoreAdminUserFactory_0())
        this.f_PAYMENTMANAGER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_PAYMENTMANAGER, PaymentStoreAdminUserFactory().jinit_PaymentStoreAdminUserFactory_0())
        this.f_ORDERMANAGER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_ORDERMANAGER, OrderStoreAdminUserFactory().jinit_OrderStoreAdminUserFactory_0())
        this.f_WEBMANAGER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_WEBMANAGER, WebStoreAdminUserFactory().jinit_WebStoreAdminUserFactory_0())
        this.f_REVIEWER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_REVIEWER, ReviewOrderStoreAdminUserFactory().jinit_ReviewOrderStoreAdminUserFactory_0())
        this.f_SHIPPING := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_SHIPPING, ShipOrderStoreAdminUserFactory().jinit_ShipOrderStoreAdminUserFactory_0())
        this.f_ADJUSTER := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_ADJUSTER, AdjustOrderStoreAdminUserFactory().jinit_AdjustOrderStoreAdminUserFactory_0())
        this.f_WORKFLOWEDITOR := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_WORKFLOWEDITOR, WorkflowEditorWebStoreAdminUserFactory().jinit_WorkflowEditorWebStoreAdminUserFactory_0())
        this.f_WIZARD := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_WIZARD, WizardWebStoreAdminUserFactory().jinit_WizardWebStoreAdminUserFactory_0())
        this.f_VIEWEDITOR := UserRoleB().jinit_UserRoleB_2(this.f_basicUserRoleFactory.f_VIEWEDITOR, ViewEditorWebStoreAdminUserFactory().jinit_ViewEditorWebStoreAdminUserFactory_0())
    }

    jinit_UserRoleFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UserRoleFactory()
        return this
    }
    static getInstance_0() {
        return UserRoleFactory.f_instance
    }
}


