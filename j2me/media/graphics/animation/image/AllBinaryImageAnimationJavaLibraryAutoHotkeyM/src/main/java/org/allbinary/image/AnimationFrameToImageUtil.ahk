; Generated Code Do Not Modify
; package org.allbinary.image

class AnimationFrameToImageUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnimationFrameToImageUtil")
            return
        AnimationFrameToImageUtil.f_instance := AnimationFrameToImageUtil().jinit_AnimationFrameToImageUtil_0()
    }

    initFields_AnimationFrameToImageUtil() {
    }

    jinit_AnimationFrameToImageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AnimationFrameToImageUtil()
        return this
    }
    static getInstance_0() {
        return AnimationFrameToImageUtil.f_instance
    }
    getInstanceTranslate_3(l_width, l_height, l_animationInterface) {
        l_image := GameFeatureImageCacheFactory.getInstance_0().get_3(JR.getClass(AnimationFrameToImageUtil.f_instance).getName_0(), (((JR.i32(l_width * 3)) >> ((1) & 31))), (((JR.i32(l_height * 3)) >> ((1) & 31))))
        l_graphics := l_image.getGraphics_0()
        l_tranlateX := ((l_width >> ((2) & 31)))
        l_tranlateY := ((l_height >> ((2) & 31)))
        l_graphics.translate_2(l_tranlateX, l_tranlateY)
        l_animationInterface.paintXY_3(l_graphics, 0, 0)
        l_graphics.translate_2(JR.i32(-(l_tranlateX)), JR.i32(-(l_tranlateY)))
        return l_image
    }
    getInstanceWH_3(l_width, l_height, l_animationInterface) {
        l_image := GameFeatureImageCacheFactory.getInstance_0().get_3(JR.getClass(AnimationFrameToImageUtil.f_instance).getName_0(), l_width, l_height)
        l_graphics := l_image.getGraphics_0()
        l_animationInterface.paintXY_3(l_graphics, 0, 0)
        return l_image
    }
}


