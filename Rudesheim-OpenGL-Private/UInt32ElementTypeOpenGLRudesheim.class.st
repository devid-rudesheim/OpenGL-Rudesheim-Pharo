Class {
	#name : 'UInt32ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TIndexTypeOpenGLRudesheim',
	#classTraits : 'TIndexTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
UInt32ElementTypeOpenGLRudesheim class >> byteSize [
	^ 4.
]

{ #category : 'reading' }
UInt32ElementTypeOpenGLRudesheim class >> readFrom: aByteArray
at: anOffsetInteger [
	^ aByteArray
		uint32AtOffset:	anOffsetInteger.
]

{ #category : 'accessing' }
UInt32ElementTypeOpenGLRudesheim class >> typeCode [
	^ 5125.
]

{ #category : 'writing' }
UInt32ElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		uint32AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]
