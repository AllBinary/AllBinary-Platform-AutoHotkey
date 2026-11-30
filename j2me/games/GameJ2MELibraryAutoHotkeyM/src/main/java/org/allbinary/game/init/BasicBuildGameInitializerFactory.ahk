; Generated Code Do Not Modify
; package org.allbinary.game.init

class BasicBuildGameInitializerFactory extends JObject {
    static jinterfaces := " GameInitializationInterfaceFactoryInterface "
    static f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicBuildGameInitializerFactory")
            return
        BasicBuildGameInitializerFactory.f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY := BasicBuildGameInitializerFactory().jinit_BasicBuildGameInitializerFactory_0()
    }

    initFields_BasicBuildGameInitializerFactory() {
    }

    jinit_BasicBuildGameInitializerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicBuildGameInitializerFactory()
        return this
    }
    getInstance_0() {
        return BaseGameInitialization.f_NULL_BASE_GAME_INITIALIZATION
    }
}


