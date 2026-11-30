; Generated Code Do Not Modify
; package org.allbinary.game.input

class PCGameInputMapping extends PersistentInputMapping {

    initFields_PCGameInputMapping() {
    }
    jinit_PCGameInputMapping_0() {
        this.jinit_PersistentInputMapping_1(GamePersistanceStrings.getInstance_0().f_SAVED_INPUT_CONFIGURATION_RECORD_ID)
        this.initFields_PCGameInputMapping()
        return this
    }
    init_1(l_abeClientInformation) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_INIT)
        PCKeyFactory.getInstance_0()
        TouchMotionGestureFactory.getInstance_0()
        TrackballMotionGestureFactory.getInstance_0()
        BasicTouchInputFactory.getInstance_0()
        super.init_1(l_abeClientInformation)
        if (((this.getTotalMapped_0() == 0) || this.isDefaultNew_0())) {
            this.getInputMapping_0().addMapping_1(this.getDefault_0())
            this.save_1(l_abeClientInformation)
        }
    }
    isDelete_1(l_input) {
        if ((JR.eq(l_input, PCKeyFactory.getInstance_0().f_DEL))) {
            return true
        } else {
            return false
        }
    }
    isSystemInput_1(l_input) {
        return false
    }
}


