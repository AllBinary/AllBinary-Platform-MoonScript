-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
OpenGLESGL11VBOImage = {}
package.loaded['org.allbinary.image.opengles.OpenGLESGL11VBOImage'] = OpenGLESGL11VBOImage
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
ByteBuffer = java_lazy('java.nio.ByteBuffer')
ByteOrder = java_lazy('java.nio.ByteOrder')
FloatBuffer = java_lazy('java.nio.FloatBuffer')
GL = java_lazy('javax.microedition.khronos.opengles.GL')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Image = java_lazy('javax.microedition.lcdui.Image')
OpenGLLogUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLLogUtil')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
GLUtil = java_lazy('org.allbinary.opengles.GLUtil')
PlatformBitmapBaseFactory = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBaseFactory')
PlatformTextureBaseFactory = java_lazy('org.allbinary.platform.opengles.PlatformTextureBaseFactory')
OpenGLESImage = require('org.allbinary.image.opengles.OpenGLESImage')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
OpenGLESGL11VBOImage.__index = OpenGLESGL11VBOImage
OpenGLESGL11VBOImage.className = 'OpenGLESGL11VBOImage'
OpenGLESGL11VBOImage.javaClassName = 'org.allbinary.image.opengles.OpenGLESGL11VBOImage'
setmetatable(OpenGLESGL11VBOImage, {__index: OpenGLESImage})
OpenGLESGL11VBOImage._init_fields = =>
  self.glUtil_pOpenGLESGL11VBOImage = GLUtil.getInstance()
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage = ByteBuffer.allocateDirect(4 * 4 * 2)\order(ByteOrder.nativeOrder())\asFloatBuffer()
  self.regionRectangleFloatArray = {jt: 'F', 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}
  self.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3)\order(ByteOrder.nativeOrder())\asFloatBuffer()
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage = java_typed_array('F', java_new_array(0.0, 8))
  self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage = ByteBuffer.allocateDirect(4 * 4 * 2)\order(ByteOrder.nativeOrder())\asFloatBuffer()
  return
OpenGLESGL11VBOImage._jinit = (self, image, bitmapFactory, textureFactory) ->
  java_super_init(OpenGLESImage, self, image, bitmapFactory, textureFactory)
  OpenGLESGL11VBOImage._init_fields(self)
  self\initVertices()
  self.regionRectangleVertexFloatBuffer\put(FloatBuffer.wrap(self.regionRectangleFloatArray))
  self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(FloatBuffer.wrap(self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage))
  return self
OpenGLESGL11VBOImage.new = (...) ->
  self = setmetatable({}, OpenGLESGL11VBOImage)
  OpenGLESGL11VBOImage._jinit(self, ...)
  return self
OpenGLESGL11VBOImage.initVertices = =>
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(0.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(1.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(1.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(1.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(0.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(0.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(1.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\put(0.0)
  self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage\rewind()
  return
java_overload(OpenGLESGL11VBOImage, 'initVertices', 0, nil, '')
OpenGLESGL11VBOImage.set = (gl) =>
  gl10 = gl
  if java_super(OpenGLESImage, 'initTexture', 1)(self, gl10)
    self.textureFactory\load(gl10, GL10.GL_TEXTURE_2D, 0, self, 0, true)
    gl10\glDisable(GL10.GL_TEXTURE_2D)
    OpenGLLogUtil.getInstance()\logError(gl10, self)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(OpenGLESGL11VBOImage, 'set', 1, jm_fn_3, 'ClassOrInterfaceType:GL')
OpenGLESGL11VBOImage.drawRegion = (gl, viewHeight, x_src, y_src, width, height, x, y, z) =>
  x_src = x_src + 0.0
  y_src = y_src + 0.0
  width = width + 0.0
  height = height + 0.0
  self.regionRectangleFloatArray[1] = (x + 0.0)
  self.regionRectangleFloatArray[8] = ((((viewHeight - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
  self.regionRectangleFloatArray[2] = self.regionRectangleFloatArray[8] - height
  self.regionRectangleFloatArray[4] = (x + 0.0) + width
  self.regionRectangleFloatArray[5] = self.regionRectangleFloatArray[2]
  self.regionRectangleFloatArray[7] = (x + 0.0)
  self.regionRectangleFloatArray[10] = self.regionRectangleFloatArray[4]
  self.regionRectangleFloatArray[11] = self.regionRectangleFloatArray[8]
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[1] = x_src / (self\getWidth() + 0.0)
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[2] = (y_src + height) / (self\getHeight() + 0.0)
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[3] = (x_src + width) / (self\getWidth() + 0.0)
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[4] = self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[2]
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[5] = self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[1]
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[6] = y_src / (self\getHeight() + 0.0)
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[7] = self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[3]
  self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[8] = self.regionTextureRectangleFloatArray_pOpenGLESGL11VBOImage[6]
  self.glUtil_pOpenGLESGL11VBOImage\position(self.regionRectangleVertexFloatBuffer, 0)
  gl\glVertexPointer(3, GL10.GL_FLOAT, 0, self.regionRectangleVertexFloatBuffer)
  gl\glEnableClientState(GL10.GL_VERTEX_ARRAY)
  gl\glEnable(GL10.GL_TEXTURE_2D)
  gl\glBindTexture(GL10.GL_TEXTURE_2D, self.openGLESImageProperties.textureID)
  gl\glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
  self.glUtil_pOpenGLESGL11VBOImage\position(self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage, 0)
  gl\glTexCoordPointer(2, GL10.GL_FLOAT, 0, self.regionTextureVertexFloatBuffer_pOpenGLESGL11VBOImage)
  gl\glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
  gl\glDisableClientState(GL10.GL_VERTEX_ARRAY)
  gl\glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
  gl\glDisable(GL10.GL_TEXTURE_2D)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8, java_a9) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number' and type(java_a5) == 'number' and type(java_a6) == 'number' and type(java_a7) == 'number' and type(java_a8) == 'number' and type(java_a9) == 'number'
  java_overload(OpenGLESGL11VBOImage, 'drawRegion', 9, jm_fn_4, 'ClassOrInterfaceType:GL10,INT:,FLOAT:,FLOAT:,FLOAT:,FLOAT:,INT:,INT:,INT:')
OpenGLESGL11VBOImage.draw = (gl, x, y, z) =>
  self.regionRectangleFloatArray[1] = (x + 0.0)
  self.regionRectangleFloatArray[8] = (((((DisplayInfoSingleton.getInstance()\getLastHeight() - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)
  self.regionRectangleFloatArray[2] = self.regionRectangleFloatArray[8] - (self\getHeight() + 0.0)
  self.regionRectangleFloatArray[4] = (((((x + self\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)
  self.regionRectangleFloatArray[5] = self.regionRectangleFloatArray[2]
  self.regionRectangleFloatArray[7] = (x + 0.0)
  self.regionRectangleFloatArray[10] = self.regionRectangleFloatArray[4]
  self.regionRectangleFloatArray[11] = self.regionRectangleFloatArray[8]
  self.glUtil_pOpenGLESGL11VBOImage\position(self.regionRectangleVertexFloatBuffer, 0)
  gl\glVertexPointer(3, GL10.GL_FLOAT, 0, self.regionRectangleVertexFloatBuffer)
  gl\glEnableClientState(GL10.GL_VERTEX_ARRAY)
  gl\glEnable(GL10.GL_TEXTURE_2D)
  gl\glBindTexture(GL10.GL_TEXTURE_2D, self.openGLESImageProperties.textureID)
  gl\glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
  self.glUtil_pOpenGLESGL11VBOImage\position(self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage, 0)
  gl\glTexCoordPointer(2, GL10.GL_FLOAT, 0, self.textureVertexFloatBuffer_pOpenGLESGL11VBOImage)
  gl\glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
  gl\glDisableClientState(GL10.GL_VERTEX_ARRAY)
  gl\glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
  gl\glDisable(GL10.GL_TEXTURE_2D)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(OpenGLESGL11VBOImage, 'draw', 4, jm_fn_5, 'ClassOrInterfaceType:GL10,INT:,INT:,INT:')
return OpenGLESGL11VBOImage

