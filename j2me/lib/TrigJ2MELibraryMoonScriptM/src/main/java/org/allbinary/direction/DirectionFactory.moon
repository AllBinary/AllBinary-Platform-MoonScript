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
-- package org.allbinary.direction
DirectionFactory = {}
package.loaded['org.allbinary.direction.DirectionFactory'] = DirectionFactory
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Direction = java_lazy('org.allbinary.direction.Direction')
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
DirectionFactory.__index = DirectionFactory
DirectionFactory.className = 'DirectionFactory'
DirectionFactory.javaClassName = 'org.allbinary.direction.DirectionFactory'
DirectionFactory._init_fields = =>
  self.NAME = 'DIRECTION'
  self.LEFT = Direction.new(CommonPhoneStrings.getInstance().LEFT, 'WEST', 0, 1)
  self.RIGHT = Direction.new(CommonPhoneStrings.getInstance().RIGHT, 'EAST', 1, 0)
  self.DOWN = Direction.new(CommonPhoneStrings.getInstance().DOWN, 'SOUTH', 2, 0)
  self.UP = Direction.new(CommonPhoneStrings.getInstance().UP, 'NORTH', 3, 0)
  if self.UP_LEFT == nil
    self.UP_LEFT = nil
  if self.UP_RIGHT == nil
    self.UP_RIGHT = nil
  if self.DOWN_LEFT == nil
    self.DOWN_LEFT = nil
  if self.DOWN_RIGHT == nil
    self.DOWN_RIGHT = nil
  self.NOT_BORDERED_WITH = Direction.new('NOT_BORDERED_WITH', 'NOT_BORDERED_WITH', 8, 0)
  self.NO_DIRECTION = Direction.new('NO_DIRECTION', 'NO_DIRECTION', 9, 0)
  self.TOP = Direction.new('TOP', 'TOP', 10, 0)
  self.BOTTOM = Direction.new('BOTTOM', 'BOTTOM', 11, 0)
  self.ALL_DIRECTION = Direction.new('ALL_DIRECTION', 'ALL_DIRECTION', 12, 0)
  return
DirectionFactory.getInstance = ->
  return DirectionFactory.instance_f
DirectionFactory._jinit = (self) ->
  DirectionFactory._init_fields(self)
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  self.UP_LEFT = Direction.new('UP LEFT', tostring(stringBuffer\append(self.UP\getOtherName())\append(commonSeps.SPACE)\append(self.LEFT\getOtherName())), 4, 0)
  stringBuffer\delete(0, stringBuffer\length())
  self.UP_RIGHT = Direction.new('UP RIGHT', tostring(stringBuffer\append(self.UP\getOtherName())\append(commonSeps.SPACE)\append(self.RIGHT\getOtherName())), 5, 0)
  stringBuffer\delete(0, stringBuffer\length())
  self.DOWN_LEFT = Direction.new('DOWN LEFT', tostring(stringBuffer\append(self.DOWN\getOtherName())\append(commonSeps.SPACE)\append(self.LEFT\getOtherName())), 6, 0)
  stringBuffer\delete(0, stringBuffer\length())
  self.DOWN_RIGHT = Direction.new('DOWN RIGHT', tostring(stringBuffer\append(self.DOWN\getOtherName())\append(commonSeps.SPACE)\append(self.RIGHT\getOtherName())), 7, 0)
  return self
DirectionFactory.new = (...) ->
  self = setmetatable({}, DirectionFactory)
  DirectionFactory._jinit(self, ...)
  return self
DirectionFactory.instance_f = DirectionFactory.new()
return DirectionFactory

