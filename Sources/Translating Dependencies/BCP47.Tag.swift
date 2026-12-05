#if Dependencies
    public import Dependencies
    public import Translating
    extension IETF.BCP.`47`.Tag: @retroactive Dependency.Key {

        public static var liveValue: Self {
            .english
        }

        public static var testValue: Self {
            .english
        }

        public static var previewValue: Self {
            .english
        }
    }
#endif
