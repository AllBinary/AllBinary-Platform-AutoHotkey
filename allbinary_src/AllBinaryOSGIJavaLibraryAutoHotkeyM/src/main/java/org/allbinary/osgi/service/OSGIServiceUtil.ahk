; Generated Code Do Not Modify
; package org.allbinary.osgi.service

class OSGIServiceUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OSGIServiceUtil")
            return
        OSGIServiceUtil.f_instance := OSGIServiceUtil().jinit_OSGIServiceUtil_0()
    }

    initFields_OSGIServiceUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return OSGIServiceUtil.f_instance
    }
    jinit_OSGIServiceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OSGIServiceUtil()
        return this
    }
    getServicesObjectVector_2(l_bundleContext, l_serviceReferences) {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        if ((l_serviceReferences != JNull)) {
            l_size := l_serviceReferences.Length
            this.f_logUtil.putF_3(("Service References: " . JR.str(l_size)), this, "getServicesObjectVector")
            l_index := 0
            jforN68822 := true
            while ((jforN68822 ? (jforN68822 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_serviceReference := l_serviceReferences[l_index + 1]
                if ((l_serviceReference != JNull)) {
                    l_osgiServiceInterface := l_bundleContext.getService_1(l_serviceReference)
                    if ((l_osgiServiceInterface == JNull)) {
                        throw JR.throwable(Exception().jinit_Exception_1("No Service For Reference"))
                    }
                    l_vector.add_1(l_osgiServiceInterface)
                }
            }
        }
        return l_vector
    }
}


