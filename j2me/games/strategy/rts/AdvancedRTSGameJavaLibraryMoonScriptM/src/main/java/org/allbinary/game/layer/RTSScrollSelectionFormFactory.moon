-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer
RTSScrollSelectionFormFactory = {}
package.loaded['org.allbinary.game.layer.RTSScrollSelectionFormFactory'] = RTSScrollSelectionFormFactory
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
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
MultipleScrollSelectionHorizontalForm = java_lazy('org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
TouchButtonLocationHelper = java_lazy('org.allbinary.input.motion.button.TouchButtonLocationHelper')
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
RTSScrollSelectionFormFactory.__index = RTSScrollSelectionFormFactory
RTSScrollSelectionFormFactory.className = 'RTSScrollSelectionFormFactory'
RTSScrollSelectionFormFactory.javaClassName = 'org.allbinary.game.layer.RTSScrollSelectionFormFactory'
RTSScrollSelectionFormFactory._jinit = (self) ->
  return self
RTSScrollSelectionFormFactory.new = ->
  return RTSScrollSelectionFormFactory._jinit(setmetatable({}, RTSScrollSelectionFormFactory))
RTSScrollSelectionFormFactory.getInstance = (formLabel, items) ->
  basicColorFactory = BasicColorFactory.getInstance()
  touchButtonLocationHelper = TouchButtonLocationHelper.new()
  displayInfo = DisplayInfoSingleton.getInstance()
  menuX = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper\getColumnsRemainderHalf()
  width = displayInfo\getLastWidth() - (menuX * 2)
  menuRectangle = Rectangle.new(PointFactory.getInstance()\createXY(menuX, 16), width, CommonButtons.getInstance().STANDARD_BUTTON_SIZE)
  return MultipleScrollSelectionHorizontalForm.createForm(formLabel, items, menuRectangle, FormTypeFactory.getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE)
return RTSScrollSelectionFormFactory

