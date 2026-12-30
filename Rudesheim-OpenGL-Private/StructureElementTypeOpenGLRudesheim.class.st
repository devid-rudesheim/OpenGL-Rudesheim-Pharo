Class {
	#name : 'StructureElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'structureType',
		'names'
	],
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'instance creation' }
StructureElementTypeOpenGLRudesheim class >> on: aStructureTFStructType
names: aNamesSequenceableCollection [
	^ self basicNew
		setStructureType:	aStructureTFStructType
		names:	aNamesSequenceableCollection;
		yourself.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> byteSize [
	^ self structureType byteSize.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> componentCount [
	^ self members size.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> componentElementType [
	|
		components
	|

	components :=
		self members
			collect:
			[ :each |
				each componentCount = 1
					ifFalse:
					[
						Rudesheim OpenGL Native Error ArgumentTypeMismatch
							signal:	'choose a member of the structure'.
					].

				each componentElementType.
			].

	components asSet size = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	'choose a member of the structure'.
		].

	^ components first.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> indexTypeCode [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'indices have to be UInt8, UInt16 or UInt32'.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> maximumIndexIn: aByteArray [
	^ 0.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> memberAt: anObject [
	"the offset and the element type of one member, chosen by its number or its name"
	|
		index
	|

	index :=
		anObject
			openGLMemberIndexRudesheim:	self names.

	(
		index
			between:	1
			and:	self members size
	)
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	'no member ' , anObject printString.
		].

	^
	{
		self structureType offsets asArray
			at:	index.
		self members
			at:	index
	}.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> members [
	^ self structureType members asArray
		collect:
		[ :each |
			each openGLElementTypeRudesheim.
		].
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> names [
	^ names.
]

{ #category : 'initialization' }
StructureElementTypeOpenGLRudesheim >> setStructureType: aStructureTFStructType
names: aNamesSequenceableCollection [
	structureType := aStructureTFStructType.
	names := aNamesSequenceableCollection.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> structureType [
	^ structureType.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> typeCode [
	^ self componentElementType typeCode.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> wholeStrideFor: aComponentCountInteger [
	^ self byteSize.
]

{ #category : 'accessing' }
StructureElementTypeOpenGLRudesheim >> wholeVertexCountFor: aComponentCountInteger
of: anElementCountInteger [
	self componentElementType.

	self componentCount = aComponentCountInteger
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	'the structure has ' , self componentCount printString , ' values'.
		].

	^ anElementCountInteger.
]

{ #category : 'writing' }
StructureElementTypeOpenGLRudesheim >> write: aValuesSequenceableCollection
into: aByteArray
at: anOffsetInteger [
	aValuesSequenceableCollection size = self members size
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	'one value for each member is needed'.
		].

	self members
		withIndexDo:
		[ :each :index |
			each
				write:
				(
					aValuesSequenceableCollection
						at:	index
				)
				into:	aByteArray
				at:
					anOffsetInteger +
					(
						self structureType offsets asArray
							at:	index
					).
		].
]
