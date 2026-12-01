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
Group = {}
package.loaded['org.allbinary.game.identification.Group'] = Group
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GroupInterface = require('org.allbinary.game.identification.GroupInterface')
GroupCommonFactory = java_lazy('org.allbinary.game.identification.GroupCommonFactory')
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
Group.__index = Group
Group.className = 'Group'
Group.javaClassName = 'org.allbinary.game.identification.Group'
Group.java_implements = ' GroupInterface '
Group.java_interfaces = ->
  return {GroupInterface}
Group._init_fields = =>
  self.name_f = StringUtil.getInstance().EMPTY_STRING
  if self.teamId == nil
    self.teamId = 0
  self.string_ = StringUtil.getInstance().EMPTY_STRING
  return
Group._jinit = (self, teamName, teamId) ->
  Group._init_fields(self)
  self.teamId = teamId
  self\setName(teamName)
  return self
Group.new = (...) ->
  self = setmetatable({}, Group)
  Group._jinit(self, ...)
  return self
Group.getGroupName = =>
  return self.name_f
Group.setName = (name) =>
  self.name_f = name
  groupCommonFactory = GroupCommonFactory.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(groupCommonFactory.GROUP_NAME_LABEL)
  stringBuffer\append(self.name_f)
  stringBuffer\append(groupCommonFactory.ID_LABEL)
  stringBuffer\appendshort(self.teamId)
  self.string_ = tostring(stringBuffer)
  return
Group.getGroupId = =>
  return self.teamId
Group.toString = =>
  return self.string_
Group.__tostring = (self) ->
  return self\toString()
return Group

