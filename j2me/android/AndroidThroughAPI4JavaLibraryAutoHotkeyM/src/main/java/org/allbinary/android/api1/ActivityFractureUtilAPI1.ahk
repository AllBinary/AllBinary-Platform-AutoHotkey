; Generated Code Do Not Modify
; package org.allbinary.android.api1

class ActivityFractureUtilAPI1 extends ActivityFractureUtil {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ActivityFractureUtilAPI1")
            return
        ActivityFractureUtilAPI1.f_instance := ActivityFractureUtilAPI1().jinit_ActivityFractureUtilAPI1_0()
    }

    initFields_ActivityFractureUtilAPI1() {
    }

    jinit_ActivityFractureUtilAPI1_0() {
        this.jinit_ActivityFractureUtil_0()
        this.initFields_ActivityFractureUtilAPI1()
        return this
    }
    static getInstance_0() {
        return ActivityFractureUtilAPI1.f_instance
    }
    process_1(l_activity) {
    }
    setFullScreen_1(l_activity) {
        l_activity.getWindow_0().setFlags_2(WindowManager.f_LayoutParams.f_FLAG_FULLSCREEN, WindowManager.f_LayoutParams.f_FLAG_FULLSCREEN)
    }
}


