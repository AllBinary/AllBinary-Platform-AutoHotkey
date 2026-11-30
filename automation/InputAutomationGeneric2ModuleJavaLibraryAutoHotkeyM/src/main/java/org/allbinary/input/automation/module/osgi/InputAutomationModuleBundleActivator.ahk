; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.osgi

class InputAutomationModuleBundleActivator extends JObject {
    static jinterfaces := " BundleActivator "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_inputAutomationModuleInterface := JNull
    f_serviceFactory := JNull

    initFields_InputAutomationModuleBundleActivator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationModuleBundleActivator_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleBundleActivator()
        this.init_0()
        return this
    }
    init_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getInputAutomationConfigurationModuleChangeListener_1(l_context) {
        l_serviceReference := l_context.getServiceReference_1(InputAutomationConfigurationModuleChangeListener.getName_0())
        if ((l_serviceReference != JNull)) {
            l_inputAutomationConfigurationModuleChangeListener := l_context.getService_1(l_serviceReference)
            if ((l_inputAutomationConfigurationModuleChangeListener == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("No Service For ServiceReference"))
            }
            return l_inputAutomationConfigurationModuleChangeListener
        } else {
            this.f_logUtil.putF_3(("No ServiceReference: " . InputAutomationConfigurationModuleChangeListener.getName_0()), this, "addModules")
            return JNull
        }
    }
    addModules_1(l_context) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "addModules")
            l_inputAutomationConfigurationModuleChangeListener := this.getInputAutomationConfigurationModuleChangeListener_1(l_context)
            if ((l_inputAutomationConfigurationModuleChangeListener != JNull)) {
                l_index := 0
                jforN68928 := true
                while ((jforN68928 ? (jforN68928 := false, true) : (l_index++, true)) && ((l_index < this.getInputAutomationModuleInterface_0().Length))) {
                    l_inputAutomationConfigurationModuleChangeEvent := InputAutomationConfigurationUtil.getChangeEvent_1(this.getInputAutomationModuleInterface_0()[l_index + 1])
                    l_inputAutomationConfigurationModuleChangeListener.onAdd_1(l_inputAutomationConfigurationModuleChangeEvent)
                }
            }
        } catch Any as jcaughtN68795e {
            jcaughtN68795 := JR.caught(jcaughtN68795e)
            if (JR.instanceOf(jcaughtN68795, "Exception")) {
                l_e := jcaughtN68795
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, "addModules")
            } else {
                throw jcaughtN68795
            }
        }
    }
    registerAsService_1(l_bundleContext) {
        OSGIActivatorUtil.registerAsService_3(l_bundleContext, this.getServiceFactory_0(), InputAutomationModuleServiceInterface.getName_0())
    }
    removeModules_1(l_context) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "removeModules")
            l_inputAutomationConfigurationModuleChangeListener := this.getInputAutomationConfigurationModuleChangeListener_1(l_context)
            if ((l_inputAutomationConfigurationModuleChangeListener != JNull)) {
                l_index := 0
                jforN69497 := true
                while ((jforN69497 ? (jforN69497 := false, true) : (l_index++, true)) && ((l_index < this.getInputAutomationModuleInterface_0().Length))) {
                    l_inputAutomationConfigurationModuleChangeEvent := InputAutomationConfigurationUtil.getChangeEvent_1(this.getInputAutomationModuleInterface_0()[l_index + 1])
                    l_inputAutomationConfigurationModuleChangeListener.onRemove_1(l_inputAutomationConfigurationModuleChangeEvent)
                }
            }
        } catch Any as jcaughtN69364e {
            jcaughtN69364 := JR.caught(jcaughtN69364e)
            if (JR.instanceOf(jcaughtN69364, "Exception")) {
                l_e := jcaughtN69364
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, "removeModules")
            } else {
                throw jcaughtN69364
            }
        }
    }
    start_1(l_context) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_START)
        this.addModules_1(l_context)
        this.registerAsService_1(l_context)
    }
    stop_1(l_context) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "stop")
        this.removeModules_1(l_context)
    }
    getInputAutomationModuleInterface_0() {
        return this.f_inputAutomationModuleInterface
    }
    setInputAutomationModuleInterface_1(l_inputAutomationModuleInterface) {
        this.f_inputAutomationModuleInterface := l_inputAutomationModuleInterface
    }
    getServiceFactory_0() {
        return this.f_serviceFactory
    }
    setServiceFactory_1(l_serviceObject) {
        this.f_serviceFactory := l_serviceObject
    }
}


