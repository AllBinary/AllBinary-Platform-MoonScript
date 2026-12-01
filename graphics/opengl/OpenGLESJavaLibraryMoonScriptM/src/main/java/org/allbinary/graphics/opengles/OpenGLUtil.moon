-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
OpenGLUtil = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLUtil'] = OpenGLUtil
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
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Image = java_lazy('javax.microedition.lcdui.Image')
LoadTextures = java_lazy('org.allbinary.device.LoadTextures')
OpenGLESGraphics = java_lazy('org.allbinary.device.OpenGLESGraphics')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
RendererStrings = java_lazy('org.allbinary.graphics.opengles.renderer.RendererStrings')
PreResourceImageUtil = java_lazy('org.allbinary.image.PreResourceImageUtil')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
OpenGLImageCache = java_lazy('org.allbinary.image.opengles.OpenGLImageCache')
OpenGLImageCacheFactory = java_lazy('org.allbinary.image.opengles.OpenGLImageCacheFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SynchObject = java_lazy('org.allbinary.thread.SynchObject')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
OpenGLCapabilities = java_lazy('org.allbinary.graphics.opengles.OpenGLCapabilities')
OpenGLLogUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLLogUtil')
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
OpenGLUtil.__index = OpenGLUtil
OpenGLUtil.className = 'OpenGLUtil'
OpenGLUtil.javaClassName = 'org.allbinary.graphics.opengles.OpenGLUtil'
OpenGLUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.renderStrings = RendererStrings.getInstance()
  self.canvasStrings = CanvasStrings.getInstance()
  self.displayInfoSingleton = DisplayInfoSingleton.getInstance()
  self.preResourceImageUtil = PreResourceImageUtil.getInstance()
  self.lockObject = SynchObject.new()
  self.anyType = SynchObject.new()
  self.list = BasicArrayListD.new()
  self.runnableList = BasicArrayListD.new()
  self.created = false
  self.surfaceCreatedAndInitialized = false
  return
OpenGLUtil._jinit = (self) ->
  OpenGLUtil._init_fields(self)
  return self
OpenGLUtil.new = ->
  return OpenGLUtil._jinit(setmetatable({}, OpenGLUtil))
OpenGLUtil.getInstance = ->
  return OpenGLUtil.instance_f
OpenGLUtil.onSurfaceCreated_j1 = (gl) =>
  jm_fn_3 = ->
    if not (self.created)
      self.created = true
      PreLogUtil.put(require('allbinary_java').to_string(CommonLabels.getInstance().START_LABEL) .. require('allbinary_java').to_string(tostring(OpenGLCapabilities.getInstance())), self, self.renderStrings.ON_SURFACE_CREATED)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.renderStrings.ON_SURFACE_CREATED, e)
  return
OpenGLUtil.onSurfaceCreated_j2 = (gl, loadTextures) =>
  jm_fn_4 = ->
    loadTextures\load(gl)
    OpenGLLogUtil.getInstance()\logError(gl)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.renderStrings.ON_SURFACE_CREATED, e)
  return
OpenGLUtil.onSurfaceCreated = (...) =>
  count = select('#', ...)
  if count == 1
    return self\onSurfaceCreated_j1(...)
  if count == 2
    return self\onSurfaceCreated_j2(...)
  error('No method onSurfaceCreated takes ' .. count .. ' arguments')
  return
OpenGLUtil.onSurfaceCreated__jdispatcher = OpenGLUtil.onSurfaceCreated
OpenGLUtil.onSurfaceChanged = (gl, graphics) =>
  if not (self.surfaceCreatedAndInitialized)
    graphics\init()
    self.surfaceCreatedAndInitialized = true
  graphics\update()
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\update(graphics)
  (OpenGLImageCacheFactory.getInstance())\update(gl)
  self\processRunnables()
  self\set(gl)
  return
OpenGLUtil.addImage = (image) =>
  encapsulateImage = self.preResourceImageUtil\encapsulate(image)
  if not rawequal(encapsulateImage, image)
    do
      self.list\add(encapsulateImage)
    return encapsulateImage
  return image
OpenGLUtil.clear = =>
  do
    self.list\clear()
  return
OpenGLUtil.addRunnable = (runnable) =>
  do
    if not (self.runnableList\contains(runnable))
      self.runnableList\add(runnable)
      self.displayInfoSingleton\add(self.canvasStrings.SCALED_IMAGES)
  return
OpenGLUtil.processRunnables = =>
  do
    runnable = nil
    size = self.runnableList\size()
    for index = 0, size - 1
      runnable = self.runnableList\get(index)
      runnable\run()
    self.runnableList\clear()
  return
OpenGLUtil.set = (gl) =>
  size = self.list\size()
  image = nil
  for index2 = 0, size - 1
    image = self.list\get(index2)
    image\set(gl)
  return
OpenGLUtil.instance_f = OpenGLUtil.new()
return OpenGLUtil

