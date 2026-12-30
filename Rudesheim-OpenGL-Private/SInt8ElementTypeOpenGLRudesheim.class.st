Class {
	#name : 'SInt8ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TElementTypeOpenGLRudesheim',
	#classTraits : 'TElementTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
SInt8ElementTypeOpenGLRudesheim class >> byteSize [
	^ 1.
]

{ #category : 'accessing' }
SInt8ElementTypeOpenGLRudesheim class >> typeCode [
	^ 5120.
]

{ #category : 'writing' }
SInt8ElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		int8AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]
