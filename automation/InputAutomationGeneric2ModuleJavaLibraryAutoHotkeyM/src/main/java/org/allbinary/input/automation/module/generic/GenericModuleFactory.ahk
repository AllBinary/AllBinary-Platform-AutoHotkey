; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class GenericModuleFactory extends AbstractInputAutomationFactory {
    static f_NAME := JNull

    static __New() {
        if (this.Prototype.__Class != "GenericModuleFactory")
            return
        GenericModuleFactory.f_NAME := ("Generic" . InputAutomationModuleData.f_MODULE_NAME_END)
    }

    initFields_GenericModuleFactory() {
    }
    jinit_GenericModuleFactory_0() {
        this.jinit_AbstractInputAutomationFactory_2(GenericModuleFactory.f_NAME, GenericModuleConfigurationJPanel().jinit_GenericModuleConfigurationJPanel_0())
        this.initFields_GenericModuleFactory()
        return this
    }
    getInstance_0() {
        l_genericProfile := (this.getConfigurationJPanel_0()).getSelectedGenericProfile_0()
        l_inputAutomationActionInterface := GenericInputAutomationAction().jinit_GenericInputAutomationAction_0()
        return GenericInputAutomationWorker().jinit_GenericInputAutomationWorker_4(l_inputAutomationActionInterface, l_genericProfile, NoMotionRectangleConstraints().jinit_NoMotionRectangleConstraints_0(), NoImageComparatorConstraints().jinit_NoImageComparatorConstraints_0())
    }
}


