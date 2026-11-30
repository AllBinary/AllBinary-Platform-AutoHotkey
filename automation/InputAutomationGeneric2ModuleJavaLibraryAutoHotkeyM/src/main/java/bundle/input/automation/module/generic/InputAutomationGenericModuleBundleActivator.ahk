; Generated Code Do Not Modify
; package bundle.input.automation.module.generic

class InputAutomationGenericModuleBundleActivator extends InputAutomationModuleBundleActivator {

    initFields_InputAutomationGenericModuleBundleActivator() {
    }
    jinit_InputAutomationGenericModuleBundleActivator_0() {
        this.jinit_InputAutomationModuleBundleActivator_0()
        this.initFields_InputAutomationGenericModuleBundleActivator()
        return this
    }
    init_0() {
        l_inputAutomationGenericModuleServiceFactory := InputAutomationGenericModuleServiceFactory.getInstance_0()
        this.setInputAutomationModuleInterface_1(l_inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray_0())
        this.setServiceFactory_1(l_inputAutomationGenericModuleServiceFactory)
    }
}


