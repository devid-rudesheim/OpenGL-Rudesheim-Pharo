Class {
	#name : 'SInt16ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TElementTypeOpenGLRudesheim',
	#classTraits : 'TElementTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
SInt16ElementTypeOpenGLRudesheim class >> byteSize [
	^ 2.
]

{ #category : 'accessing' }
SInt16ElementTypeOpenGLRudesheim class >> typeCode [
	^ 5122.
]

{ #category : 'writing' }
SInt16ElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		int16AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]
