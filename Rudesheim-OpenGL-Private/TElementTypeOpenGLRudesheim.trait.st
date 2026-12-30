Trait {
	#name : 'TElementTypeOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> byteSize [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> componentCount [
	^ 1.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> componentElementType [
	^ self.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> indexTypeCode [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'indices have to be UInt8, UInt16 or UInt32'.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> maximumIndexIn: aByteArray [
	^ 0.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> memberAt: anObject [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'not a structure element type'.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> typeCode [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> wholeStrideFor: aComponentCountInteger [
	^ aComponentCountInteger * self byteSize.
]

{ #category : 'accessing' }
TElementTypeOpenGLRudesheim classSide >> wholeVertexCountFor: aComponentCountInteger
of: anElementCountInteger [
	anElementCountInteger \\ aComponentCountInteger = 0
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	anElementCountInteger printString , ' values cannot be grouped by ' , aComponentCountInteger printString.
		].

	^ anElementCountInteger // aComponentCountInteger.
]

{ #category : 'writing' }
TElementTypeOpenGLRudesheim classSide >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	self subclassResponsibility.
]
