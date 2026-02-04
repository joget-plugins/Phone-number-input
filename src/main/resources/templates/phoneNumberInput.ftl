<div class="form-cell" ${elementMetaData!}>
    <link rel="stylesheet" href="${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/intlTelInput.css">
    <script type="text/javascript" src="${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/intlTelInput.min.js"></script>

    <style>
        /* Container and Input Styling */
        .iti {
            width: 68%;
            margin-bottom: 10px;
            --iti-path-flags-1x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags.webp');
            --iti-path-flags-2x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags@2x.webp');
            --iti-path-globe-1x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/globe.webp');
            --iti-path-globe-2x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/globe@2x.webp');
        }
        .iti input {
            width: 100%;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding-top: 10px;
            padding-bottom: 10px;
            transition: all 0.2s ease;
            font-size: 16px;
            color: #334155;
        }
        .iti input:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
            outline: none;
        }

        /* Dropdown Styling */
        .iti__dropdown-content {
            border: none;
            border-radius: 8px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            margin-top: 8px;
            overflow-x: hidden;
            max-height: 250px;
            
            /* Animation */
            display: block !important;
            opacity: 0;
            transform: translateY(-10px);
            visibility: hidden;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            z-index: 9999;
        }
        
        .iti__dropdown-content:not(.iti__hide) {
            opacity: 1;
            transform: translateY(0);
            visibility: visible;
        }

        /* Flags */
        .iti__flag {
            background-image: url("${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags.webp");
        }
        @media (-webkit-min-device-pixel-ratio: 2), (min-resolution: 192dpi) {
          .iti__flag {
            background-image: url("${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags@2x.webp");
          }
        }
    </style>

    <label field-tooltip="${elementParamName!}" class="label" for="${elementParamName!}">${element.properties.label} <span class="form-cell-validator">${decoration}</span><#if error??> <span class="form-error-message">${error}</span></#if></label>
        <input id="${elementParamName!}_iti_input" type="tel" placeholder="${element.properties.placeholder!?html}" value="${value!?html}" <#if error??>class="form-error-cell"</#if> />
        <input id="${elementParamName!}" name="${elementParamName!}" class="textfield_${element.properties.elementUniqueKey!}" type="hidden" value="${value!?html}" />
        
        <script type="text/javascript">
            $(document).ready(function(){
                var input = document.querySelector("#${elementParamName!}_iti_input");
                var options = {
                    loadUtils: () => import("${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/utils.js"),
                    separateDialCode: true,
                    countrySearch: true,
                    useFullscreenPopup: ${(element.properties.useFullscreenPopup! == 'true')?c},
                    showFlags: ${(element.properties.showFlags! == 'true')?c},
                    allowDropdown: !${(element.properties.readonly! == 'true')?c},
                    i18n: {
                        searchPlaceholder: "${(element.properties.searchPlaceholder?has_content)?then(element.properties.searchPlaceholder, 'Recherche de pays')}",
                        noCountrySelected: "Selectionner un pays",
                        countryListAriaLabel: "Liste des pays",
                        clearSearchAriaLabel: "Effacer la recherche",
                        zeroSearchResults: "Aucun resultat",
                        oneSearchResult: "1 resultat"
                    },
                    autoPlaceholder: "aggressive",
                    formatAsYouType: true
                };

                <#if element.properties.initialCountry!?has_content>
                options.initialCountry = "${element.properties.initialCountry}";
                </#if>

                <#if element.properties.onlyCountries!?has_content>
                options.onlyCountries = "${element.properties.onlyCountries}".split(",");
                </#if>

                options.excludeCountries = ['il'];
                <#if element.properties.excludeCountries!?has_content>
                options.excludeCountries = [...options.excludeCountries, ...("${element.properties.excludeCountries}".split(","))];
                </#if>
                
                var iti = window.intlTelInput(input, options);

                iti.setDisabled(${(element.properties.readonly! == 'true')?c});

                // --- Padding Fix ---
                var fixPadding = function() {
                    // Get the padding calculated by the library (it sets it on the style attribute)
                    var padding = input.style.paddingLeft;
                    if (padding && padding !== '0px') {
                        // Force it with !important to override any external CSS
                        const minPadding = 87;
                        let paddingValue = parseInt(padding.replace('px', ''));
                        const countryContainer = $(input).parents('.iti').find('.iti__country-container').get(0);
                        if (countryContainer) {
                            const countryWidth = countryContainer.offsetWidth;
                            paddingValue = countryWidth + 5;
                        }
                        if (paddingValue <= 84 || paddingValue > 120) {
                            paddingValue = minPadding;
                        }
                        padding = paddingValue + 'px';
                        input.style.setProperty('padding-left', padding, 'important');
                    }
                };

                const updatePlaceholder = function() {
                    <#if element.properties.NumberPlaceholder!?has_content>
                    setTimeout(()=> {
                        input.placeholder = input.placeholder.replace(/\d/g, "${element.properties.NumberPlaceholder!}");
                    }, 10);
                    </#if>
                };

                // Initial fix
                setTimeout((fixPadding), 100);
                setTimeout(updatePlaceholder, 1000);

                <#if (element.properties.readonly! != 'true')>
                    // Listen to multiple events to ensure padding is always correct
                    input.addEventListener('countrychange', ()=> {
                        updatePlaceholder();
                        fixPadding();
                    });
                    input.addEventListener('input', fixPadding);
                    input.addEventListener('focus', fixPadding);
                    input.addEventListener('blur', fixPadding);
                    
                    // Also observe style attribute changes
                    var observer = new MutationObserver(function(mutations) {
                        mutations.forEach(function(mutation) {
                            if (mutation.attributeName === "style") {
                                var currentPadding = input.style.paddingLeft;
                                // Only apply if it's not already !important (to avoid infinite loop if we were checking that)
                                // But here we just re-apply if it looks like the library touched it.
                                // To be safe, we just call fixPadding but we need to be careful of loops.
                                // Actually, the library sets style="padding-left: ...". 
                                // If we setProperty(..., 'important'), it changes the style attribute again.
                                // So we need to check if it's already important.
                                if (input.style.getPropertyPriority('padding-left') !== 'important') {
                                    fixPadding();
                                }
                            }
                        });
                    });
                    observer.observe(input, { attributes: true });

                    // --- Value Update ---
                    const hiddenInput = document.querySelector("#${elementParamName!}");
                    input.addEventListener('blur', function() {
                        // if (iti.isValidNumber()) {
                            hiddenInput.value = iti.getNumber();
                        // }
                    });
                    
                    $(input).closest("form").submit(function() {
                        // if (iti.isValidNumber()) {
                            hiddenInput.value = iti.getNumber();
                        // }
                    });
                </#if>
            });
        </script>
    <#--  </#if>  -->
</div>