local lib = {}

function lib:init()
    HookSystem.hook(DarkMenu, "draw", function(orig, self)
        Draw.setColor(PALETTE["world_fill"])
        love.graphics.rectangle("fill", 0, 0, 640, 80)

        Draw.setColor(1, 1, 1, 1)
        if self.buttons[self.selected_submenu].desc_sprite then
            Draw.draw(self.buttons[self.selected_submenu].desc_sprite, 20, 24, 0, 2, 2)
        end

        for i = 1, #self.buttons do
            self:drawButton(i, 120 + ((i - 1) * self:getButtonSpacing()), 20)
        end
        Draw.setColor(1, 1, 1)

        love.graphics.setFont(self.font)
        love.graphics.print(Game:getConfig("darkCurrencyShort") .. " " .. Game.money, 520, 13)
        love.graphics.print(Kristal.getLibConfig("Points_lib", "pointsShort") .. " " .. Game.points, 520, 41)

        Object.draw(self)
    end)

    HookSystem.hook(TreasureChest, "init", function(orig, self, x, y, properties)
        orig(self, x, y, properties)
        self.points = properties["points"]
    end)

    HookSystem.hook(TreasureChest, "getDebugInfo", function(orig, self)
        local info = orig(self)
        if self.points then
            table.insert(info, Kristal.getLibConfig("Points_lib", "points")..": "..self.points)
        end
        return info
    end)

    HookSystem.hook(TreasureChest, "onInteract", function(orig, self, player, dir)
        if self.points then
            if self:getFlag("opened") then
                self.world:showText("* (The chest is empty.)")
            else
                Assets.playSound("locker")
                self.sprite:setFrame(2)
                self:setFlag("opened", true)
                Game.world:startCutscene(function(cutscene)
                    cutscene:text("* You opened the chest.")
                    local counter = PointsDisplay()
                    Game.world:addChild(counter)
                    cutscene:text("* Inside was "..self.points.." "..Kristal.getLibConfig("Points_lib", "points").."!")
                    Assets.playSound("item")
                    Game.points = Game.points + self.points
                    cutscene:text("* "..self.points.." "..Kristal.getLibConfig("Points_lib", "points").." was added to your SCORE.")
                    counter:remove()
                end)
            end
        else
            orig(self, player, dir)
        end
        return true
    end)
end

function lib:postInit(new_file)
end

function lib:save(data)
    data.points = Game.points
end

function lib:load(data)
    Game.points = data.points or 0
end

return lib
