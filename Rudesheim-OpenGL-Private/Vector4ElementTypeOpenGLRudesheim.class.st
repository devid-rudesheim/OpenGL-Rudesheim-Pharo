Class {
	#name : 'Vector4ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TShaderTypeOpenGLRudesheim',
	#classTraits : 'TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ShaderType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ShaderType'
}

{ #category : 'accessing' }
Vector4ElementTypeOpenGLRudesheim class >> glslName [
	^ 'vec4'.
]

{ #category : 'accessing' }
Vector4ElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 4.
]

{ #category : 'accessing' }
Vector4ElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformQuadruples:count:values:.
]
