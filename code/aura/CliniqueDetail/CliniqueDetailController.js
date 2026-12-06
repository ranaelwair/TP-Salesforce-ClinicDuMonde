({
    cliniqueSelectionnee : function(component, event, helper) {
        component.set("v.clinicName", event.getParam("clinicName"));
        var action = component.get("c.findItems");
        action.setParams({ "clinicId": event.getParam("clinicId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.errorMessage", null);
                component.set("v.items", response.getReturnValue());
            } else if (state === "ERROR") {
                var errors = response.getError();
                var msg = (errors && errors[0] && errors[0].message) ? errors[0].message : "Erreur inconnue";
                component.set("v.items", []);
                component.set("v.errorMessage", "Impossible de charger les items : " + msg);
            }
        });
        $A.enqueueAction(action);
    }
})
