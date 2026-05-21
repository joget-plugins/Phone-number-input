# Phone Number Input

A Joget plugin that provides a form field for international phone number input with validation using Google's libphonenumber library.

## Features

- International phone number input with country code selection
- Real-time phone number validation using libphonenumber
- Format detection and normalization

#### Select coountry
![Phone Number Input](screenshots/phone-number-input.png)

#### Validation error
![Phone Number Input](screenshots/phone-number-input-error.png)

#### Valid phone number
![Phone Number Input](screenshots/phone-number-input-valid.png)

## Requirements

- Joget 8.0+
- Java 8+

## Build

```bash
mvn clean package
```

## Installation

1. Build the plugin: `mvn clean package`
2. Upload the generated JAR from `target/` to your Joget instance via the Plugin Manager
3. Use the "Phone Number Input" form field in your form builder

## License

MIT
