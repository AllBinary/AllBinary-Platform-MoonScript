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
-- package org.allbinary.logic.control.contraints.size
TwoDimensionalConstraint = {}
package.loaded['org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint'] = TwoDimensionalConstraint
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
Node = java_lazy('org.w3c.dom.Node')
TwoDimensionalConstraintInterface = require('org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface')
SizeConstraintInterface = java_lazy('org.allbinary.logic.control.contraints.size.SizeConstraintInterface')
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
TwoDimensionalConstraint.__index = TwoDimensionalConstraint
TwoDimensionalConstraint.className = 'TwoDimensionalConstraint'
TwoDimensionalConstraint.javaClassName = 'org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint'
TwoDimensionalConstraint.java_implements = ' TwoDimensionalConstraintInterface '
TwoDimensionalConstraint.java_interfaces = ->
  return {TwoDimensionalConstraintInterface}
TwoDimensionalConstraint._init_fields = =>
  if self.widthSizeConstraintInterface == nil
    self.widthSizeConstraintInterface = nil
  if self.heightSizeConstraintInterface == nil
    self.heightSizeConstraintInterface = nil
  return
TwoDimensionalConstraint._jinit = (self, node) ->
  TwoDimensionalConstraint._init_fields(self)
  return self
TwoDimensionalConstraint.new = (...) ->
  self = setmetatable({}, TwoDimensionalConstraint)
  TwoDimensionalConstraint._jinit(self, ...)
  return self
TwoDimensionalConstraint.getHeight = =>
  return self.heightSizeConstraintInterface
TwoDimensionalConstraint.getWidth = =>
  return self.widthSizeConstraintInterface
TwoDimensionalConstraint.setHeight = (heightSizeConstraintInterface) =>
  self.heightSizeConstraintInterface = heightSizeConstraintInterface
  return
TwoDimensionalConstraint.setWidth = (widthSizeConstraintInterface) =>
  self.widthSizeConstraintInterface = widthSizeConstraintInterface
  return
return TwoDimensionalConstraint

