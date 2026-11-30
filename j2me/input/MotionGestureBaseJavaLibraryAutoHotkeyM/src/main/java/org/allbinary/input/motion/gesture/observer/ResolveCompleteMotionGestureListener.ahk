; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class ResolveCompleteMotionGestureListener extends JObject {
    static jinterfaces := " CompleteMotionGestureListenerInterface "
    f_logUtil := JNull

    initFields_ResolveCompleteMotionGestureListener() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ResolveCompleteMotionGestureListener_0() {
        this.jinit_JObject_0()
        this.initFields_ResolveCompleteMotionGestureListener()
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3("MotionGesture to CompleteMotionGesture Reciever", this, l_commonStrings.f_CONSTRUCTOR)
        CompleteMotionGestureInputEventHandler.getInstance_0().addListener_1(GameKeyFromMotionGestureEventListener().jinit_GameKeyFromMotionGestureEventListener_0())
        return this
    }
    onMotionGestureCompleted_1(l_list) {
        l_configuration := MotionGestureConfigurationFactory.getInstance_0()
        l_commandActionsList := l_configuration.getAssociateCommandActionsList_0()
        l_size := l_commandActionsList.size_0()
        l_index := JR.i32(l_size - 1)
        jforN69527 := true
        while ((jforN69527 ? (jforN69527 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_association := l_commandActionsList.f_objectArray[l_index + 1]
            if ((l_association.isMotionGestureArrayEquals_1(l_list) == true)) {
                l_completeMotionGestureInputEvent := l_association.getCommandAction_0()
                CompleteMotionGestureInputEventHandler.getInstance_0().fireEvent_1(l_completeMotionGestureInputEvent)
                break
            }
        }
    }
}


