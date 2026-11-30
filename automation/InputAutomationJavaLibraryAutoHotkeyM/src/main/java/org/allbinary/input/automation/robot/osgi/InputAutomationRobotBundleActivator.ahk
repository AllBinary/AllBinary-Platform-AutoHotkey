; Generated Code Do Not Modify
; package org.allbinary.input.automation.robot.osgi

class InputAutomationRobotBundleActivator extends JObject {
    static jinterfaces := " BundleActivator "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_inputRobotInterface := JNull
    f_serviceFactory := JNull

    initFields_InputAutomationRobotBundleActivator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationRobotBundleActivator_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationRobotBundleActivator()
        this.init_0()
        return this
    }
    init_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    registerAsService_1(l_bundleContext) {
        OSGIActivatorUtil.registerAsService_3(l_bundleContext, this.getServiceFactory_0(), InputAutomationRobotServiceInterface.getName_0())
    }
    getInputAutomationRobotChangeListener_1(l_context) {
        l_serviceReference := l_context.getServiceReference_1(InputAutomationRobotChangeListener.getName_0())
        if ((l_serviceReference != JNull)) {
            l_inputAutomationRobotChangeListener := l_context.getService_1(l_serviceReference)
            if ((l_inputAutomationRobotChangeListener == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("No Service For ServiceReference"))
            }
            return l_inputAutomationRobotChangeListener
        } else {
            this.f_logUtil.putF_3(("No ServiceReference: " . InputAutomationRobotChangeListener.getName_0()), this, "getInputAutomationRobotChangeListener")
            return JNull
        }
    }
    addRobots_1(l_context) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "addRobots")
            l_inputAutomationRobotChangeListener := this.getInputAutomationRobotChangeListener_1(l_context)
            if ((l_inputAutomationRobotChangeListener != JNull)) {
                l_index := 0
                jforN69425 := true
                while ((jforN69425 ? (jforN69425 := false, true) : (l_index++, true)) && ((l_index < this.getInputRobotInterface_0().Length))) {
                    l_inputAutomationRobotChangeEvent := InputAutomationRobotUtil.getChangeEvent_1(this.getInputRobotInterface_0()[l_index + 1])
                    l_inputAutomationRobotChangeListener.onAdd_1(l_inputAutomationRobotChangeEvent)
                }
            }
        } catch Any as jcaughtN69292e {
            jcaughtN69292 := JR.caught(jcaughtN69292e)
            if (JR.instanceOf(jcaughtN69292, "Exception")) {
                l_e := jcaughtN69292
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, "addModules")
            } else {
                throw jcaughtN69292
            }
        }
    }
    removeRobots_1(l_context) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "removeRobots")
            l_inputAutomationRobotChangeListener := this.getInputAutomationRobotChangeListener_1(l_context)
            if ((l_inputAutomationRobotChangeListener != JNull)) {
                l_index := 0
                jforN69878 := true
                while ((jforN69878 ? (jforN69878 := false, true) : (l_index++, true)) && ((l_index < this.getInputRobotInterface_0().Length))) {
                    l_inputAutomationRobotChangeEvent := InputAutomationRobotUtil.getChangeEvent_1(this.getInputRobotInterface_0()[l_index + 1])
                    l_inputAutomationRobotChangeListener.onRemove_1(l_inputAutomationRobotChangeEvent)
                }
            }
        } catch Any as jcaughtN69745e {
            jcaughtN69745 := JR.caught(jcaughtN69745e)
            if (JR.instanceOf(jcaughtN69745, "Exception")) {
                l_e := jcaughtN69745
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, "removeRobots")
            } else {
                throw jcaughtN69745
            }
        }
    }
    start_1(l_context) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_START)
        this.addRobots_1(l_context)
        this.registerAsService_1(l_context)
    }
    stop_1(l_context) {
        this.f_logUtil.putF_3("Stop", this, this.f_commonStrings.f_START)
        this.removeRobots_1(l_context)
    }
    getServiceFactory_0() {
        return this.f_serviceFactory
    }
    setServiceFactory_1(l_serviceObject) {
        this.f_serviceFactory := l_serviceObject
    }
    getInputRobotInterface_0() {
        return this.f_inputRobotInterface
    }
    setInputRobotInterface_1(l_inputRobotInterface) {
        this.f_inputRobotInterface := l_inputRobotInterface
    }
}


