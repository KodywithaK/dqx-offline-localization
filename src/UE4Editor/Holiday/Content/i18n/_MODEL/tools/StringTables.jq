#!/usr/bin/env FOR /F "usebackq delims=" %%F IN (`dir "!${{ github.workspace }}!\CUE4Parse.CLI\%%N\Game\Content" /a-d /b /o:n /s`) DO jq --from-file "!${{ github.workspace }}!\dqx-offline-localization\src\UE4Editor\Holiday\Content\i18n\_MODEL\tools\StringTables.jq" "%%~F" > "%%~F.MODEL"

.[].StringTable.KeysToEntries = (
	.[].StringTable.KeysToEntries
	| with_entries(
		select( .key != "" )
		# | .value = .key
		| if ( .value != "" ) # FIX DEBUG POP-UPS
		then (
			.value = .key
		)
		else (
			.value = .value
		)
		end
	)
)
