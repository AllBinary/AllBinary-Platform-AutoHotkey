; Generated Code Do Not Modify
; package org.allbinary.game.layer

class TiledLayerUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TiledLayerUtil")
            return
        TiledLayerUtil.f_instance := TiledLayerUtil().jinit_TiledLayerUtil_0()
    }

    initFields_TiledLayerUtil() {
    }

    jinit_TiledLayerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TiledLayerUtil()
        return this
    }
    static getInstance_0() {
        return TiledLayerUtil.f_instance
    }
    keepOnBorderdMapX_4(l_terrainTiledLayer, l_x, l_width, l_mapBorderBufferWidth) {
        l_newX := l_x
        l_maxRight := JR.i32(JR.i32(l_terrainTiledLayer.getWidth_0() - l_width) - l_mapBorderBufferWidth)
        if ((JR.i32(l_x + l_width) > l_maxRight)) {
            l_newX := l_maxRight
        }
        if ((l_x < l_mapBorderBufferWidth)) {
            l_newX := l_mapBorderBufferWidth
        }
        return l_newX
    }
    keepOnBorderdMapY_4(l_terrainTiledLayer, l_y, l_height, l_mapBorderBufferHeight) {
        l_newY := l_y
        l_maxBottom := JR.i32(JR.i32(l_terrainTiledLayer.getHeight_0() - l_height) - l_mapBorderBufferHeight)
        if ((JR.i32(l_y + l_height) > l_maxBottom)) {
            l_newY := l_maxBottom
        }
        if ((l_y < l_mapBorderBufferHeight)) {
            l_newY := l_mapBorderBufferHeight
        }
        return l_newY
    }
    keepOnMapX_3(l_terrainTiledLayer, l_x, l_width) {
        l_newX := l_x
        l_maxRight := JR.i32(l_terrainTiledLayer.getWidth_0() - l_width)
        if ((l_x >= l_maxRight)) {
            l_newX := l_maxRight
        }
        if ((l_x < 0)) {
            l_newX := 0
        }
        return l_newX
    }
    keepOnMapY_3(l_terrainTiledLayer, l_y, l_height) {
        l_newY := l_y
        l_maxBottom := JR.i32(l_terrainTiledLayer.getHeight_0() - l_height)
        if ((l_y >= l_maxBottom)) {
            l_newY := l_maxBottom
        }
        if ((l_y < 0)) {
            l_newY := 0
        }
        return l_newY
    }
}


