#if Dependencies
    public import Dependencies
    public import Translating

    extension Dependency.Values {

        public var language: IETF.BCP.`47`.Tag {
            get { self[IETF.BCP.`47`.Tag.self] }
            set { self[IETF.BCP.`47`.Tag.self] = newValue }
        }
    }
#endif
