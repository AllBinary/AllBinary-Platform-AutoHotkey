; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLFeatureFactory extends JObject {
    f_OPENGL_OPTIONS := JNull
    f_OPENGL := JNull
    f_OPENGL_SURFACE_VIEW := JNull
    f_OPENGL_2D := JNull
    f_OPENGL_3D := JNull
    f_OPENGL_2D_AND_3D := JNull
    f_OPENGL_AUTO_SELECT := JNull
    f_OPENGL_MINIMUM := JNull
    f_OPENGL_AS_GAME_THREAD := JNull
    f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS := JNull
    f_IMAGE_COLOR_DEPTH_4444 := JNull
    f_IMAGE_COLOR_DEPTH_8888 := JNull
    f_IMAGE_COLOR_DEPTH_565 := JNull
    f_OPENGL_COLOR_DEPTH_4444 := JNull
    f_OPENGL_COLOR_DEPTH_8888 := JNull
    f_OPENGL_COLOR_DEPTH_565 := JNull
    f_OPENGL_DRAW_TEXTURE := JNull
    f_OPENGL_VERTEX_BUFFER_OBJECT := JNull
    f_OPENGL_SIMPLE_OBJECT3D_PROCESSOR := JNull
    f_OPENGL_COMPLEX_OBJECT3D_PROCESSOR := JNull
    f_OPENGL_SIMPLE_TEXTURE_PROCESSOR := JNull
    f_OPENGL_COMPLEX_TEXTURE_PROCESSOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLFeatureFactory")
            return
        OpenGLFeatureFactory.f_instance := OpenGLFeatureFactory().jinit_OpenGLFeatureFactory_0()
    }

    initFields_OpenGLFeatureFactory() {
        this.f_OPENGL_OPTIONS := OpenGLFeature().jinit_OpenGLFeature_1("OpenGL Options")
        this.f_OPENGL := OpenGLFeature().jinit_OpenGLFeature_1("OpenGL")
        this.f_OPENGL_SURFACE_VIEW := OpenGLFeature().jinit_OpenGLFeature_1("GLSurfaceView")
        this.f_OPENGL_2D := OpenGLFeature().jinit_OpenGLFeature_1("OpenGL 2D")
        this.f_OPENGL_3D := OpenGLFeature().jinit_OpenGLFeature_1("OpenGL 3D")
        this.f_OPENGL_2D_AND_3D := OpenGLFeature().jinit_OpenGLFeature_1("OpenGL 2D/3D")
        this.f_OPENGL_AUTO_SELECT := OpenGLFeature().jinit_OpenGLFeature_1("Auto Select")
        this.f_OPENGL_MINIMUM := OpenGLFeature().jinit_OpenGLFeature_1("Minimum")
        this.f_OPENGL_AS_GAME_THREAD := OpenGLFeature().jinit_OpenGLFeature_1("As game thread")
        this.f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS := OpenGLFeature().jinit_OpenGLFeature_1("As different threads")
        this.f_IMAGE_COLOR_DEPTH_4444 := OpenGLFeature().jinit_OpenGLFeature_1("4444")
        this.f_IMAGE_COLOR_DEPTH_8888 := OpenGLFeature().jinit_OpenGLFeature_1("8888")
        this.f_IMAGE_COLOR_DEPTH_565 := OpenGLFeature().jinit_OpenGLFeature_1("565")
        this.f_OPENGL_COLOR_DEPTH_4444 := OpenGLFeature().jinit_OpenGLFeature_1("4444")
        this.f_OPENGL_COLOR_DEPTH_8888 := OpenGLFeature().jinit_OpenGLFeature_1("8888")
        this.f_OPENGL_COLOR_DEPTH_565 := OpenGLFeature().jinit_OpenGLFeature_1("565")
        this.f_OPENGL_DRAW_TEXTURE := OpenGLFeature().jinit_OpenGLFeature_1("GL_OES_draw_texture")
        this.f_OPENGL_VERTEX_BUFFER_OBJECT := OpenGLFeature().jinit_OpenGLFeature_1("vertex_buffer_object")
        this.f_OPENGL_SIMPLE_OBJECT3D_PROCESSOR := OpenGLFeature().jinit_OpenGLFeature_1("Simple Object3d Processor")
        this.f_OPENGL_COMPLEX_OBJECT3D_PROCESSOR := OpenGLFeature().jinit_OpenGLFeature_1("Complex Object3d Processor")
        this.f_OPENGL_SIMPLE_TEXTURE_PROCESSOR := OpenGLFeature().jinit_OpenGLFeature_1("Simple Texture Processor")
        this.f_OPENGL_COMPLEX_TEXTURE_PROCESSOR := OpenGLFeature().jinit_OpenGLFeature_1("Complex Texture Processor")
    }
    static getInstance_0() {
        return OpenGLFeatureFactory.f_instance
    }
    jinit_OpenGLFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLFeatureFactory()
        return this
    }
}


