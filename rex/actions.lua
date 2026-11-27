local function scale_axis(position, size, factor)
  local min_size = math.min(size, 0.15)
  local new_size = math.max(min_size, math.min(1, size * factor))
  local centered_position = position + (size - new_size) / 2
  return math.max(0, math.min(1 - new_size, centered_position)), new_size
end

local function find_floating_layer(windows, block_id)
  for _, window in ipairs(windows) do
    for _, layer in ipairs(window.layers) do
      if layer.kind == "floating" then
        for _, block in ipairs(layer.blocks) do
          if block.block_id == block_id then return layer end
        end
      end
    end
  end
end

rex.action{
  name = "scale_floating_pane",
  title = "Scale Floating Pane",
  args = { grow = "boolean" },
  repeats = true,
  run = function(ctx, args)
    if not ctx.block_id then return end

    local view, err = rex.session.view{}
    if err then error(err, 0) end

    local layer = find_floating_layer(view.windows, ctx.block_id)
    if not layer then return end

    local factor = args.grow and 1.04 or 1 / 1.04
    local bounds = layer.bounds
    local x, width = scale_axis(bounds[1], bounds[3], factor)
    local y, height = scale_axis(bounds[2], bounds[4], factor)
    local _, resize_err = rex.session.resize_layer{
      layer_id = layer.layer_id,
      bounds = { x, y, width, height },
    }
    if resize_err then error(resize_err, 0) end
  end,
}
