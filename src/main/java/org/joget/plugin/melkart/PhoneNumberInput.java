package org.joget.plugin.melkart;

import java.util.Map;
import org.joget.apps.app.service.AppUtil;
import org.joget.apps.form.model.Element;
import org.joget.apps.form.model.FormBuilderPaletteElement;
import org.joget.apps.form.model.FormBuilderPalette;
import org.joget.apps.form.model.FormData;
import org.joget.apps.form.model.FormRow;
import org.joget.apps.form.model.FormRowSet;
import org.joget.apps.form.service.FormUtil;
import org.joget.commons.util.SecurityUtil;

public class PhoneNumberInput extends Element implements FormBuilderPaletteElement {

    @Override
    public String getName() {
        return "Phone Number Input";
    }

    @Override
    public String getVersion() {
        return "1.0.3";
    }

    @Override
    public String getDescription() {
        return "Phone Number Input Element";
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

        String html = FormUtil.generateElementHtml(this, formData, template, dataModel);
        return html;
    }

    @Override
    public FormRowSet formatData(FormData formData) {
        FormRowSet rowSet = null;

        // get value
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
        return "Phone Number Input";
    }

    @Override
    public String getPropertyOptions() {
        String encryption = "";
        if (SecurityUtil.getDataEncryption() != null) {
            encryption = ",{name : 'encryption', label : '@@form.textfield.encryption@@', type : 'checkbox', value : 'false', ";
            encryption += "options : [{value : 'true', label : '' }]}";
        }

        return AppUtil.readPluginResource(getClass().getName(), "/properties/phoneNumberInput.json",
                new Object[] { encryption }, true, "message/form/TextField");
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
