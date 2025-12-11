package io.lippia.api.lowcode.services;

import com.crowdar.core.PropertyManager;
import io.lippia.api.lowcode.Engine;
import java.io.UnsupportedEncodingException;

public class ProjectService {

    private final Engine engine = new Engine();

    public void generarNombreRandomProyecto() throws UnsupportedEncodingException {
        String base = "nuevo proyecto";
        int random = (int) (Math.random() * 900) + 100;
        String finalName = base + random;
        engine.set("nombreProyecto", finalName);
        System.out.println(">> nombreProyecto generado: " + finalName);
    }

}