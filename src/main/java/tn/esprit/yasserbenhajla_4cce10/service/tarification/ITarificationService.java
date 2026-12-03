package tn.esprit.yasserbenhajla_4cce10.service.tarification;

import tn.esprit.yasserbenhajla_4cce10.domain.Reservation;

public interface ITarificationService {
    double calculerMontant(Reservation reservation, String codePromo);
}
