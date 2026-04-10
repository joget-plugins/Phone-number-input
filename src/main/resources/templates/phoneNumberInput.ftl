<div class="form-cell" ${elementMetaData!}>
    <link rel="stylesheet" href="${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/intlTelInput.css">
    <script type="text/javascript" src="${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/intlTelInput.min.js"></script>

    <style>
        /* Wrapper */
        .phone-wrap-${element.properties.elementUniqueKey!} {
            position: relative;
            width: 70%;
        }

        /* Library Container */
        .phone-wrap-${element.properties.elementUniqueKey!} .iti {
            width: 100%;
            display: block;

            --iti-path-flags-1x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags.webp');
            --iti-path-flags-2x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags@2x.webp');
            --iti-path-globe-1x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/globe.webp');
            --iti-path-globe-2x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/globe@2x.webp');
        }

        /* ----------------------------------------------------
           INPUT FIELD (MATCH JOGET EXACTLY)
           ---------------------------------------------------- */
        .phone-wrap-${element.properties.elementUniqueKey!} .iti input[type="tel"] {
            width: 100%;
            height: 34px; /* EXACT Joget height */
            padding: 6px 12px; /* EXACT Joget padding */
            padding-left: 45px; /* space for flag */
            font-size: 13px; /* Joget font */
            color: #555;
            background: #fff;
            border: 1px solid #ccc; /* Joget border */
            border-radius: 4px; /* Joget radius */
            box-sizing: border-box;
            line-height: 1.42857143;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        /* Focus (Joget style) */
        .phone-wrap-${element.properties.elementUniqueKey!} .iti input[type="tel"]:focus {
            border-color: #66afe9;
            outline: none;
            box-shadow: inset 0 1px 1px rgba(0,0,0,.075), 0 0 6px rgba(102,175,233,.6);
        }

        /* Error - red border only */
        .phone-wrap-${element.properties.elementUniqueKey!} .iti input.ph-error {
            border-color: #d9534f !important;
        }

        /* ----------------------------------------------------
           MESSAGE BOX
           ---------------------------------------------------- */
        .ph-msg-box-${element.properties.elementUniqueKey!} {
            position: absolute;
            bottom: 2px;
            right: 8px;
            z-index: 10;
            display: none;
            font-size: 10px;
            padding: 2px 4px;
            border-radius: 3px;
            pointer-events: none;
            white-space: nowrap;
            background: rgba(255,255,255,0.9);
            box-shadow: 0 0 2px rgba(0,0,0,0.1);
        }

        .ph-msg-box-${element.properties.elementUniqueKey!}.show {
            display: block;
        }

        .ph-msg-box-${element.properties.elementUniqueKey!}.error {
            color: #d9534f;
        }

        .ph-msg-box-${element.properties.elementUniqueKey!}.success {
            color: #5cb85c;
        }
    </style>

    <label field-tooltip="${elementParamName!}" class="label" for="${elementParamName!}_iti_input">
        ${element.properties.label} <span class="form-cell-validator">${decoration}</span>
    </label>

    <!-- === Wrapper that makes the field size match Joget exactly === -->
    <div class="phone-wrap-${element.properties.elementUniqueKey!}">
        <div class="phone-input-wrapper" style="position:relative;">

            <!-- The Visible Input -->
            <input id="${elementParamName!}_iti_input" type="tel"
                   placeholder="${element.properties.placeholder!?html}"
                   value="${value!?html}" />

            <!-- The Hidden Input storing the E.164 value -->
            <input id="${elementParamName!}" name="${elementParamName!}"
                   class="textfield_${element.properties.elementUniqueKey!}" type="hidden" value="${value!?html}" />

            <!-- Hidden Country Code Field -->
            <input id="${elementParamName!}_country" name="${elementParamName!}_country" type="hidden" value="" />

            <!-- The Status Message Box -->
            <div id="${elementParamName!}_msg_box" class="ph-msg-box-${element.properties.elementUniqueKey!}">
                <!-- Icon and Text injected via JS -->
            </div>

        </div>
    </div>

    <script type="text/javascript">
    (function(){

        /* ----------------------------------------------------------------
           French Messages (original escaped encoding - no symbols)
        ---------------------------------------------------------------- */
        var MSG = {
            0: "Le num\u00e9ro de t\u00e9l\u00e9phone n\u2019est pas valide pour ce pays.",
            1: "Code pays invalide. Veuillez s\u00e9lectionner un pays valide.",
            2: "Le num\u00e9ro est trop court pour ce pays.",
            3: "Le num\u00e9ro est trop long pour ce pays.",
            4: "La longueur du num\u00e9ro est incorrecte pour ce pays.",
            OK: "Valide \u2713"
        };

        /* ----------------------------------------------------------------
           Initialization
        ---------------------------------------------------------------- */
        function init() {
            var ukey = "${element.properties.elementUniqueKey!}";
            var pname = "${elementParamName!}";

            var telEl = document.getElementById(pname + "_iti_input");
            var hidEl = document.getElementById(pname);
            var cntryEl = document.getElementById(pname + "_country");
            var msgBoxEl = document.getElementById(pname + "_msg_box");

            if (!telEl) { return; }

            var hasServerError = <#if error??>true<#else>false</#if>;
            var serverErrorMsg = <#if error??>"${error!?js_string}"<#else>""</#if>;

            var opts = {
                separateDialCode : true,
                countrySearch : true,
                autoPlaceholder : "aggressive",
                formatAsYouType : true,
                useFullscreenPopup: ${(element.properties.useFullscreenPopup! == 'true')?c},
                showFlags : ${(element.properties.showFlags! == 'true')?c},
                allowDropdown : !${(element.properties.readonly! == 'true')?c},
                i18n: {
                    searchPlaceholder: "${(element.properties.searchPlaceholder?has_content)?then(element.properties.searchPlaceholder, 'Recherche de pays')}",
                    noCountrySelected: "Sélectionner un pays"
                }
            };

            <#if element.properties.initialCountry!?has_content>
            opts.initialCountry = "${element.properties.initialCountry}";
            </#if>
            <#if element.properties.onlyCountries!?has_content>
            opts.onlyCountries = "${element.properties.onlyCountries}".split(",");
            </#if>
            opts.excludeCountries = ["il"];
            <#if element.properties.excludeCountries!?has_content>
            opts.excludeCountries = opts.excludeCountries.concat("${element.properties.excludeCountries}".split(","));
            </#if>

            var utilsUrl = "${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/utils.js";
            opts.loadUtils = function(){ return import(utilsUrl); };

            var iti = window.intlTelInput(telEl, opts);
            iti.setDisabled(${(element.properties.readonly! == 'true')?c});

            function clearUI() {
                telEl.classList.remove("ph-error");
                msgBoxEl.classList.remove("show", "error", "success");
                msgBoxEl.innerHTML = "";
            }

            function showError(txt) {
                clearUI();
                telEl.classList.add("ph-error");
                msgBoxEl.classList.add("show", "error");
                msgBoxEl.innerHTML = txt;
            }

            function showSuccess(txt) {
                clearUI();
                // NO border change → looks exactly like the Email field
                msgBoxEl.classList.add("show", "success");
                msgBoxEl.innerHTML = txt;
            }

            function syncHidden() {
                var num = iti.getNumber();
                hidEl.value = num || telEl.value;
                var cd = iti.getSelectedCountryData();
                cntryEl.value = (cd && cd.iso2) ? cd.iso2 : "";
            }

            function fixPad() {
                var cc = telEl.closest(".iti");
                if (cc) {
                    var btn = cc.querySelector(".iti__country-container");
                    if (btn) {
                        var w = btn.offsetWidth;
                        if (w > 30) {
                            telEl.style.setProperty("padding-left", (w + 10) + "px", "important");
                        }
                    }
                }
            }

            setTimeout(fixPad, 50);
            setTimeout(fixPad, 500);

            var utilsReady = false;
            iti.promise.then(function(){ utilsReady = true; }).catch(function(){});

            function validate() {
                var v = telEl.value.trim();
                if (!v) {
                    clearUI();
                    return;
                }
                if (!utilsReady) return;

                if (iti.isValidNumber()) {
                    showSuccess(MSG.OK);
                } else {
                    var code = iti.getValidationError();
                    var errMsg = (MSG[code] !== undefined) ? MSG[code] : MSG[0];
                    showError(errMsg);
                }
            }

            iti.promise.then(function(){
                utilsReady = true;
                syncHidden();

                if (hasServerError) {
                    showError(serverErrorMsg);
                } else if (telEl.value.trim() !== "") {
                    validate();
                }
            }).catch(function(){});

            <#if (element.properties.readonly! != 'true')>

            telEl.addEventListener("input", function(){
                fixPad();
                if (hasServerError) hasServerError = false;
                validate();
            });

            telEl.addEventListener("blur", function(){
                fixPad();
                validate();
                syncHidden();
            });

            telEl.addEventListener("countrychange", function(){
                fixPad();
                cntryEl.value = (iti.getSelectedCountryData() || {}).iso2 || "";
                if (telEl.value.trim() !== "") { validate(); }
            });

            var mo = new MutationObserver(function(muts){
                muts.forEach(function(m){
                    if (m.attributeName === "style" &&
                        telEl.style.getPropertyPriority("padding-left") !== "important") {
                        fixPad();
                    }
                });
            });
            mo.observe(telEl, { attributes: true });

            var formEl = telEl.closest("form") || telEl.form;
            if (formEl) {
                formEl.addEventListener("submit", function(){
                    syncHidden();
                }, true);
            }

            </#if>
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", init);
        } else {
            init();
        }

    })();
    </script>

</div>