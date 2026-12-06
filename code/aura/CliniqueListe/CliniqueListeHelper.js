({
    charger : function(component, methode, params) {
        var action = component.get(methode);
        action.setParams(params);
        action.setCallback(this, function(response) {
            var state = response.getState();
            // Ignore une réponse arrivée en retard (recherche plus ancienne que la dernière saisie)
            if (params.searchKey !== undefined && params.searchKey !== component.get("v.derniereRecherche")) {
                return;
            }
            if (state === "SUCCESS") {
                component.set("v.errorMessage", null);
                component.set("v.cliniques", response.getReturnValue());
                component.set("v.charge", true);
            } else if (state === "ERROR") {
                var errors = response.getError();
                var msg = (errors && errors[0] && errors[0].message) ? errors[0].message : "Erreur inconnue";
                component.set("v.errorMessage", "Impossible de charger les cliniques : " + msg);
                component.set("v.charge", true);
            }
        });
        $A.enqueueAction(action);
    }
})
