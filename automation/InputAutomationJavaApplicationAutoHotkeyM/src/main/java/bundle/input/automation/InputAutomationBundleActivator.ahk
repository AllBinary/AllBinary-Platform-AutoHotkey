; Generated Code Do Not Modify
; package bundle.input.automation

class InputAutomationBundleActivator extends JObject {
    static jinterfaces := " BundleActivator InputAutomationBundleActivatorListenerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_moduleManagementThread := JNull
    static f_bundleContext := JNull

    initFields_InputAutomationBundleActivator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_InputAutomationBundleActivator_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationBundleActivator()
        return this
    }
    static getBundleContext_0() {
        return InputAutomationBundleActivator.f_bundleContext
    }
    start_1(l_bundleContext) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_START)
            InputAutomationBundleActivator.f_bundleContext := l_bundleContext
            InputAutomationBundleActivator.f_moduleManagementThread := JThread().jinit_JThread_1(InputAutomationNewBundleRunnable().jinit_InputAutomationNewBundleRunnable_1(this))
            InputAutomationBundleActivator.f_moduleManagementThread.start_0()
            InputAutomationJFrame.create_1(this)
        } catch Any as jcaughtN70737e {
            jcaughtN70737 := JR.caught(jcaughtN70737e)
            if (JR.instanceOf(jcaughtN70737, "Exception")) {
                l_e := jcaughtN70737
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_START, l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70737
            }
        }
    }
    registerAsService_0() {
        OSGIActivatorUtil.registerAsService_3(this.getBundleContext_0(), InputAutomationServiceFactory.getInstance_0(), InputAutomationConfigurationModuleChangeListener.getName_0())
        OSGIActivatorUtil.registerAsService_3(this.getBundleContext_0(), InputAutomationServiceFactory.getInstance_0(), InputAutomationRobotChangeListener.getName_0())
    }
    useServices_0() {
        InputAutomationRobotServiceConsumer().jinit_InputAutomationRobotServiceConsumer_1(this.getBundleContext_0()).process_0()
        InputAutomationModuleServiceConsumer().jinit_InputAutomationModuleServiceConsumer_1(this.getBundleContext_0()).process_0()
    }
    stop_1(l_context) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "stop")
        if ((InputAutomationJFrame.getInstance_0() != JNull)) {
            InputAutomationJFrame.destroy_0()
        } else {
            this.f_logUtil.putF_3("Nothing to stop", this, "stop")
        }
    }
}


