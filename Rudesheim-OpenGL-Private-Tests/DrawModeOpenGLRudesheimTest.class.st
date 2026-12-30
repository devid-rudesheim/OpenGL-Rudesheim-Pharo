Class {
	#name : 'DrawModeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
DrawModeOpenGLRudesheimTest >> testCodes [
	self
		assert:
		(
			{
				Rudesheim OpenGL DrawMode Points.
				Rudesheim OpenGL DrawMode Lines.
				Rudesheim OpenGL DrawMode LineLoop.
				Rudesheim OpenGL DrawMode Triangles.
				Rudesheim OpenGL DrawMode TriangleStrip
			}
				collect:
				[ :each |
					each code.
				]
		)
		equals:	#( 0 1 2 4 5 ).
]
