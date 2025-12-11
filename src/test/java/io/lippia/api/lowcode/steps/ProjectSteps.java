package io.lippia.api.lowcode.steps;

import io.cucumber.java.en.And;
import io.lippia.api.lowcode.services.ProjectService;
import java.io.UnsupportedEncodingException;

public class ProjectSteps {

    private final ProjectService proyectoService = new ProjectService();

    @And("^generar nombre random para proyecto$")
    public void nombreProyectoRandom() throws UnsupportedEncodingException {
        proyectoService.generarNombreRandomProyecto();
    }



}