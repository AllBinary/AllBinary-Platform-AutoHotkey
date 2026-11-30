; Generated Code Do Not Modify
; package org.allbinary.media

class AllBinaryVibration extends AllBinaryVibrationME {
    f_vibrator := JNull
    static f_VIBRATION := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryVibration")
            return
        AllBinaryVibration.f_VIBRATION := AllBinaryNoVibration.f_NO_VIBRATION
    }

    initFields_AllBinaryVibration() {
        this.f_vibrator := ResourceUtil.getInstance_0().getContext_0().getSystemService_1(Context.f_VIBRATOR_SERVICE)
    }
    jinit_AllBinaryVibration_0() {
        this.jinit_AllBinaryVibrationME_0()
        this.initFields_AllBinaryVibration()
        return this
    }
    static getInstance_0() {
        return AllBinaryVibration.f_VIBRATION
    }
    static init_0() {
        if ((GameConfigurationCentral.getInstance_0().f_VIBRATION.getValue_0().intValue_0() == 0)) {
            AllBinaryVibration.f_VIBRATION := AllBinaryNoVibration.f_NO_VIBRATION
        } else {
            AllBinaryVibration.f_VIBRATION := AllBinaryVibration().jinit_AllBinaryVibration_0()
        }
    }
    vibrate_3(l_duration, l_type, l_volume) {
        this.f_vibrator.vibrate_1(l_duration)
    }
}


