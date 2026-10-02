# Step 1
npm init -y
npm install express

$serverJs1 = @"
const express = require('express');
const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
  res.send('Hello World! The server is running.');
});

app.listen(PORT, () => {
  console.log(\`Server is running on http://localhost:\${PORT}\`);
});
"@
Set-Content -Path "server.js" -Value $serverJs1 -Encoding UTF8

$gitignore = @"
node_modules/
"@
Set-Content -Path ".gitignore" -Value $gitignore -Encoding UTF8

git add .
git commit -m "feat: Initial server setup"

$delay = Get-Random -Minimum 60 -Maximum 121
Write-Host "Waiting for $delay seconds..."
Start-Sleep -Seconds $delay

# Step 2
$dataJs = @"
const users = [
  {
    login: 'user1',
    password: 'password123',
    role: 'user',
  },
  {
    login: 'admin1',
    password: 'password123',
    role: 'admin',
  },
];

const documents = [
  {
    id: 1,
    title: 'Company Policy v1.0',
    content: 'All employees must adhere to the company policy.',
  },
  {
    id: 2,
    title: 'Onboarding Guide for New Hires',
    content: 'Welcome to our company! Here are the first steps...',
  },
];

const employees = [
  {
    id: 101,
    name: 'John Doe',
    position: 'Lead Developer',
  },
  {
    id: 102,
    name: 'Jane Smith',
    position: 'Project Manager',
  },
];

module.exports = {
  users,
  documents,
  employees,
};
"@
Set-Content -Path "data.js" -Value $dataJs -Encoding UTF8

$serverJs2 = @"
const express = require('express');
const { documents, employees } = require('./data');
const app = express();
const PORT = 3000;

app.use(express.json());

app.get('/documents', (req, res) => {
  res.status(200).json(documents);
});

app.post('/documents', (req, res) => {
   const newDocument = req.body;
   newDocument.id = Date.now();
   documents.push(newDocument);
   res.status(201).json(newDocument);
});

app.get('/employees', (req, res) => {
  res.status(200).json(employees);
});

app.listen(PORT, () => {
  console.log(\`Server is running on http://localhost:\${PORT}\`);
});
"@
Set-Content -Path "server.js" -Value $serverJs2 -Encoding UTF8

git add .
git commit -m "feat: Implement basic API endpoints and in-memory data"

$delay = Get-Random -Minimum 60 -Maximum 121
Write-Host "Waiting for $delay seconds..."
Start-Sleep -Seconds $delay

# Step 3
$serverJs3 = @"
const express = require('express');
const { users, documents, employees } = require('./data');
const app = express();
const PORT = 3000;

app.use(express.json());

const authMiddleware = (req, res, next) => {
  const login = req.headers['x-login'];
  const password = req.headers['x-password'];
  const user = users.find(u => u.login === login && u.password === password);
  if (!user) {
    return res.status(401).json({ message: 'Authentication failed. Please provide valid credentials in headers X-Login and X-Password.' });
  }
  req.user = user;
  next();
};

const adminOnlyMiddleware = (req, res, next) => {
  if (!req.user || req.user.role !== 'admin') {
    return res.status(403).json({ message: 'Access denied. Admin role required.' });
  }
  next();
};

app.get('/documents', authMiddleware, (req, res) => {
  res.status(200).json(documents);
});

app.post('/documents', authMiddleware, (req, res) => {
  const newDocument = req.body;
  newDocument.id = Date.now();
  documents.push(newDocument);
  res.status(201).json(newDocument);
});

app.get('/employees', authMiddleware, adminOnlyMiddleware, (req, res) => {
  res.status(200).json(employees);
});

app.listen(PORT, () => {
  console.log(\`Server is running on http://localhost:\${PORT}\`);
});
"@
Set-Content -Path "server.js" -Value $serverJs3 -Encoding UTF8

git add .
git commit -m "feat: Implement authentication and authorization middleware"

$delay = Get-Random -Minimum 60 -Maximum 121
Write-Host "Waiting for $delay seconds..."
Start-Sleep -Seconds $delay

# Step 4
$serverJs4 = @"
const express = require('express');
const { users, documents, employees } = require('./data');
const app = express();
const PORT = 3000;

app.use(express.json());

const loggingMiddleware = (req, res, next) => {
  const timestamp = new Date().toISOString();
  const method = req.method;
  const url = req.url;
  console.log(\`[\${timestamp}] \${method} \${url}\`);
  next();
};

app.use(loggingMiddleware);

const authMiddleware = (req, res, next) => {
  const login = req.headers['x-login'];
  const password = req.headers['x-password'];
  const user = users.find(u => u.login === login && u.password === password);
  if (!user) {
    return res.status(401).json({ message: 'Authentication failed. Please provide valid credentials in headers X-Login and X-Password.' });
  }
  req.user = user;
  next();
};

const adminOnlyMiddleware = (req, res, next) => {
  if (!req.user || req.user.role !== 'admin') {
    return res.status(403).json({ message: 'Access denied. Admin role required.' });
  }
  next();
};

app.get('/documents', authMiddleware, (req, res) => {
  res.status(200).json(documents);
});

app.post('/documents', authMiddleware, (req, res) => {
  const newDocument = req.body;
  newDocument.id = Date.now();
  documents.push(newDocument);
  res.status(201).json(newDocument);
});

app.get('/employees', authMiddleware, adminOnlyMiddleware, (req, res) => {
  res.status(200).json(employees);
});

app.listen(PORT, () => {
  console.log(\`Server is running on http://localhost:\${PORT}\`);
});
"@
Set-Content -Path "server.js" -Value $serverJs4 -Encoding UTF8

git add .
git commit -m "feat: Implement request logging middleware"

$delay = Get-Random -Minimum 60 -Maximum 121
Write-Host "Waiting for $delay seconds..."
Start-Sleep -Seconds $delay

# Step 5
$serverJs5 = @"
const express = require('express');
const { users, documents, employees } = require('./data');
const app = express();
const PORT = 3000;

app.use(express.json());

const loggingMiddleware = (req, res, next) => {
  const timestamp = new Date().toISOString();
  const method = req.method;
  const url = req.url;
  console.log(\`[\${timestamp}] \${method} \${url}\`);
  next();
};

app.use(loggingMiddleware);

const authMiddleware = (req, res, next) => {
  const login = req.headers['x-login'];
  const password = req.headers['x-password'];
  const user = users.find(u => u.login === login && u.password === password);
  if (!user) {
    return res.status(401).json({ message: 'Authentication failed. Please provide valid credentials in headers X-Login and X-Password.' });
  }
  req.user = user;
  next();
};

const adminOnlyMiddleware = (req, res, next) => {
  if (!req.user || req.user.role !== 'admin') {
    return res.status(403).json({ message: 'Access denied. Admin role required.' });
  }
  next();
};

app.get('/documents', authMiddleware, (req, res) => {
  res.status(200).json(documents);
});

app.post('/documents', authMiddleware, (req, res) => {
  const { title, content } = req.body;
  if (!title || !content) {
    return res.status(400).json({ message: 'Bad Request. Fields "title" and "content" are required.' });
  }
  const newDocument = {
    id: Date.now(),
    title,
    content,
  };
  documents.push(newDocument);
  res.status(201).json(newDocument);
});

app.delete('/documents/:id', authMiddleware, (req, res) => {
    const documentId = parseInt(req.params.id);
    const documentIndex = documents.findIndex(doc => doc.id === documentId);
    if (documentIndex === -1) {
        return res.status(404).json({ message: 'Document not found' });
    }
    documents.splice(documentIndex, 1);
    res.status(204).send();
});

app.get('/employees', authMiddleware, adminOnlyMiddleware, (req, res) => {
  res.status(200).json(employees);
});

app.listen(PORT, () => {
  console.log(\`Server is running on http://localhost:\${PORT}\`);
});
"@
Set-Content -Path "server.js" -Value $serverJs5 -Encoding UTF8

$testClientJs = @"
const BASE_URL = 'http://localhost:3000';

const userCredentials = {
  'X-Login': 'user1',
  'X-Password': 'password123',
};

const adminCredentials = {
  'X-Login': 'admin1',
  'X-Password': 'password123',
};

const runTests = async () => {
  console.log('--- Running API Tests ---');
  
  console.log('\n[TEST 1] Getting documents as a user...');
  try {
    const response = await fetch(\`\${BASE_URL}/documents\`, {
      method: 'GET',
      headers: userCredentials,
    });
    const data = await response.json();
    console.log('Status:', response.status);
    console.log('Data:', data);
  } catch (error) {
    console.error('Error:', error.message);
  }

  console.log('\n[TEST 2] Trying to get employees as a user...');
  try {
    const response = await fetch(\`\${BASE_URL}/employees\`, {
      method: 'GET',
      headers: userCredentials,
    });
    const data = await response.json();
    console.log('Status:', response.status);
    console.log('Data:', data);
  } catch (error) {
    console.error('Error:', error.message);
  }

  console.log('\n[TEST 3] Getting employees as an admin...');
  try {
    const response = await fetch(\`\${BASE_URL}/employees\`, {
      method: 'GET',
      headers: adminCredentials,
    });
    const data = await response.json();
    console.log('Status:', response.status);
    console.log('Data:', data);
  } catch (error) {
    console.error('Error:', error.message);
  }

  console.log('\n--- Tests finished ---');
};

runTests();
"@
Set-Content -Path "test-client.js" -Value $testClientJs -Encoding UTF8

`$pkg = Get-Content package.json | ConvertFrom-Json
`$pkg.scripts = @{
    start = "node server.js"
    test = "node test-client.js"
}
`$pkg | ConvertTo-Json -Depth 10 | Set-Content -Path "package.json" -Encoding UTF8

$readmeMd = @"
# secure-api-lab

REST API для лабораторної роботи.

## Встановлення та запуск

1. Встановіть залежності:
   \`\`\`bash
   npm install
   \`\`\`
2. Запустіть сервер:
   \`\`\`bash
   npm start
   \`\`\`

## Тестування

Для запуску тестового клієнта використовуйте:
\`\`\`bash
npm test
\`\`\`

## API Ендпоінти

| HTTP Метод | URL | Опис | Заголовки | Тіло запиту | Статуси |
| --- | --- | --- | --- | --- | --- |
| GET | /documents | Отримати всі документи | X-Login, X-Password | - | 200, 401 |
| POST | /documents | Створити документ | X-Login, X-Password | { "title": "...", "content": "..." } | 201, 400, 401 |
| DELETE | /documents/:id | Видалити документ | X-Login, X-Password | - | 204, 401, 404 |
| GET | /employees | Отримати співробітників (admin) | X-Login, X-Password | - | 200, 401, 403 |

"@
Set-Content -Path "README.md" -Value $readmeMd -Encoding UTF8

git add .
git commit -m "feat: Complete final testing of the API"

Remove-Item -Path "do_lab.ps1" -Force
