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
-- package org.allbinary.game.layer
AllBinaryJ2METiledLayer = {}
package.loaded['org.allbinary.game.layer.AllBinaryJ2METiledLayer'] = AllBinaryJ2METiledLayer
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
TiledLayer = java_lazy('javax.microedition.lcdui.game.TiledLayer')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AllBinaryTiledLayer = require('org.allbinary.game.layer.AllBinaryTiledLayer')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
AllBinaryJ2METiledLayer.__index = AllBinaryJ2METiledLayer
AllBinaryJ2METiledLayer.className = 'AllBinaryJ2METiledLayer'
AllBinaryJ2METiledLayer.javaClassName = 'org.allbinary.game.layer.AllBinaryJ2METiledLayer'
setmetatable(AllBinaryJ2METiledLayer, {__index: AllBinaryTiledLayer})
AllBinaryJ2METiledLayer._init_fields = =>
  if self.tiledLayerP == nil
    self.tiledLayerP = nil
  if self.debugColor == nil
    self.debugColor = 0
  self.font2 = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 4)
  return
AllBinaryJ2METiledLayer._jinit = (self, dataId, tiledLayer, mapTwoDArray, debugColor) ->
  java_super_init(AllBinaryTiledLayer, self, dataId, tiledLayer\getWidth(), tiledLayer\getHeight(), tiledLayer\getCellWidth(), tiledLayer\getCellHeight())
  AllBinaryJ2METiledLayer._init_fields(self)
  self.tiledLayerP = tiledLayer
  self.debugColor = debugColor
  self\setCells(mapTwoDArray)
  return self
AllBinaryJ2METiledLayer.new = (...) ->
  self = setmetatable({}, AllBinaryJ2METiledLayer)
  AllBinaryJ2METiledLayer._jinit(self, ...)
  return self
AllBinaryJ2METiledLayer.paint = (graphics) =>
  self.tiledLayerP\paint(graphics)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryJ2METiledLayer, 'paint', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
AllBinaryJ2METiledLayer.paintDebug = (graphics) =>
  font = graphics\getFont()
  graphics\setFont(self.font2)
  graphics\setColor(self.debugColor)
  x = self.tiledLayerP\getX()
  y = self.tiledLayerP\getY()
  firstColumn = 0
  firstRow = 0
  totalColumns = self.tiledLayerP\getColumns()
  totalRows = self.tiledLayerP\getRows()
  x0 = x
  tile = 0
  tileHeight = self.tiledLayerP\getCellHeight()
  tileWidth = self.tiledLayerP\getCellWidth()
  commonSeps = CommonSeps.getInstance()
  stringMaker = StringMaker.new()
  do
    rowIndex = firstRow
    while rowIndex < totalRows
      x = x0
      do
        columnIndex = firstColumn
        while columnIndex < totalColumns
          while true
            tile = self.tiledLayerP\getCell(columnIndex, rowIndex)
            if tile < 0
              tile = self.tiledLayerP\getAnimatedTile(tile)
            if rawequal(tile, 0)
              break
            tile = (((tile - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            stringMaker\delete(0, stringMaker\length())
            graphics\drawString(require('allbinary_java').to_string(stringMaker\appendint(columnIndex)\append(commonSeps.COMMA)\appendint(rowIndex)\append(commonSeps.COLON)\appendint(tile)), (((x + 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
            break
          columnIndex = (((columnIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          x = (((x + (tileWidth)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      rowIndex = (((rowIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      y = (((y + (tileHeight)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  graphics\setFont(font)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryJ2METiledLayer, 'paintDebug', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
AllBinaryJ2METiledLayer.moveDXY = (dx, dy) =>
  self.tiledLayerP\move(dx, dy)
  java_super(AllBinaryTiledLayer, 'moveDXY', 2)(self, (((-(dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryJ2METiledLayer, 'moveDXY', 2, jm_fn_5, 'INT:,INT:')
AllBinaryJ2METiledLayer.setPosition = (x, y, z) =>
  self.tiledLayerP\setPosition(x, y)
  java_super(AllBinaryTiledLayer, 'setPosition', 3)(self, (((-(x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), z)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryJ2METiledLayer, 'setPosition', 3, jm_fn_6, 'INT:,INT:,INT:')
AllBinaryJ2METiledLayer.getTiledLayer = =>
  return self.tiledLayerP
java_overload(AllBinaryJ2METiledLayer, 'getTiledLayer', 0, nil, '')
AllBinaryJ2METiledLayer.getCellWidth = =>
  return self.tiledLayerP\getCellWidth()
java_overload(AllBinaryJ2METiledLayer, 'getCellWidth', 0, nil, '')
AllBinaryJ2METiledLayer.getCellHeight = =>
  return self.tiledLayerP\getCellHeight()
java_overload(AllBinaryJ2METiledLayer, 'getCellHeight', 0, nil, '')
AllBinaryJ2METiledLayer.getCell = (col, row) =>
  return self.tiledLayerP\getCell(col, row)
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryJ2METiledLayer, 'getCell', 2, jm_fn_7, 'INT:,INT:')
AllBinaryJ2METiledLayer.getColumns = =>
  return self.tiledLayerP\getColumns()
java_overload(AllBinaryJ2METiledLayer, 'getColumns', 0, nil, '')
AllBinaryJ2METiledLayer.getRows = =>
  return self.tiledLayerP\getRows()
java_overload(AllBinaryJ2METiledLayer, 'getRows', 0, nil, '')
AllBinaryJ2METiledLayer.setCell = (col, row, index) =>
  self.tiledLayerP\setCell(col, row, index)
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryJ2METiledLayer, 'setCell', 3, jm_fn_8, 'INT:,INT:,INT:')
AllBinaryJ2METiledLayer.getAnimatedTile = (animationTileIndex) =>
  return self.tiledLayerP\getAnimatedTile(animationTileIndex)
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryJ2METiledLayer, 'getAnimatedTile', 1, jm_fn_9, 'INT:')
return AllBinaryJ2METiledLayer

