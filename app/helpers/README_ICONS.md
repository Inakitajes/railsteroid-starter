# 🎨 Icon Helper - Phosphor Icons

Este helper te permite usar fácilmente los iconos de Phosphor en tus vistas de Rails sin copiar y pegar SVG.

## 🚀 Uso Básico

```erb
<%= icon "sun" %>
<%= icon "moon" %>
<%= icon "chat-circle" %>
```

## 🎭 Estilos Disponibles

Los iconos de Phosphor vienen en diferentes estilos:

```erb
<%= icon "heart", style: :regular %>   <!-- Por defecto -->
<%= icon "heart", style: :bold %>      <!-- Más grueso -->
<%= icon "heart", style: :thin %>      <!-- Más fino -->
<%= icon "heart", style: :light %>     <!-- Ligero -->
<%= icon "heart", style: :fill %>      <!-- Relleno -->
<%= icon "heart", style: :duotone %>   <!-- Dos tonos -->
```

## 🎨 Clases CSS y Atributos

Puedes agregar clases CSS y otros atributos HTML:

```erb
<!-- Tamaños con Tailwind -->
<%= icon "sun", class: "w-4 h-4" %>
<%= icon "moon", class: "w-6 h-6" %>
<%= icon "star", class: "w-8 h-8" %>

<!-- Colores -->
<%= icon "heart", class: "w-5 h-5 text-red-500" %>
<%= icon "check", class: "w-4 h-4 text-green-600" %>

<!-- Múltiples atributos -->
<%= icon "info", 
    class: "w-5 h-5 text-blue-500", 
    title: "Información importante",
    data: { tooltip: "true" } %>
```

## 💡 Ejemplos Prácticos

### Botones con iconos
```erb
<button class="btn">
  <%= icon "plus", class: "w-4 h-4 mr-2" %>
  Agregar
</button>

<button class="btn btn-danger">
  <%= icon "trash", class: "w-4 h-4 mr-2" %>
  Eliminar
</button>
```

### Links con iconos
```erb
<%= link_to "#", class: "flex items-center gap-2" do %>
  <%= icon "arrow-right", class: "w-4 h-4" %>
  Ir al siguiente paso
<% end %>
```

### Estados de carga
```erb
<%= icon "circle-notch", class: "w-5 h-5 animate-spin" %>
```

### Íconos en listas
```erb
<ul class="space-y-2">
  <li class="flex items-center gap-2">
    <%= icon "check-circle", class: "w-5 h-5 text-green-500", style: :fill %>
    Tarea completada
  </li>
  <li class="flex items-center gap-2">
    <%= icon "clock", class: "w-5 h-5 text-yellow-500" %>
    En proceso
  </li>
</ul>
```

## 🔍 Iconos Populares

Algunos iconos que usarás frecuentemente:

### Navegación
- `arrow-left`, `arrow-right`, `arrow-up`, `arrow-down`
- `caret-left`, `caret-right`, `caret-up`, `caret-down`
- `house`, `gear`, `user`, `bell`

### Acciones
- `plus`, `minus`, `x`, `check`
- `trash`, `pencil`, `copy`, `download`
- `eye`, `eye-slash`, `heart`, `star`

### Comunicación
- `chat-circle`, `envelope`, `phone`, `video-camera`
- `share`, `link`, `at`

### Estados
- `info`, `warning`, `check-circle`, `x-circle`
- `clock`, `calendar`, `flag`

### Tema (los que ya estás usando)
- `sun`, `moon`

## ⚠️ Manejo de Errores

Si un icono no existe, el helper mostrará un fallback:

```erb
<%= icon "icono-que-no-existe" %>
<!-- Renderizará: ⚠️ con un borde punteado -->
```

## 🛠️ Notas Técnicas

- **Rendimiento**: Los SVG se leen desde disco en cada renderizado. Para apps de alto tráfico, considera agregar caché.
- **Estilos**: Los iconos usan `currentColor` por defecto, heredando el color del texto padre.
- **Accesibilidad**: Considera agregar atributos `aria-label` para lectores de pantalla.

## 🎯 Ejemplos de tu App

### Toggle de tema (ya implementado)
```erb
<%= icon "moon", class: "moon-icon w-5 h-5" %>
<%= icon "sun", class: "sun-icon w-5 h-5", style: "display: none;" %>
```

### Mensajes de chat
```erb
<%= icon "chat-circle", class: "w-5 h-5", style: :fill %>
<%= icon "paper-plane", class: "w-4 h-4", style: :bold %>
```

### Matemáticas
```erb
<%= icon "function", class: "w-5 h-5" %>
<%= icon "calculator", class: "w-5 h-5" %>
```

---

¡Disfruta usando iconos limpios y mantenibles! 🎉