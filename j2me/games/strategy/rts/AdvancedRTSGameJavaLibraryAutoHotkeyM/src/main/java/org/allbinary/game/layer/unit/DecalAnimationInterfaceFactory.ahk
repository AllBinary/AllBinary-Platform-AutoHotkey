; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class DecalAnimationInterfaceFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DecalAnimationInterfaceFactory")
            return
        DecalAnimationInterfaceFactory.f_instance := DecalAnimationInterfaceFactory().jinit_DecalAnimationInterfaceFactory_0()
    }

    initFields_DecalAnimationInterfaceFactory() {
    }

    jinit_DecalAnimationInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DecalAnimationInterfaceFactory()
        return this
    }
    static getInstance_0() {
        return DecalAnimationInterfaceFactory.f_instance
    }
    getAnimationFactory_2(l_basicGameResources, l_basicColor) {
        l_animationInterfaceFactoryInterface := JNull
        if ((JR.eq(l_basicColor, BasicColorFactory.getInstance_0().f_RED))) {
            l_animationInterfaceFactoryInterface := FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(l_basicGameResources.f_RESOURCE)
        } else {
            l_animationInterfaceFactoryInterface := NullRotationAnimationFactory.getFactoryInstance_0()
        }
        return l_animationInterfaceFactoryInterface
    }
}


