; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class TopUBoundBounceAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_TopUBoundBounceAIFactory() {
    }

    jinit_TopUBoundBounceAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TopUBoundBounceAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_velocityInterfaceCompositeInterface := l_ownerLayerInterface
        l_velocityInterface := l_velocityInterfaceCompositeInterface.getVelocityProperties_0()
        l_maxDistancePerTick := ((l_velocityInterface.getMaxForwardVelocity_0() >> ((l_velocityInterface.getVelocityXBasicDecimalP_0().getScaledFactor_0()) & 31)))
        l_halfWidth := JR.i32(JR.i32(JR.i32(l_ownerLayerInterface.getWidth_0() * 2) + l_maxDistancePerTick) + 1)
        l_halfHeight := JR.i32(JR.i32(JR.i32(l_ownerLayerInterface.getHeight_0() * 2) + l_maxDistancePerTick) + 1)
        l_point := PointFactory.getInstance_0().createXY_2(l_halfWidth, JR.i32(l_halfHeight + 60))
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_rectangle := Rectangle().jinit_Rectangle_3(l_point, (JR.i32(JR.i32(l_displayInfo.getLastWidth_0() - l_halfWidth) - l_point.getX_0())), (JR.i32(JR.i32(l_displayInfo.getLastHeight_0() - l_halfHeight) - l_point.getY_0())))
        return BoundBounceAI().jinit_BoundBounceAI_4(l_ownerLayerInterface, l_gameInput, TopULayerBounds().jinit_TopULayerBounds_1(l_rectangle), ReverseVelocityBoundsVisitor().jinit_ReverseVelocityBoundsVisitor_1(l_ownerLayerInterface))
    }
}


