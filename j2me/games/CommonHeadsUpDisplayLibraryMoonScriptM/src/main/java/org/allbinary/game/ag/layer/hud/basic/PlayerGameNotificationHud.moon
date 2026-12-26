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
PlayerGameNotificationHud.__index = PlayerGameNotificationHud
PlayerGameNotificationHud.className = 'PlayerGameNotificationHud'
PlayerGameNotificationHud.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud'
setmetatable(PlayerGameNotificationHud, {__index: GameNotificationHud})
PlayerGameNotificationHud.java_implements = ' UpdateMyFontInterface '
PlayerGameNotificationHud.java_interfaces = ->
  return {UpdateMyFontInterface}
PlayerGameNotificationHud._init_fields = =>
  self.gameTickTimeDelayHelper_pPlayerGameNotificationHud = GameTickTimeDelayHelperFactory.getInstance()
  self.EMPTY_STRING_pPlayerGameNotificationHud = StringUtil.getInstance().EMPTY_STRING
  self.displayInfo_pPlayerGameNotificationHud = DisplayInfoSingleton.getInstance()
  self.timeDelayHelper_pPlayerGameNotificationHud = TimeDelayHelper.new(0)
  if self.circularIndexUtil_pPlayerGameNotificationHud == nil
    self.circularIndexUtil_pPlayerGameNotificationHud = nil
  self.gameNotification_pPlayerGameNotificationHud = GameNotification.new()
  self.permanentGameNotification_pPlayerGameNotificationHud = GameNotification.new()
  self.setAndRemoveProcessor_pPlayerGameNotificationHud = SetAndRemoveProcessor.new(self)
  self.nextUnremoveableProcessor_pPlayerGameNotificationHud = NextUnremoveableProcessor.new(self)
  self.processor_pPlayerGameNotificationHud = Processor.getInstance()
  self.PERMANENT_GAME_NOTIFICATION_pPlayerGameNotificationHud = 'Permanent Game Notification: '
  self.lastString_pPlayerGameNotificationHud = StringUtil.getInstance().EMPTY_STRING
  self.string__pPlayerGameNotificationHud = self.EMPTY_STRING_pPlayerGameNotificationHud
  self.point_pPlayerGameNotificationHud = CustomGPoint.NULL_CUSTOM_POINT
  if self.width_pPlayerGameNotificationHud == nil
    self.width_pPlayerGameNotificationHud = 0
  return
PlayerGameNotificationHud._jinit = (self, location, direction, bufferZone, basicColor) ->
  java_super_init(GameNotificationHud, self, location, direction, bufferZone, basicColor)
  PlayerGameNotificationHud._init_fields(self)
  self.circularIndexUtil_pPlayerGameNotificationHud = CircularIndexUtil.createInstance(0)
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
    self.width_pPlayerGameNotificationHud = font\stringWidth(self.string__pPlayerGameNotificationHud)
    self.processor_pPlayerGameNotificationHud\process()
    self.processor_pPlayerGameNotificationHud = Processor.getInstance()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil = LogUtil.getInstance()
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.UPDATE, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PlayerGameNotificationHud, 'updateMeasurement', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
PlayerGameNotificationHud.getPoint = (x, y) =>
  self.point_pPlayerGameNotificationHud = CustomGPoint.getInstance3(0, 0)
  self.point_pPlayerGameNotificationHud\setX(x)
  self.point_pPlayerGameNotificationHud\setY(y)
  return self.point_pPlayerGameNotificationHud
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(PlayerGameNotificationHud, 'getPoint', 2, jm_fn_5, 'INT:,INT:')
PlayerGameNotificationHud.add = (string_, seconds, basicColor, permanent) =>
  if permanent
    if not rawequal(self.lastString_pPlayerGameNotificationHud, string_)
      self.lastString_pPlayerGameNotificationHud = string_
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.PERMANENT_GAME_NOTIFICATION_pPlayerGameNotificationHud)\append(string_)), self, self.commonStrings.ADD)
    self.permanentGameNotification_pPlayerGameNotificationHud\add(string_, seconds, basicColor)
    self.circularIndexUtil_pPlayerGameNotificationHud\setSize(self.permanentGameNotification_pPlayerGameNotificationHud\getSize())
  else
    self.gameNotification_pPlayerGameNotificationHud\add(string_, seconds, basicColor)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or math.type(java_a2) == 'integer') and (java_a3 == nil or java_is(java_a3, 'BasicColor')) and (java_a4 == nil or type(java_a4) == 'boolean')
  java_overload(PlayerGameNotificationHud, 'add', 4, jm_fn_6, 'ClassOrInterfaceType:String,ClassOrInterfaceType:Integer,ClassOrInterfaceType:BasicColor,ClassOrInterfaceType:Boolean')
PlayerGameNotificationHud.processTick = =>
  if self.timeDelayHelper_pPlayerGameNotificationHud\isTime(self.gameTickTimeDelayHelper_pPlayerGameNotificationHud.startTime)
    gameAdState = GameAdStateFactory.getInstance()\getCurrentInstance()
    if gameAdState\isShowingAtLocation(self\getLocation())
      self.offsetY = -(54)
    else
      self.offsetY = 0
    if self.gameNotification_pPlayerGameNotificationHud\getSize() > 0
      self\setAndRemove()
    elseif self.permanentGameNotification_pPlayerGameNotificationHud\getSize() > 0
      self\setNextUnremoveable()
    else
      self.string__pPlayerGameNotificationHud = self.EMPTY_STRING_pPlayerGameNotificationHud
  return
java_overload(PlayerGameNotificationHud, 'processTick', 0, nil, '')
PlayerGameNotificationHud.setAndRemove = =>
  self.string__pPlayerGameNotificationHud = self.gameNotification_pPlayerGameNotificationHud.stringList\removeAt(0)
  self.processor_pPlayerGameNotificationHud = self.setAndRemoveProcessor_pPlayerGameNotificationHud
  self.myFontProcessor = self.updateMyFontProcessor
  return
java_overload(PlayerGameNotificationHud, 'setAndRemove', 0, nil, '')
PlayerGameNotificationHud.setAndRemoveProcess = =>
  self\setX(((((((self.displayInfo_pPlayerGameNotificationHud\getLastWidth() - self.width_pPlayerGameNotificationHud) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31))))
  self.point_pPlayerGameNotificationHud\setX(self\getX())
  self.point_pPlayerGameNotificationHud\setY(self\getY())
  time = self.gameNotification_pPlayerGameNotificationHud.timeList\removeAt(0)
  iTime = (((require('allbinary_java').number_value(time, 'intValue') * 1000) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if rawequal(iTime, 0)
    iTime = 500
  self.timeDelayHelper_pPlayerGameNotificationHud.delay = iTime
  self\setBasicColorP(self.gameNotification_pPlayerGameNotificationHud.colorList\removeAt(0))
  return
java_overload(PlayerGameNotificationHud, 'setAndRemoveProcess', 0, nil, '')
PlayerGameNotificationHud.setNextUnremoveable = =>
  index = self.circularIndexUtil_pPlayerGameNotificationHud\getIndex()
  self.string__pPlayerGameNotificationHud = self.permanentGameNotification_pPlayerGameNotificationHud.stringList.objectArray[index + 1]
  self.processor_pPlayerGameNotificationHud = self.nextUnremoveableProcessor_pPlayerGameNotificationHud
  self.myFontProcessor = self.updateMyFontProcessor
  return
java_overload(PlayerGameNotificationHud, 'setNextUnremoveable', 0, nil, '')
PlayerGameNotificationHud.setNextUnremoveableProcess = =>
  index = self.circularIndexUtil_pPlayerGameNotificationHud\getIndex()
  self\setX(((((((self.displayInfo_pPlayerGameNotificationHud\getLastWidth() - self.width_pPlayerGameNotificationHud) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31))))
  self.point_pPlayerGameNotificationHud\setX(self\getX())
  self.point_pPlayerGameNotificationHud\setY(self\getY())
  time = self.permanentGameNotification_pPlayerGameNotificationHud.timeList.objectArray[index + 1]
  self.timeDelayHelper_pPlayerGameNotificationHud.delay = (((require('allbinary_java').number_value(time, 'intValue') * 1000) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self\setBasicColorP(self.permanentGameNotification_pPlayerGameNotificationHud.colorList.objectArray[index + 1])
  self.circularIndexUtil_pPlayerGameNotificationHud\next()
  return
java_overload(PlayerGameNotificationHud, 'setNextUnremoveableProcess', 0, nil, '')
PlayerGameNotificationHud.clear = =>
  self.gameNotification_pPlayerGameNotificationHud\clear()
  self.permanentGameNotification_pPlayerGameNotificationHud\clear()
  return
java_overload(PlayerGameNotificationHud, 'clear', 0, nil, '')
PlayerGameNotificationHud.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  java_super(GameNotificationHud, 'paintString', 2)(self, graphics, self.string__pPlayerGameNotificationHud)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PlayerGameNotificationHud, 'paint', 1, jm_fn_7, 'ClassOrInterfaceType:Graphics')
return PlayerGameNotificationHud

