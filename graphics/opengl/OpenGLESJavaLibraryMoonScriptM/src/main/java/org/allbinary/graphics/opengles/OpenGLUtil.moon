-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
OpenGLUtil = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLUtil'] = OpenGLUtil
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
OpenGLUtil.__index = OpenGLUtil
OpenGLUtil.className = 'OpenGLUtil'
OpenGLUtil.javaClassName = 'org.allbinary.graphics.opengles.OpenGLUtil'
OpenGLUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pOpenGLUtil = CommonStrings.getInstance()
  self.renderStrings_pOpenGLUtil = RendererStrings.getInstance()
  self.canvasStrings = CanvasStrings.getInstance()
  self.displayInfoSingleton = DisplayInfoSingleton.getInstance()
  self.preResourceImageUtil_pOpenGLUtil = PreResourceImageUtil.getInstance()
  self.lockObject_pOpenGLUtil = SynchObject.new()
  self.anyType_pOpenGLUtil = SynchObject.new()
  self.list_pOpenGLUtil = BasicArrayListD.new()
  self.runnableList = BasicArrayListD.new()
  self.created_pOpenGLUtil = false
  self.surfaceCreatedAndInitialized_pOpenGLUtil = false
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
    if not (self.created_pOpenGLUtil)
      self.created_pOpenGLUtil = true
      PreLogUtil.put(require('allbinary_java').to_string(CommonLabels.getInstance().START_LABEL) .. require('allbinary_java').to_string(require('allbinary_java').to_string(OpenGLCapabilities.getInstance())), self, self.renderStrings_pOpenGLUtil.ON_SURFACE_CREATED)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pOpenGLUtil.EXCEPTION, self, self.renderStrings_pOpenGLUtil.ON_SURFACE_CREATED, e)
  if not try_ok
    error(try_error, 0)
  return
OpenGLUtil.onSurfaceCreated_j2 = (gl, loadTextures) =>
  jm_fn_4 = ->
    loadTextures\load(gl)
    OpenGLLogUtil.getInstance()\logError(gl)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pOpenGLUtil.EXCEPTION, self, self.renderStrings_pOpenGLUtil.ON_SURFACE_CREATED, e)
  if not try_ok
    error(try_error, 0)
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
  if not (self.surfaceCreatedAndInitialized_pOpenGLUtil)
    graphics\init()
    self.surfaceCreatedAndInitialized_pOpenGLUtil = true
  graphics\update()
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\update(graphics)
  (OpenGLImageCacheFactory.getInstance())\update(gl)
  self\processRunnables()
  self\set(gl)
  return
OpenGLUtil.addImage = (image) =>
  encapsulateImage = self.preResourceImageUtil_pOpenGLUtil\encapsulate(image)
  if not rawequal(encapsulateImage, image)
    do
      self.list_pOpenGLUtil\add(encapsulateImage)
    return encapsulateImage
  return image
OpenGLUtil.clear = =>
  do
    self.list_pOpenGLUtil\clear()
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
  size = self.list_pOpenGLUtil\size()
  image = nil
  for index2 = 0, size - 1
    image = self.list_pOpenGLUtil\get(index2)
    image\set(gl)
  return
OpenGLUtil.instance_f = OpenGLUtil.new()
return OpenGLUtil

