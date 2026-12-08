test_accuracy = executable(
    'test-accuracy',
    'test_accuracy.cu',
    dependencies: [fp64_emu_dep],
    cuda_args: cuda_args,
    install: false,
)

test('accuracy', test_accuracy)
