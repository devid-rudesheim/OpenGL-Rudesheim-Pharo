Class {
	#name : 'MemberViewOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
MemberViewOpenGLRudesheimTest >> testOffset [
	|
		vertex
		buffer
	|

	vertex :=
		TFStructType
			forClass:	nil
			withMembers:
			{
				TFBasicType float.
				TFBasicType float
			}.

	buffer :=
		self context
			newGLBufferWith:	#( #(1 2) )
			elementType:	vertex.

	self
		assert:
		(
			buffer
				member:	2
		) offset
		equals:	4.
]
