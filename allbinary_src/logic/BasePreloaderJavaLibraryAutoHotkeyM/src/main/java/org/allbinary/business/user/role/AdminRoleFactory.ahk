; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class AdminRoleFactory extends JObject {
    f_adminRoles := JNull
    f_storeAdminRoles := JNull
    f_storeManagementRoles := JNull
    f_productManagementRoles := JNull
    f_reviewManagementRoles := JNull
    f_customerManagementRoles := JNull
    f_workflowManagementRoles := JNull
    f_orderManagementRoles := JNull
    f_adjusterManagementRoles := JNull
    f_shippingManagementRoles := JNull
    f_webManagementRoles := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdminRoleFactory")
            return
        AdminRoleFactory.f_instance := AdminRoleFactory().jinit_AdminRoleFactory_0()
    }

    initFields_AdminRoleFactory() {
        this.f_adminRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_storeAdminRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_storeManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_productManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_reviewManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_customerManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_workflowManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_orderManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_adjusterManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_shippingManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_webManagementRoles := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return AdminRoleFactory.f_instance
    }
    jinit_AdminRoleFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AdminRoleFactory()
        l_basicUserRoleFactory := BasicUserRoleFactory.getInstance_0()
        this.f_adminRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_storeAdminRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_storeAdminRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_CUSTOMERMANAGER)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_ADJUSTER)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_PRODUCTMANAGER)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_REVIEWER)
        this.f_storeManagementRoles.add_1(l_basicUserRoleFactory.f_SHIPPING)
        this.f_productManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_productManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_productManagementRoles.add_1(l_basicUserRoleFactory.f_PRODUCTMANAGER)
        this.f_reviewManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_reviewManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_reviewManagementRoles.add_1(l_basicUserRoleFactory.f_REVIEWER)
        this.f_customerManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_customerManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_customerManagementRoles.add_1(l_basicUserRoleFactory.f_CUSTOMERMANAGER)
        this.f_workflowManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_workflowManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_workflowManagementRoles.add_1(l_basicUserRoleFactory.f_WORKFLOWEDITOR)
        this.f_orderManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_orderManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_adjusterManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_adjusterManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_adjusterManagementRoles.add_1(l_basicUserRoleFactory.f_ADJUSTER)
        this.f_shippingManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_shippingManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_shippingManagementRoles.add_1(l_basicUserRoleFactory.f_SHIPPING)
        this.f_webManagementRoles.add_1(l_basicUserRoleFactory.f_ADMINISTRATOR)
        this.f_webManagementRoles.add_1(l_basicUserRoleFactory.f_STOREMANAGER)
        this.f_webManagementRoles.add_1(l_basicUserRoleFactory.f_WEBMANAGER)
        this.f_webManagementRoles.add_1(l_basicUserRoleFactory.f_WORKFLOWEDITOR)
        this.f_webManagementRoles.add_1(l_basicUserRoleFactory.f_VIEWEDITOR)
        return this
    }
    getProductManagementRoles_0() {
        return this.f_productManagementRoles
    }
    getAdminRoles_0() {
        return this.f_adminRoles
    }
    getStoreAdminRoles_0() {
        return this.f_storeAdminRoles
    }
    getStoreManagementRoles_0() {
        return this.f_storeManagementRoles
    }
    getReviewManagementRoles_0() {
        return this.f_reviewManagementRoles
    }
    getCustomerManagementRoles_0() {
        return this.f_customerManagementRoles
    }
    getWorkflowManagementRoles_0() {
        return this.f_workflowManagementRoles
    }
    getWebManagementRoles_0() {
        return this.f_webManagementRoles
    }
    getShippingManagementRoles_0() {
        return this.f_shippingManagementRoles
    }
    getAdjusterManagementRoles_0() {
        return this.f_adjusterManagementRoles
    }
    getOrderManagementRoles_0() {
        return this.f_orderManagementRoles
    }
}


