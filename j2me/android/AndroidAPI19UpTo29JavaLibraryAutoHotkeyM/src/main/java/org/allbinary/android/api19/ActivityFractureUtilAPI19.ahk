; Generated Code Do Not Modify
; package org.allbinary.android.api19

class ActivityFractureUtilAPI19 extends ActivityFractureUtilAPI5 {
    static f_instance19 := JNull

    static __New() {
        if (this.Prototype.__Class != "ActivityFractureUtilAPI19")
            return
        ActivityFractureUtilAPI19.f_instance19 := ActivityFractureUtilAPI19().jinit_ActivityFractureUtilAPI19_0()
    }

    initFields_ActivityFractureUtilAPI19() {
    }

    jinit_ActivityFractureUtilAPI19_0() {
        this.jinit_ActivityFractureUtilAPI5_0()
        this.initFields_ActivityFractureUtilAPI19()
        return this
    }
    static getInstance_0() {
        return ActivityFractureUtilAPI19.f_instance19
    }
    setFullScreen_1(l_activity) {
        l_decorView := l_activity.getWindow_0().getDecorView_0()
        l_visibility := ((View.f_SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.f_SYSTEM_UI_FLAG_HIDE_NAVIGATION) | View.f_SYSTEM_UI_FLAG_FULLSCREEN)
        l_decorView.setSystemUiVisibility_1(l_visibility)
    }
}


