trigger ClinicTrigger on Clinic__c (before insert, before update, after insert) {

    // 1) Avant l'enregistrement : nom de la clinique toujours en MAJUSCULES
    if (Trigger.isBefore) {
        for (Clinic__c c : Trigger.new) {
            if (c.Clinic_Name__c != null) {
                c.Clinic_Name__c = c.Clinic_Name__c.trim().toUpperCase();
            }
        }
    }

    // 2) Après l'insertion : courriel de confirmation au manager
    if (Trigger.isAfter && Trigger.isInsert) {
        String address = 'ADRESSE_DU_MANAGER'; // dans l'org : l'adresse personnelle de l'étudiante
        for (Clinic__c c : Trigger.new) {
            String subject = 'Nouvelle clinique ajoutée : ' + c.Clinic_Name__c;
            String body = 'Bonjour,\n\n'
                + 'Une nouvelle clinique a été insérée dans le système.\n\n'
                + 'Identifiant : ' + c.Name + '\n'
                + 'Nom : ' + c.Clinic_Name__c + '\n'
                + 'Détails : ' + (c.Other_Clinic_Details__c == null ? '' : c.Other_Clinic_Details__c) + '\n\n'
                + 'ClinicDuMonde inc.';
            try {
                EmailProcessor.sendMail(address, subject, body);
            } catch (Exception e) {
                // Gestion d'erreur : message affiché à l'utilisateur
                c.addError('La clinique n\'a pas été enregistrée : erreur lors de l\'envoi du courriel au manager (' + e.getMessage() + ')');
            }
        }
    }
}
