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
-- package org.allbinary.media.graphics.geography.map
GeographicMapCellHistory = {}
package.loaded['org.allbinary.media.graphics.geography.map.GeographicMapCellHistory'] = GeographicMapCellHistory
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
TextAnimation = java_lazy('org.allbinary.animation.text.TextAnimation')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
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
GeographicMapCellHistory.__index = GeographicMapCellHistory
GeographicMapCellHistory.className = 'GeographicMapCellHistory'
GeographicMapCellHistory.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapCellHistory'
GeographicMapCellHistory.java_implements = ' UpdateMyFontInterface '
GeographicMapCellHistory.java_interfaces = ->
  return {UpdateMyFontInterface}
GeographicMapCellHistory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.booleanFactory_pGeographicMapCellHistory = BooleanFactory.getInstance()
  if self.list_pGeographicMapCellHistory == nil
    self.list_pGeographicMapCellHistory = nil
  if self.visitedList_pGeographicMapCellHistory == nil
    self.visitedList_pGeographicMapCellHistory = nil
  self.MISSED_INFO_pGeographicMapCellHistory = 'Missed'
  self.animation_pGeographicMapCellHistory = TextAnimation.new(self.MISSED_INFO_pGeographicMapCellHistory, AnimationBehavior.getInstance())
  self.myFontProcessor_pGeographicMapCellHistory = UpdateMyFontProcessor.new(self)
  if self.totalVisited_pGeographicMapCellHistory == nil
    self.totalVisited_pGeographicMapCellHistory = 0
  self.halfWidth_pGeographicMapCellHistory = 0
  self.fontHeight_pGeographicMapCellHistory = 0
  self.RED_pGeographicMapCellHistory = require('allbinary_java').number_value(BasicColorFactory.getInstance().RED, 'intValue')
  return
GeographicMapCellHistory._jinit = (self) ->
  GeographicMapCellHistory._init_fields(self)
  self.list_pGeographicMapCellHistory = BasicArrayListD.new()
  self.visitedList_pGeographicMapCellHistory = BasicArrayListD.new()
  self\init()
  return self
GeographicMapCellHistory.new = (...) ->
  self = setmetatable({}, GeographicMapCellHistory)
  GeographicMapCellHistory._jinit(self, ...)
  return self
GeographicMapCellHistory.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight_pGeographicMapCellHistory = font\getHeight()
  self.myFontProcessor_pGeographicMapCellHistory = MyFontProcessor.getInstance()
  return
GeographicMapCellHistory.getTotalVisited = =>
  return self.totalVisited_pGeographicMapCellHistory
GeographicMapCellHistory.getTotalNotVisited = =>
  return (((self\getSize() - self.totalVisited_pGeographicMapCellHistory) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
GeographicMapCellHistory.getSize = =>
  return self.list_pGeographicMapCellHistory\size()
GeographicMapCellHistory.trackAll = (list) =>
  size = list\size()
  self.list_pGeographicMapCellHistory\ensureCapacity(size)
  self.visitedList_pGeographicMapCellHistory\ensureCapacity(size)
  geographicMapCellPosition = nil
  for index = 0, size - 1
    geographicMapCellPosition = list\get(index)
    self\track(geographicMapCellPosition)
  return
GeographicMapCellHistory.track = (geographicMapCellPosition) =>
  if not (self.list_pGeographicMapCellHistory\contains(geographicMapCellPosition))
    self.list_pGeographicMapCellHistory\add(geographicMapCellPosition)
    self.visitedList_pGeographicMapCellHistory\add(self.booleanFactory_pGeographicMapCellHistory.FALSE)
  return
GeographicMapCellHistory.getTracked = =>
  return self.list_pGeographicMapCellHistory
GeographicMapCellHistory.getVisited = =>
  return self.visitedList_pGeographicMapCellHistory
GeographicMapCellHistory.getAfterIfNotLast = (geographicMapCellPosition) =>
  localList = self.list_pGeographicMapCellHistory
  index = localList\indexOf(geographicMapCellPosition)
  if localList\size() > (((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    return localList\get((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return geographicMapCellPosition
GeographicMapCellHistory.getFirstUnvisited = =>
  localList = self.list_pGeographicMapCellHistory
  localVisitedList = self.visitedList_pGeographicMapCellHistory
  size = localVisitedList\size()
  value = nil
  for index = 0, size - 1
    value = self.visitedList_pGeographicMapCellHistory\get(index)
    if rawequal(value, self.booleanFactory_pGeographicMapCellHistory.FALSE)
      return localList\get(index)
  return localList\get(0)
GeographicMapCellHistory.getFirstUnvisitedIndex = =>
  localVisitedList = self.visitedList_pGeographicMapCellHistory
  size = localVisitedList\size()
  value = nil
  for index = 0, size - 1
    value = self.visitedList_pGeographicMapCellHistory\get(index)
    if rawequal(value, self.booleanFactory_pGeographicMapCellHistory.FALSE)
      return index
  return 0
GeographicMapCellHistory.getInPathButNotTracked = (pathList) =>
  inPathButNotTrackedList = BasicArrayListD.new()
  localList = self.list_pGeographicMapCellHistory
  size = pathList\size()
  geographicMapCellPosition = nil
  for index = 0, size - 1
    geographicMapCellPosition = pathList\get(index)
    if not (localList\contains(geographicMapCellPosition))
      inPathButNotTrackedList\add(geographicMapCellPosition)
  return inPathButNotTrackedList
GeographicMapCellHistory.isVisited = (geographicMapCellPosition) =>
  index = self.list_pGeographicMapCellHistory\indexOf(geographicMapCellPosition)
  if not rawequal(index, -(1))
    value = self.visitedList_pGeographicMapCellHistory\get(index)
    if rawequal(value, self.booleanFactory_pGeographicMapCellHistory.TRUE)
      return true
  else
    nil
  return false
GeographicMapCellHistory.visit = (geographicMapCellPosition) =>
  index = self.list_pGeographicMapCellHistory\indexOf(geographicMapCellPosition)
  value = nil
  if not rawequal(index, -(1))
    value = self.visitedList_pGeographicMapCellHistory\get(index)
    TRUE = self.booleanFactory_pGeographicMapCellHistory.TRUE
    if not rawequal(value, TRUE)
      self.visitedList_pGeographicMapCellHistory\set(index, TRUE)
      self.totalVisited_pGeographicMapCellHistory = (((self.totalVisited_pGeographicMapCellHistory + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return true
  else
    nil
  return false
GeographicMapCellHistory.isAllVisited = =>
  if rawequal(self.totalVisited_pGeographicMapCellHistory, (((self\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return true
  else
    return false
  return
GeographicMapCellHistory.isAllVisited2 = =>
  if rawequal(self.totalVisited_pGeographicMapCellHistory, self\getSize())
    return true
  else
    return false
  return
GeographicMapCellHistory.isPortionVisited = (basicDecimal) =>
  size = self\getSize()
  numberRequired = java_idiv(((((((size) << ((basicDecimal\getScaledFactor()) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)), (((basicDecimal\getUnscaled()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  numberNotVisited = (((self\getSize() - 1 - self.totalVisited_pGeographicMapCellHistory) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if (((size - numberNotVisited) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > numberRequired
    return true
  else
    return false
  return
GeographicMapCellHistory.reset = =>
  localVisitedList = self.visitedList_pGeographicMapCellHistory
  localFalseBoolean = self.booleanFactory_pGeographicMapCellHistory.FALSE
  size = localVisitedList\size()
  for index = size - 1, 0, -1
    localVisitedList\set(index, localFalseBoolean)
  self.totalVisited_pGeographicMapCellHistory = 0
  return
GeographicMapCellHistory.paintNotVisitedRelativeToPoint = (graphics, tiledLayer, point) =>
  x = (((point\getX() - tiledLayer\getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  y = (((point\getY() - tiledLayer\getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if rawequal(self.halfWidth_pGeographicMapCellHistory, 0)
    self.halfWidth_pGeographicMapCellHistory = (((graphics\getFont()\stringWidth(self.MISSED_INFO_pGeographicMapCellHistory)) // (1 << ((1) & 31))))
  height = (((2 * self.fontHeight_pGeographicMapCellHistory) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.animation_pGeographicMapCellHistory\paintXY(graphics, (((x + self.halfWidth_pGeographicMapCellHistory) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + (height)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
GeographicMapCellHistory.paintNotVisited = (graphics, geographicMapInterface) =>
  jm_fn_3 = ->
    self.myFontProcessor_pGeographicMapCellHistory\process(graphics)
    graphics\setColor(self.RED_pGeographicMapCellHistory)
    localVisitedList = self.visitedList_pGeographicMapCellHistory
    size = localVisitedList\size()
    geographicMapCellPosition = nil
    isCellVisitedBoolean = nil
    do
      index = size
      jm_fn_4 = ->
        java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        index = java_v
        return java_v
      while (jm_fn_4)() >= 0
        geographicMapCellPosition = self.list_pGeographicMapCellHistory\get(index)
        isCellVisitedBoolean = localVisitedList\get(index)
        if not (isCellVisitedBoolean)
          self\paintNotVisitedRelativeToPoint(graphics, geographicMapInterface\getAllBinaryTiledLayer(), geographicMapCellPosition\getPoint())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'paintNotVisited', e)
  if not try_ok
    error(try_error, 0)
  return
GeographicMapCellHistory.init = =>
  self.list_pGeographicMapCellHistory\clear()
  self.visitedList_pGeographicMapCellHistory\clear()
  self.totalVisited_pGeographicMapCellHistory = 0
  return
GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = java_new_array(nil, 0)
return GeographicMapCellHistory

