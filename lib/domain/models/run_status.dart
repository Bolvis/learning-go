/// How a run of the learner's program ended (ADR-0014).
enum RunStatus {
  /// The program ran to the end, successfully or not; see its exit code.
  finished,

  /// The code did not compile, so the program never ran.
  compileError,

  /// The program ran too long and was stopped.
  timedOut,

  /// The learner stopped the program.
  stopped,
}
