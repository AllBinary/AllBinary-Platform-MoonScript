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
-- package org.allbinary.game.ag.layer.hud.basic
PlayerGameNotificationHud = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud'] = PlayerGameNotificationHud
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
GameAdStateFactory = java_lazy('org.allbinary.business.advertisement.GameAdStateFactory')
Processor = java_lazy('org.allbinary.canvas.Processor')
GameAdState = java_lazy('org.allbinary.game.GameAdState')
GameNotification = java_lazy('org.allbinary.game.ag.layer.hud.basic.notification.GameNotification')
GameNotificationHud = require('org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
CustomGPoint = java_lazy('org.allbinary.graphics.CustomGPoint')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
NextUnremoveableProcessor = java_lazy('org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor')
SetAndRemoveProcessor = java_lazy('org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
PlayerGameNotificationHud.__index = PlayerGameNotificationHud
PlayerGameNotificationHud.className = 'PlayerGameNotificationHud'
PlayerGameNotificationHud.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud'
setmetatable(PlayerGameNotificationHud, {__index: GameNotificationHud})
PlayerGameNotificationHud.java_implements = ' UpdateMyFontInterface '
PlayerGameNotificationHud.java_interfaces = ->
  return {UpdateMyFontInterface}
PlayerGameNotificationHud._init_fields = =>
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.displayInfo = DisplayInfoSingleton.getInstance()
  self.timeDelayHelper = TimeDelayHelper.new(0)
  if self.circularIndexUtil == nil
    self.circularIndexUtil = nil
  self.gameNotification = GameNotification.new()
  self.permanentGameNotification = GameNotification.new()
  self.setAndRemoveProcessor = SetAndRemoveProcessor.new(self)
  self.nextUnremoveableProcessor = NextUnremoveableProcessor.new(self)
  self.processor = Processor.getInstance()
  self.PERMANENT_GAME_NOTIFICATION = 'Permanent Game Notification: '
  self.lastString = StringUtil.getInstance().EMPTY_STRING
  self.string_ = self.EMPTY_STRING
  self.point = CustomGPoint.NULL_CUSTOM_POINT
  if self.width == nil
    self.width = 0
  return
PlayerGameNotificationHud._jinit = (self, location, direction, bufferZone, basicColor) ->
  java_super_init(GameNotificationHud, self, location, direction, bufferZone, basicColor)
  PlayerGameNotificationHud._init_fields(self)
  self.circularIndexUtil = CircularIndexUtil.createInstance(0)
  gameNotificationEventHandler = GameNotificationEventHandler.getInstance()
  gameNotificationEventHandler\removeAllListeners()
  gameNotificationEventHandler\addListenerInterface(self)
  return self
PlayerGameNotificationHud.new = (...) ->
  self = setmetatable({}, PlayerGameNotificationHud)
  PlayerGameNotificationHud._jinit(self, ...)
  return self
PlayerGameNotificationHud.updateMeasurement = (graphics) =>
  jm_fn_3 = ->
    java_super(GameNotificationHud, 'updateMeasurement', 1)(self, graphics)
    font = graphics\getFont()
    self.width = font\stringWidth(self.string_)
    self.processor\process()
    self.processor = Processor.getInstance()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil = LogUtil.getInstance()
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.UPDATE, e)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PlayerGameNotificationHud, 'updateMeasurement', 1, jm_fn_4)
PlayerGameNotificationHud.getPoint = (x, y) =>
  self.point = CustomGPoint.getInstance3(0, 0)
  self.point\setX(x)
  self.point\setY(y)
  return self.point
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(PlayerGameNotificationHud, 'getPoint', 2, jm_fn_5)
PlayerGameNotificationHud.add = (string_, seconds, basicColor, permanent) =>
  if permanent
    if not rawequal(self.lastString, string_)
      self.lastString = string_
      self.logUtil\putF(tostring(StringMaker.new()\append(self.PERMANENT_GAME_NOTIFICATION)\append(string_)), self, self.commonStrings.ADD)
    self.permanentGameNotification\add(string_, seconds, basicColor)
    self.circularIndexUtil\setSize(self.permanentGameNotification\getSize())
  else
    self.gameNotification\add(string_, seconds, basicColor)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or math.type(java_a2) == 'integer') and (java_a3 == nil or java_is(java_a3, 'BasicColor')) and (java_a4 == nil or type(java_a4) == 'boolean')
  java_overload(PlayerGameNotificationHud, 'add', 4, jm_fn_6)
PlayerGameNotificationHud.processTick = =>
  if self.timeDelayHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    gameAdState = GameAdStateFactory.getInstance()\getCurrentInstance()
    if gameAdState\isShowingAtLocation(self\getLocation())
      self.offsetY = -54
    else
      self.offsetY = 0
    if self.gameNotification\getSize() > 0
      self\setAndRemove()
    elseif self.permanentGameNotification\getSize() > 0
      self\setNextUnremoveable()
    else
      self.string_ = self.EMPTY_STRING
  return
java_overload(PlayerGameNotificationHud, 'processTick', 0)
PlayerGameNotificationHud.setAndRemove = =>
  self.string_ = self.gameNotification.stringList\removeAt(0)
  self.processor = self.setAndRemoveProcessor
  return
java_overload(PlayerGameNotificationHud, 'setAndRemove', 0)
PlayerGameNotificationHud.setAndRemoveProcess = =>
  self\setX((((self.displayInfo\getLastWidth() - self.width)) // (1 << (1))))
  self.point\setX(self\getX())
  self.point\setY(self\getY())
  time = self.gameNotification.timeList\removeAt(0)
  iTime = require('allbinary_java').number_value(time, 'intValue') * 1000
  if rawequal(iTime, 0)
    iTime = 500
  self.timeDelayHelper.delay = iTime
  self\setBasicColorP(self.gameNotification.colorList\removeAt(0))
  return
java_overload(PlayerGameNotificationHud, 'setAndRemoveProcess', 0)
PlayerGameNotificationHud.setNextUnremoveable = =>
  index = self.circularIndexUtil\getIndex()
  self.string_ = self.permanentGameNotification.stringList.objectArray[index + 1]
  self.processor = self.nextUnremoveableProcessor
  return
java_overload(PlayerGameNotificationHud, 'setNextUnremoveable', 0)
PlayerGameNotificationHud.setNextUnremoveableProcess = =>
  index = self.circularIndexUtil\getIndex()
  self\setX((((self.displayInfo\getLastWidth() - self.width)) // (1 << (1))))
  self.point\setX(self\getX())
  self.point\setY(self\getY())
  time = self.permanentGameNotification.timeList.objectArray[index + 1]
  self.timeDelayHelper.delay = require('allbinary_java').number_value(time, 'intValue') * 1000
  self\setBasicColorP(self.permanentGameNotification.colorList.objectArray[index + 1])
  self.circularIndexUtil\next()
  return
java_overload(PlayerGameNotificationHud, 'setNextUnremoveableProcess', 0)
PlayerGameNotificationHud.clear = =>
  self.gameNotification\clear()
  self.permanentGameNotification\clear()
  return
java_overload(PlayerGameNotificationHud, 'clear', 0)
PlayerGameNotificationHud.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  java_super(GameNotificationHud, 'paintString', 2)(self, graphics, self.string_)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PlayerGameNotificationHud, 'paint', 1, jm_fn_7)
return PlayerGameNotificationHud

