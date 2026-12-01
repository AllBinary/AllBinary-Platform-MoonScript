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
CompositeGroup = {}
package.loaded['org.allbinary.game.identification.CompositeGroup'] = CompositeGroup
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Group = java_lazy('org.allbinary.game.identification.Group')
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
CompositeGroup.__index = CompositeGroup
CompositeGroup.className = 'CompositeGroup'
CompositeGroup.javaClassName = 'org.allbinary.game.identification.CompositeGroup'
CompositeGroup._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.groupInterface == nil
    self.groupInterface = nil
  self.list = BasicArrayListD.new()
  return
CompositeGroup._jinit = (self, groupInterface) ->
  CompositeGroup._init_fields(self)
  self.groupInterface = groupInterface
  return self
CompositeGroup.new = (...) ->
  self = setmetatable({}, CompositeGroup)
  CompositeGroup._jinit(self, ...)
  return self
CompositeGroup.clear = =>
  self.list\clear()
  return
CompositeGroup.add = (groupInterface) =>
  commonStrings = CommonStrings.getInstance()
  groupCommonFactory = GroupCommonFactory.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(groupCommonFactory.ADDING_LABEL)
  stringBuffer\append(tostring(groupInterface))
  stringBuffer\append(groupCommonFactory.TO_LABEL)
  stringBuffer\append(StringUtil.getInstance()\toString(self.groupInterface))
  self.logUtil\putF(tostring(stringBuffer), self, commonStrings.ADD)
  self.list\add(groupInterface)
  return
CompositeGroup.isInGroup = (groupInterface) =>
  if self.list\contains(groupInterface)
    return true
  else
    return false
  return
CompositeGroup.getGroup = =>
  return self.groupInterface
return CompositeGroup

