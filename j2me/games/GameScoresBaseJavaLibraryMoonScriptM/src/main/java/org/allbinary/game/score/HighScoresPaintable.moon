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
-- package org.allbinary.game.score
HighScoresPaintable = {}
package.loaded['org.allbinary.game.score.HighScoresPaintable'] = HighScoresPaintable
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
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ColorChangeEvent = java_lazy('org.allbinary.graphics.color.ColorChangeEvent')
ColorChangeListener = java_lazy('org.allbinary.graphics.color.ColorChangeListener')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
Paintable = require('org.allbinary.graphics.paint.Paintable')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
HighScores = java_lazy('org.allbinary.game.score.HighScores')
NullHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.NullHighScoresSingletonFactory')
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
HighScoresPaintable.__index = HighScoresPaintable
HighScoresPaintable.className = 'HighScoresPaintable'
HighScoresPaintable.javaClassName = 'org.allbinary.game.score.HighScoresPaintable'
setmetatable(HighScoresPaintable, {__index: Paintable})
HighScoresPaintable.java_implements = ' ColorChangeListener UpdateMyFontInterface '
HighScoresPaintable.java_interfaces = ->
  return {ColorChangeListener, UpdateMyFontInterface}
HighScoresPaintable._init_fields = =>
  self.displayInfoSingleton = DisplayInfoSingleton.getInstance()
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  self.basicColor = BasicColorFactory.getInstance().WHITE
  self.highScores = NullHighScoresSingletonFactory.getInstance()
  self.anchor = Anchor.TOP_LEFT
  if self.charHeight == nil
    self.charHeight = 0
  return
HighScoresPaintable._jinit = (self) ->
  java_super_init(Paintable, self)
  HighScoresPaintable._init_fields(self)
  return self
HighScoresPaintable.new = (...) ->
  self = setmetatable({}, HighScoresPaintable)
  HighScoresPaintable._jinit(self, ...)
  return self
HighScoresPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.charHeight = font\getHeight()
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HighScoresPaintable, 'updateMeasurement', 1, jm_fn_3)
HighScoresPaintable.onEvent = (eventObject) =>
  colorChangeEvent = eventObject
  self.basicColor = colorChangeEvent\getBasicColorP()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(HighScoresPaintable, 'onEvent', 1, jm_fn_4)
HighScoresPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  width = self.displayInfoSingleton\getLastWidth()
  height = self.displayInfoSingleton\getLastHeight()
  graphics\setColor(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'))
  heading = self.highScores\getHeading()
  topScoresWidth = (((graphics\getFont()\stringWidth(heading)) // (1 << (1))))
  charHeight = self.charHeight
  graphics\drawString(heading, (((width) // (1 << (1)))) - topScoresWidth, charHeight, self.anchor)
  graphics\drawString(self.highScores\getColumnOneHeading(), 10, charHeight * 3, self.anchor)
  columnTwoHeading = self.highScores\getColumnTwoHeading()
  columnTwoHeadingWidth = graphics\getFont()\stringWidth(columnTwoHeading)
  graphics\drawString(columnTwoHeading, width - 10 - columnTwoHeadingWidth, charHeight * 3, self.anchor)
  index = 4
  largestSecondColumnWidth = columnTwoHeadingWidth
  list = self.highScores\getList()
  size = list\size()
  vectorIndex = 0
  highScore = nil
  while vectorIndex < size and charHeight * index < height - (charHeight * 2)
    highScore = list.objectArray[vectorIndex + 1]
    nextScoreWidth = graphics\getFont()\stringWidth(highScore\getScoreString())
    if nextScoreWidth > largestSecondColumnWidth
      largestSecondColumnWidth = nextScoreWidth
    vectorIndex = vectorIndex + 1
  vectorIndex = 0
  while vectorIndex < size and charHeight * index < height - (charHeight * 2)
    highScore = list.objectArray[vectorIndex + 1]
    graphics\drawString(highScore\getName(), 10, charHeight * index, self.anchor)
    graphics\drawString(highScore\getScoreString(), width - 10 - largestSecondColumnWidth, charHeight * index, self.anchor)
    index = index + 1
    vectorIndex = vectorIndex + 1
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HighScoresPaintable, 'paint', 1, jm_fn_5)
HighScoresPaintable.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(HighScoresPaintable, 'setBasicColorP', 1, jm_fn_6)
HighScoresPaintable.getBasicColorP = =>
  return self.basicColor
java_overload(HighScoresPaintable, 'getBasicColorP', 0)
HighScoresPaintable.setHighScores = (highScores) =>
  self.highScores = highScores
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HighScores'))
  java_overload(HighScoresPaintable, 'setHighScores', 1, jm_fn_7)
return HighScoresPaintable

