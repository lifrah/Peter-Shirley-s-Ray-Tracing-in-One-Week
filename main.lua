image_height = 256
image_width = 256

file = io.open("image.ppm", "w")
file:write("P3\n".. image_width.." ", image_height, "\n255\n")
-- print("P3\n".. image_width, image_height, "\n255\n")

for j = 0, image_width - 1, 1 do
   print("\rScanlines remaining: "..(image_height - j)..' ')
  for i = 0, image_height - 1, 1 do
    r = i*1.0/(image_width - 1)
    g = j*1.0/(image_height - 1)
    b = 0.0
    
    ir = math.floor(r * 255.999)
    ig = math.floor(g * 255.999)
    ib = math.floor(b * 255.999)
    
    file:write(ir.." ", ig.." ", ib.."\n")
    -- print(ir, ig, ib)
  end
end
file:close()
print("\rDone                          \n")