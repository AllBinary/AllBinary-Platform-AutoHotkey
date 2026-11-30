; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OrthogonalLightingOpenGLProcessorFactory extends JObject {
    f_sceneLightingOrthogonalModeOpenGLProcessor := JNull
    f_sceneLightsOrthogonalModeOpenGLProcessor := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OrthogonalLightingOpenGLProcessorFactory")
            return
        OrthogonalLightingOpenGLProcessorFactory.f_instance := OrthogonalLightingOpenGLProcessorFactory().jinit_OrthogonalLightingOpenGLProcessorFactory_0()
    }

    initFields_OrthogonalLightingOpenGLProcessorFactory() {
        this.f_sceneLightingOrthogonalModeOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_sceneLightsOrthogonalModeOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
    }

    jinit_OrthogonalLightingOpenGLProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrthogonalLightingOpenGLProcessorFactory()
        return this
    }
    static getInstance_0() {
        return OrthogonalLightingOpenGLProcessorFactory.f_instance
    }
}


