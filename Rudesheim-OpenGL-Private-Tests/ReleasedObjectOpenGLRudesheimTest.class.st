Class {
	#name : 'ReleasedObjectOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ReleasedObjectOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ReleasedObject
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ReleasedObject.
]
