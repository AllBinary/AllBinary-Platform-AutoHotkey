; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class ReverseVelocityBoundsVisitor extends JObject {
    static jinterfaces := " BoundsVisitorInterface "
    f_logUtil := JNull
    f_velocityInterface := JNull
    f_layerInterface := JNull

    initFields_ReverseVelocityBoundsVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ReverseVelocityBoundsVisitor_1(l_layerInterface) {
        this.jinit_JObject_0()
        this.initFields_ReverseVelocityBoundsVisitor()
        this.f_layerInterface := l_layerInterface
        l_velocityInterfaceCompositeInterface := l_layerInterface
        this.f_velocityInterface := l_velocityInterfaceCompositeInterface.getVelocityProperties_0()
        return this
    }
    getX_0() {
        return this.f_layerInterface.getXP_0()
    }
    getY_0() {
        return this.f_layerInterface.getYP_0()
    }
    minX_0() {
        if ((this.f_velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() < 0)) {
            this.f_velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1(JR.i32(-(1)))
        }
    }
    maxX_0() {
        if ((this.f_velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() > 0)) {
            this.f_velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1(JR.i32(-(1)))
        }
    }
    minY_0() {
        if ((this.f_velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() < 0)) {
            this.f_velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1(JR.i32(-(1)))
        }
    }
    maxY_0() {
        if ((this.f_velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0)) {
            this.f_velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1(JR.i32(-(1)))
        }
    }
}


