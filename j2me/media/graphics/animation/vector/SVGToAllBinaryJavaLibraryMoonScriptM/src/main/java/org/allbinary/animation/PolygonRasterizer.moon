-- Generated Code Do Not Modify
-- package org.allbinary.animation
PolygonRasterizer = {}
package.loaded['org.allbinary.animation.PolygonRasterizer'] = PolygonRasterizer
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
FixedPoint = java_lazy('org.allbinary.animation.FixedPoint')
PathParser = java_lazy('org.allbinary.animation.PathParser')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
PolygonRasterizer.__index = PolygonRasterizer
PolygonRasterizer.className = 'PolygonRasterizer'
PolygonRasterizer.javaClassName = 'org.allbinary.animation.PolygonRasterizer'
PolygonRasterizer._jinit = (self) ->
  return self
PolygonRasterizer.new = ->
  return PolygonRasterizer._jinit(setmetatable({}, PolygonRasterizer))
PolygonRasterizer.getInstance = ->
  return PolygonRasterizer.instance_f
PolygonRasterizer.getPixelBuffer = (svgPath, pathX, pathY, pixelBuffer, width, height) =>
  pointCount = PathParser.parsePath(svgPath, pathX, pathY, (pathX.n or (#pathX)))
  for i = 0, (pixelBuffer.n or (#pixelBuffer)) - 1
    pixelBuffer[i + 1] = (0xFFFFFFFF - 0x100000000)
  PolygonRasterizer.getInstance()\fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, (0xFFFF00FF - 0x100000000))
  return pixelBuffer
PolygonRasterizer.fillPolygon = (polyX, polyY, numPoints, buffer, width, height, colorRGB) =>
  if numPoints < 3
    return
  fixedPoint = FixedPoint.getInstance()
  x = java_typed_array('I', java_new_array(0, numPoints))
  y = java_typed_array('I', java_new_array(0, numPoints))
  minY = height
  maxY = 0
  for i = 0, numPoints - 1
    x[i + 1] = fixedPoint\toInt(polyX[i + 1])
    y[i + 1] = fixedPoint\toInt(polyY[i + 1])
    if y[i + 1] < minY
      minY = y[i + 1]
    if y[i + 1] > maxY
      maxY = y[i + 1]
  if minY < 0
    minY = 0
  if maxY >= height
    maxY = (((height - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  scanlineX = java_typed_array('I', java_new_array(0, numPoints))
  for scanY = minY, maxY
    intersectCount = 0
    for i = 0, numPoints - 1
      next = java_irem((i + 1), numPoints)
      x1 = x[i + 1]
      y1 = y[i + 1]
      x2 = x[next + 1]
      y2 = y[next + 1]
      if (y1 < scanY and y2 >= scanY) or (y2 < scanY and y1 >= scanY)
        if not rawequal(y2, y1)
          interX = (((x1 + java_idiv(((((scanY - y1) * (x2 - x1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((y2 - y1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          do
            jm_fn_3 = ->
              java_v = intersectCount
              intersectCount = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
              return java_v
            java_a, java_i = scanlineX, (jm_fn_3)()
            java_a[java_i + 1] = interX
    for i = 0, (((intersectCount - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1
      for j = i + 1, intersectCount - 1
        if scanlineX[i + 1] > scanlineX[j + 1]
          temp = scanlineX[i + 1]
          scanlineX[i + 1] = scanlineX[j + 1]
          scanlineX[j + 1] = temp
    for i = 0, intersectCount - 1, 2
      if (((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= intersectCount
        break
      startX = scanlineX[i + 1]
      endX = scanlineX[i + 1 + 1]
      if startX < 0
        startX = 0
      if endX >= width
        endX = (((width - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      rowOffset = (((scanY * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      for pixelX = startX, endX
        buffer[rowOffset + pixelX + 1] = colorRGB
  return
PolygonRasterizer.main = (args) =>
  width = 100
  height = 100
  pathX = java_typed_array('I', java_new_array(0, 200))
  pathY = java_typed_array('I', java_new_array(0, 200))
  pixelBuffer = java_typed_array('I', java_new_array(0, width * height))
  svgPath = 'M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z'
  PolygonRasterizer.getInstance()\getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height)
  return
PolygonRasterizer.instance_f = PolygonRasterizer.new()
return PolygonRasterizer

