; Generated Code Do Not Modify
; package org.allbinary.animation

class ShapeTypeFactory extends JObject {
    f_KEY_LINE := JNull
    f_KEY_CIRCLE := JNull
    f_KEY_RECTANGLE := JNull
    f_KEY_RECT := JNull
    f_LINE := JNull
    f_CIRCLE := JNull
    f_RECTANGLE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShapeTypeFactory")
            return
        ShapeTypeFactory.f_instance := ShapeTypeFactory().jinit_ShapeTypeFactory_0()
    }

    initFields_ShapeTypeFactory() {
        this.f_KEY_LINE := "line"
        this.f_KEY_CIRCLE := "circle"
        this.f_KEY_RECTANGLE := "rectangle"
        this.f_KEY_RECT := "rect"
    }
    static getInstance_0() {
        return ShapeTypeFactory.f_instance
    }
    jinit_ShapeTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ShapeTypeFactory()
        this.f_LINE := ShapeType().jinit_ShapeType_1(this.f_KEY_LINE)
        this.f_CIRCLE := ShapeType().jinit_ShapeType_1(this.f_KEY_CIRCLE)
        this.f_RECTANGLE := ShapeType().jinit_ShapeType_1(this.f_KEY_RECTANGLE)
        return this
    }
}


