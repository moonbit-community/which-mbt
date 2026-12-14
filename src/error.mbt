///|
#derive(Debug)
pub suberror WhichError {
  /// when path is not found
  PathNotFound(String)
  /// when platform is unknown
  ///
  /// casue
  ///
  UnknownPlatform(String)
  /// when platform is not supported
  UnSupportedPlatform(String)
  /// 
  FileNotFound(String)
}

///|
pub extend WhichError with @debug.Debug::{to_repr}
