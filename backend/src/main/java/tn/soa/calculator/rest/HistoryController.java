package tn.soa.calculator.rest;

import tn.soa.calculator.model.Calculation;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.server.ResponseStatusException;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.*;
import java.util.concurrent.atomic.AtomicLong;

@RestController
@RequestMapping("/historique")
@CrossOrigin
public class HistoryController {
    private static final Path STORAGE_FILE = Path.of("data", "history.json");
    private final ObjectMapper objectMapper;
    private final List<Calculation> history = new ArrayList<>();
    private final AtomicLong ids = new AtomicLong(1);

    public HistoryController(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
        loadHistoryFromFile();
    }

    private void checkToken(HttpServletRequest request) {
        String auth = request.getHeader("Authorization");
        if (!"Bearer calc-demo-token".equals(auth)) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Token manquant ou invalide");
        }
    }

    private synchronized void loadHistoryFromFile() {
        try {
            Files.createDirectories(STORAGE_FILE.getParent());
            if (Files.exists(STORAGE_FILE)) {
                Calculation[] saved = objectMapper.readValue(STORAGE_FILE.toFile(), Calculation[].class);
                history.clear();
                history.addAll(Arrays.asList(saved));
                long nextId = history.stream().mapToLong(Calculation::getId).max().orElse(0L) + 1;
                ids.set(nextId);
            }
        } catch (IOException e) {
            throw new IllegalStateException("Impossible de charger l'historique depuis le fichier", e);
        }
    }

    private synchronized void saveHistoryToFile() {
        try {
            Files.createDirectories(STORAGE_FILE.getParent());
            objectMapper.writerWithDefaultPrettyPrinter().writeValue(STORAGE_FILE.toFile(), history);
        } catch (IOException e) {
            throw new IllegalStateException("Impossible de sauvegarder l'historique dans le fichier", e);
        }
    }

    @GetMapping
    public synchronized List<Calculation> getHistory() {
        return history.stream().sorted(Comparator.comparing(Calculation::getCreatedAt).reversed()).toList();
    }

    @PostMapping
    public synchronized Calculation add(@RequestBody Calculation input, HttpServletRequest request) {
        checkToken(request);
        if (input.getExpression() == null || input.getResult() == null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "expression et result sont obligatoires");
        }
        Calculation c = new Calculation(ids.getAndIncrement(), input.getExpression(), input.getResult(), Instant.now());
        history.add(c);
        saveHistoryToFile();
        return c;
    }

    @DeleteMapping
    public synchronized Map<String, String> clear(HttpServletRequest request) {
        checkToken(request);
        history.clear();
        saveHistoryToFile();
        return Map.of("message", "Historique supprimé");
    }

    @DeleteMapping("/{id}")
    public synchronized Map<String, String> delete(@PathVariable long id, HttpServletRequest request) {
        checkToken(request);
        boolean removed = history.removeIf(c -> c.getId() == id);
        if (!removed) throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Calcul introuvable");
        saveHistoryToFile();
        return Map.of("message", "Calcul supprimé");
    }
}
