Spec.before_each do
  # Manually truncate tables because CockroachDB doesn't support 'RESTART IDENTITY'
  # which is used by Avram's default 'truncate' method.
  AppDatabase.exec "TRUNCATE TABLE users CASCADE"
end
