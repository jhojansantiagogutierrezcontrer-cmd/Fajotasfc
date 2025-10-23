local DIRECCION_MEMORIA_PLANTA = 0xAAAAAAAA
local VALOR_PLANTA_DUPLICAR = 1

local DIRECCION_MEMORIA_BRAINROT = 0xBBBBBBBB
local VALOR_BRAINROT_DUPLICAR = 1

local dupeButton = gui.addbutton("Dupe!", 10, 10, 80, 30)

emu.registerevent(function()
    if gui.getbutton(dupeButton) then
        if DIRECCION_MEMORIA_PLANTA ~= 0xAAAAAAAA then
            memory.writebyte(DIRECCION_MEMORIA_PLANTA, VALOR_PLANTA_DUPLICAR)
        end

        if DIRECCION_MEMORIA_BRAINROT ~= 0xBBBBBBBB then
            memory.writebyte(DIRECCION_MEMORIA_BRAINROT, VALOR_BRAINROT_DUPLICAR)
        end

        emu.frameadvance()
        emu.frameadvance()
    end
end)
