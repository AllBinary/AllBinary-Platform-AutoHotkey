; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class InputAutomationModuleFactoryFactory extends JObject {
    f_logUtil := JNull
    f_hashMap := JNull
    f_defaultListModelHelper := JNull
    f_helpSetListenerInterface := JNull

    initFields_InputAutomationModuleFactoryFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InputAutomationModuleFactoryFactory_2(l_inputAutomationModuleConfigurations, l_helpSetListenerInterface) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleFactoryFactory()
        this.f_helpSetListenerInterface := l_helpSetListenerInterface
        this.f_defaultListModelHelper := DefaultListModelHelper().jinit_DefaultListModelHelper_0()
        this.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_collection := l_inputAutomationModuleConfigurations.getHashMap_0().values_0()
        l_iterator := l_collection.iterator_0()
        l_inputAutomationModuleConfiguration := JNull
        while (l_iterator.hasNext_0()) {
            l_inputAutomationModuleConfiguration := l_iterator.next_0()
            this.add_1(l_inputAutomationModuleConfiguration)
        }
        this.f_defaultListModelHelper.initDefaultModelList_0()
        this.f_logUtil.putF_3((((("Loaded " . JR.str(this.f_hashMap.size_0())) . "/") . JR.str(this.f_defaultListModelHelper.getListModel_0().getSize_0())) . " Input Automation Modules"), this, "Contructor")
        return this
    }
    add_1(l_inputAutomationModuleConfiguration) {
        l_inputAutomationModuleInterface := l_inputAutomationModuleConfiguration.getInputAutomationModuleInterface_0()
        this.f_hashMap.put_2(l_inputAutomationModuleConfiguration.getName_0(), l_inputAutomationModuleInterface)
        this.f_defaultListModelHelper.add_1(l_inputAutomationModuleConfiguration.getName_0())
        l_helpSet := l_inputAutomationModuleInterface.getHelpSet_0()
        if ((!JavaHelpSetNotifier.isNotified_1(l_helpSet))) {
            l_helpSetEvent := HelpSetEvent().jinit_HelpSetEvent_3(this, l_helpSet, HelpSetEvent.f_HELPSET_ADDED)
            this.f_helpSetListenerInterface.helpSetAdded_1(l_helpSetEvent)
        }
    }
    getListModel_0() {
        return this.f_defaultListModelHelper.getListModel_0()
    }
    getInstance_1(l_moduleName) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(("Getting Module: " . l_moduleName), this, l_commonStrings.f_GET_INSTANCE)
        l_inputAutomationModuleFactoryInterface := this.f_hashMap.get_1(l_moduleName)
        if ((l_inputAutomationModuleFactoryInterface == JNull)) {
            this.f_logUtil.putF_3((("Module: " . l_moduleName) . " was null"), this, l_commonStrings.f_GET_INSTANCE)
        }
        return l_inputAutomationModuleFactoryInterface
    }
}


