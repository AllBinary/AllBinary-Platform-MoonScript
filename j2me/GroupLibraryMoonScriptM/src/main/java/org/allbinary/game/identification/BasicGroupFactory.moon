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
-- package org.allbinary.game.identification
BasicGroupFactory = {}
package.loaded['org.allbinary.game.identification.BasicGroupFactory'] = BasicGroupFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
Group = java_lazy('org.allbinary.game.identification.Group')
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
BasicGroupFactory.__index = BasicGroupFactory
BasicGroupFactory.className = 'BasicGroupFactory'
BasicGroupFactory.javaClassName = 'org.allbinary.game.identification.BasicGroupFactory'
BasicGroupFactory._init_fields = =>
  self.NAME = 'GROUP_NAME'
  self.NO_SUCH_GROUP = 'No Such Group: '
  self.GOOD = Group.new('Good Guys', 0)
  self.ENEMY = Group.new('Bad Guys', 1)
  self.ENEMY_ON_LEVEL = Group.new('Bad Guys on Level', 2)
  self.NONE = Group.new('Not On A Team', 3)
  self.GOOD_ARRAY = {self.GOOD}
  self.ENEMY_ARRAY = {self.ENEMY}
  self.ENEMY_ON_LEVEL_ARRAY = {self.ENEMY, self.ENEMY_ON_LEVEL}
  self.NONE_ARRAY = {self.NONE}
  return
BasicGroupFactory._jinit = (self) ->
  BasicGroupFactory._init_fields(self)
  return self
BasicGroupFactory.new = ->
  return BasicGroupFactory._jinit(setmetatable({}, BasicGroupFactory))
BasicGroupFactory.getInstance = ->
  if rawequal(BasicGroupFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    BasicGroupFactory.instance_f = BasicGroupFactory.new()
  return BasicGroupFactory.instance_f
BasicGroupFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return BasicGroupFactory

