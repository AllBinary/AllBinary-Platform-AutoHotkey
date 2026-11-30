; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLImageSpecificFactory extends JObject {
    f_imageFactory := JNull
    f_updating := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLImageSpecificFactory")
            return
        OpenGLImageSpecificFactory.f_instance := OpenGLImageSpecificFactory().jinit_OpenGLImageSpecificFactory_0()
    }

    initFields_OpenGLImageSpecificFactory() {
        this.f_imageFactory := OpenGLImageFactory.f_NULL_OPENGL_IMAGE_FACTORY
        this.f_updating := false
    }

    jinit_OpenGLImageSpecificFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLImageSpecificFactory()
        return this
    }
    static getInstance_0() {
        return OpenGLImageSpecificFactory.f_instance
    }
    setImageFactory_1(l_imageFactory) {
        this.f_imageFactory := l_imageFactory
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Selected Image Factory: ").append_1(StringUtil.getInstance_0().toString_1(this.f_imageFactory)).toString_0(), this, "setImageFactory")
    }
    getImageFactory_0() {
        return this.f_imageFactory
    }
}


