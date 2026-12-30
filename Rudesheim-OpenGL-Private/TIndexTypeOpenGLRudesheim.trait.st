Trait {
	#name : 'TIndexTypeOpenGLRudesheim',
	#traits : 'TElementTypeOpenGLRudesheim',
	#classTraits : 'TElementTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
TIndexTypeOpenGLRudesheim classSide >> indexTypeCode [
	^ self typeCode.
]

{ #category : 'accessing' }
TIndexTypeOpenGLRudesheim classSide >> maximumIndexIn: aByteArray [
	|
		maximum
	|

	maximum := 0.

	0
		to:	aByteArray size - self byteSize
		by:	self byteSize
		do:
		[ :each |
			maximum :=
				maximum
					max:
					(
						self
							readFrom:	aByteArray
							at:	each
					).
		].

	^ maximum.
]

{ #category : 'reading' }
TIndexTypeOpenGLRudesheim classSide >> readFrom: aByteArray
at: anOffsetInteger [
	self subclassResponsibility.
]
