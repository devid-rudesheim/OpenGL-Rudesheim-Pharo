Class {
	#name : 'ForeignContextOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ForeignContextOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ForeignContext
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ForeignContext.
]
