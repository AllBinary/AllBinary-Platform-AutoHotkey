; Generated Code Do Not Modify
; package org.allbinary.game.layer.geological.resources

class GeologicalResource extends JObject {
    f_total := 0
    f_initTotal := 0

    initFields_GeologicalResource() {
    }
    jinit_GeologicalResource_1(l_initTotal) {
        this.jinit_JObject_0()
        this.initFields_GeologicalResource()
        this.f_initTotal := l_initTotal
        this.init_0()
        return this
    }
    init_0() {
        this.setTotal_1(this.f_initTotal)
    }
    add_1(l_value) {
        l_max := JInteger.f_MAX_VALUE
        if ((JR.i32(this.getTotal_0() + l_value) > l_max)) {
            this.setTotal_1(l_max)
        } else {
            this.setTotal_1(JR.i32(this.getTotal_0() + l_value))
        }
    }
    remove_1(l_value) {
        if ((JR.i32(this.getTotal_0() - l_value) < 0)) {
            this.setTotal_1(0)
        } else {
            this.setTotal_1(JR.i32(this.getTotal_0() - l_value))
        }
    }
    getTotal_0() {
        return this.f_total
    }
    setTotal_1(l_total) {
        this.f_total := l_total
    }
}


