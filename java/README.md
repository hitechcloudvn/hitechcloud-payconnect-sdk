# HiTechCloud Pay Connect — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-payconnect:0.2.1` (Java 17+).

```java
PayconnectClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_PAYCONNECT_KEY"))
    .apiSecret(System.getenv("HITECHCLOUD_PAYCONNECT_SECRET"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
