<div class="form-cell" ${elementMetaData!}>
    <link rel="stylesheet" href="${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/intlTelInput.css">
    <script type="text/javascript" src="${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/intlTelInput.min.js"></script>
    <style>
        .ph-field-${element.properties.elementUniqueKey!} {
            position: relative;
            width: 70%;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti {
            width: 100%;
            display: block;
            --iti-path-flags-1x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags.webp');
            --iti-path-flags-2x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/flags@2x.webp');
            --iti-path-globe-1x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/globe.webp');
            --iti-path-globe-2x: url('${request.contextPath}/plugin/org.joget.plugin.melkart.PhoneNumberInput/intl-tel-input/img/globe@2x.webp');
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti input[type="tel"] {
            width: 100%;
            height: 38px;
            padding: 8px 38px 8px 52px;
            font-size: 13px;
            font-family: inherit;
            color: #2d3748;
            background: #ffffff;
            border: 1.5px solid #d1d9e0;
            border-radius: 6px;
            box-sizing: border-box;
            line-height: 1.5;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease, background 0.2s ease;
            -webkit-appearance: none;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti input[type="tel"]::placeholder {
            color: #a0aec0;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti input[type="tel"]:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59,130,246,0.12);
            background: #fafcff;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti input[type="tel"].ph-error {
            border-color: #ef4444 !important;
            box-shadow: 0 0 0 3px rgba(239,68,68,0.1) !important;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti input[type="tel"].ph-success {
            border-color: #22c55e !important;
            box-shadow: 0 0 0 3px rgba(34,197,94,0.1) !important;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti__country-container {
            border-right: 1.5px solid #d1d9e0;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti__selected-country {
            border-radius: 5px 0 0 5px;
            padding: 0 8px;
            background: #f8fafc;
            transition: background 0.15s ease;
        }

        .ph-field-${element.properties.elementUniqueKey!} .iti__selected-country:hover {
            background: #eef2f7;
        }

        .ph-status-${element.properties.elementUniqueKey!} {
            display: none;
            align-items: center;
            gap: 5px;
            margin-top: 4px;
            font-size: 11.5px;
            font-weight: 500;
            letter-spacing: 0.01em;
            padding: 3px 0;
            animation: ph-fade-in-${element.properties.elementUniqueKey!} 0.18s ease;
        }

        @keyframes ph-fade-in-${element.properties.elementUniqueKey!} {
            from { opacity: 0; transform: translateY(-3px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .ph-status-${element.properties.elementUniqueKey!}.show {
            display: flex;
        }

        .ph-status-${element.properties.elementUniqueKey!}.error {
            color: #dc2626;
        }

        .ph-status-${element.properties.elementUniqueKey!}.success {
            color: #16a34a;
        }

        .ph-status-${element.properties.elementUniqueKey!} .ph-dot {
            width: 6px;
            height: 6px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .ph-status-${element.properties.elementUniqueKey!}.error .ph-dot {
            background: #dc2626;
        }

        .ph-status-${element.properties.elementUniqueKey!}.success .ph-dot {
            background: #16a34a;
        }
    </style>

    <label field-tooltip="${elementParamName!}" class="label" for="${elementParamName!}_iti_input">
        ${element.properties.label} <span class="form-cell-validator">${decoration}</span>
    </label>

    <div class="ph-field-${element.properties.elementUniqueKey!}">
        <div style="position:relative;">
            <input id="${elementParamName!}_iti_input"
                   type="tel"
                   placeholder="${element.properties.placeholder!?html}"
                   value="${value!?html}" />

            <input id="${elementParamName!}"
                   name="${elementParamName!}"
                   class="textfield_${element.properties.elementUniqueKey!}"
                   type="hidden"
                   value="${value!?html}" />

            <input id="${elementParamName!}_country"
                   name="${elementParamName!}_country"
                   type="hidden"
                   value="" />
        </div>

        <div id="${elementParamName!}_status"
             class="ph-status-${element.properties.elementUniqueKey!}">
            <span class="ph-dot"></span>
            <span class="ph-status-text"></span>
        </div>
    </div>

    <script type="text/javascript">
    (function(){
        /* ----------------------------------------------------------------
           Original French Messages with proper escaped encoding
        ---------------------------------------------------------------- */
        var MSG = {
            0: "Le num\u00e9ro de t\u00e9l\u00e9phone n\u2019est pas valide pour ce pays.",
            1: "Code pays invalide. Veuillez s\u00e9lectionner un pays valide.",
            2: "Le num\u00e9ro est trop court pour ce pays.",
            3: "Le num\u00e9ro est trop long pour ce pays.",
            4: "La longueur du num\u00e9ro est incorrecte pour ce pays.",
            OK: "Valide \u2713"
        };

        function init() {
            var pname = "${elementParamName!}";
            var telEl = document.getElementById(pname + "_iti_input");
            var hidEl = document.getElementById(pname);
            var cntryEl = document.getElementById(pname + "_country");
            var statusEl = document.getElementById(pname + "_status");
            var statusText = statusEl ? statusEl.querySelector(".ph-status-text") : null;

            if (!telEl || !hidEl) { return; }

            var hasServerError = <#if error??>true<#else>false</#if>;
            var serverErrorMsg = <#if error??>"${error!?js_string}"<#else>""</#if>;
            var initialValue = telEl.value.trim();
            var isReady = false;


            let customPlaceholder = null;
            <#if element.properties.customPlaceholder!?has_content>
            customPlaceholder = (exampleNumber) => exampleNumber ? exampleNumber.replace(/\d/g, '${element.properties.customPlaceholder}') : 'Entrer un numéro de téléphone';
            </#if>

            var opts = {
                separateDialCode : true,
                strictMode : ${(element.properties.strictMode! == 'true')?c},
                countrySearch : true,
                autoPlaceholder : "aggressive",
                formatAsYouType : true,
                customPlaceholder,
                useFullscreenPopup : ${(element.properties.useFullscreenPopup! == 'true')?c},
                showFlags : ${(element.properties.showFlags! == 'true')?c},
                allowDropdown : !${(element.properties.readonly! == 'true')?c},
                i18n: {
                    searchPlaceholder : "${(element.properties.searchPlaceholder?has_content)?then(element.properties.searchPlaceholder, 'Recherche de pays')}",
                    noCountrySelected : "S\u00e9lectionner un pays"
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
                telEl.classList.remove("ph-error", "ph-success");
                if (statusEl) {
                    statusEl.classList.remove("show", "error", "success");
                    if (statusText) statusText.textContent = "";
                }
            }

            function showError(txt) {
                clearUI();
                telEl.classList.add("ph-error");
                if (statusEl && statusText) {
                    statusEl.classList.add("show", "error");
                    statusText.textContent = txt;
                }
            }

            function showSuccess(txt) {
                clearUI();
                telEl.classList.add("ph-success");
                if (statusEl && statusText) {
                    statusEl.classList.add("show", "success");
                    statusText.textContent = txt;
                }
            }

            function syncHidden() {
                var num = iti.getNumber();
                hidEl.value = num || telEl.value;
                var cd = iti.getSelectedCountryData();
                cntryEl.value = (cd && cd.iso2) ? cd.iso2 : "";
            }

            function adjustPadding() {
                var container = telEl.closest(".iti");
                if (!container) return;
                var btn = container.querySelector(".iti__country-container");
                if (!btn) return;

                void btn.offsetWidth;   // force reflow
                var w = btn.offsetWidth;
                if (w > 30) {
                    telEl.style.setProperty("padding-left", (w + 12) + "px", "important");
                }
            }

            function ensurePadding() {
                adjustPadding();
                requestAnimationFrame(adjustPadding);
                setTimeout(adjustPadding, 80);
            }

            function initResizeObserver() {
                var container = telEl.closest(".iti");
                if (!container) return;
                var btn = container.querySelector(".iti__country-container");
                if (!btn) return;
                var ro = new ResizeObserver(() => ensurePadding());
                ro.observe(btn);
            }

            function ensureFilledState() {
                var container = telEl.closest(".iti");
                if (!container) return;
                if (telEl.value.trim() && !container.classList.contains("is-filled")) {
                    container.classList.add("is-filled");
                } else if (!telEl.value.trim() && container.classList.contains("is-filled")) {
                    container.classList.remove("is-filled");
                }
            }

            function validate() {
                var v = telEl.value.trim();
                if (!v) { clearUI(); return; }
                if (!isReady) return;
                if (iti.isValidNumber()) {
                    showSuccess(MSG.OK);
                } else {
                    var code = iti.getValidationError();
                    showError((MSG[code] !== undefined) ? MSG[code] : MSG[0]);
                }
            }

            function handleReady() {
                if (isReady) return;
                isReady = true;

                if (initialValue) {
                    iti.setNumber(initialValue);        // set the number
                    // Force formatting + separation immediately (this was the missing piece)
                    setTimeout(function(){
                        telEl.dispatchEvent(new Event('input', { bubbles: true }));
                        ensurePadding();
                    }, 10);
                }

                ensurePadding();
                ensureFilledState();
                syncHidden();

                // Extra safety for pre-filled formatting
                requestAnimationFrame(() => {
                    if (initialValue) telEl.dispatchEvent(new Event('input', { bubbles: true }));
                    ensurePadding();
                });
                setTimeout(() => {
                    if (initialValue) telEl.dispatchEvent(new Event('input', { bubbles: true }));
                    ensurePadding();
                }, 120);

                if (hasServerError) {
                    showError(serverErrorMsg);
                } else if (initialValue) {
                    validate();
                }
            }

            initResizeObserver();
            iti.promise.then(handleReady).catch(function(){});

            <#if (element.properties.readonly! != 'true')>
            telEl.addEventListener("input", function(){
                ensurePadding();
                ensureFilledState();
                if (hasServerError) hasServerError = false;
                validate();
            }, false);

            telEl.addEventListener("blur", function(){
                ensurePadding();
                ensureFilledState();
                validate();
                syncHidden();
            }, false);

            telEl.addEventListener("countrychange", function(){
                ensurePadding();
                ensureFilledState();
                var cd = iti.getSelectedCountryData();
                cntryEl.value = (cd && cd.iso2) ? cd.iso2 : "";
                if (telEl.value.trim()) { validate(); }
            }, false);

            var mo = new MutationObserver(function(muts){
                muts.forEach(function(m){
                    if (m.attributeName === "style" &&
                        telEl.style.getPropertyPriority("padding-left") !== "important") {
                        ensurePadding();
                    }
                });
            });
            mo.observe(telEl, { attributes: true, attributeFilter: ["style"] });

            var formEl = telEl.closest("form") || telEl.form;
            if (formEl) {
                formEl.addEventListener("submit", function(){ syncHidden(); }, true);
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