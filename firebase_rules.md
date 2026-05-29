{
  "rules": {

    ".read": true,

    "teams": {

      ".read": true,

      ".write": "auth != null"
    },

    "buzzer": {

      ".read": true,

      ".write": "auth != null"
    },

    "timer": {

      ".read": true,

      ".write": "auth != null"
    },

    "judges": {

      ".read": true,

      ".write": "auth != null"
    },

    "settings": {

      ".read": true,

      ".write": "auth != null"
    }
  }
}