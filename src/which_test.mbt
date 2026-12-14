///|
test "file_not_found" {
  try @which.which("moon222") catch {
    @which.WhichError::FileNotFound(_) => ()
    e => raise e
  } noraise {
    _ => fail("unexpectedly found moon222")
  }
}

///|
test "a directory is not an executable file" {
  try @which.which_in(".", ["src"]) catch {
    @which.WhichError::FileNotFound(_) => ()
    e => raise e
  } noraise {
    _ => fail("a directory was returned as a file")
  }
}

///|
///This test may fail if the current directory is not the root of the project.
/// 
/// best way is to run this test is from the root of the project with `--target js` or `--target native`
test "find_file_in_given_path" {
  assert_eq(@which.which_in("hello.exe", ["src/test"]), "src/test/hello.exe")
}

///|
test "find_file" {
  assert_true(@which.which("moon") != "")
}
