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
-- package org.allbinary.graphics.displayable
DisplayInfoSingleton = {}
package.loaded['org.allbinary.graphics.displayable.DisplayInfoSingleton'] = DisplayInfoSingleton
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
Displayable = java_lazy('javax.microedition.lcdui.Displayable')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
LastDisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
SWTJOGLProcessor = java_lazy('org.allbinary.graphics.threed.SWTJOGLProcessor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BaseScalable = java_lazy('org.allbinary.graphics.displayable.BaseScalable')
ScalableListener = java_lazy('org.allbinary.graphics.displayable.ScalableListener')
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
DisplayInfoSingleton.__index = DisplayInfoSingleton
DisplayInfoSingleton.className = 'DisplayInfoSingleton'
DisplayInfoSingleton.javaClassName = 'org.allbinary.graphics.displayable.DisplayInfoSingleton'
DisplayInfoSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonLabels = CommonLabels.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.ORIENTATION = 'ORIENTATION'
  self.ADJUSTING_FOR_SCALING_IN_PORTRAIT = 'Adjusting for Scaling in portrait display ratio: '
  self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = 'Adjusting for Scaling in landscape display ratio: '
  self.last = java_typed_array('I', java_new_array(0, 4))
  self.lastHalf = java_typed_array('I', java_new_array(0, 4))
  self.full = java_typed_array('I', java_new_array(0, 4))
  if self.top == nil
    self.top = 0
  if self.left == nil
    self.left = 0
  if self.xOffset == nil
    self.xOffset = 0
  if self.yOffset == nil
    self.yOffset = 0
  if self.scaleLargestTo == nil
    self.scaleLargestTo = 0.0
  self.WIDTH = 0
  self.HEIGHT = 1
  self.CUSTOM_WIDTH = 2
  self.CUSTOM_HEIGHT = 3
  self.scalableListener = BaseScalable.new()
  if self.displayRatio == nil
    self.displayRatio = 0.0
  self.ratio = 1.0
  self.SET_LAST_SIZE_METHOD_NAME = 'setLastSize'
  self.FULL_WIDTH = ' FullWidth: '
  self.FULL_HEIGHT = ' FullHeight: '
  self.LAST_WIDTH = 'LastWidth: '
  self.LAST_HEIGHT = ' LastHeight: '
  self.PORTRAIT = 'Portrait'
  self.LANDSCAPE = 'Landscape'
  self.displayChangeEvent = DisplayChangeEvent.new(self)
  self.FIRE_METHOD_NAME = 'fire'
  self.REASON = 'reason: '
  self.UPDATE_FROM_ORIENTATION_CHANGE = 'Updating from Orientation Change '
  self.list = BasicArrayListD.new()
  self.DISPLAY_INFO = 'Display Info: '
  self.FULL = 'full'
  self.LAST = 'last'
  self.LAST_HALF = 'lastHalf'
  return
DisplayInfoSingleton.getInstance = ->
  return DisplayInfoSingleton.SINGLETON
DisplayInfoSingleton._jinit = (self) ->
  DisplayInfoSingleton._init_fields(self)
  size = (self.last.n or (#self.last))
  for index = 0, size - 1
    self.last[index + 1] = 0
    self.lastHalf[index + 1] = 0
    self.full[index + 1] = 0
  if AndroidUtil.isAndroid()
    self.scaleLargestTo = 640.0
  else
    self.scaleLargestTo = 1080.0
  return self
DisplayInfoSingleton.new = (...) ->
  self = setmetatable({}, DisplayInfoSingleton)
  DisplayInfoSingleton._jinit(self, ...)
  return self
DisplayInfoSingleton.getLastHalf = =>
  return self.lastHalf
DisplayInfoSingleton.getLast = =>
  return self.last
DisplayInfoSingleton.getFull = =>
  return self.full
DisplayInfoSingleton.getScaleLargestTo = =>
  return self.scaleLargestTo
DisplayInfoSingleton.setScaleLargestTo = (scaleLargestTo) =>
  self.scaleLargestTo = (scaleLargestTo + 0.0)
  return
DisplayInfoSingleton.setLastSize = (aLastWidth, aLastHeight, reason) =>
  if (not rawequal(self.full[self.WIDTH + 1], aLastWidth)) or (not rawequal(self.full[self.HEIGHT + 1], aLastHeight))
    self\setLastSizeForce(aLastWidth, aLastHeight, reason)
  return
DisplayInfoSingleton.setLastSizeForce = (aLastWidth, aLastHeight, reason) =>
  stringMaker = StringMaker.new()
  self.logUtil\putF(tostring(stringMaker\append(CommonLabels.getInstance().START_LABEL)\append(reason)), self, self.SET_LAST_SIZE_METHOD_NAME)
  aFullWidth = aLastWidth
  aFullHeight = aLastHeight
  stringMaker\delete(0, stringMaker\length())
  self.logUtil\putF(tostring(stringMaker\append(self.FULL_WIDTH)\appendint(aFullWidth)\append(self.FULL_HEIGHT)\appendint(aFullHeight)\append(tostring(self))), self, self.SET_LAST_SIZE_METHOD_NAME)
  operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
  if operatingSystemInterface\isOverScan()
    aLastWidth = aLastWidth * operatingSystemInterface\getOverScanXPercent() / 100
    aLastHeight = aLastHeight * operatingSystemInterface\getOverScanYPercent() / 100
  if operatingSystemInterface\isScalable()
    if self\isPortraitWH(aLastWidth, aLastHeight)
      if (aLastHeight + 0.0) > self.scaleLargestTo
        self.displayRatio = self.scaleLargestTo / (aLastHeight + 0.0)
        self.ratio = (aLastHeight + 0.0) / self.scaleLargestTo
        stringMaker\delete(0, stringMaker\length())
        self.logUtil\putF(tostring(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_PORTRAIT)\appendfloat(self.displayRatio)), self, self.SET_LAST_SIZE_METHOD_NAME)
        aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio))
        aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio))
        self.scalableListener\scale(self.ratio)
      else
        self.ratio = 1.0
        self.scalableListener\scale(self.ratio)
    else
      if (aLastWidth + 0.0) > self.scaleLargestTo
        self.displayRatio = self.scaleLargestTo / (aLastWidth + 0.0)
        self.ratio = (aLastWidth + 0.0) / self.scaleLargestTo
        stringMaker\delete(0, stringMaker\length())
        self.logUtil\putF(tostring(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE)\appendfloat(self.displayRatio)), self, self.SET_LAST_SIZE_METHOD_NAME)
        aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio))
        aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio))
        self.scalableListener\scale(self.ratio)
      else
        self.ratio = 1.0
        self.scalableListener\scale(self.ratio)
  stringMaker\delete(0, stringMaker\length())
  self.logUtil\putF(tostring(stringMaker\append(self.LAST_WIDTH)\appendint(aLastWidth)\append(self.LAST_HEIGHT)\appendint(aLastHeight)), self, self.SET_LAST_SIZE_METHOD_NAME)
  self.xOffset = aFullWidth - aLastWidth
  self.yOffset = aFullHeight - aLastHeight
  self.left = self.scalableListener\getLeft(self.xOffset)
  self.top = self.scalableListener\getTop(self.yOffset)
  self.full[self.WIDTH + 1] = aFullWidth
  self.full[self.HEIGHT + 1] = aFullHeight
  self.last[self.WIDTH + 1] = aLastWidth
  self.lastHalf[self.WIDTH + 1] = (((self.last[self.WIDTH + 1]) // (1 << (1))))
  self.last[self.HEIGHT + 1] = aLastHeight
  self.lastHalf[self.HEIGHT + 1] = (((self.last[self.HEIGHT + 1]) // (1 << (1))))
  SWTJOGLProcessor.getInstance()\setCustom(aLastWidth, aLastHeight, self.ratio)
  self\add(self.SET_LAST_SIZE_METHOD_NAME)
  return
DisplayInfoSingleton.isPortraitWH = (lastWidth, lastHeight) =>
  if lastHeight > lastWidth
    return true
  else
    return false
  return
DisplayInfoSingleton.isPortrait = =>
  return self\isPortraitWH(self.last[self.WIDTH + 1], self.last[self.HEIGHT + 1])
DisplayInfoSingleton.add = (reason) =>
  stringMaker = StringMaker.new()
  self.logUtil\putF(tostring(stringMaker\append(self.REASON)\append(reason)), self, self.FIRE_METHOD_NAME)
  stringMaker\delete(0, stringMaker\length())
  self.logUtil\putF(self\toStringAppend(stringMaker), self, self.FIRE_METHOD_NAME)
  self.list\add(reason)
  return
DisplayInfoSingleton.process = =>
  jm_fn_3 = ->
    if self.list\size() > 0
      self\processForced()
    self.list\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.FIRE_METHOD_NAME, e)
  return
DisplayInfoSingleton.processForced = =>
  jm_fn_4 = ->
    swtJOGLProcessor = SWTJOGLProcessor.getInstance()
    swtJOGLProcessor\clear()
    DisplayChangeEventHandler.getInstance()\fireEvent(self.displayChangeEvent)
    LastDisplayChangeEventHandler.getInstance()\fireEvent(self.displayChangeEvent)
    swtJOGLProcessor\onSurfaceChanged()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.FIRE_METHOD_NAME, e)
  return
DisplayInfoSingleton.update = (displayable, reason) =>
  aLastWidth = displayable\getWidth()
  aLastHeight = displayable\getHeight()
  aFullWidth = aLastWidth
  aFullHeight = aLastHeight
  stringMaker = StringMaker.new()
  self.logUtil\putF(tostring(stringMaker\append(CommonLabels.getInstance().START_LABEL)\append(reason)\append(self.LAST_WIDTH)\appendint(aLastWidth)\append(self.LAST_HEIGHT)\appendint(aLastHeight)\append(self.commonSeps.SPACE)\append(tostring(self))), self, self.commonStrings.UPDATE)
  if aLastWidth > 0 and aLastHeight > 0
    features = Features.getInstance()
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    if (not (features\isDefault(openGLFeatureFactory.OPENGL))) or (not rawequal(self.last[self.WIDTH + 1], aLastWidth)) or (not rawequal(self.last[self.HEIGHT + 1], aLastHeight))
      stringMaker\delete(0, stringMaker\length())
      self.logUtil\putF(tostring(stringMaker\append(self.UPDATE_FROM_ORIENTATION_CHANGE)), self, self.commonStrings.UPDATE)
      operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
      if operatingSystemInterface\isOverScan()
        aLastWidth = aLastWidth * operatingSystemInterface\getOverScanXPercent() / 100
        aLastHeight = aLastHeight * operatingSystemInterface\getOverScanYPercent() / 100
      if operatingSystemInterface\isScalable()
        if self\isPortraitWH(aLastWidth, aLastHeight)
          if (aLastHeight + 0.0) > self.scaleLargestTo
            self.displayRatio = self.scaleLargestTo / (aLastHeight + 0.0)
            self.ratio = (aLastHeight + 0.0) / self.scaleLargestTo
            stringMaker\delete(0, stringMaker\length())
            self.logUtil\putF(tostring(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_PORTRAIT)\appendfloat(self.displayRatio)), self, self.commonStrings.UPDATE)
            aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio))
            aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio))
            self.scalableListener\scale(self.ratio)
          else
            self.ratio = 1.0
            self.scalableListener\scale(self.ratio)
        else
          if (aLastWidth + 0.0) > self.scaleLargestTo
            self.displayRatio = self.scaleLargestTo / (aLastWidth + 0.0)
            self.ratio = (aLastWidth + 0.0) / self.scaleLargestTo
            stringMaker\delete(0, stringMaker\length())
            self.logUtil\putF(tostring(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE)\appendfloat(self.displayRatio)), self, self.commonStrings.UPDATE)
            aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio))
            aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio))
            self.scalableListener\scale(self.ratio)
          else
            self.ratio = 1.0
            self.scalableListener\scale(self.ratio)
      stringMaker\delete(0, stringMaker\length())
      self.logUtil\putF(tostring(stringMaker\append(self.UPDATE_FROM_ORIENTATION_CHANGE)\append(self.LAST_WIDTH)\appendint(aLastWidth)\append(self.LAST_HEIGHT)\appendint(aLastHeight)), self, self.commonStrings.UPDATE)
      self.xOffset = aFullWidth - aLastWidth
      self.yOffset = aFullHeight - aLastHeight
      self.left = self.scalableListener\getLeft(self.xOffset)
      self.top = self.scalableListener\getTop(self.yOffset)
      self.full[self.WIDTH + 1] = aFullWidth
      self.full[self.HEIGHT + 1] = aFullHeight
      self.last[self.WIDTH + 1] = aLastWidth
      self.lastHalf[self.WIDTH + 1] = (((self.last[self.WIDTH + 1]) // (1 << (1))))
      self.last[self.HEIGHT + 1] = aLastHeight
      self.lastHalf[self.HEIGHT + 1] = (((self.last[self.HEIGHT + 1]) // (1 << (1))))
      SWTJOGLProcessor.getInstance()\setCustom(aLastWidth, aLastHeight, self.ratio)
      self\add(self.commonStrings.UPDATE)
  return
DisplayInfoSingleton.toString = =>
  stringBuffer = StringMaker.new()
  return self\toStringAppend(stringBuffer)
DisplayInfoSingleton.__tostring = (self) ->
  return self\toString()
DisplayInfoSingleton.toStringAppend = (stringBuffer) =>
  stringBuffer\append(self.DISPLAY_INFO)
  stringBuffer\append(self.FULL)
  stringBuffer\append(self.commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(self.full[self.WIDTH + 1])
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.FULL)
  stringBuffer\append(self.commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(self.full[self.HEIGHT + 1])
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.LAST)
  stringBuffer\append(self.commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(self.last[self.WIDTH + 1])
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.LAST)
  stringBuffer\append(self.commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(self.last[self.HEIGHT + 1])
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.LAST_HALF)
  stringBuffer\append(self.commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(self.lastHalf[self.WIDTH + 1])
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.LAST_HALF)
  stringBuffer\append(self.commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(self.lastHalf[self.HEIGHT + 1])
  stringBuffer\append(self.commonSeps.SPACE)
  jm_fn_5 = ->
    if self\isPortrait()
      return self.PORTRAIT
    else
      return self.LANDSCAPE
    return
  stringBuffer\append((jm_fn_5)())
  return tostring(stringBuffer)
DisplayInfoSingleton.getTop = =>
  return self.top
DisplayInfoSingleton.getLeft = =>
  return self.left
DisplayInfoSingleton.getLastWidth = =>
  return self.last[self.WIDTH + 1]
DisplayInfoSingleton.getLastHeight = =>
  return self.last[self.HEIGHT + 1]
DisplayInfoSingleton.getLastHalfWidth = =>
  return self.lastHalf[self.WIDTH + 1]
DisplayInfoSingleton.getLastHalfHeight = =>
  return self.lastHalf[self.HEIGHT + 1]
DisplayInfoSingleton.getCustomLastWidth = =>
  return self.last[self.CUSTOM_WIDTH + 1]
DisplayInfoSingleton.getCustomLastHeight = =>
  return self.last[self.CUSTOM_HEIGHT + 1]
DisplayInfoSingleton.getRawLastWidth = =>
  return self.last[self.WIDTH + 1]
DisplayInfoSingleton.getRawLastHeight = =>
  return self.last[self.HEIGHT + 1]
DisplayInfoSingleton.setCustom = (width, height) =>
  self.last[self.CUSTOM_WIDTH + 1] = width
  self.lastHalf[self.CUSTOM_WIDTH + 1] = (((self.last[self.CUSTOM_WIDTH + 1]) // (1 << (1))))
  self.last[self.CUSTOM_HEIGHT + 1] = height
  self.lastHalf[self.CUSTOM_HEIGHT + 1] = (((self.last[self.CUSTOM_HEIGHT + 1]) // (1 << (1))))
  return
DisplayInfoSingleton.setScalableListener = (scalableListener) =>
  self.scalableListener = scalableListener
  return
DisplayInfoSingleton.getScalableListener = =>
  return self.scalableListener
DisplayInfoSingleton.getRatio = =>
  return self.ratio
DisplayInfoSingleton.getDisplayRatio = =>
  return self.displayRatio
DisplayInfoSingleton.setOffset = (left, top) =>
  self.left = left
  return
DisplayInfoSingleton.getxOffset = =>
  return self.xOffset
DisplayInfoSingleton.getyOffset = =>
  return self.yOffset
DisplayInfoSingleton.SINGLETON = DisplayInfoSingleton.new()
return DisplayInfoSingleton

