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
-- package org.allbinary.business.user
UserDomNode = {}
package.loaded['org.allbinary.business.user.UserDomNode'] = UserDomNode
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
HashMap = java_lazy('java.util.HashMap')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
TableMappingInterface = java_lazy('org.allbinary.data.tables.TableMappingInterface')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
UserData = java_lazy('org.allbinary.business.user.UserData')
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
UserDomNode.__index = UserDomNode
UserDomNode.className = 'UserDomNode'
UserDomNode.javaClassName = 'org.allbinary.business.user.UserDomNode'
UserDomNode.java_implements = ' DomNodeInterface '
UserDomNode.java_interfaces = ->
  return {DomNodeInterface}
UserDomNode._init_fields = =>
  if self.dataMappingInterface == nil
    self.dataMappingInterface = nil
  return
UserDomNode._jinit = (self, dataMappingInterface) ->
  UserDomNode._init_fields(self)
  self.dataMappingInterface = dataMappingInterface
  return self
UserDomNode.new = (...) ->
  self = setmetatable({}, UserDomNode)
  UserDomNode._jinit(self, ...)
  return self
UserDomNode.toXmlNode = (document) =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  hashMap = self.dataMappingInterface\toHashMap()
  hashMap\put(EntryData.getInstance().LASTMODIFIED, EMPTY_STRING)
  hashMap\put(EntryData.getInstance().ENCRYPTION, EMPTY_STRING)
  hashMap\put(UserData.PASSWORD, EMPTY_STRING)
  return ModDomHelper.createNameValueNodes(document, UserData.NAME, hashMap)
UserDomNode.toXmlDoc = =>
  return nil
UserDomNode.view = =>
  return nil
return UserDomNode

