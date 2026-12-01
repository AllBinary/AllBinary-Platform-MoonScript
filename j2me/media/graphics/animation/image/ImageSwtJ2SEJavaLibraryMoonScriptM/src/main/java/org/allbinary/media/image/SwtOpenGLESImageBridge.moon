-- Generated Code Do Not Modify
-- package org.allbinary.media.image
SwtOpenGLESImageBridge = {}
package.loaded['org.allbinary.media.image.SwtOpenGLESImageBridge'] = SwtOpenGLESImageBridge
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
Image = java_lazy('javax.microedition.lcdui.Image')
OpenGLUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLUtil')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
OpenGLESImageExclusionUtil = java_lazy('org.allbinary.image.opengles.OpenGLESImageExclusionUtil')
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
SwtOpenGLESImageBridge.__index = SwtOpenGLESImageBridge
SwtOpenGLESImageBridge.className = 'SwtOpenGLESImageBridge'
SwtOpenGLESImageBridge.javaClassName = 'org.allbinary.media.image.SwtOpenGLESImageBridge'
SwtOpenGLESImageBridge._jinit = (self) ->
  return self
SwtOpenGLESImageBridge.new = (...) ->
  self = setmetatable({}, SwtOpenGLESImageBridge)
  SwtOpenGLESImageBridge._jinit(self, ...)
  return self
SwtOpenGLESImageBridge.addImage = (util, image) ->
  return util\addImage(image)
SwtOpenGLESImageBridge.isCustomScaling = (util, image) ->
  return util\isCustomScaling(image)
SwtOpenGLESImageBridge.getOpenGLESImage = (image) ->
  return image
SwtOpenGLESImageBridge.getBitmapImage = (image) ->
  return image.openGLBitmap\getImage()
SwtOpenGLESImageBridge.asImage = (image) ->
  return image
return SwtOpenGLESImageBridge

