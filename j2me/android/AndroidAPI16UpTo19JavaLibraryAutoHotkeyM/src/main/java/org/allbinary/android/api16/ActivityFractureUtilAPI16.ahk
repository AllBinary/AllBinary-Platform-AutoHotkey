; Generated Code Do Not Modify
; package org.allbinary.android.api16

class ActivityFractureUtilAPI16 extends ActivityFractureUtilAPI5 {
    static f_instance16 := JNull

    static __New() {
        if (this.Prototype.__Class != "ActivityFractureUtilAPI16")
            return
        ActivityFractureUtilAPI16.f_instance16 := ActivityFractureUtilAPI16().jinit_ActivityFractureUtilAPI16_0()
    }

    initFields_ActivityFractureUtilAPI16() {
    }

    jinit_ActivityFractureUtilAPI16_0() {
        this.jinit_ActivityFractureUtilAPI5_0()
        this.initFields_ActivityFractureUtilAPI16()
        return this
    }
    static getInstance_0() {
        return ActivityFractureUtilAPI16.f_instance16
    }
    setFullScreen_1(l_activity) {
        l_decorView := l_activity.getWindow_0().getDecorView_0()
        l_visibility := (View.f_SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.f_SYSTEM_UI_FLAG_FULLSCREEN)
        l_decorView.setSystemUiVisibility_1(l_visibility)
    }
}


