; Generated Code Do Not Modify
; package org.allbinary.android

class AndroidServicesUtil extends JObject {
    f_logUtil := JNull
    f_resourceUtil := JNull
    f_SERVICE_LIMIT_MAX := 0
    f_IS_SERVICE_RUNNING := JNull
    f_SERVICE_NOT_FOUND_RUNNING := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidServicesUtil")
            return
        AndroidServicesUtil.f_instance := AndroidServicesUtil().jinit_AndroidServicesUtil_0()
    }

    initFields_AndroidServicesUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_resourceUtil := ResourceUtil.getInstance_0()
        this.f_SERVICE_LIMIT_MAX := 1000
        this.f_IS_SERVICE_RUNNING := "isServiceRunning"
        this.f_SERVICE_NOT_FOUND_RUNNING := "Service not found Running: "
    }

    jinit_AndroidServicesUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidServicesUtil()
        return this
    }
    static getInstance_0() {
        return AndroidServicesUtil.f_instance
    }
    isServiceRunning_1(l_name) {
        l_activityManager := this.f_resourceUtil.getContext_0().getSystemService_1(Context.f_ACTIVITY_SERVICE)
        l_runningServicesList := l_activityManager.getRunningServices_1(this.f_SERVICE_LIMIT_MAX)
        l_runningServiceInfo := JNull
        l_serviceComponent := JNull
        l_serviceName := JNull
        l_size := l_runningServicesList.size_0()
        l_index := 0
        jforN77348 := true
        while ((jforN77348 ? (jforN77348 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_runningServiceInfo := l_runningServicesList.get_1(l_index)
            l_serviceComponent := l_runningServiceInfo.f_service
            l_serviceName := l_serviceComponent.toString_0()
            if ((l_serviceName.indexOf_1(l_name) >= 0)) {
                return true
            }
        }
        this.f_logUtil.putF_3((this.f_SERVICE_NOT_FOUND_RUNNING . l_name), this, this.f_IS_SERVICE_RUNNING)
        return false
    }
}


