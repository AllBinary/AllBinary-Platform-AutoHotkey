; Generated Code Do Not Modify
; package org.allbinary.input.motion.touch.action

class ReleaseTouchInputToGameKeyEventAction extends GameKeyCompleteMotionGestureInputEvent {
    f_NONE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ReleaseTouchInputToGameKeyEventAction")
            return
        ReleaseTouchInputToGameKeyEventAction.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_ReleaseTouchInputToGameKeyEventAction() {
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
    }
    static getInstance_0() {
        if ((JR.eq(ReleaseTouchInputToGameKeyEventAction.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            ReleaseTouchInputToGameKeyEventAction.f_instance := ReleaseTouchInputToGameKeyEventAction().jinit_ReleaseTouchInputToGameKeyEventAction_0()
        }
        return ReleaseTouchInputToGameKeyEventAction.f_instance
    }
    jinit_ReleaseTouchInputToGameKeyEventAction_0() {
        this.jinit_GameKeyCompleteMotionGestureInputEvent_3("Release Action", TouchMotionGestureFactory.getInstance_0().f_RELEASED, PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        this.initFields_ReleaseTouchInputToGameKeyEventAction()
        try {
            this.setGameKey_1(this.f_NONE)
            this.setGameKeyEvent_1(GameKeyEventFactory.getInstance_0().getInstanceForInput_2(this, this.f_NONE))
        } catch Any as jcaughtN68241e {
            jcaughtN68241 := JR.caught(jcaughtN68241e)
            if (JR.instanceOf(jcaughtN68241, "Exception")) {
                l_e := jcaughtN68241
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN68241
            }
        }
        return this
    }
    update_0() {
    }
}


