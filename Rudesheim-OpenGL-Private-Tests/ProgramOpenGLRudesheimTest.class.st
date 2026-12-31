Class {
	#name : 'ProgramOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ProgramOpenGLRudesheimTest >> testLinkFailed [
	self
		should:
		[
			self context
				newGLProgramVertex:	'varying vec4 shade; void main() { gl_Position = vec4( 0.0 ); }'
				fragment:	'varying vec3 shade; void main() { gl_FragColor = vec4( shade, 1.0 ); }'
				uniformTypes:	#(  )
				attributeTypes:	#(  ).
		]
		raise:	Rudesheim OpenGL Native Error ProgramLinkFailed.
]

{ #category : 'tests' }
ProgramOpenGLRudesheimTest >> testSource [
	self
		assert:
		(
			Rudesheim OpenGL Program
				source:	'void main() {}'
				declarations:
				{
					'uniform float a;'
				}
		)
		equals:
		(
			String
				streamContents:
				[ :stream |
					stream
						<< '#version 120';
						lf;
						<< 'uniform float a;#line 1';
						lf;
						<< 'void main() {}'.
				]
		).
]
