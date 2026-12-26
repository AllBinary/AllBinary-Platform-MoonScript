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
-- package org.allbinary.media.graphics.geography.map.drop
DropCellPositionHistory = {}
package.loaded['org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory'] = DropCellPositionHistory
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
DropCellPositionHistory.__index = DropCellPositionHistory
DropCellPositionHistory.className = 'DropCellPositionHistory'
DropCellPositionHistory.javaClassName = 'org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory'
DropCellPositionHistory._init_fields = =>
  self.cellPositionFactory_pDropCellPositionHistory = CellPositionFactory.getInstance()
  self.positionList_pDropCellPositionHistory = BasicArrayListD.new()
  self.layerList_pDropCellPositionHistory = BasicArrayListD.new()
  return
DropCellPositionHistory._jinit = (self) ->
  DropCellPositionHistory._init_fields(self)
  return self
DropCellPositionHistory.new = ->
  return DropCellPositionHistory._jinit(setmetatable({}, DropCellPositionHistory))
DropCellPositionHistory.getInstance = ->
  return DropCellPositionHistory.SINGLETON
DropCellPositionHistory.add = (cellPosition, layerInterface) =>
  self.positionList_pDropCellPositionHistory\add(cellPosition)
  self.layerList_pDropCellPositionHistory\add(layerInterface)
  return
DropCellPositionHistory.addAll = (list, layerInterface) =>
  for index = list\size() - 1, 0, -1
    self\add(list\get(index), layerInterface)
  return
DropCellPositionHistory.remove = (cellPosition) =>
  index = self.positionList_pDropCellPositionHistory\indexOf(cellPosition)
  if index >= 0
    self.positionList_pDropCellPositionHistory\removeAt(index)
    self.layerList_pDropCellPositionHistory\removeAt(index)
  return
DropCellPositionHistory.removeAll = (layerInterface) =>
  index = 0
  while not rawequal(index, -(1))
    index = self.layerList_pDropCellPositionHistory\indexOf(layerInterface)
    if index >= 0
      self.positionList_pDropCellPositionHistory\removeAt(index)
      self.layerList_pDropCellPositionHistory\removeAt(index)
  return
DropCellPositionHistory.clear = =>
  self.positionList_pDropCellPositionHistory\clear()
  self.layerList_pDropCellPositionHistory\clear()
  return
DropCellPositionHistory.isCellPositionWithDrop = (cellPosition) =>
  return self.positionList_pDropCellPositionHistory\contains(cellPosition)
DropCellPositionHistory.anyCellPositionWithDrop = (list) =>
  for index = list\size() - 1, 0, -1
    if self\isCellPositionWithDrop(list\get(index))
      return true
  return false
DropCellPositionHistory.getCellPositionWithDrop = (list) =>
  cellPosition = nil
  for index = list\size() - 1, 0, -1
    cellPosition = list\get(index)
    if self\isCellPositionWithDrop(cellPosition)
      return cellPosition
  return self.cellPositionFactory_pDropCellPositionHistory.NONE
DropCellPositionHistory.getLayerInterface = (cellPosition) =>
  index = self.positionList_pDropCellPositionHistory\indexOf(cellPosition)
  if index >= 0
    return self.layerList_pDropCellPositionHistory\get(index)
  else
    return AllBinaryLayer.NULL_ALLBINARY_LAYER
  return
DropCellPositionHistory.SINGLETON = DropCellPositionHistory.new()
return DropCellPositionHistory

