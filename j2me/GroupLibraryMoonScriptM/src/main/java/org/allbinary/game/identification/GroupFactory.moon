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
GroupFactory = {}
package.loaded['org.allbinary.game.identification.GroupFactory'] = GroupFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Group = java_lazy('org.allbinary.game.identification.Group')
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
GroupFactory.__index = GroupFactory
GroupFactory.className = 'GroupFactory'
GroupFactory.javaClassName = 'org.allbinary.game.identification.GroupFactory'
GroupFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NULL_GROUP_ARRAY = java_new_array(nil, 0)
  self.list = BasicArrayListD.new()
  self.index = 0
  return
GroupFactory._jinit = (self) ->
  GroupFactory._init_fields(self)
  return self
GroupFactory.new = ->
  return GroupFactory._jinit(setmetatable({}, GroupFactory))
GroupFactory.getInstance = ->
  return GroupFactory.instance_f
GroupFactory.getNextGroup = =>
  group = self.list.objectArray[self.index + 1]
  self.index = self.index + 1
  return group
GroupFactory.getNextGroupByName = (name) =>
  group = self\getNextGroup()
  group\setName(name)
  return group
GroupFactory.init = (groups, nameArray) =>
  stringMaker = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  TEAM = 'Team '
  self.list\clear()
  self.index = 0
  size = self.list\size()
  name = nil
  while size < groups
    name = stringUtil.EMPTY_STRING
    if size < (nameArray.n or (#nameArray))
      name = nameArray[size + 1]
    else
      stringMaker\delete(0, stringMaker\length())
      name = tostring(stringMaker\append(TEAM)\appendint(size))
    self.list\add(Group.new(name, (size + 3)))
    size = size + 1
  return
GroupFactory.instance_f = GroupFactory.new()
return GroupFactory

