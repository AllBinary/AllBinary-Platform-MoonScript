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
-- package org.allbinary.input.automation.module.generic.configuration.profile
GenericProfile = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile'] = GenericProfile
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
GenericProfileActions = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
GenericProfileData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData')
GenericProfileDataWorkerData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData')
GenericProfileDataWorkerType = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType')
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
GenericProfile.__index = GenericProfile
GenericProfile.className = 'GenericProfile'
GenericProfile.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile'
GenericProfile._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.vector == nil
    self.vector = nil
  if self.genericProfileActions == nil
    self.genericProfileActions = nil
  return
GenericProfile._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return GenericProfile._new1(self, ...)
  error('No constructor of GenericProfile takes ' .. count .. ' arguments')
  return
GenericProfile.new = (...) ->
  self = setmetatable({}, GenericProfile)
  GenericProfile._jinit(self, ...)
  return self
GenericProfile._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return GenericProfile._new1_1(self, ...)
  return GenericProfile._new1_2(self, ...)
GenericProfile._new1_1 = (self, node) ->
  GenericProfile._init_fields(self)
  self\setName(DomNodeHelper.getTextNodeValue(node))
  self.vector = BasicArrayListD.new()
  nodeList = node\getChildNodes()
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Name: ') .. require('allbinary_java').to_string(self\getName())) .. require('allbinary_java').to_string(' Child Nodes: ')) .. require('allbinary_java').to_string(nodeList\getLength()), self, 'Contructor')
  for index = 0, nodeList\getLength() - 1
    profileNode = nodeList\item(index)
    if rawequal(profileNode\getNodeName()\compareTo(GenericProfileDataWorkerData.NAME), 0)
      genericProfileDataWorkerType = GenericProfileDataWorkerType.getInstance(profileNode)
      self.logUtil\putF(require('allbinary_java').to_string('Adding GenericProfileDataWorkerType: ') .. require('allbinary_java').to_string(tostring(genericProfileDataWorkerType)), self, 'Contructor')
      self.vector\add(genericProfileDataWorkerType)
  return self
GenericProfile._new1_2 = (self, name) ->
  GenericProfile._init_fields(self)
  self\setName(name)
  self.vector = BasicArrayListD.new()
  return self
GenericProfile.getGenericProfileDataWorkerTypeVector = =>
  return self.vector
GenericProfile.add = (genericProfileDataWorkerType) =>
  if not (self.vector\contains(genericProfileDataWorkerType))
    self.vector\add(genericProfileDataWorkerType)
  return
GenericProfile.remove = (genericProfileDataWorkerType) =>
  self.vector\remove(genericProfileDataWorkerType)
  return
GenericProfile.toXmlNode = (document) =>
  node = ModDomHelper.createTextNode(document, GenericProfileData.NAME, self.name_f)
  size = self.vector\size()
  for index = 0, size - 1
    genericProfileDataWorkerType = self.vector\get(index)
    node\appendChild(genericProfileDataWorkerType\toXmlNode(document))
  return node
GenericProfile.getName = =>
  return self.name_f
GenericProfile.setName = (name) =>
  self.name_f = name
  return
GenericProfile.getGenericProfileActions = =>
  return self.genericProfileActions
GenericProfile.setGenericProfileActions = (genericProfileActions) =>
  self.genericProfileActions = genericProfileActions
  return
return GenericProfile

