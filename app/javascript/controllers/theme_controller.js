import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggle"]

  connect() {
    this.initializeTheme()
  }

  initializeTheme() {
    // Check saved preference first, then system preference
    const savedTheme = localStorage.getItem("theme")
    const systemPrefersDark = window.matchMedia("(prefers-color-scheme: dark)").matches
    
    // Set initial theme
    if (savedTheme === "dark" || (!savedTheme && systemPrefersDark)) {
      this.setTheme("dark")
    } else {
      this.setTheme("light")
    }

    // Listen for system theme changes only if no manual preference is set
    window.matchMedia("(prefers-color-scheme: dark)").addEventListener("change", (e) => {
      if (!localStorage.getItem("theme")) {
        if (e.matches) {
          this.setTheme("dark")
        } else {
          this.setTheme("light")
        }
      }
    })
  }

  toggle() {
    const currentTheme = document.documentElement.getAttribute("data-theme")
    const isDark = currentTheme === "dark"
    
    if (isDark) {
      this.setTheme("light")
      localStorage.setItem("theme", "light")
    } else {
      this.setTheme("dark")
      localStorage.setItem("theme", "dark")
    }
  }

  setTheme(theme) {
    // Set DaisyUI data-theme attribute
    document.documentElement.setAttribute("data-theme", theme)
    
    // Update icon visibility
    this.updateToggleIcon(theme)
  }

  updateToggleIcon(theme = null) {
    if (this.hasToggleTarget) {
      const currentTheme = theme || document.documentElement.getAttribute("data-theme")
      const isDark = currentTheme === "dark"
      const moonIcon = this.toggleTarget.querySelector(".moon-icon")
      const sunIcon = this.toggleTarget.querySelector(".sun-icon")
      
      if (moonIcon && sunIcon) {
        if (isDark) {
          moonIcon.style.display = "none"
          sunIcon.style.display = "block"
        } else {
          moonIcon.style.display = "block"
          sunIcon.style.display = "none"
        }
      }
    }
  }
}