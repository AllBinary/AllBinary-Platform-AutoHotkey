; Generated Code Do Not Modify
; package org.allbinary.game.init

class CommonGameInitialization extends BaseGameInitialization {
    f_commonStrings := JNull

    initFields_CommonGameInitialization() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CommonGameInitialization_2(l_resourceInitializationArray, l_portion) {
        this.jinit_BaseGameInitialization_2(l_resourceInitializationArray, l_portion)
        this.initFields_CommonGameInitialization()
        return this
    }
    init_3(l_abeClientInformation, l_commandListener, l_level) {
        super.init_3(l_abeClientInformation, l_commandListener, l_level)
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        if (((!this.isGameInitialized_0()) && (l_level == l_resourceLoadingLevelFactory.f_LOAD_ALL.getLevel_0()))) {
            this.setGameInitialized_1(true)
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            SmallIntegerSingletonFactory.getInstance_0().init_0()
            l_progressCanvas.addNormalPortion_2(50, "Integers")
            PointFactory.getInstance_0().init_0()
            l_progressCanvas.addNormalPortion_2(50, "Points")
            AngleFactory.getInstance_0()
            l_progressCanvas.addNormalPortion_2(50, "Angles")
            this.initGame_0()
            this.f_resourceInitializationArray[this.f_GAME_RESOURCES + 1].init_0()
        }
        super.resourceInitialization_1(l_level)
    }
    initGame_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
}


