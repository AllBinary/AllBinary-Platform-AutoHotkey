; Generated Code Do Not Modify
; package org.allbinary.android.api5

class ActivityFractureUtilAPI5 extends ActivityFractureUtilAPI1 {
    f_FEATURE_TOUCHSCREEN_MULTITOUCH := JNull
    f_FEATURE_TOUCHSCREEN := JNull
    f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT := JNull
    static f_instance5 := JNull

    static __New() {
        if (this.Prototype.__Class != "ActivityFractureUtilAPI5")
            return
        ActivityFractureUtilAPI5.f_instance5 := ActivityFractureUtilAPI5().jinit_ActivityFractureUtilAPI5_0()
    }

    initFields_ActivityFractureUtilAPI5() {
        this.f_FEATURE_TOUCHSCREEN_MULTITOUCH := "android.hardware.touchscreen.multitouch"
        this.f_FEATURE_TOUCHSCREEN := "android.hardware.touchscreen"
        this.f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT := "android.hardware.touchscreen.multitouch.distinct"
    }

    jinit_ActivityFractureUtilAPI5_0() {
        this.jinit_ActivityFractureUtilAPI1_0()
        this.initFields_ActivityFractureUtilAPI5()
        return this
    }
    static getInstance_0() {
        return ActivityFractureUtilAPI5.f_instance5
    }
    process_1(l_activity) {
        l_touchScreenFactory := TouchScreenFactory.getInstance_0()
        l_touchScreenTypeFactory := TouchScreenTypeFactory.getInstance_0()
        l_touchScreenFactory.setTouch_1(this.isTouch_1(l_activity))
        l_touchScreenFactory.setMultiTouch_1(this.isMultiTouch_1(l_activity))
        l_touchScreenFactory.setMultiTouchDistinct_1(this.isMultiTouchDistinct_1(l_activity))
        l_touchScreenTypeFactory.update_1(l_activity)
        l_commonStrings := CommonStrings.getInstance_0()
        PreLogUtil.put_3(l_touchScreenFactory.toString_0(), this, l_commonStrings.f_PROCESS)
    }
    isTouch_1(l_activity) {
        return this.isFeature_2(l_activity, this.f_FEATURE_TOUCHSCREEN)
    }
    isMultiTouch_1(l_activity) {
        return this.isFeature_2(l_activity, this.f_FEATURE_TOUCHSCREEN_MULTITOUCH)
    }
    isMultiTouchDistinct_1(l_activity) {
        return this.isFeature_2(l_activity, this.f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)
    }
    isFeature_2(l_activity, l_property) {
        return l_activity.getPackageManager_0().hasSystemFeature_1(l_property)
    }
}


