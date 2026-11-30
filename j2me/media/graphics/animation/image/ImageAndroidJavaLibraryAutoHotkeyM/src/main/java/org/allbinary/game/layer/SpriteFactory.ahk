; Generated Code Do Not Modify
; package org.allbinary.game.layer

class SpriteFactory extends JObject {
    static jinterfaces := " SpriteFactoryInterface "
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SpriteFactory")
            return
        SpriteFactory.f_instance := SpriteFactory().jinit_SpriteFactory_0()
    }

    initFields_SpriteFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_SpriteFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SpriteFactory()
        return this
    }
    static getInstance_0() {
        return SpriteFactory.f_instance
    }
    createSprite_3(l_image, l_frameWidth, l_frameHeight) {
        return Sprite().jinit_Sprite_5(l_image, l_frameWidth, l_frameHeight, JR.idiv(l_image.getWidth_0(), l_frameWidth), JR.idiv(l_image.getHeight_0(), l_frameHeight))
    }
}


