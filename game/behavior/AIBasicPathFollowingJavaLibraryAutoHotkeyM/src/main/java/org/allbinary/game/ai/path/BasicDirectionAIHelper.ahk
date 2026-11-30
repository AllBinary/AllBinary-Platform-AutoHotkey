; Generated Code Do Not Modify
; package org.allbinary.game.ai.path

class BasicDirectionAIHelper extends JObject {
    f_name := JNull
    f_angleInfo := JNull

    initFields_BasicDirectionAIHelper() {
    }
    jinit_BasicDirectionAIHelper_2(l_name, l_angleInfo) {
        this.jinit_JObject_0()
        this.initFields_BasicDirectionAIHelper()
        this.f_name := l_name
        this.f_angleInfo := l_angleInfo
        return this
    }
    turnAI_1(l_frame) {
        l_keyDirection := JR.i32(-(1))
        l_directionAngle := this.f_angleInfo.getAngleIncrementInfo_0().getFrameAngle_1(l_frame)
        l_angle := this.f_angleInfo.getAngle_0()
        l_degrees := Math.abs_1(JR.i32(l_directionAngle - l_angle))
        if ((l_degrees < 180)) {
            if ((l_angle > l_directionAngle)) {
                l_keyDirection := Canvas.f_LEFT
            } else if ((l_angle < l_directionAngle)) {
                l_keyDirection := Canvas.f_RIGHT
            }
        } else {
            if ((l_angle > l_directionAngle)) {
                l_keyDirection := Canvas.f_RIGHT
            } else if ((l_angle < l_directionAngle)) {
                l_keyDirection := Canvas.f_LEFT
            }
        }
        return l_keyDirection
    }
    getAIKeyPressed_1(l_frame) {
        l_angle := JR.i16(this.f_angleInfo.getAngleIncrementInfo_0().getFrameAngle_1(l_frame.intValue_0()))
        if ((this.f_angleInfo.getAngle_0() != l_angle)) {
            return this.turnAI_1(l_frame.intValue_0())
        } else {
            return Canvas.f_UP
        }
    }
    getAIKeyPressedFromDirection_1(l_geographicMapDirectionData) {
        l_keyDirection := JR.i32(-(1))
        l_angleIncrementInfo := this.f_angleInfo.getAngleIncrementInfo_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((JR.eq(l_geographicMapDirectionData, l_directionFactory.f_DOWN))) {
            l_keyDirection := this.getAIKeyPressed_1(l_angleIncrementInfo.f_DOWN_FRAME)
        } else if ((JR.eq(l_geographicMapDirectionData, l_directionFactory.f_UP))) {
            l_keyDirection := this.getAIKeyPressed_1(l_angleIncrementInfo.f_UP_FRAME)
        } else if ((JR.eq(l_geographicMapDirectionData, l_directionFactory.f_LEFT))) {
            l_keyDirection := this.getAIKeyPressed_1(l_angleIncrementInfo.f_LEFT_FRAME)
        } else if ((JR.eq(l_geographicMapDirectionData, l_directionFactory.f_RIGHT))) {
            l_keyDirection := this.getAIKeyPressed_1(l_angleIncrementInfo.f_RIGHT_FRAME)
        }
        return l_keyDirection
    }
    getAngleInfoP_0() {
        return this.f_angleInfo
    }
    getName_0() {
        return this.f_name
    }
}


