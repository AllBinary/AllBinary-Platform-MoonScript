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
-- package org.allbinary.graphics.j2me.workarea.tools
GraphicItemFactory = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory'] = GraphicItemFactory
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
LOGGING = java_lazy('org.allbinary.log.LOGGING')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Node = java_lazy('org.w3c.dom.Node')
GraphicItemBuilder = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder')
GraphicItemInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
GraphicsItemInterfaceFactoryInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicsItemInterfaceFactoryInterface')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
LinesGraphicItemFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItemFactory')
SelectionToolFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.SelectionToolFactory')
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
GraphicItemFactory.__index = GraphicItemFactory
GraphicItemFactory.className = 'GraphicItemFactory'
GraphicItemFactory.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory'
GraphicItemFactory._init_fields = =>
  if self.graphicItems == nil
    self.graphicItems = nil
  self.DEFAULT = SelectionToolFactory.new()
  return
GraphicItemFactory.getInstance = ->
  return GraphicItemFactory.instance_f
GraphicItemFactory.getInstance__static = GraphicItemFactory.getInstance
GraphicItemFactory._jinit = (self) ->
  GraphicItemFactory._init_fields(self)
  self.graphicItems = StdUtil.getInstance()\createHashMap()
  self.graphicItems\put(LinesGraphicItem.getStaticName(), LinesGraphicItemFactory.new())
  return self
GraphicItemFactory.new = (...) ->
  self = setmetatable({}, GraphicItemFactory)
  GraphicItemFactory._jinit(self, ...)
  return self
GraphicItemFactory.getInstance_j1_1 = (itemName) =>
  graphicsItemInterfaceFactoryInterface = self.graphicItems\get(itemName)
  if rawequal(graphicsItemInterfaceFactoryInterface, nil)
    graphicsItemInterfaceFactoryInterface = self.DEFAULT
  return graphicsItemInterfaceFactoryInterface
GraphicItemFactory.getInstance_j1_2 = (graphicItemNodeList) =>
  numberOfItems = graphicItemNodeList\size()
  graphicItemHashMap = StdUtil.getInstance()\createHashMap()
  if LOGGING.contains(LOGGING.MENUEVENT)
    nil
  for index = 0, numberOfItems - 1
    graphicItem = GraphicItemBuilder.getInstance(graphicItemNodeList\get(index))
    graphicItemHashMap\put(graphicItem\getTreeNode(), graphicItem)
  return graphicItemHashMap
GraphicItemFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getInstance_j1(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
GraphicItemFactory.getInstance__jdispatcher = GraphicItemFactory.getInstance
GraphicItemFactory.getInstance_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return GraphicItemFactory.getInstance_j1_1(self, ...)
  return GraphicItemFactory.getInstance_j1_2(self, ...)
GraphicItemFactory.getInstance__instance = GraphicItemFactory.getInstance
GraphicItemFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return GraphicItemFactory.getInstance__static()
  return GraphicItemFactory.getInstance__instance(...)
GraphicItemFactory.instance_f = GraphicItemFactory.new()
return GraphicItemFactory

