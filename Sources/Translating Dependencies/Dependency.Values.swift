#if Dependencies
    public import Dependencies
    public import Translating

    extension Dependency.Values {

        public var language: BCP47.Tag {
            get { self[BCP47.Tag.self] }
            set { self[BCP47.Tag.self] = newValue }
        }
    }
#endif
