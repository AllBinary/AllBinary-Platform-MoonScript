-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.media.graphics.geography.pathfinding
PathFindingNodeCost = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost'] = PathFindingNodeCost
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
PathFindingNode = require('org.allbinary.media.graphics.geography.pathfinding.PathFindingNode')
Comparable = {}
PathFindingNodeCostInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
PathFindingNodeCost.__index = PathFindingNodeCost
PathFindingNodeCost.className = 'PathFindingNodeCost'
PathFindingNodeCost.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost'
setmetatable(PathFindingNodeCost, {__index: PathFindingNode})
PathFindingNodeCost.java_implements = ' Comparable '
PathFindingNodeCost.java_interfaces = ->
  return {Comparable}
PathFindingNodeCost._init_fields = =>
  self.commonSeps = CommonSeps.getInstance()
  if self.pathFindingNodeCostInfoP == nil
    self.pathFindingNodeCostInfoP = nil
  return
PathFindingNodeCost._jinit = (self, parent, geographicMapCellPosition, pathFindingNodeCostInfo) ->
  java_super_init(PathFindingNode, self, parent, geographicMapCellPosition)
  PathFindingNodeCost._init_fields(self)
  self.pathFindingNodeCostInfoP = pathFindingNodeCostInfo
  if rawequal(self.geographicMapCellPosition, nil)
    error(require('java.lang.Exception').new('No GeographicMapCellPosition'), 0)
  if rawequal(self\getPathFindingNodeCostInfo(), nil)
    error(require('java.lang.Exception').new('No PathFindingNodeCostInfo'), 0)
  return self
PathFindingNodeCost.new = (...) ->
  self = setmetatable({}, PathFindingNodeCost)
  PathFindingNodeCost._jinit(self, ...)
  return self
PathFindingNodeCost.getPathFindingNodeCostInfo = =>
  return self.pathFindingNodeCostInfoP
java_overload(PathFindingNodeCost, 'getPathFindingNodeCostInfo', 0)
PathFindingNodeCost.setPathFindingNodeCostInfo = (pathFindingNodeCostInfo) =>
  self.pathFindingNodeCostInfoP = pathFindingNodeCostInfo
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNodeCostInfo'))
  java_overload(PathFindingNodeCost, 'setPathFindingNodeCostInfo', 1, jm_fn_4)
PathFindingNodeCost.compareTo = (pathFindingNodeCost) =>
  return self.pathFindingNodeCostInfoP\compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP)
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNodeCost'))
  java_overload(PathFindingNodeCost, 'compareTo', 1, jm_fn_5)
PathFindingNodeCost.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(CommonLabels.getInstance().COLON_SEP)
  stringBuffer\append(tostring(self\getPathFindingNodeCostInfo()))
  stringBuffer\append(' Path: ')
  stringBuffer\append(tostring(self.geographicMapCellPosition))
  pathFindingNode = self.parent
  while not rawequal(pathFindingNode, nil)
    stringBuffer\append(tostring(pathFindingNode.geographicMapCellPosition))
    stringBuffer\append(self.commonSeps.SPACE)
    pathFindingNode = pathFindingNode.parent
  return tostring(stringBuffer)
java_overload(PathFindingNodeCost, 'toString', 0)
PathFindingNodeCost.__tostring = (self) ->
  return self\toString()
PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = java_new_array(nil, 0, 0)
return PathFindingNodeCost

