package org.joget.plugin.melkart;

import java.util.Locale;
import java.util.Map;
import java.util.ResourceBundle;

import org.joget.apps.app.service.AppPluginUtil;
import org.joget.apps.app.service.AppUtil;
import org.joget.apps.form.model.Element;
import org.joget.apps.form.model.FormBuilderPaletteElement;
import org.joget.apps.form.model.FormBuilderPalette;
import org.joget.apps.form.model.FormData;
import org.joget.apps.form.model.FormRow;
import org.joget.apps.form.model.FormRowSet;
import org.joget.apps.form.service.FormUtil;
import org.joget.commons.util.ResourceBundleUtil;
import org.joget.commons.util.SecurityUtil;

import com.google.i18n.phonenumbers.NumberParseException;
import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.Phonenumber;

public class PhoneNumberInput extends Element implements FormBuilderPaletteElement {
    private final static String MESSAGES_PATH = "messages/PhoneNumberInput";


    @Override
    public String getName() {
        return getMessage("phoneNumberInput.pluginName");
    }

    @Override
    public String getVersion() {
        return "1.0.6";
    }

    @Override
    public String getDescription() {
        return getMessage("phoneNumberInput.pluginDesc");
    }

    @Override
    public String renderTemplate(FormData formData, Map dataModel) {
        String template = "phoneNumberInput.ftl";

        // set value
        String value = FormUtil.getElementPropertyValue(this, formData);

        value = SecurityUtil.decrypt(value);

        dataModel.put("value", value);

        // Get the validator type
        Object element = getProperty("validator");

        if (element != null && element instanceof Map) {
            Map elementMap = (Map) element;
            Map<String, Object> properties = (Map<String, Object>) elementMap.get("properties");

            dataModel.put("validator", properties.get("type"));
        }

        // Add translated messages for the FTL template
        dataModel.put("msg_valid", getMessage("phoneNumberInput.msg.valid"));
        dataModel.put("msg_invalid", getMessage("phoneNumberInput.error.invalid"));
        dataModel.put("msg_invalidCountryCode", getMessage("phoneNumberInput.error.invalidCountryCode"));
        dataModel.put("msg_tooShort", getMessage("phoneNumberInput.error.tooShort"));
        dataModel.put("msg_tooLong", getMessage("phoneNumberInput.error.tooLong"));
        dataModel.put("msg_invalidLength", getMessage("phoneNumberInput.error.invalidLength"));
        dataModel.put("msg_noCountrySelected", getMessage("phoneNumberInput.msg.noCountrySelected"));
        dataModel.put("msg_searchPlaceholder", getMessage("phoneNumberInput.msg.searchPlaceholder"));
        dataModel.put("msg_customPlaceholderFallback", getMessage("phoneNumberInput.msg.customPlaceholderFallback"));

        String html = FormUtil.generateElementHtml(this, formData, template, dataModel);
        return html;
    }

    @Override
    public FormRowSet formatData(FormData formData) {
        FormRowSet rowSet = null;
        String id = getPropertyString(FormUtil.PROPERTY_ID);
        if (id != null) {
            String value = FormUtil.getElementPropertyValue(this, formData);
            if (value != null) {
                if (!FormUtil.isReadonly(this, formData) && "true".equalsIgnoreCase(getPropertyString("encryption"))) {
                    value = SecurityUtil.encrypt(value);
                }

                // set value into Properties and FormRowSet object
                FormRow result = new FormRow();
                result.setProperty(id, value);
                rowSet = new FormRowSet();
                rowSet.add(result);
            }
        }
        return rowSet;
    }

    @Override
    public String getClassName() {
        return getClass().getName();
    }

    @Override
    public String getFormBuilderTemplate() {
        return "<label class='label'>" + getLabel() + "</label><input type='text' />";
    }

    @Override
    public String getLabel() {
        return getMessage("phoneNumberInput.pluginName");
    }

    @Override
    public String getPropertyOptions() {
        String encryption = "";
        if (SecurityUtil.getDataEncryption() != null) {
            encryption = ",{name : 'encryption', label : '@@form.textfield.encryption@@', type : 'checkbox', value : 'false', ";
            encryption += "options : [{value : 'true', label : '' }]}";
        }
        return AppUtil.readPluginResource(getClass().getName(), "/properties/phoneNumberInput.json", new Object[] { encryption }, true, MESSAGES_PATH);
    }

    private String getMessage(String key) {
        try {
            return AppPluginUtil.getMessage(key, getClassName(), MESSAGES_PATH);
        } catch (Exception e) {
            return key;
        }
    }

    /**
     * Full phone validation using the exact same library as intl-tel-input
     * Returns null if valid, otherwise returns a localized error message
     */
    public String validatePhoneNumber(String fullE164Number) {
        if (fullE164Number == null || fullE164Number.trim().isEmpty()) {
            return null; // empty is allowed
        }

        String phone = fullE164Number.trim();

        PhoneNumberUtil phoneUtil = PhoneNumberUtil.getInstance();

        try {
            Phonenumber.PhoneNumber parsed = phoneUtil.parse(phone, null);

            if (phoneUtil.isValidNumber(parsed)) {
                return null; // valid
            }

            PhoneNumberUtil.ValidationResult reason = phoneUtil.isPossibleNumberWithReason(parsed);

            switch (reason) {
                case INVALID_COUNTRY_CODE:
                    return getMessage("phoneNumberInput.error.invalidCountryCode");
                case TOO_SHORT:
                    return getMessage("phoneNumberInput.error.tooShort");
                case TOO_LONG:
                    return getMessage("phoneNumberInput.error.tooLong");
                case INVALID_LENGTH:
                    return getMessage("phoneNumberInput.error.invalidLength");
                default:
                    return getMessage("phoneNumberInput.error.invalid");
            }
        } catch (NumberParseException e) {
            return getMessage("phoneNumberInput.error.invalid");
        }
    }

    /**
     * Built-in validation (called automatically by Joget)
     * No more BeanShell validator needed!
     */
    @Override
    public Boolean selfValidate(FormData formData) {
        String id = FormUtil.getElementParameterName(this);
        String[] values = FormUtil.getElementPropertyValues(this, formData);

        // Empty value is allowed (same as your JavaScript)
        if (values == null || values.length == 0 || values[0] == null || values[0].trim().isEmpty()) {
            return true;
        }

        String phoneNumber = values[0].trim();
        String errorMsg = validatePhoneNumber(phoneNumber);

        if (errorMsg != null) {
            formData.addFormError(id, errorMsg);
            return false;
        }
        return true;
    }

    @Override
    public String getFormBuilderCategory() {
        return FormBuilderPalette.CATEGORY_GENERAL;
    }

    @Override
    public int getFormBuilderPosition() {
        return 100;
    }

    @Override
    public String getFormBuilderIcon() {
        return "<i class=\"fas fa-phone\"></i>";
    }
}
