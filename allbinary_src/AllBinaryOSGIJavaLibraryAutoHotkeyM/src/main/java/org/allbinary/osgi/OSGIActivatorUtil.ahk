; Generated Code Do Not Modify
; package org.allbinary.osgi

class OSGIActivatorUtil extends JObject {

    initFields_OSGIActivatorUtil() {
    }
    jinit_OSGIActivatorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OSGIActivatorUtil()
        return this
    }
    static registerAsService_3(l_bundleContext, l_anyType, l_serviceName) {
        OSGIActivatorUtil.registerAsService_4(l_bundleContext, l_anyType, l_serviceName, StdUtil.getInstance_0().createHashtable_0())
    }
    static registerAsService_4(l_bundleContext, l_anyType, l_serviceName, l_properties) {
        l_serviceRegistration := l_bundleContext.registerService_3(l_serviceName, l_anyType, l_properties)
        l_serviceReference := l_serviceRegistration.getReference_0()
        l_serviceReference := l_bundleContext.getServiceReference_1(l_serviceName)
        if ((JR.eq(l_serviceReference, NullServiceReferenceFactory.getInstance_0().f_NULL_SERVICE_REFERENCE))) {
            throw JR.throwable(Exception().jinit_Exception_1("No Such Service Reference"))
        }
    }
}


