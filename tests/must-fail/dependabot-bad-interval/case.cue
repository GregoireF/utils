package mustfail

import s "github.com/gregoiref/utils/schemas/dependabot"

p: s & {version: 2, updates: [{"package-ecosystem": "npm", directory: "/", schedule: interval: "weekley"}]}
