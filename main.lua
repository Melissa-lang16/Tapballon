--OCULTAR LA BARRA DE ESTADO--
display.setStatusBar(display.HiddenStatusBar)

--VARIABLES GLOBALES--
local puntuacion = 0
local velocidad = 2
local direccionX = 1
local direccionY = 1

--AGREGAR FONDO--
local fondo = display.newImageRect("Fondo.png", display.contentWidth, display.contentHeight)
fondo.x = display.contentCenterX
fondo.y = display.contentCenterY

--AGREGAR MARCADORES DE PUNTUACION-- 
local marcador = display.newText("Puntos: 0", display.contentCenterX, 40, native.systemFont, 30)
marcador:setFillColor(1, 1, 1)

--CREAR EL CIRCULO EN MOVIMIENTO--
local circulo = display.newImageRect("Circulo.png", 80, 80)
circulo.x = math.random(80, display.contentWidth - 80)
circulo.y = math.random(80, display.contentHeight - 80)

--FUNCIÓN PARA MOVER EL CIRCULO--
local function moverCirculo(event)
    circulo.x = circulo.x + (velocidad * direccionX)
    circulo.y = circulo.y + (velocidad * direccionY)

    --REBOTAR EN LOS BORDES DE LA PANTALLA
    if circulo.x >= display.contentWidth - 40 or circulo.x <= 40 then
        direccionX = -direccionX
    end
    if circulo.y >= display.contentHeight - 40 or circulo.y <= 40 then
        direccionY = -direccionY
    end
end

--FUNCIÓN AL TOCAR EL CIRCULO--
local function tocarCirculo(event)
    if event.phase == "began" then
        puntuacion = puntuacion + 1
        marcador.text = "Puntos: " .. puntuacion
        circulo.x = math.random(80, display.contentWidth - 80)
        circulo.y = math.random(80, display.contentHeight - 80)

    --AUMENTAR VELOCIDAD CADA 10 PUNTOS--
        if puntuacion % 10 == 0 then
            velocidad = velocidad + 1
        end
    end
end

--AGREGAR EVENTOS--
Runtime:addEventListener("enterFrame", moverCirculo)-- Movimiento continuo
circulo:addEventListener("touch", tocarCirculo)-- Evento de toque