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
-- package org.allbinary.logic.visual.transform.info
TransformInfoDomNodeView = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView'] = TransformInfoDomNodeView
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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
Attr = java_lazy('org.w3c.dom.Attr')
Document = java_lazy('org.w3c.dom.Document')
NamedNodeMap = java_lazy('org.w3c.dom.NamedNodeMap')
Node = java_lazy('org.w3c.dom.Node')
TransformInfoDomNode = require('org.allbinary.logic.visual.transform.info.TransformInfoDomNode')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
TransformInfoDomNodeView.__index = TransformInfoDomNodeView
TransformInfoDomNodeView.className = 'TransformInfoDomNodeView'
TransformInfoDomNodeView.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView'
setmetatable(TransformInfoDomNodeView, {__index: TransformInfoDomNode})
TransformInfoDomNodeView.java_implements = ' DomNodeInterface '
TransformInfoDomNodeView.java_interfaces = ->
  return {DomNodeInterface}
TransformInfoDomNodeView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return TransformInfoDomNodeView._new2(self, ...)
  elseif count == 1
    return TransformInfoDomNodeView._new1(self, ...)
  error('No constructor of TransformInfoDomNodeView takes ' .. count .. ' arguments')
  return
TransformInfoDomNodeView.new = (...) ->
  self = setmetatable({}, TransformInfoDomNodeView)
  TransformInfoDomNodeView._jinit(self, ...)
  return self
TransformInfoDomNodeView._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or type(java_a2) == 'string')
    return TransformInfoDomNodeView._new2_1(self, ...)
  return TransformInfoDomNodeView._new2_2(self, ...)
TransformInfoDomNodeView._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface'))
    return TransformInfoDomNodeView._new1_1(self, ...)
  return TransformInfoDomNodeView._new1_2(self, ...)
TransformInfoDomNodeView._new2_1 = (self, transformInfoInterface, mapping) ->
  java_super_init(TransformInfoDomNode, self, transformInfoInterface, mapping)
  return self
TransformInfoDomNodeView._new1_1 = (self, transformInfoInterface) ->
  java_super_init(TransformInfoDomNode, self, transformInfoInterface)
  return self
TransformInfoDomNodeView._new2_2 = (self, name, mappedName) ->
  java_super_init(TransformInfoDomNode, self, name, mappedName)
  return self
TransformInfoDomNodeView._new1_2 = (self, name) ->
  java_super_init(TransformInfoDomNode, self, name, nil)
  return self
TransformInfoDomNodeView.toXmlNode = (document) =>
  transformInfoData = TransformInfoData.getInstance()
  subViewNode = document\createElement(transformInfoData.NAME)
  viewNameAttr = document\createAttribute(transformInfoData.NAME)
  viewNameAttr\setValue(self\getTransformInfoInterface()\getName())
  componentNodeAttributes = subViewNode\getAttributes()
  componentNodeAttributes\setNamedItem(viewNameAttr)
  if not rawequal(self\getMappedName(), nil)
    mappedNameAttr = document\createAttribute(transformInfoData.MAPPED)
    mappedNameAttr\setValue(self\getMappedName())
    componentNodeAttributes\setNamedItem(mappedNameAttr)
  return subViewNode
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(TransformInfoDomNodeView, 'toXmlNode', 1, jm_fn_3)
return TransformInfoDomNodeView

