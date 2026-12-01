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
GeographicMapCellHistory.__index = GeographicMapCellHistory
GeographicMapCellHistory.className = 'GeographicMapCellHistory'
GeographicMapCellHistory.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapCellHistory'
GeographicMapCellHistory.java_implements = ' UpdateMyFontInterface '
GeographicMapCellHistory.java_interfaces = ->
  return {UpdateMyFontInterface}
GeographicMapCellHistory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.booleanFactory = BooleanFactory.getInstance()
  if self.list == nil
    self.list = nil
  if self.visitedList == nil
    self.visitedList = nil
  self.MISSED_INFO = 'Missed'
  self.animation = TextAnimation.new(self.MISSED_INFO, AnimationBehavior.getInstance())
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  if self.totalVisited == nil
    self.totalVisited = 0
  self.halfWidth = 0
  self.fontHeight = 0
  self.RED = require('allbinary_java').number_value(BasicColorFactory.getInstance().RED, 'intValue')
  return
GeographicMapCellHistory._jinit = (self) ->
  GeographicMapCellHistory._init_fields(self)
  self.list = BasicArrayListD.new()
  self.visitedList = BasicArrayListD.new()
  self\init()
  return self
GeographicMapCellHistory.new = (...) ->
  self = setmetatable({}, GeographicMapCellHistory)
  GeographicMapCellHistory._jinit(self, ...)
  return self
GeographicMapCellHistory.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight = font\getHeight()
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
GeographicMapCellHistory.getTotalVisited = =>
  return self.totalVisited
GeographicMapCellHistory.getTotalNotVisited = =>
  return self\getSize() - self.totalVisited
GeographicMapCellHistory.getSize = =>
  return self.list\size()
GeographicMapCellHistory.trackAll = (list) =>
  size = list\size()
  self.list\ensureCapacity(size)
  self.visitedList\ensureCapacity(size)
  geographicMapCellPosition = nil
  for index = 0, size - 1
    geographicMapCellPosition = list\get(index)
    self\track(geographicMapCellPosition)
  return
GeographicMapCellHistory.track = (geographicMapCellPosition) =>
  if not (self.list\contains(geographicMapCellPosition))
    self.list\add(geographicMapCellPosition)
    self.visitedList\add(self.booleanFactory.FALSE)
  return
GeographicMapCellHistory.getTracked = =>
  return self.list
GeographicMapCellHistory.getVisited = =>
  return self.visitedList
GeographicMapCellHistory.getAfterIfNotLast = (geographicMapCellPosition) =>
  localList = self.list
  index = localList\indexOf(geographicMapCellPosition)
  if localList\size() > index + 1
    return localList\get(index + 1)
  return geographicMapCellPosition
GeographicMapCellHistory.getFirstUnvisited = =>
  localList = self.list
  localVisitedList = self.visitedList
  size = localVisitedList\size()
  value = nil
  for index = 0, size - 1
    value = self.visitedList\get(index)
    if rawequal(value, self.booleanFactory.FALSE)
      return localList\get(index)
  return localList\get(0)
GeographicMapCellHistory.getFirstUnvisitedIndex = =>
  localVisitedList = self.visitedList
  size = localVisitedList\size()
  value = nil
  for index = 0, size - 1
    value = self.visitedList\get(index)
    if rawequal(value, self.booleanFactory.FALSE)
      return index
  return 0
GeographicMapCellHistory.getInPathButNotTracked = (pathList) =>
  inPathButNotTrackedList = BasicArrayListD.new()
  localList = self.list
  size = pathList\size()
  geographicMapCellPosition = nil
  for index = 0, size - 1
    geographicMapCellPosition = pathList\get(index)
    if not (localList\contains(geographicMapCellPosition))
      inPathButNotTrackedList\add(geographicMapCellPosition)
  return inPathButNotTrackedList
GeographicMapCellHistory.isVisited = (geographicMapCellPosition) =>
  index = self.list\indexOf(geographicMapCellPosition)
  if not rawequal(index, -1)
    value = self.visitedList\get(index)
    if rawequal(value, self.booleanFactory.TRUE)
      return true
  else
    nil
  return false
GeographicMapCellHistory.visit = (geographicMapCellPosition) =>
  index = self.list\indexOf(geographicMapCellPosition)
  value = nil
  if not rawequal(index, -1)
    value = self.visitedList\get(index)
    TRUE = self.booleanFactory.TRUE
    if not rawequal(value, TRUE)
      self.visitedList\set(index, TRUE)
      self.totalVisited = self.totalVisited + 1
      return true
  else
    nil
  return false
GeographicMapCellHistory.isAllVisited = =>
  if rawequal(self.totalVisited, self\getSize() - 1)
    return true
  else
    return false
  return
GeographicMapCellHistory.isAllVisited2 = =>
  if rawequal(self.totalVisited, self\getSize())
    return true
  else
    return false
  return
GeographicMapCellHistory.isPortionVisited = (basicDecimal) =>
  size = self\getSize()
  numberRequired = java_idiv(((((((size) << ((basicDecimal\getScaledFactor()) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)), java_int(basicDecimal\getUnscaled()))
  numberNotVisited = self\getSize() - 1 - self.totalVisited
  if size - numberNotVisited > numberRequired
    return true
  else
    return false
  return
GeographicMapCellHistory.reset = =>
  localVisitedList = self.visitedList
  localFalseBoolean = self.booleanFactory.FALSE
  size = localVisitedList\size()
  for index = size - 1, 0, -1
    localVisitedList\set(index, localFalseBoolean)
  self.totalVisited = 0
  return
GeographicMapCellHistory.paintNotVisitedRelativeToPoint = (graphics, tiledLayer, point) =>
  x = point\getX() - tiledLayer\getXP()
  y = point\getY() - tiledLayer\getYP()
  if rawequal(self.halfWidth, 0)
    self.halfWidth = (((graphics\getFont()\stringWidth(self.MISSED_INFO)) // (1 << (1))))
  height = 2 * self.fontHeight
  self.animation\paintXY(graphics, x + self.halfWidth, y + (height))
  return
GeographicMapCellHistory.paintNotVisited = (graphics, geographicMapInterface) =>
  jm_fn_3 = ->
    self.myFontProcessor\process(graphics)
    graphics\setColor(self.RED)
    localVisitedList = self.visitedList
    size = localVisitedList\size()
    geographicMapCellPosition = nil
    isCellVisitedBoolean = nil
    do
      index = size
      jm_fn_4 = ->
        index = index - 1
        return index
      while (jm_fn_4)() >= 0
        geographicMapCellPosition = self.list\get(index)
        isCellVisitedBoolean = localVisitedList\get(index)
        if not (isCellVisitedBoolean)
          self\paintNotVisitedRelativeToPoint(graphics, geographicMapInterface\getAllBinaryTiledLayer(), geographicMapCellPosition\getPoint())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'paintNotVisited', e)
  return
GeographicMapCellHistory.init = =>
  self.list\clear()
  self.visitedList\clear()
  self.totalVisited = 0
  return
GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = java_new_array(nil, 0)
return GeographicMapCellHistory

