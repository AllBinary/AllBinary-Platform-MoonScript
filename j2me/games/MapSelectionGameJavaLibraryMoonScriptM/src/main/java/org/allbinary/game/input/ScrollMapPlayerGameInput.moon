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
-- package org.allbinary.game.input
ScrollMapPlayerGameInput = {}
package.loaded['org.allbinary.game.input.ScrollMapPlayerGameInput'] = ScrollMapPlayerGameInput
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
ScrollMapEvent = java_lazy('org.allbinary.layer.event.ScrollMapEvent')
ScrollMapEventHandler = java_lazy('org.allbinary.layer.event.ScrollMapEventHandler')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PlayerGameInput = require('org.allbinary.game.input.PlayerGameInput')
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
GameInputProcessorUtil = java_lazy('org.allbinary.game.input.GameInputProcessorUtil')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
ScrollMapDownGameInputProcessor = java_lazy('org.allbinary.game.input.ScrollMapDownGameInputProcessor')
ScrollMapLeftGameInputProcessor = java_lazy('org.allbinary.game.input.ScrollMapLeftGameInputProcessor')
ScrollMapRightGameInputProcessor = java_lazy('org.allbinary.game.input.ScrollMapRightGameInputProcessor')
ScrollMapUpGameInputProcessor = java_lazy('org.allbinary.game.input.ScrollMapUpGameInputProcessor')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
ScrollMapPlayerGameInput.__index = ScrollMapPlayerGameInput
ScrollMapPlayerGameInput.className = 'ScrollMapPlayerGameInput'
ScrollMapPlayerGameInput.javaClassName = 'org.allbinary.game.input.ScrollMapPlayerGameInput'
setmetatable(ScrollMapPlayerGameInput, {__index: PlayerGameInput})
ScrollMapPlayerGameInput._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  self.border = 150
  if self.inputList == nil
    self.inputList = nil
  self.isSingleKeyProcessing = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
  if self.geographicMapInterface == nil
    self.geographicMapInterface = nil
  if self.maxBottom == nil
    self.maxBottom = 0
  if self.maxRight == nil
    self.maxRight = 0
  self.scrollMapEvent = ScrollMapEvent.new(self)
  return
ScrollMapPlayerGameInput._jinit = (self, geographicMapInterface, list, playerInputId) ->
  java_super_init(PlayerGameInput, self, list, BasicArrayListD.new(), playerInputId)
  ScrollMapPlayerGameInput._init_fields(self)
  self\initInputProcessors()
  self.geographicMapInterface = geographicMapInterface
  self.inputList = list
  self\init()
  return self
ScrollMapPlayerGameInput.new = (...) ->
  self = setmetatable({}, ScrollMapPlayerGameInput)
  ScrollMapPlayerGameInput._jinit(self, ...)
  return self
ScrollMapPlayerGameInput.move = (dx, dy) =>
  terrainTiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  terrainTiledLayer\moveDXY(-dx, -dy)
  self.scrollMapEvent\setDxDy(-dx, -dy)
  ScrollMapEventHandler.getInstance()\fireEvent(self.scrollMapEvent)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'move', 2, jm_fn_4)
ScrollMapPlayerGameInput.init = =>
  self.maxBottom = self\getSpecialHeight()
  self.maxRight = self\getSpecialWidth()
  return
java_overload(ScrollMapPlayerGameInput, 'init', 0)
ScrollMapPlayerGameInput.scrollMiddleX = =>
  terrainTiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  displayInfo = DisplayInfoSingleton.getInstance()
  self\move(-terrainTiledLayer\getXP(), 0)
  if terrainTiledLayer\getWidth() < displayInfo\getLastWidth()
    diffX = ((((displayInfo\getLastWidth() - terrainTiledLayer\getWidth())) // (1 << (1))))
    self\move(-diffX, 0)
  else
    diffX = ((((terrainTiledLayer\getWidth() - displayInfo\getLastWidth())) // (1 << (1))))
    self\move(diffX, 0)
  return
java_overload(ScrollMapPlayerGameInput, 'scrollMiddleX', 0)
ScrollMapPlayerGameInput.scrollY = (anchor) =>
  terrainTiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  displayInfo = DisplayInfoSingleton.getInstance()
  if rawequal(anchor, Graphics.TOP)
    self.logUtil\putF('Top', self, 'scrollY')
  elseif rawequal(anchor, Graphics.BOTTOM)
    self.logUtil\putF('Bottom', self, 'scrollY')
    diffY = (terrainTiledLayer\getHeight() - displayInfo\getLastHeight())
    self\move(0, diffY)
  elseif rawequal(anchor, Graphics.VCENTER)
    self.logUtil\putF('Center', self, 'scrollY')
    diffY = (terrainTiledLayer\getHeight() - displayInfo\getLastHeight()) / 2
    self\move(0, diffY)
  else
    error(require('java.lang.Exception').new('No Such Anchor Supported'), 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'scrollY', 1, jm_fn_5)
ScrollMapPlayerGameInput.up = =>
  y = self.geographicMapInterface\getAllBinaryTiledLayer()\getYP() - 10
  if self\keepOnMapMinY(y)
    self\move(0, -10)
  return
java_overload(ScrollMapPlayerGameInput, 'up', 0)
ScrollMapPlayerGameInput.down = =>
  y = (-self.geographicMapInterface\getAllBinaryTiledLayer()\getYP()) + 10
  if self\keepOnMapMaxY(y)
    self\move(0, 10)
  return
java_overload(ScrollMapPlayerGameInput, 'down', 0)
ScrollMapPlayerGameInput.right = =>
  x = self.geographicMapInterface\getAllBinaryTiledLayer()\getYP() + 10
  if self\keepOnMapMinX(x)
    self\move(10, 0)
  return
java_overload(ScrollMapPlayerGameInput, 'right', 0)
ScrollMapPlayerGameInput.left = =>
  x = (-self.geographicMapInterface\getAllBinaryTiledLayer()\getYP()) - 10
  if self\keepOnMapMaxX(x)
    self\move(-10, 0)
  return
java_overload(ScrollMapPlayerGameInput, 'left', 0)
ScrollMapPlayerGameInput.initInputProcessors = =>
  self.inputProcessorArray[Canvas.UP + 1] = ScrollMapUpGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.DOWN + 1] = ScrollMapDownGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_NUM9 + 1] = ScrollMapRightGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_NUM7 + 1] = ScrollMapLeftGameInputProcessor.new(self)
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return
java_overload(ScrollMapPlayerGameInput, 'initInputProcessors', 0)
ScrollMapPlayerGameInput.processInputKey = (key) =>
  self.inputProcessorArray[key + 1]\processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'processInputKey', 1, jm_fn_6)
ScrollMapPlayerGameInput.processInput = (layerManager) =>
  jm_fn_7 = ->
    size = self.inputList\size()
    key = 0
    for index = 0, size - 1
      gameKeyEvent = self.inputList\get(index)
      key = gameKeyEvent\getKey()
      self\processInputKey(key)
    if self.isSingleKeyProcessing
      self\clear()
    else
      self\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(ScrollMapPlayerGameInput, 'processInput', 1, jm_fn_8)
ScrollMapPlayerGameInput.getSpecialHeight = =>
  terrainTiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  displayInfo = DisplayInfoSingleton.getInstance()
  if terrainTiledLayer\getHeight() > displayInfo\getLastHeight()
    return terrainTiledLayer\getHeight() - displayInfo\getLastHeight()
  else
    return displayInfo\getLastHeight() - terrainTiledLayer\getHeight() + terrainTiledLayer\getCellHeight()
  return
java_overload(ScrollMapPlayerGameInput, 'getSpecialHeight', 0)
ScrollMapPlayerGameInput.getSpecialWidth = =>
  terrainTiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  displayInfo = DisplayInfoSingleton.getInstance()
  if terrainTiledLayer\getWidth() > displayInfo\getLastWidth()
    return terrainTiledLayer\getWidth() - displayInfo\getLastWidth()
  else
    return displayInfo\getLastWidth() - terrainTiledLayer\getWidth() + terrainTiledLayer\getCellWidth()
  return
java_overload(ScrollMapPlayerGameInput, 'getSpecialWidth', 0)
ScrollMapPlayerGameInput.keepOnMapMaxY = (newY) =>
  y = self.geographicMapInterface\getAllBinaryTiledLayer()\getYP()
  if y > self.maxBottom + self.border
    return false
  else
    return true
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'keepOnMapMaxY', 1, jm_fn_9)
ScrollMapPlayerGameInput.keepOnMapMinY = (newY) =>
  y = self.geographicMapInterface\getAllBinaryTiledLayer()\getYP()
  if y < (-self.border)
    return false
  else
    return true
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'keepOnMapMinY', 1, jm_fn_10)
ScrollMapPlayerGameInput.keepOnMapMaxX = (newX) =>
  x = self.geographicMapInterface\getAllBinaryTiledLayer()\getXP()
  if x < (-self.maxRight) - self.border
    return false
  else
    return true
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'keepOnMapMaxX', 1, jm_fn_11)
ScrollMapPlayerGameInput.keepOnMapMinX = (newX) =>
  x = self.geographicMapInterface\getAllBinaryTiledLayer()\getXP()
  if x > self.border
    return false
  else
    return true
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ScrollMapPlayerGameInput, 'keepOnMapMinX', 1, jm_fn_12)
return ScrollMapPlayerGameInput

