; Generated Code Do Not Modify
; package org.allbinary.osgi.service

class InputAutomationServiceConsumer extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_osgiServiceUtil := JNull
    f_registryName := JNull
    f_bundleContext := JNull
    f_osgiServiceVisitorInterface := JNull

    initFields_InputAutomationServiceConsumer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_osgiServiceUtil := OSGIServiceUtil.getInstance_0()
    }
    jinit_InputAutomationServiceConsumer_3(l_registryName, l_bundleContext, l_osgiServiceVisitorInterface) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationServiceConsumer()
        this.setRegistryName_1(l_registryName)
        this.setBundleContext_1(l_bundleContext)
        this.setOsgiServiceVisitorInterface_1(l_osgiServiceVisitorInterface)
        return this
    }
    process_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_PROCESS)
        l_vector := this.f_osgiServiceUtil.getServicesObjectVector_2(this.getBundleContext_0(), this.getServiceReferences_0())
        this.f_logUtil.putF_3((("Processing " . JR.str(l_vector.size_0())) . " Services"), this, this.f_commonStrings.f_PROCESS)
        l_size := l_vector.size_0()
        l_osgiServiceInterface := JNull
        l_index := 0
        jforN68749 := true
        while ((jforN68749 ? (jforN68749 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_osgiServiceInterface := l_vector.get_1(l_index)
            if ((!this.getOsgiServiceVisitorInterface_0().visit_1(l_osgiServiceInterface))) {
                throw JR.throwable(Exception().jinit_Exception_1(("Unable to process service: " . JR.str(l_osgiServiceInterface))))
            }
        }
    }
    getServiceReferences_0() {
        return this.getBundleContext_0().getServiceReferences_2(this.getRegistryName_0(), JNull)
    }
    getBundleContext_0() {
        return this.f_bundleContext
    }
    setBundleContext_1(l_aBundleContext) {
        this.f_bundleContext := l_aBundleContext
    }
    getRegistryName_0() {
        return this.f_registryName
    }
    setRegistryName_1(l_registryName) {
        this.f_registryName := l_registryName
    }
    getOsgiServiceVisitorInterface_0() {
        return this.f_osgiServiceVisitorInterface
    }
    setOsgiServiceVisitorInterface_1(l_osgiServiceVisitorInterface) {
        this.f_osgiServiceVisitorInterface := l_osgiServiceVisitorInterface
    }
}


