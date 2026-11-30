; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game.test

class TestModuleFactory extends AbstractInputAutomationFactory {
    f_blankModuleConfigurationJPanel := JNull
    static f_NAME := JNull

    static __New() {
        if (this.Prototype.__Class != "TestModuleFactory")
            return
        TestModuleFactory.f_NAME := ("Test New Game" . InputAutomationModuleData.f_MODULE_NAME_END)
    }

    initFields_TestModuleFactory() {
    }
    jinit_TestModuleFactory_0() {
        this.jinit_AbstractInputAutomationFactory_2(TestModuleFactory.f_NAME, BlankModuleConfigurationJPanel().jinit_BlankModuleConfigurationJPanel_0())
        this.initFields_TestModuleFactory()
        return this
    }
    getName_0() {
        return TestModuleFactory.f_NAME
    }
    getConfigurationJPanel_0() {
        return this.f_blankModuleConfigurationJPanel
    }
    getInstance_0() {
        return JNull
    }
}


