Class {
	#name : 'StructureElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
StructureElementTypeOpenGLRudesheimTest >> testMembers [
	|
		type
	|

	type :=
	(
		TFStructType
			forClass:	nil
			withMembers:
			{
				TFBasicType float.
				TFBasicType uint8
			}
	) openGLElementTypeRudesheim.

	self
		assert:	type byteSize
		equals:	8.

	self
		assert:
		(
			type
				memberAt:	2
		) first
		equals:	4.

	self
		should:
		[
			type componentElementType.
		]
		raise:	Rudesheim OpenGL Native Error ArgumentTypeMismatch.
]
