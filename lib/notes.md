## Change package name

flutter pub run change_app_package_name:main com.new.package.name

flutter pub run change_app_package_name:main com.kisan.samvaad



After live>>

1. reg form fields :: saving register_input_column_name list (if there are more addiotnal reg fields) logic for assign API
2. different type of reg field::
    i.e., radio, checkbox, etc validations logic in one go

3. Firebase Dynamic links deprecation::
    Alternative Deeplink handling solution implemetation >> (through Webapge hosting)

4. KisanEvent class
    path - lib\helpers\multi_event\kisan_register\kisan_register.dart
    func - setEventId(int id)

    // TODO: To call (below method) it on Buy ticket button press or Buy ticket page
            and test thoroughly.
    kEventDetailsInfoResponse =
        await _api.getEventDetails(eventAction: eventAction['event_register']);

5. TicketForm class
    path - lib\screens\multi_event\ticket_form.dart
    func - resetForm()
    // TODO analysis: Set default state and city for next forms.

6. EventDetailsProvider class
    path - lib\helpers\multi_event\kisan_register\providers\event_details_provider.dart
    func - getEventMyTickets([int? id])
    // TODO: To call it on Buy ticket button press or Buy ticket page
    kEventDetailsInfoResponse =
        await _api.getEventDetails(eventAction: eventAction['event_register']);

// Branch SDK :
// Branch keys and url configs for iOS
// In Info.plist file

    ...
	<!-- <key>branch_key</key>
	<dict>
		<key>live</key>
		<string>key_live_kyjxvH4N5z9Ex8Mm96K5LoiiEqouraQE</string>
		<key>test</key>
		<string>key_test_lvhCAL2KYF7CAWOdX9N66amhBybswfUL</string>
	</dict>
	<key>branch_universal_link_domains</key>
	<array>
		<string>kisan.io</string>
		<string>7iotf.test-app.link</string>
		<string>7iotf-alternate.test-app.link</string>
		<string>kisan.one</string>
		<string>7iotf.app.link</string>
		<string>7iotf-alternate.app.link</string>
	</array> -->
