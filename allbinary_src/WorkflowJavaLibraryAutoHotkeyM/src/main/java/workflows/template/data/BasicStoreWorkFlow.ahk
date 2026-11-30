; Generated Code Do Not Modify
; package workflows.template.data

class BasicStoreWorkFlow extends BasicWorkFlow {
    static jinterfaces := " StoreWorkFlowInterface "

    initFields_BasicStoreWorkFlow() {
    }
    jinit_BasicStoreWorkFlow_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_BasicWorkFlow_2(l_propertiesHashMap, l_pageContext)
        this.initFields_BasicStoreWorkFlow()
        return this
    }
    getStoreName_0() {
        return this.getPropertiesHashMap_0().get_1(StoreFrontData.getInstance_0().f_NAME)
    }
}


