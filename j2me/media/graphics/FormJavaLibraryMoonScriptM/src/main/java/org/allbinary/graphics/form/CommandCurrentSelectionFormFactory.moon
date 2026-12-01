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
-- package org.allbinary.graphics.form
CommandCurrentSelectionFormFactory = {}
package.loaded['org.allbinary.graphics.form.CommandCurrentSelectionFormFactory'] = CommandCurrentSelectionFormFactory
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
TouchFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.TouchFeatureFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
CommandCurrentSelectionForm = java_lazy('org.allbinary.graphics.form.CommandCurrentSelectionForm')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
ScrollSelectionFormNoneFactory = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormNoneFactory')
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
CommandCurrentSelectionFormFactory.__index = CommandCurrentSelectionFormFactory
CommandCurrentSelectionFormFactory.className = 'CommandCurrentSelectionFormFactory'
CommandCurrentSelectionFormFactory.javaClassName = 'org.allbinary.graphics.form.CommandCurrentSelectionFormFactory'
CommandCurrentSelectionFormFactory._jinit = (self) ->
  return self
CommandCurrentSelectionFormFactory.new = ->
  return CommandCurrentSelectionFormFactory._jinit(setmetatable({}, CommandCurrentSelectionFormFactory))
CommandCurrentSelectionFormFactory.getInstance = (title, items, rectangle, formType, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) ->
  if Features.getInstance()\isFeature(TouchFeatureFactory.getInstance().TOUCH_ENABLED)
    scrollSelectionForm = CommandCurrentSelectionForm.new(title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
    scrollSelectionForm\init(rectangle, formType)
    return scrollSelectionForm
  else
    return ScrollSelectionFormNoneFactory.getInstance()
  return
return CommandCurrentSelectionFormFactory

