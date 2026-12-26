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
DisplayInfoSingleton.__index = DisplayInfoSingleton
DisplayInfoSingleton.className = 'DisplayInfoSingleton'
DisplayInfoSingleton.javaClassName = 'org.allbinary.graphics.displayable.DisplayInfoSingleton'
DisplayInfoSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonLabels_pDisplayInfoSingleton = CommonLabels.getInstance()
  self.commonSeps_pDisplayInfoSingleton = CommonSeps.getInstance()
  self.commonStrings_pDisplayInfoSingleton = CommonStrings.getInstance()
  self.ORIENTATION = 'ORIENTATION'
  self.ADJUSTING_FOR_SCALING_IN_PORTRAIT = 'Adjusting for Scaling in portrait display ratio: '
  self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = 'Adjusting for Scaling in landscape display ratio: '
  self.last_pDisplayInfoSingleton = java_typed_array('I', java_new_array(0, 4))
  self.lastHalf_pDisplayInfoSingleton = java_typed_array('I', java_new_array(0, 4))
  self.full_pDisplayInfoSingleton = java_typed_array('I', java_new_array(0, 4))
  if self.top_pDisplayInfoSingleton == nil
    self.top_pDisplayInfoSingleton = 0
  if self.left_pDisplayInfoSingleton == nil
    self.left_pDisplayInfoSingleton = 0
  if self.xOffset_pDisplayInfoSingleton == nil
    self.xOffset_pDisplayInfoSingleton = 0
  if self.yOffset_pDisplayInfoSingleton == nil
    self.yOffset_pDisplayInfoSingleton = 0
  if self.scaleLargestTo_pDisplayInfoSingleton == nil
    self.scaleLargestTo_pDisplayInfoSingleton = 0.0
  self.WIDTH = 0
  self.HEIGHT = 1
  self.CUSTOM_WIDTH = 2
  self.CUSTOM_HEIGHT = 3
  self.scalableListener_pDisplayInfoSingleton = BaseScalable.new()
  if self.displayRatio_pDisplayInfoSingleton == nil
    self.displayRatio_pDisplayInfoSingleton = 0.0
  self.ratio_pDisplayInfoSingleton = 1.0
  self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton = 'setLastSize'
  self.FULL_WIDTH_pDisplayInfoSingleton = ' FullWidth: '
  self.FULL_HEIGHT_pDisplayInfoSingleton = ' FullHeight: '
  self.LAST_WIDTH_pDisplayInfoSingleton = 'LastWidth: '
  self.LAST_HEIGHT_pDisplayInfoSingleton = ' LastHeight: '
  self.PORTRAIT_pDisplayInfoSingleton = 'Portrait'
  self.LANDSCAPE_pDisplayInfoSingleton = 'Landscape'
  self.displayChangeEvent = DisplayChangeEvent.new(self)
  self.FIRE_METHOD_NAME_pDisplayInfoSingleton = 'fire'
  self.REASON_pDisplayInfoSingleton = 'reason: '
  self.UPDATE_FROM_ORIENTATION_CHANGE_pDisplayInfoSingleton = 'Updating from Orientation Change '
  self.list_pDisplayInfoSingleton = BasicArrayListD.new()
  self.DISPLAY_INFO_pDisplayInfoSingleton = 'Display Info: '
  self.FULL_pDisplayInfoSingleton = 'full'
  self.LAST_pDisplayInfoSingleton = 'last'
  self.LAST_HALF_pDisplayInfoSingleton = 'lastHalf'
  return
DisplayInfoSingleton.getInstance = ->
  return DisplayInfoSingleton.SINGLETON
DisplayInfoSingleton._jinit = (self) ->
  DisplayInfoSingleton._init_fields(self)
  size = (self.last_pDisplayInfoSingleton.n or (#self.last_pDisplayInfoSingleton))
  for index = 0, size - 1
    self.last_pDisplayInfoSingleton[index + 1] = 0
    self.lastHalf_pDisplayInfoSingleton[index + 1] = 0
    self.full_pDisplayInfoSingleton[index + 1] = 0
  if AndroidUtil.isAndroid()
    self.scaleLargestTo_pDisplayInfoSingleton = 640.0
  else
    self.scaleLargestTo_pDisplayInfoSingleton = 1080.0
  return self
DisplayInfoSingleton.new = (...) ->
  self = setmetatable({}, DisplayInfoSingleton)
  DisplayInfoSingleton._jinit(self, ...)
  return self
DisplayInfoSingleton.getLastHalf = =>
  return self.lastHalf_pDisplayInfoSingleton
DisplayInfoSingleton.getLast = =>
  return self.last_pDisplayInfoSingleton
DisplayInfoSingleton.getFull = =>
  return self.full_pDisplayInfoSingleton
DisplayInfoSingleton.getScaleLargestTo = =>
  return self.scaleLargestTo_pDisplayInfoSingleton
DisplayInfoSingleton.setScaleLargestTo = (scaleLargestTo) =>
  self.scaleLargestTo_pDisplayInfoSingleton = (scaleLargestTo + 0.0)
  return
DisplayInfoSingleton.setLastSize = (aLastWidth, aLastHeight, reason) =>
  if (not rawequal(self.full_pDisplayInfoSingleton[self.WIDTH + 1], aLastWidth)) or (not rawequal(self.full_pDisplayInfoSingleton[self.HEIGHT + 1], aLastHeight))
    self\setLastSizeForce(aLastWidth, aLastHeight, reason)
  return
DisplayInfoSingleton.setLastSizeForce = (aLastWidth, aLastHeight, reason) =>
  stringMaker = StringMaker.new()
  self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(CommonLabels.getInstance().START_LABEL)\append(reason)), self, self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  aFullWidth = aLastWidth
  aFullHeight = aLastHeight
  stringMaker\delete(0, stringMaker\length())
  self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.FULL_WIDTH_pDisplayInfoSingleton)\appendint(aFullWidth)\append(self.FULL_HEIGHT_pDisplayInfoSingleton)\appendint(aFullHeight)\append(require('allbinary_java').to_string(self))), self, self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
  if operatingSystemInterface\isOverScan()
    aLastWidth = java_idiv((((aLastWidth * operatingSystemInterface\getOverScanXPercent()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100)
    aLastHeight = java_idiv((((aLastHeight * operatingSystemInterface\getOverScanYPercent()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100)
  if operatingSystemInterface\isScalable()
    if self\isPortraitWH(aLastWidth, aLastHeight)
      if (aLastHeight + 0.0) > self.scaleLargestTo_pDisplayInfoSingleton
        self.displayRatio_pDisplayInfoSingleton = self.scaleLargestTo_pDisplayInfoSingleton / (aLastHeight + 0.0)
        self.ratio_pDisplayInfoSingleton = (aLastHeight + 0.0) / self.scaleLargestTo_pDisplayInfoSingleton
        stringMaker\delete(0, stringMaker\length())
        self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_PORTRAIT)\appendfloat(self.displayRatio_pDisplayInfoSingleton)), self, self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
        aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio_pDisplayInfoSingleton))
        aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio_pDisplayInfoSingleton))
        self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
      else
        self.ratio_pDisplayInfoSingleton = 1.0
        self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
    else
      if (aLastWidth + 0.0) > self.scaleLargestTo_pDisplayInfoSingleton
        self.displayRatio_pDisplayInfoSingleton = self.scaleLargestTo_pDisplayInfoSingleton / (aLastWidth + 0.0)
        self.ratio_pDisplayInfoSingleton = (aLastWidth + 0.0) / self.scaleLargestTo_pDisplayInfoSingleton
        stringMaker\delete(0, stringMaker\length())
        self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE)\appendfloat(self.displayRatio_pDisplayInfoSingleton)), self, self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
        aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio_pDisplayInfoSingleton))
        aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio_pDisplayInfoSingleton))
        self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
      else
        self.ratio_pDisplayInfoSingleton = 1.0
        self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
  stringMaker\delete(0, stringMaker\length())
  self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.LAST_WIDTH_pDisplayInfoSingleton)\appendint(aLastWidth)\append(self.LAST_HEIGHT_pDisplayInfoSingleton)\appendint(aLastHeight)), self, self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  self.xOffset_pDisplayInfoSingleton = (((aFullWidth - aLastWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.yOffset_pDisplayInfoSingleton = (((aFullHeight - aLastHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.left_pDisplayInfoSingleton = self.scalableListener_pDisplayInfoSingleton\getLeft(self.xOffset_pDisplayInfoSingleton)
  self.top_pDisplayInfoSingleton = self.scalableListener_pDisplayInfoSingleton\getTop(self.yOffset_pDisplayInfoSingleton)
  self.full_pDisplayInfoSingleton[self.WIDTH + 1] = aFullWidth
  self.full_pDisplayInfoSingleton[self.HEIGHT + 1] = aFullHeight
  self.last_pDisplayInfoSingleton[self.WIDTH + 1] = aLastWidth
  self.lastHalf_pDisplayInfoSingleton[self.WIDTH + 1] = (((self.last_pDisplayInfoSingleton[self.WIDTH + 1]) // (1 << ((1) & 31))))
  self.last_pDisplayInfoSingleton[self.HEIGHT + 1] = aLastHeight
  self.lastHalf_pDisplayInfoSingleton[self.HEIGHT + 1] = (((self.last_pDisplayInfoSingleton[self.HEIGHT + 1]) // (1 << ((1) & 31))))
  SWTJOGLProcessor.getInstance()\setCustom(aLastWidth, aLastHeight, self.ratio_pDisplayInfoSingleton)
  self\add(self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  return
DisplayInfoSingleton.isPortraitWH = (lastWidth, lastHeight) =>
  if lastHeight > lastWidth
    return true
  else
    return false
  return
DisplayInfoSingleton.isPortrait = =>
  return self\isPortraitWH(self.last_pDisplayInfoSingleton[self.WIDTH + 1], self.last_pDisplayInfoSingleton[self.HEIGHT + 1])
DisplayInfoSingleton.add = (reason) =>
  stringMaker = StringMaker.new()
  self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.REASON_pDisplayInfoSingleton)\append(reason)), self, self.FIRE_METHOD_NAME_pDisplayInfoSingleton)
  stringMaker\delete(0, stringMaker\length())
  self.logUtil\putF(self\toStringAppend(stringMaker), self, self.FIRE_METHOD_NAME_pDisplayInfoSingleton)
  self.list_pDisplayInfoSingleton\add(reason)
  return
DisplayInfoSingleton.process = =>
  jm_fn_3 = ->
    if self.list_pDisplayInfoSingleton\size() > 0
      self\processForced()
    self.list_pDisplayInfoSingleton\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings_pDisplayInfoSingleton.EXCEPTION, self, self.FIRE_METHOD_NAME_pDisplayInfoSingleton, e)
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings_pDisplayInfoSingleton.EXCEPTION, self, self.FIRE_METHOD_NAME_pDisplayInfoSingleton, e)
  if not try_ok
    error(try_error, 0)
  return
DisplayInfoSingleton.update = (displayable, reason) =>
  aLastWidth = displayable\getWidth()
  aLastHeight = displayable\getHeight()
  aFullWidth = aLastWidth
  aFullHeight = aLastHeight
  stringMaker = StringMaker.new()
  self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(CommonLabels.getInstance().START_LABEL)\append(reason)\append(self.LAST_WIDTH_pDisplayInfoSingleton)\appendint(aLastWidth)\append(self.LAST_HEIGHT_pDisplayInfoSingleton)\appendint(aLastHeight)\append(self.commonSeps_pDisplayInfoSingleton.SPACE)\append(require('allbinary_java').to_string(self))), self, self.commonStrings_pDisplayInfoSingleton.UPDATE)
  if aLastWidth > 0 and aLastHeight > 0
    features = Features.getInstance()
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    if (not (features\isDefault(openGLFeatureFactory.OPENGL))) or (not rawequal(self.last_pDisplayInfoSingleton[self.WIDTH + 1], aLastWidth)) or (not rawequal(self.last_pDisplayInfoSingleton[self.HEIGHT + 1], aLastHeight))
      stringMaker\delete(0, stringMaker\length())
      self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.UPDATE_FROM_ORIENTATION_CHANGE_pDisplayInfoSingleton)), self, self.commonStrings_pDisplayInfoSingleton.UPDATE)
      operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
      if operatingSystemInterface\isOverScan()
        aLastWidth = java_idiv((((aLastWidth * operatingSystemInterface\getOverScanXPercent()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100)
        aLastHeight = java_idiv((((aLastHeight * operatingSystemInterface\getOverScanYPercent()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100)
      if operatingSystemInterface\isScalable()
        if self\isPortraitWH(aLastWidth, aLastHeight)
          if (aLastHeight + 0.0) > self.scaleLargestTo_pDisplayInfoSingleton
            self.displayRatio_pDisplayInfoSingleton = self.scaleLargestTo_pDisplayInfoSingleton / (aLastHeight + 0.0)
            self.ratio_pDisplayInfoSingleton = (aLastHeight + 0.0) / self.scaleLargestTo_pDisplayInfoSingleton
            stringMaker\delete(0, stringMaker\length())
            self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_PORTRAIT)\appendfloat(self.displayRatio_pDisplayInfoSingleton)), self, self.commonStrings_pDisplayInfoSingleton.UPDATE)
            aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio_pDisplayInfoSingleton))
            aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio_pDisplayInfoSingleton))
            self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
          else
            self.ratio_pDisplayInfoSingleton = 1.0
            self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
        else
          if (aLastWidth + 0.0) > self.scaleLargestTo_pDisplayInfoSingleton
            self.displayRatio_pDisplayInfoSingleton = self.scaleLargestTo_pDisplayInfoSingleton / (aLastWidth + 0.0)
            self.ratio_pDisplayInfoSingleton = (aLastWidth + 0.0) / self.scaleLargestTo_pDisplayInfoSingleton
            stringMaker\delete(0, stringMaker\length())
            self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE)\appendfloat(self.displayRatio_pDisplayInfoSingleton)), self, self.commonStrings_pDisplayInfoSingleton.UPDATE)
            aLastWidth = java_int(((aLastWidth + 0.0) * self.displayRatio_pDisplayInfoSingleton))
            aLastHeight = java_int(((aLastHeight + 0.0) * self.displayRatio_pDisplayInfoSingleton))
            self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
          else
            self.ratio_pDisplayInfoSingleton = 1.0
            self.scalableListener_pDisplayInfoSingleton\scale(self.ratio_pDisplayInfoSingleton)
      stringMaker\delete(0, stringMaker\length())
      self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.UPDATE_FROM_ORIENTATION_CHANGE_pDisplayInfoSingleton)\append(self.LAST_WIDTH_pDisplayInfoSingleton)\appendint(aLastWidth)\append(self.LAST_HEIGHT_pDisplayInfoSingleton)\appendint(aLastHeight)), self, self.commonStrings_pDisplayInfoSingleton.UPDATE)
      self.xOffset_pDisplayInfoSingleton = (((aFullWidth - aLastWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.yOffset_pDisplayInfoSingleton = (((aFullHeight - aLastHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.left_pDisplayInfoSingleton = self.scalableListener_pDisplayInfoSingleton\getLeft(self.xOffset_pDisplayInfoSingleton)
      self.top_pDisplayInfoSingleton = self.scalableListener_pDisplayInfoSingleton\getTop(self.yOffset_pDisplayInfoSingleton)
      self.full_pDisplayInfoSingleton[self.WIDTH + 1] = aFullWidth
      self.full_pDisplayInfoSingleton[self.HEIGHT + 1] = aFullHeight
      self.last_pDisplayInfoSingleton[self.WIDTH + 1] = aLastWidth
      self.lastHalf_pDisplayInfoSingleton[self.WIDTH + 1] = (((self.last_pDisplayInfoSingleton[self.WIDTH + 1]) // (1 << ((1) & 31))))
      self.last_pDisplayInfoSingleton[self.HEIGHT + 1] = aLastHeight
      self.lastHalf_pDisplayInfoSingleton[self.HEIGHT + 1] = (((self.last_pDisplayInfoSingleton[self.HEIGHT + 1]) // (1 << ((1) & 31))))
      SWTJOGLProcessor.getInstance()\setCustom(aLastWidth, aLastHeight, self.ratio_pDisplayInfoSingleton)
      self\add(self.commonStrings_pDisplayInfoSingleton.UPDATE)
  return
DisplayInfoSingleton.toString = =>
  stringBuffer = StringMaker.new()
  return self\toStringAppend(stringBuffer)
DisplayInfoSingleton.__tostring = (self) ->
  return self\toString()
DisplayInfoSingleton.toStringAppend = (stringBuffer) =>
  stringBuffer\append(self.DISPLAY_INFO_pDisplayInfoSingleton)
  stringBuffer\append(self.FULL_pDisplayInfoSingleton)
  stringBuffer\append(self.commonLabels_pDisplayInfoSingleton.WIDTH_LABEL)
  stringBuffer\appendint(self.full_pDisplayInfoSingleton[self.WIDTH + 1])
  stringBuffer\append(self.commonSeps_pDisplayInfoSingleton.SPACE)
  stringBuffer\append(self.FULL_pDisplayInfoSingleton)
  stringBuffer\append(self.commonLabels_pDisplayInfoSingleton.HEIGHT_LABEL)
  stringBuffer\appendint(self.full_pDisplayInfoSingleton[self.HEIGHT + 1])
  stringBuffer\append(self.commonSeps_pDisplayInfoSingleton.SPACE)
  stringBuffer\append(self.LAST_pDisplayInfoSingleton)
  stringBuffer\append(self.commonLabels_pDisplayInfoSingleton.WIDTH_LABEL)
  stringBuffer\appendint(self.last_pDisplayInfoSingleton[self.WIDTH + 1])
  stringBuffer\append(self.commonSeps_pDisplayInfoSingleton.SPACE)
  stringBuffer\append(self.LAST_pDisplayInfoSingleton)
  stringBuffer\append(self.commonLabels_pDisplayInfoSingleton.HEIGHT_LABEL)
  stringBuffer\appendint(self.last_pDisplayInfoSingleton[self.HEIGHT + 1])
  stringBuffer\append(self.commonSeps_pDisplayInfoSingleton.SPACE)
  stringBuffer\append(self.LAST_HALF_pDisplayInfoSingleton)
  stringBuffer\append(self.commonLabels_pDisplayInfoSingleton.WIDTH_LABEL)
  stringBuffer\appendint(self.lastHalf_pDisplayInfoSingleton[self.WIDTH + 1])
  stringBuffer\append(self.commonSeps_pDisplayInfoSingleton.SPACE)
  stringBuffer\append(self.LAST_HALF_pDisplayInfoSingleton)
  stringBuffer\append(self.commonLabels_pDisplayInfoSingleton.HEIGHT_LABEL)
  stringBuffer\appendint(self.lastHalf_pDisplayInfoSingleton[self.HEIGHT + 1])
  stringBuffer\append(self.commonSeps_pDisplayInfoSingleton.SPACE)
  jm_fn_5 = ->
    if self\isPortrait()
      return self.PORTRAIT_pDisplayInfoSingleton
    else
      return self.LANDSCAPE_pDisplayInfoSingleton
    return
  stringBuffer\append((jm_fn_5)())
  return require('allbinary_java').to_string(stringBuffer)
DisplayInfoSingleton.getTop = =>
  return self.top_pDisplayInfoSingleton
DisplayInfoSingleton.getLeft = =>
  return self.left_pDisplayInfoSingleton
DisplayInfoSingleton.getLastWidth = =>
  return self.last_pDisplayInfoSingleton[self.WIDTH + 1]
DisplayInfoSingleton.getLastHeight = =>
  return self.last_pDisplayInfoSingleton[self.HEIGHT + 1]
DisplayInfoSingleton.getLastHalfWidth = =>
  return self.lastHalf_pDisplayInfoSingleton[self.WIDTH + 1]
DisplayInfoSingleton.getLastHalfHeight = =>
  return self.lastHalf_pDisplayInfoSingleton[self.HEIGHT + 1]
DisplayInfoSingleton.getCustomLastWidth = =>
  return self.last_pDisplayInfoSingleton[self.CUSTOM_WIDTH + 1]
DisplayInfoSingleton.getCustomLastHeight = =>
  return self.last_pDisplayInfoSingleton[self.CUSTOM_HEIGHT + 1]
DisplayInfoSingleton.getRawLastWidth = =>
  return self.last_pDisplayInfoSingleton[self.WIDTH + 1]
DisplayInfoSingleton.getRawLastHeight = =>
  return self.last_pDisplayInfoSingleton[self.HEIGHT + 1]
DisplayInfoSingleton.setCustom = (width, height) =>
  self.last_pDisplayInfoSingleton[self.CUSTOM_WIDTH + 1] = width
  self.lastHalf_pDisplayInfoSingleton[self.CUSTOM_WIDTH + 1] = (((self.last_pDisplayInfoSingleton[self.CUSTOM_WIDTH + 1]) // (1 << ((1) & 31))))
  self.last_pDisplayInfoSingleton[self.CUSTOM_HEIGHT + 1] = height
  self.lastHalf_pDisplayInfoSingleton[self.CUSTOM_HEIGHT + 1] = (((self.last_pDisplayInfoSingleton[self.CUSTOM_HEIGHT + 1]) // (1 << ((1) & 31))))
  return
DisplayInfoSingleton.setScalableListener = (scalableListener) =>
  self.scalableListener_pDisplayInfoSingleton = scalableListener
  return
DisplayInfoSingleton.getScalableListener = =>
  return self.scalableListener_pDisplayInfoSingleton
DisplayInfoSingleton.getRatio = =>
  return self.ratio_pDisplayInfoSingleton
DisplayInfoSingleton.getDisplayRatio = =>
  return self.displayRatio_pDisplayInfoSingleton
DisplayInfoSingleton.setOffset = (left, top) =>
  self.left_pDisplayInfoSingleton = left
  return
DisplayInfoSingleton.getxOffset = =>
  return self.xOffset_pDisplayInfoSingleton
DisplayInfoSingleton.getyOffset = =>
  return self.yOffset_pDisplayInfoSingleton
DisplayInfoSingleton.SINGLETON = DisplayInfoSingleton.new()
return DisplayInfoSingleton

