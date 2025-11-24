local PointsDisplay, super = Class(Object)

function PointsDisplay:init()
    super.init(self, 0, 0)
    self:setLayer(WORLD_LAYERS["below_ui"])

    self.parallax_x = 0
    self.parallax_y = 0

    self.font = Assets.getFont("main")

    self.amount = Game.points

    self.display_box = UIBox(242, 212, 157, 17)
    self:addChild(self.display_box)
end

function PointsDisplay:update()
    super.update(self)

    if self.amount ~= Game.points then
        self.amount = math.ceil(MathUtils.lerp(self.amount, Game.points, 0.2))
    end
end

function PointsDisplay:draw()
    super.draw(self)

    love.graphics.setFont(self.font)
    Draw.setColor(PALETTE["world_text"])
    love.graphics.print(self.amount, 270 - self.font:getWidth(self.amount)/2, 204)
    love.graphics.print(" "..Kristal.getLibConfig("Points_lib", "points"), 300, 204)
end

return PointsDisplay
