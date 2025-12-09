# 🕉️ Gita Vani - AI-Powered Bhagavad Gita Wisdom Assistant

![Gita Vani](https://img.shields.io/badge/AI-Powered-blue)
![React](https://img.shields.io/badge/React-19.1.1-61DAFB?logo=react)
![FastAPI](https://img.shields.io/badge/FastAPI-Python-009688?logo=fastapi)
![MongoDB](https://img.shields.io/badge/MongoDB-Database-47A248?logo=mongodb)

An intelligent conversational AI system that brings the timeless wisdom of the Bhagavad Gita to modern users through an intuitive web interface. Ask questions about life, dharma, and wisdom, and receive contextually relevant answers based on sacred verses.

## ✨ Features

### Core Capabilities
- **🤖 AI-Powered Q&A:** Ask questions in natural language and get intelligent answers based on Bhagavad Gita verses
- **🔍 Semantic Search:** Advanced RAG (Retrieval-Augmented Generation) technology finds the most relevant verses
- **🌐 Multi-Language Support:** View verses in Sanskrit, English, Hindi, and Telugu
- **🎙️ Voice Input:** Speak your questions hands-free (NEW!)
- **🔊 Audio Recitation:** Listen to authentic verse recitations
- **💬 Chat History:** Save and revisit your spiritual conversations
- **🗑️ Chat Management:** Delete unwanted conversations with confirmation
- **🔐 Secure Authentication:** JWT-based user authentication and authorization

### User Experience
- **📱 Responsive Design:** Works seamlessly on desktop, tablet, and mobile
- **🎨 Modern UI:** Clean, intuitive interface with smooth animations
- **⚡ Fast Performance:** Sub-2-second response times
- **♿ Accessible:** Voice input and clear visual feedback for all users

## 🎯 Use Cases

- Seeking guidance for life challenges
- Understanding dharma and duty
- Finding inner peace and clarity
- Learning Bhagavad Gita wisdom
- Spiritual growth and reflection

## 🏗️ Architecture

```
Frontend (React)  →  Backend (FastAPI)  →  AI/ML Services
     │                      │                    │
     │                      │                    ├─ Groq LLM (Answer Generation)
     │                      │                    ├─ Pinecone (Vector Search)
     │                      │                    └─ HuggingFace (Embeddings)
     │                      │
     │                      └─ MongoDB (User Data & Chat History)
     │
     └─ Web Speech API (Voice Input)
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v16 or higher)
- Python (3.8 or higher)
- MongoDB (local installation or MongoDB Atlas account)
- Groq API Key ([Get it here](https://groq.com/))
- Pinecone API Key ([Get it here](https://www.pinecone.io/))

### Backend Setup

1. Navigate to the server directory:
```bash
cd server
```

2. Install Python dependencies:
```bash
pip install -r requirements.txt
```

3. Create a `.env` file in the server directory:
```env
MONGODB_URL=mongodb://localhost:27017
DATABASE_NAME=gita_vani_db
SECRET_KEY=your-secret-key-change-this-in-production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
GROQ_API_KEY=your-groq-api-key
PINECONE_API_KEY=your-pinecone-key
PINECONE_INDEX_NAME=gita-index
```

4. Start the backend server:
```bash
uvicorn app_new:app --reload --port 8000
```

The backend will be running at `http://localhost:8000`

### Frontend Setup

1. Navigate to the client directory:
```bash
cd client
```

2. Install dependencies:
```bash
npm install
```

3. Create a `.env` file in the client directory:
```env
REACT_APP_API_URL=http://127.0.0.1:8000
```

4. Start the development server:
```bash
npm start
```

The application will open at `http://localhost:3000`

## 📖 How to Use

### Getting Started
1. **Sign Up / Login:** Create an account or login to access all features
2. **Ask a Question:** Type your question or click the microphone icon to speak
3. **View Answers:** Read AI-generated answers with relevant Gita verses
4. **Explore Verses:** Switch between languages, listen to recitations
5. **Manage History:** View past conversations, delete unwanted chats

### Voice Input Feature (NEW!)
1. Click the **microphone icon** next to the send button
2. Allow microphone access when prompted by your browser
3. Speak your question clearly in English
4. The text will appear automatically in the input field
5. Click send or press Enter to submit your question

**Note:** Voice input works best on Chrome, Edge, and Safari (latest versions)

### Example Questions
- "What is karma yoga?"
- "How to overcome fear and anxiety?"
- "What does the Gita say about duty?"
- "How to find inner peace?"

## 🛠️ Technology Stack

### Frontend
- **React 19.1.1:** Modern UI framework
- **React Router v6:** Navigation and routing
- **Tailwind CSS:** Utility-first styling
- **Framer Motion:** Smooth animations
- **Axios:** HTTP client for API calls
- **Lucide React:** Beautiful icons
- **Web Speech API:** Voice input (browser-native)

### Backend
- **FastAPI:** High-performance Python web framework
- **MongoDB + Motor:** Async database operations
- **Pydantic:** Data validation and settings
- **JWT + OAuth2:** Secure authentication
- **Bcrypt:** Password hashing

### AI/ML
- **Groq API:** Large Language Model for answer generation
- **Pinecone:** Vector database for semantic search
- **HuggingFace:** Text embeddings
- **RAG Architecture:** Retrieval-Augmented Generation

## 📁 Project Structure

```
Gita-Vani/
├── client/                      # React frontend
│   ├── public/
│   │   └── images/             # Static images
│   ├── src/
│   │   ├── api/
│   │   │   ├── auth.js         # API client functions
│   │   │   └── axios.js        # Axios configuration
│   │   ├── context/
│   │   │   └── AuthContext.js  # Authentication context
│   │   ├── pages/
│   │   │   ├── Chat.js         # Main chat interface
│   │   │   ├── SignIn.js       # Login page
│   │   │   ├── SignUp.js       # Registration page
│   │   │   └── Home.js         # Landing page
│   │   ├── App.js              # Main app component
│   │   └── index.js            # Entry point
│   ├── package.json
│   └── tailwind.config.js      # Tailwind configuration
│
├── server/                      # FastAPI backend
│   ├── app_new.py              # Main application
│   ├── auth.py                 # Authentication logic
│   ├── database.py             # Database connection
│   ├── models.py               # Pydantic models
│   ├── requirements.txt        # Python dependencies
│   └── .env                    # Environment variables
│
├── IOMP_DOCUMENTATION.md       # Comprehensive documentation
└── README.md                   # This file
```

## 🔐 Security

- **JWT Authentication:** Secure token-based authentication
- **Password Hashing:** Bcrypt with salt rounds
- **User Isolation:** Users can only access their own chats
- **API Security:** CORS configuration, request validation
- **Environment Variables:** Sensitive data stored securely

## 🌟 Key Features Explained

### 1. RAG (Retrieval-Augmented Generation)
Combines the power of semantic search with LLM generation:
1. User asks a question
2. System finds relevant Gita verses using vector search
3. Verses are used as context for the LLM
4. AI generates a coherent answer grounded in scripture

### 2. Voice Input
Uses the browser's native Web Speech API:
- No external dependencies
- Works offline after initial page load
- Supports multiple languages (configured for English)
- Real-time transcription

### 3. Multi-Language Translation
- **Static Languages:** English, Hindi, Sanskrit (pre-loaded)
- **Dynamic Translation:** Telugu generated on-demand using Groq LLM
- **Caching:** Translations saved to MongoDB for faster future access
- **Context-Aware:** Maintains spiritual meaning and tone

### 4. Chat History with Delete
- **Persistence:** All conversations saved to MongoDB
- **Organization:** Sorted by date, newest first
- **Privacy:** Delete with confirmation dialog
- **Smart Updates:** List refreshes after deletion

## 🧪 Testing

### Run Frontend Tests
```bash
cd client
npm test
```

### Run Backend Tests
```bash
cd server
pytest
```

## 📊 API Documentation

Once the backend is running, visit:
- **Swagger UI:** http://localhost:8000/docs
- **ReDoc:** http://localhost:8000/redoc

### Key Endpoints

#### Authentication
- `POST /api/auth/register` - Create new user
- `POST /api/auth/login` - Login and get JWT token
- `GET /api/auth/me` - Get current user info

#### Chat
- `POST /api/ask` - Ask a question
- `GET /api/chat-history` - Get user's chat history
- `GET /api/chat-history/{id}` - Get specific chat
- `DELETE /api/chat-history/{id}` - Delete chat

#### Translation
- `POST /api/translate/telugu` - Translate verse to Telugu

## 🚢 Deployment

### Frontend (Vercel/Netlify)
1. Build the production bundle:
```bash
cd client
npm run build
```
2. Deploy the `build` folder to your hosting service

### Backend (AWS/GCP/Heroku)
1. Set environment variables on your hosting platform
2. Deploy the `server` directory
3. Ensure Python 3.8+ is available
4. Run: `uvicorn app_new:app --host 0.0.0.0 --port $PORT`

### Database (MongoDB Atlas)
1. Create a free cluster on MongoDB Atlas
2. Update `MONGODB_URL` in your environment variables
3. Configure network access and database user

## 🤝 Contributing

We welcome contributions! Here's how:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- **Bhagavad Gita Community:** For making scripture data available
- **Groq:** For providing LLM API
- **Pinecone:** For vector database infrastructure
- **Open Source Community:** For excellent libraries and tools

## 📧 Contact

For questions, suggestions, or feedback:
- Open an issue on GitHub
- Email: [Your Email]

## 📚 Documentation

For comprehensive documentation, including IOMP report, architecture details, and implementation guide, see:
- [IOMP_DOCUMENTATION.md](./IOMP_DOCUMENTATION.md) - Complete project documentation

## 🎓 Learning Resources

- [Bhagavad Gita Original Text](https://bhagavadgita.io/)
- [RAG Explained](https://arxiv.org/abs/2005.11401)
- [FastAPI Tutorial](https://fastapi.tiangolo.com/tutorial/)
- [React Documentation](https://react.dev/)

---

**Made with ❤️ for spiritual seekers worldwide**

*Bringing ancient wisdom to the digital age*

---

### Recent Updates

**v1.1.0** - Voice Input Feature
- Added voice recognition for hands-free question asking
- Browser-native Web Speech API integration
- Visual feedback with pulsing microphone button
- Automatic transcription to text input

**v1.0.0** - Initial Release
- AI-powered Q&A system
- Multi-language verse display
- Chat history management with delete functionality
- User authentication and authorization
- Audio verse recitation
- Responsive UI with animations
