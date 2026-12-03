package tn.esprit.yasserbenhajla_4cce10.service;

import java.util.List;
import tn.esprit.yasserbenhajla_4cce10.domain.Paiement;

public interface IPaiementService {

    Paiement findById(Long id);

    List<Paiement> findAll();
}
