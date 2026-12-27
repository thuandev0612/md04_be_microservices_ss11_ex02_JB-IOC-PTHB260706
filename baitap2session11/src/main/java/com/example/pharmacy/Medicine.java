package com.example.pharmacy;

import java.io.Serializable;
import java.math.BigDecimal;

public record Medicine(Long id, String name, BigDecimal price) implements Serializable {
}
