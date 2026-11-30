; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class AbstractInputAutomationFactory extends InputAutomationModuleFactoryInterface {
    f_name := JNull
    f_jPanel := JNull
    f_helpSet := JNull

    initFields_AbstractInputAutomationFactory() {
    }
    jinit_AbstractInputAutomationFactory_3(l_name, l_jPanel, l_helpSet) {
        this.jinit_InputAutomationModuleFactoryInterface_0()
        this.initFields_AbstractInputAutomationFactory()
        this.f_name := l_name
        this.f_jPanel := l_jPanel
        this.f_helpSet := l_helpSet
        return this
    }
    jinit_AbstractInputAutomationFactory_2(l_name, l_jPanel) {
        this.jinit_InputAutomationModuleFactoryInterface_0()
        this.initFields_AbstractInputAutomationFactory()
        this.f_name := l_name
        this.f_jPanel := l_jPanel
        l_url := JR.getClass(this).getResource_1("/help/Help.hs")
        this.f_helpSet := JavaHelpUtil.getInstance_0().getHelpSet_1(l_url)
        return this
    }
    getName_0() {
        return this.f_name
    }
    getConfigurationJPanel_0() {
        return this.f_jPanel
    }
    getHelpSet_0() {
        return this.f_helpSet
    }
}


