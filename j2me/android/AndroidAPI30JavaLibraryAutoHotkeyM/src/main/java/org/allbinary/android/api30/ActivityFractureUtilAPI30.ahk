; Generated Code Do Not Modify
; package org.allbinary.android.api30

class ActivityFractureUtilAPI30 extends ActivityFractureUtilAPI5 {
    static f_instance30 := JNull

    static __New() {
        if (this.Prototype.__Class != "ActivityFractureUtilAPI30")
            return
        ActivityFractureUtilAPI30.f_instance30 := ActivityFractureUtilAPI30().jinit_ActivityFractureUtilAPI30_0()
    }

    initFields_ActivityFractureUtilAPI30() {
    }

    jinit_ActivityFractureUtilAPI30_0() {
        this.jinit_ActivityFractureUtilAPI5_0()
        this.initFields_ActivityFractureUtilAPI30()
        return this
    }
    static getInstance_0() {
        return ActivityFractureUtilAPI30.f_instance30
    }
    setFullScreen_1(l_activity) {
        l_window := l_activity.getWindow_0()
        l_windowInsetsController := WindowCompat.getInsetsController_2(l_window, l_window.getDecorView_0())
        l_windowInsetsController.hide_1(WindowInsetsCompat.f_Type.systemBars_0())
        l_windowInsetsController.setSystemBarsBehavior_1(WindowInsetsControllerCompat.f_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)
    }
}


