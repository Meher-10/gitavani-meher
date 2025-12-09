# Software Requirements Specification (SRS)
## For Gita Vani - AI-Powered Bhagavad Gita Wisdom Assistant

**Version 2.0**

**Date:** November 28, 2024

---

## Document Control

| Version | Date | Author | Description of Changes |
|---------|------|--------|------------------------|
| 1.0 | [Previous Date] | [Team] | Initial draft |
| 2.0 | November 28, 2024 | [Your Name] | Added voice input, refined requirements, updated architecture |

---

## Table of Contents

1. [Introduction](#1-introduction)
   - 1.1 Purpose
   - 1.2 Document Conventions
   - 1.3 Intended Audience
   - 1.4 Project Scope
   - 1.5 References

2. [Overall Description](#2-overall-description)
   - 2.1 Product Perspective
   - 2.2 Product Features
   - 2.3 User Classes and Characteristics
   - 2.4 Operating Environment
   - 2.5 Design and Implementation Constraints
   - 2.6 Assumptions and Dependencies

3. [System Features](#3-system-features)
   - 3.1 User Authentication and Authorization
   - 3.2 AI-Powered Question Answering
   - 3.3 Voice Input System
   - 3.4 Multi-Language Support
   - 3.5 Chat History Management
   - 3.6 Verse Audio Playback
   - 3.7 Dynamic Translation

4. [External Interface Requirements](#4-external-interface-requirements)
   - 4.1 User Interfaces
   - 4.2 Hardware Interfaces
   - 4.3 Software Interfaces
   - 4.4 Communication Interfaces

5. [Non-Functional Requirements](#5-non-functional-requirements)
   - 5.1 Performance Requirements
   - 5.2 Safety Requirements
   - 5.3 Security Requirements
   - 5.4 Software Quality Attributes
   - 5.5 Business Rules

6. [Other Requirements](#6-other-requirements)
   - 6.1 Database Requirements
   - 6.2 Internationalization Requirements
   - 6.3 Legal Requirements

7. [Appendix](#7-appendix)
   - Appendix A: Glossary
   - Appendix B: Use Case Diagrams
   - Appendix C: Data Flow Diagrams
   - Appendix D: Database Schema

---

## 1. INTRODUCTION

### 1.1 Purpose

This Software Requirements Specification (SRS) document provides a comprehensive description of the Gita Vani system - an AI-powered web application designed to make the wisdom of the Bhagavad Gita accessible through modern technology. This document is intended for:

- Development team members
- Project stakeholders
- Quality assurance team
- System testers
- Project managers
- End users and documentation writers

The SRS defines both functional and non-functional requirements, system constraints, and interfaces with external systems.

### 1.2 Document Conventions

**Priority Definitions:**
- **High Priority:** Critical features required for minimum viable product (MVP)
- **Medium Priority:** Important features that enhance user experience
- **Low Priority:** Nice-to-have features for future releases

**Requirement Identifiers:**
- **FR-XXX:** Functional Requirement
- **NFR-XXX:** Non-Functional Requirement
- **SR-XXX:** Security Requirement
- **UI-XXX:** User Interface Requirement

**Text Formatting:**
- *Italic text* indicates a technical term defined in the glossary
- **Bold text** emphasizes important information
- `Monospace text` represents code, API endpoints, or technical identifiers

### 1.3 Intended Audience

This document is structured to serve multiple audiences:

**Developers:** Sections 3, 4, and 6 provide detailed functional requirements, interface specifications, and database requirements.

**Testers:** Sections 3 and 5 define testable requirements and acceptance criteria.

**Project Managers:** Section 2 provides high-level product overview and scope.

**End Users:** Section 2 and Appendix B describe user-facing features and use cases.

**Stakeholders:** All sections provide comprehensive understanding of system capabilities.

### 1.4 Project Scope

**Product Name:** Gita Vani

**Product Vision:** To democratize access to Bhagavad Gita wisdom by creating an intelligent, conversational AI system that provides contextual guidance based on sacred verses, accessible to users of all backgrounds and technical abilities.

**Goals:**
1. Provide instant, AI-powered answers to life questions based on Bhagavad Gita
2. Support multiple languages to reach diverse audiences
3. Enable voice-based interaction for enhanced accessibility
4. Maintain user privacy and personalized experience through secure authentication
5. Preserve the authenticity and context of sacred texts

**Benefits:**
- **Accessibility:** Makes ancient wisdom available 24/7
- **Personalization:** Tailored responses based on user queries
- **Language Inclusion:** Supports Sanskrit, English, Hindi, and Telugu
- **Modern Interface:** Attracts younger generation to spiritual learning
- **Voice Accessibility:** Helps visually impaired and elderly users

**Out of Scope:**
- Mobile native applications (iOS/Android)
- Real-time chat between multiple users
- Video content or multimedia commentary
- E-commerce features (book sales, donations)
- Social media integration
- Offline mode

### 1.5 References

1. IEEE Std 830-1998, IEEE Recommended Practice for Software Requirements Specifications
2. Bhagavad Gita As It Is - A.C. Bhaktivedanta Swami Prabhupada
3. Gita Corpus GitHub Repository - https://github.com/gita/gita
4. FastAPI Documentation - https://fastapi.tiangolo.com/
5. React Documentation - https://react.dev/
6. Web Speech API Specification - W3C
7. OAuth 2.0 RFC 6749 - IETF
8. MongoDB Documentation - https://www.mongodb.com/docs/
9. "Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks" - Lewis et al., 2020

---

## 2. OVERALL DESCRIPTION

### 2.1 Product Perspective

Gita Vani is a standalone web application that operates as a new, self-contained system in the spiritual technology domain. It is not a replacement for existing systems but rather introduces a novel approach to accessing scripture through AI.

**System Context:**

```
┌─────────────────────────────────────────────────────────────┐
│                        External Users                        │
│   (Spiritual Seekers, Students, General Public)             │
└─────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────┐
│                    GITA VANI SYSTEM                          │
│  ┌────────────────────────────────────────────────────────┐ │
│  │         Frontend (React Web Application)               │ │
│  │  - User Interface                                      │ │
│  │  - Voice Input (Web Speech API)                       │ │
│  │  - Chat Interface                                      │ │
│  └────────────────────────────────────────────────────────┘ │
│                             │                                │
│  ┌────────────────────────────────────────────────────────┐ │
│  │         Backend (FastAPI Server)                       │ │
│  │  - Authentication Service                              │ │
│  │  - Question Processing                                 │ │
│  │  - RAG Pipeline                                        │ │
│  │  - Chat History Management                             │ │
│  └────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
           │              │              │              │
           ▼              ▼              ▼              ▼
    ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐
    │ MongoDB  │  │  Groq    │  │ Pinecone │  │   CDN    │
    │ Database │  │   LLM    │  │  Vector  │  │  (Audio) │
    │          │  │   API    │  │   DB     │  │          │
    └──────────┘  └──────────┘  └──────────┘  └──────────┘
```

**Key Interfaces:**
- **User Interface:** Web browser (Chrome, Firefox, Safari, Edge)
- **External AI Services:** Groq API for LLM, Pinecone for vector search
- **Database:** MongoDB for persistent data storage
- **CDN:** Content delivery network for audio verse recitations
- **Browser APIs:** Web Speech API for voice recognition

**Product Position:**
Gita Vani fills the gap between traditional scripture study and modern digital interaction, combining:
- **Traditional:** Authentic Bhagavad Gita verses and translations
- **Modern:** AI-powered natural language understanding and generation
- **Innovative:** Voice input and multi-language support

### 2.2 Product Features

**High-Level Feature Summary:**

1. **Intelligent Question Answering**
   - Natural language processing of user questions
   - Semantic search through Bhagavad Gita corpus
   - AI-generated contextual answers with verse citations
   - Relevance scoring for retrieved verses

2. **Voice Input System** *(NEW FEATURE)*
   - Browser-native speech recognition
   - Hands-free question asking
   - Real-time transcription to text
   - Support for English language input
   - Visual feedback during listening

3. **Multi-Language Support**
   - Display verses in Sanskrit (original), English, Hindi
   - On-demand Telugu translation using AI
   - Language switching per verse
   - Translation caching for performance

4. **User Authentication & Personalization**
   - Secure user registration and login
   - JWT-based session management
   - Password encryption with bcrypt
   - User-specific chat history

5. **Chat History Management**
   - Persistent conversation storage
   - View and reload past conversations
   - Delete conversations with confirmation
   - Pagination for large history lists

6. **Verse Audio Playback**
   - Authentic Sanskrit verse recitations
   - Play/pause controls
   - High-quality MP3 audio
   - Synchronized with verse display

7. **Responsive User Interface**
   - Mobile, tablet, and desktop support
   - Modern, intuitive design
   - Smooth animations and transitions
   - Accessibility features

### 2.3 User Classes and Characteristics

**User Class 1: Spiritual Seekers**
- **Description:** Individuals seeking guidance from Bhagavad Gita for life challenges
- **Technical Expertise:** Low to medium
- **Primary Use:** Asking questions, reading answers, listening to verses
- **Frequency:** Daily to weekly
- **Priority:** High
- **Key Needs:** Simple interface, relevant answers, multi-language support

**User Class 2: Students**
- **Description:** Students studying Bhagavad Gita for academic or personal growth
- **Technical Expertise:** Medium
- **Primary Use:** Research, verse exploration, saving conversations
- **Frequency:** Weekly during study periods
- **Priority:** Medium
- **Key Needs:** Accurate citations, verse references, history management

**User Class 3: Elderly/Visually Impaired Users**
- **Description:** Users who prefer or require voice interaction
- **Technical Expertise:** Low
- **Primary Use:** Voice questions, audio playback
- **Frequency:** Occasional to regular
- **Priority:** Medium
- **Key Needs:** Voice input, audio recitation, large text, simple navigation

**User Class 4: Non-English Speakers**
- **Description:** Users primarily comfortable with Hindi, Telugu, or Sanskrit
- **Technical Expertise:** Low to medium
- **Primary Use:** Reading verses in native language
- **Frequency:** Variable
- **Priority:** Medium
- **Key Needs:** Accurate translations, language switching

**User Class 5: Researchers/Scholars**
- **Description:** Academic researchers studying Bhagavad Gita
- **Technical Expertise:** High
- **Primary Use:** Deep exploration, verse comparison, citation
- **Frequency:** Project-based
- **Priority:** Low
- **Key Needs:** Accurate verse metadata, multiple translations

### 2.4 Operating Environment

**Hardware Environment:**
- **Client-Side:**
  - Desktop/Laptop: Intel Core i3 or equivalent, 4GB RAM minimum
  - Mobile/Tablet: Modern smartphone/tablet (last 5 years)
  - Microphone (for voice input feature)
  - Speakers/Headphones (for audio playback)
  - Internet connection: Minimum 2 Mbps

- **Server-Side:**
  - CPU: Multi-core processor (4+ cores recommended)
  - RAM: Minimum 8GB, 16GB recommended
  - Storage: 50GB SSD minimum
  - Network: High-speed internet connection

**Software Environment:**
- **Client-Side:**
  - Operating System: Windows 10+, macOS 10.14+, Linux (Ubuntu 18.04+), Android 8+, iOS 12+
  - Web Browser: Chrome 90+, Firefox 88+, Safari 14+, Edge 90+
  - JavaScript: Enabled
  - Cookies: Enabled for authentication

- **Server-Side:**
  - Operating System: Linux (Ubuntu 20.04 LTS recommended)
  - Runtime: Python 3.8+
  - Node.js: 16+ (for frontend build)
  - Database: MongoDB 4.4+

**Network Environment:**
- HTTPS required for production
- WebSocket support for real-time features (future)
- RESTful API communication
- CORS-enabled for cross-origin requests

**Third-Party Services:**
- Groq API for LLM (requires API key and internet)
- Pinecone Vector Database (cloud-hosted)
- MongoDB Atlas (optional cloud database)
- Verse Audio CDN (jsdelivr.net)

### 2.5 Design and Implementation Constraints

**Technical Constraints:**
1. **Browser Dependency:** Voice input requires modern browser with Web Speech API support
2. **API Rate Limits:** Groq and Pinecone APIs have rate limits
3. **Internet Requirement:** System requires continuous internet connection
4. **Language Model:** Responses limited by LLM capabilities and training
5. **Audio Format:** Verse recitations only available in MP3 format

**Regulatory Constraints:**
1. **Data Privacy:** Must comply with GDPR, CCPA for user data
2. **Copyright:** Must respect copyright of Bhagavad Gita translations
3. **Accessibility:** Should follow WCAG 2.1 guidelines

**Business Constraints:**
1. **Budget:** Limited API credits for Groq and Pinecone
2. **Timeline:** Development completed within 12 weeks
3. **Team Size:** Small development team (3-4 members)

**Architectural Constraints:**
1. **Single Page Application:** React SPA architecture
2. **RESTful API:** Backend must expose RESTful endpoints
3. **JWT Authentication:** Must use JWT for stateless auth
4. **NoSQL Database:** MongoDB for flexible schema

**Security Constraints:**
1. **Password Storage:** Must use bcrypt with minimum 10 salt rounds
2. **HTTPS:** Production must use SSL/TLS encryption
3. **Input Validation:** All user inputs must be sanitized
4. **API Keys:** Must be stored securely in environment variables

**Cultural Constraints:**
1. **Religious Sensitivity:** Must treat sacred texts with respect
2. **Translation Accuracy:** Translations must preserve spiritual meaning
3. **No Advertisements:** Interface should be clean, no ads on spiritual content

### 2.6 Assumptions and Dependencies

**Assumptions:**
1. Users have access to modern web browsers
2. Users have stable internet connection (minimum 2 Mbps)
3. Users can read at least one of the supported languages
4. Microphone access will be granted by users for voice input
5. MongoDB database will be available and operational
6. Third-party APIs (Groq, Pinecone) will maintain uptime
7. Bhagavad Gita corpus data remains accessible
8. User base will primarily be English and Hindi speakers

**Dependencies:**

**External Dependencies:**
1. **Groq API:**
   - Service availability and uptime
   - API rate limits and quotas
   - Response quality and accuracy
   - Pricing model changes

2. **Pinecone Vector Database:**
   - Service availability
   - Query performance
   - Storage limits
   - API compatibility

3. **Web Speech API:**
   - Browser support continuation
   - Accuracy of speech recognition
   - Language support

4. **MongoDB:**
   - Database availability
   - Performance under load
   - Backup and recovery systems

5. **CDN for Audio:**
   - jsdelivr.net availability
   - Audio file hosting
   - Bandwidth limits

**Internal Dependencies:**
1. **Frontend-Backend Integration:**
   - API contract adherence
   - Version compatibility
   - Error handling consistency

2. **Authentication System:**
   - JWT token generation and validation
   - Session management
   - User state synchronization

3. **RAG Pipeline:**
   - Embedding generation accuracy
   - Vector search performance
   - LLM prompt engineering

4. **Data Initialization:**
   - Bhagavad Gita verses loaded into Pinecone
   - Database indexes created
   - Cache warming for common queries

---

## 3. SYSTEM FEATURES

### 3.1 User Authentication and Authorization

**Priority:** High

**Description:**
The system shall provide secure user registration, login, and session management to enable personalized experiences and protect user data.

#### 3.1.1 Functional Requirements

**FR-001: User Registration**
- **Description:** The system shall allow new users to create an account
- **Inputs:**
  - Username (3-50 characters, alphanumeric with underscores)
  - Email (valid email format)
  - Password (minimum 8 characters, at least 1 uppercase, 1 lowercase, 1 number)
- **Processing:**
  - Validate input format
  - Check for duplicate username/email
  - Hash password using bcrypt
  - Store user in MongoDB
- **Outputs:**
  - Success: JWT token and user object
  - Failure: Error message with specific reason
- **Priority:** High
- **Acceptance Criteria:**
  - User can successfully register with valid credentials
  - Duplicate username/email is rejected with error message
  - Password is never stored in plain text
  - User receives JWT token immediately after registration

**FR-002: User Login**
- **Description:** The system shall authenticate existing users
- **Inputs:**
  - Email or username
  - Password
- **Processing:**
  - Retrieve user from database
  - Verify password using bcrypt
  - Generate JWT token with 30-minute expiry
- **Outputs:**
  - Success: JWT token and user object
  - Failure: "Invalid credentials" error
- **Priority:** High
- **Acceptance Criteria:**
  - User can login with correct credentials
  - Invalid credentials return generic error (no username/password hint)
  - JWT token is valid for 30 minutes
  - Token includes user ID and email in payload

**FR-003: Session Management**
- **Description:** The system shall maintain user sessions using JWT
- **Inputs:** JWT token in Authorization header
- **Processing:**
  - Validate token signature
  - Check token expiration
  - Extract user information
- **Outputs:**
  - Valid: User object
  - Invalid: 401 Unauthorized response
- **Priority:** High
- **Acceptance Criteria:**
  - All protected endpoints require valid JWT
  - Expired tokens are rejected
  - Tampered tokens are detected and rejected
  - User can logout (client-side token removal)

**FR-004: Password Security**
- **Description:** The system shall securely handle passwords
- **Inputs:** User password (plain text from form)
- **Processing:**
  - Hash using bcrypt with 10+ salt rounds
  - Never log or display password
  - Store only hashed version
- **Outputs:** Hashed password string
- **Priority:** High
- **Acceptance Criteria:**
  - Passwords are hashed before storage
  - Minimum password complexity enforced
  - Password reset functionality (future)

**FR-005: User Authorization**
- **Description:** The system shall ensure users can only access their own data
- **Inputs:** User ID from JWT token
- **Processing:**
  - Compare token user ID with resource owner ID
  - Allow access only if IDs match
- **Outputs:**
  - Authorized: Requested resource
  - Unauthorized: 403 Forbidden
- **Priority:** High
- **Acceptance Criteria:**
  - Users cannot view others' chat history
  - Users cannot delete others' chats
  - Admin role can be added for future moderation

---

### 3.2 AI-Powered Question Answering

**Priority:** High

**Description:**
The core feature that allows users to ask questions in natural language and receive AI-generated answers based on relevant Bhagavad Gita verses.

#### 3.2.1 Functional Requirements

**FR-010: Question Submission**
- **Description:** The system shall accept user questions in natural language
- **Inputs:**
  - Question text (10-500 characters)
  - Optional: top_k (number of verses to retrieve, default 5)
  - Optional: threshold (relevance threshold, default 0.2)
- **Processing:**
  - Validate question length
  - Sanitize input for security
  - Add to message queue
- **Outputs:** Acknowledgment of question received
- **Priority:** High
- **Acceptance Criteria:**
  - Questions up to 500 characters accepted
  - Empty questions rejected
  - Special characters sanitized
  - Question appears in user's chat interface immediately

**FR-011: Query Expansion**
- **Description:** The system shall generate multiple query variants for better retrieval
- **Inputs:** Original user question
- **Processing:**
  - Use LLM to generate 2-3 related queries
  - Extract key concepts and themes
  - Create semantic variations
- **Outputs:** List of expanded queries
- **Priority:** Medium
- **Acceptance Criteria:**
  - At least 2 query variants generated
  - Variants preserve original meaning
  - Expansion completes within 2 seconds

**FR-012: Semantic Search**
- **Description:** The system shall find relevant verses using vector similarity
- **Inputs:**
  - Expanded queries
  - top_k parameter
  - threshold parameter
- **Processing:**
  - Generate embeddings for queries
  - Search Pinecone vector database
  - Retrieve top-k most similar verses
  - Filter by relevance threshold
  - Remove duplicate verses
- **Outputs:** List of verse objects with:
  - verse_id (e.g., "2.47")
  - chapter and verse numbers
  - Sanskrit text
  - English translation
  - Hindi translation
  - Relevance score
- **Priority:** High
- **Acceptance Criteria:**
  - Top 5 most relevant verses returned by default
  - Verses sorted by relevance score (descending)
  - Scores above threshold only
  - No duplicate verses in results
  - Search completes within 1 second

**FR-013: Answer Generation**
- **Description:** The system shall generate coherent answers using LLM
- **Inputs:**
  - Original question
  - Retrieved verses with context
- **Processing:**
  - Construct prompt with:
    - System instruction (be respectful, cite verses)
    - Question
    - Verse contexts
  - Call Groq LLM API
  - Parse response
  - Format with markdown if needed
- **Outputs:**
  - AI-generated answer (200-800 words)
  - Inline verse citations
- **Priority:** High
- **Acceptance Criteria:**
  - Answer is relevant to question
  - Answer references at least one retrieved verse
  - Answer is respectful and appropriate
  - Answer completes within 3 seconds
  - No offensive or inappropriate content

**FR-014: Response Display**
- **Description:** The system shall display the complete response to user
- **Inputs:**
  - Generated answer
  - Retrieved verses
  - Relevance scores
- **Processing:**
  - Format answer text
  - Create verse cards
  - Add to chat history
- **Outputs:**
  - Formatted message in chat interface
  - Verse cards with:
    - Chapter and verse labels
    - Sanskrit text in highlighted box
    - Default language (English)
    - Language toggle buttons
    - Audio play button
    - Relevance score (hidden from UI)
- **Priority:** High
- **Acceptance Criteria:**
  - Answer and verses display correctly
  - Verses are expandable/collapsible
  - Language toggles work for each verse
  - Audio button is clickable
  - Layout is responsive on all devices

**FR-015: Chat History Persistence**
- **Description:** The system shall save conversations for authenticated users
- **Inputs:**
  - User ID
  - Question
  - Answer
  - Retrieved verses
  - Timestamp
- **Processing:**
  - Create chat document in MongoDB
  - Store all conversation data
  - Index by user_id and timestamp
- **Outputs:** Saved chat ID
- **Priority:** Medium
- **Acceptance Criteria:**
  - Chat saved immediately after answer generation
  - All conversation details preserved
  - Timestamp recorded accurately
  - User can retrieve saved chat later

**FR-016: Error Handling**
- **Description:** The system shall handle errors gracefully
- **Inputs:** Any error during question processing
- **Processing:**
  - Log error details (server-side)
  - Generate user-friendly error message
  - Preserve user's question in input field
- **Outputs:** Error message in chat interface
- **Priority:** High
- **Acceptance Criteria:**
  - API errors show "Service temporarily unavailable"
  - Network errors show "Please check connection"
  - Timeout errors show "Request took too long"
  - No sensitive error details exposed to user
  - User can retry easily

---

### 3.3 Voice Input System

**Priority:** High (New Feature)

**Description:**
The system shall allow users to ask questions using voice input, converting speech to text using browser-native speech recognition.

#### 3.3.1 Functional Requirements

**FR-020: Voice Input Activation**
- **Description:** The system shall provide a button to start voice recognition
- **Inputs:** User click on microphone button
- **Processing:**
  - Check browser support for Web Speech API
  - Request microphone permission (first time)
  - Initialize SpeechRecognition instance
  - Start listening
- **Outputs:**
  - Visual feedback: button turns red and pulses
  - Placeholder text changes to "Listening..."
  - Textarea disabled during listening
- **Priority:** High
- **Acceptance Criteria:**
  - Microphone button is visible and accessible
  - Button state changes when active/inactive
  - Unsupported browsers show helpful error message
  - Permission denial is handled gracefully

**FR-021: Speech Recognition**
- **Description:** The system shall convert speech to text
- **Inputs:** User's spoken words (English)
- **Processing:**
  - Capture audio from microphone
  - Send to browser's speech recognition engine
  - Process recognition results
  - Handle interim and final results
- **Outputs:** Transcribed text string
- **Priority:** High
- **Acceptance Criteria:**
  - Recognition starts within 500ms of activation
  - English speech is accurately transcribed (>85% accuracy)
  - Recognition stops automatically after user finishes speaking
  - Multiple phrases are concatenated with spaces

**FR-022: Transcription Display**
- **Description:** The system shall display transcribed text in input field
- **Inputs:** Recognized speech text
- **Processing:**
  - Append to existing text in textarea (if any)
  - Add space separator if textarea not empty
  - Update textarea value
  - Trigger auto-resize of textarea
- **Outputs:** Updated input field with transcribed text
- **Priority:** High
- **Acceptance Criteria:**
  - Text appears in real-time (final results)
  - Existing text is preserved and appended
  - Textarea auto-expands if needed
  - User can edit transcribed text before sending

**FR-023: Voice Input Termination**
- **Description:** The system shall stop listening when appropriate
- **Inputs:**
  - User clicks microphone button again (manual stop)
  - Speech recognition ends naturally (auto stop)
  - Error occurs
- **Processing:**
  - Call recognition.stop()
  - Reset listening state
  - Restore normal UI state
- **Outputs:**
  - Button returns to normal appearance
  - Placeholder text reverts
  - Textarea re-enabled
- **Priority:** High
- **Acceptance Criteria:**
  - Manual stop works immediately
  - Auto stop triggers after 3-5 seconds of silence
  - UI state always resets correctly
  - No audio continues after stop

**FR-024: Voice Input Error Handling**
- **Description:** The system shall handle voice recognition errors
- **Inputs:** Error events from SpeechRecognition
- **Processing:**
  - Identify error type (no-speech, network, not-allowed, etc.)
  - Log error for debugging
  - Show user-friendly message if needed
  - Reset recognition state
- **Outputs:** Error message (if critical)
- **Priority:** High
- **Acceptance Criteria:**
  - "no-speech" error: silent failure, ready for retry
  - "not-allowed" error: show permission message
  - "network" error: show connectivity message
  - "aborted" error: silent failure
  - All errors reset UI state properly

**FR-025: Browser Compatibility Check**
- **Description:** The system shall detect voice support capability
- **Inputs:** Browser environment
- **Processing:**
  - Check for SpeechRecognition or webkitSpeechRecognition
  - Initialize only if supported
  - Store support status
- **Outputs:**
  - Supported: Voice button enabled
  - Not supported: Button disabled or hidden with tooltip
- **Priority:** High
- **Acceptance Criteria:**
  - Chrome 25+: Voice input works
  - Edge 79+: Voice input works
  - Safari 14.1+: Voice input works
  - Firefox: Graceful degradation (feature hidden)
  - Mobile browsers: Works on supported platforms

---

### 3.4 Multi-Language Support

**Priority:** High

**Description:**
The system shall display Bhagavad Gita verses in multiple languages and provide on-demand translation to Telugu.

#### 3.4.1 Functional Requirements

**FR-030: Static Language Display**
- **Description:** The system shall display verses in Sanskrit, English, and Hindi
- **Inputs:**
  - Verse ID
  - Selected language
- **Processing:**
  - Retrieve verse data from context
  - Select appropriate language field
  - Format text for display
- **Outputs:** Verse text in selected language
- **Priority:** High
- **Acceptance Criteria:**
  - Sanskrit text displays correctly (Unicode support)
  - English translation is clear and readable
  - Hindi text displays correctly (Devanagari script)
  - Default language is English
  - Language can be changed per verse independently

**FR-031: Dynamic Telugu Translation**
- **Description:** The system shall translate verses to Telugu on demand
- **Inputs:**
  - Verse ID
  - English translation
  - Hindi translation (optional)
- **Processing:**
  - Check if translation exists in cache (MongoDB)
  - If cached: return from database
  - If not cached:
    - Call Groq LLM API with translation prompt
    - Parse Telugu text from response
    - Save to cache in MongoDB
    - Return translated text
- **Outputs:** Telugu translation text
- **Priority:** Medium
- **Acceptance Criteria:**
  - First request: translation generated within 5 seconds
  - Subsequent requests: returned from cache within 200ms
  - Translation preserves spiritual meaning
  - Telugu script displays correctly
  - Translation is contextually appropriate

**FR-032: Language Switching UI**
- **Description:** The system shall provide language toggle buttons
- **Inputs:** User click on language button (English/Hindi/Telugu)
- **Processing:**
  - Update verse language state
  - Trigger Telugu translation if needed
  - Re-render verse text
- **Outputs:** Verse displayed in selected language
- **Priority:** High
- **Acceptance Criteria:**
  - Three buttons: English, Hindi, Telugu
  - Active language button highlighted
  - Clicking button changes verse text immediately
  - Each verse can have different language selected
  - Language selection persists during session

**FR-033: Translation Caching**
- **Description:** The system shall cache Telugu translations
- **Inputs:**
  - verse_id
  - Telugu text
- **Processing:**
  - Create document in telugu_translations collection
  - Set verse_id as unique index
  - Store translation text
  - Store timestamp
- **Outputs:** Cached translation record
- **Priority:** Medium
- **Acceptance Criteria:**
  - Translation saved immediately after generation
  - Duplicate verse_id updates existing translation
  - Cache has no expiration (permanent)
  - Cache is shared across all users

**FR-034: Translation Loading State**
- **Description:** The system shall show loading indicator during translation
- **Inputs:** Translation in progress
- **Processing:**
  - Set loading state for specific verse
  - Show spinner icon
  - Disable language buttons temporarily
- **Outputs:** Loading spinner in verse card
- **Priority:** Low
- **Acceptance Criteria:**
  - Spinner appears immediately on Telugu selection
  - Spinner disappears when translation loads
  - Other verses not affected
  - User cannot trigger duplicate translations

---

### 3.5 Chat History Management

**Priority:** Medium

**Description:**
The system shall allow users to view, reload, and delete their past conversations.

#### 3.5.1 Functional Requirements

**FR-040: Display Chat History**
- **Description:** The system shall show list of user's past chats in sidebar
- **Inputs:** User ID from JWT token
- **Processing:**
  - Query MongoDB chat_history collection
  - Filter by user_id
  - Sort by created_at descending (newest first)
  - Limit to 20 most recent
  - Format for display
- **Outputs:** List of chat objects with:
  - chat_id
  - question (truncated to 100 chars)
  - created_at (formatted as date)
- **Priority:** Medium
- **Acceptance Criteria:**
  - Up to 20 recent chats displayed
  - Newest chats at top
  - Question preview shows first 100 characters
  - Date formatted as MM/DD/YYYY or locale format
  - Loading spinner shown while fetching

**FR-041: Reload Past Conversation**
- **Description:** The system shall allow user to reload a previous chat
- **Inputs:** Chat ID from user click
- **Processing:**
  - Fetch complete chat document from MongoDB
  - Verify user owns the chat
  - Convert to message format
  - Replace current messages state
  - Close sidebar (mobile)
- **Outputs:**
  - User's question message
  - Assistant's answer message with verses
- **Priority:** Medium
- **Acceptance Criteria:**
  - Clicking chat loads conversation
  - Both question and answer displayed
  - Verses displayed with all data
  - Current chat (if any) is replaced
  - User can continue from reloaded chat

**FR-042: Delete Chat Confirmation**
- **Description:** The system shall ask for confirmation before deleting
- **Inputs:** User clicks delete button (trash icon)
- **Processing:**
  - Store chat object in state
  - Open confirmation modal
  - Show chat question preview
  - Provide Cancel and Delete buttons
- **Outputs:** Confirmation modal dialog
- **Priority:** High
- **Acceptance Criteria:**
  - Modal appears on delete click
  - Question preview visible (truncated to 100 chars)
  - Cancel button closes modal without action
  - Delete button proceeds with deletion
  - Modal has close/dismiss option

**FR-043: Delete Chat Execution**
- **Description:** The system shall permanently delete a chat
- **Inputs:**
  - Chat ID to delete
  - User confirmation
- **Processing:**
  - Verify user owns the chat (user_id check)
  - Delete document from MongoDB
  - Remove from chatHistory state
  - If currently viewing this chat, clear messages
  - Close confirmation modal
- **Outputs:**
  - Success: chat removed from sidebar
  - Failure: error message
- **Priority:** High
- **Acceptance Criteria:**
  - Only chat owner can delete
  - Deletion is permanent (not recoverable)
  - UI updates immediately (no refresh needed)
  - Current conversation cleared if same chat
  - Error shown if deletion fails

**FR-044: Chat History Pagination**
- **Description:** The system shall support loading more chat history
- **Inputs:**
  - skip parameter (offset)
  - limit parameter (default 20)
- **Processing:**
  - Query with skip and limit
  - Append to existing chatHistory state
  - Track total count
- **Outputs:** Additional chat items
- **Priority:** Low (Future Enhancement)
- **Acceptance Criteria:**
  - "Load More" button appears if more chats exist
  - Clicking loads next 20 chats
  - No duplicate chats in list
  - Loading indicator during fetch

**FR-045: Chat History Search**
- **Description:** The system shall allow searching chat history
- **Inputs:** Search query text
- **Processing:**
  - Filter chats by question or answer content
  - Use text search or regex match
  - Display filtered results
- **Outputs:** Filtered chat list
- **Priority:** Low (Future Enhancement)
- **Acceptance Criteria:**
  - Search box in sidebar
  - Results update as user types
  - Case-insensitive search
  - Clear button to reset search

---

### 3.6 Verse Audio Playback

**Priority:** Medium

**Description:**
The system shall allow users to listen to authentic Sanskrit recitations of Bhagavad Gita verses.

#### 3.6.1 Functional Requirements

**FR-050: Audio Player Control**
- **Description:** The system shall provide play/pause button for each verse
- **Inputs:** User click on audio button
- **Processing:**
  - Parse chapter and verse numbers
  - Construct audio URL
  - Load audio file
  - Play or pause based on current state
- **Outputs:**
  - Audio playback
  - Button state change (play → pause)
- **Priority:** Medium
- **Acceptance Criteria:**
  - Play button visible on each verse card
  - First click starts playback
  - Second click pauses playback
  - Icon changes: Play ▶ ↔ Pause ⏸
  - Only one verse plays at a time

**FR-051: Audio Source Construction**
- **Description:** The system shall build correct audio URL
- **Inputs:**
  - Chapter number (from verse.chapter)
  - Verse number (from verse.verse)
- **Processing:**
  - Extract numeric chapter (e.g., "Chapter 2" → 2)
  - Extract verse number (e.g., "2.47" → 47)
  - Construct URL: `https://cdn.jsdelivr.net/gh/gita/gita@main/data/verse_recitation/{chapter}/{verse}.mp3`
- **Outputs:** Audio URL string
- **Priority:** Medium
- **Acceptance Criteria:**
  - URL correctly formatted for all verses
  - Chapter and verse numbers extracted accurately
  - Handles compound verses (e.g., 2.10-11)
  - Invalid URLs gracefully handled

**FR-052: Audio Playback State**
- **Description:** The system shall track which verse is playing
- **Inputs:**
  - verse_id of playing audio
  - Audio events (ended, paused, error)
- **Processing:**
  - Set playingVerseId state
  - Listen to audio events
  - Update UI based on state
- **Outputs:**
  - Active state: button highlighted
  - Inactive state: button normal
- **Priority:** Medium
- **Acceptance Criteria:**
  - Only one playingVerseId at a time
  - Playing verse button highlighted (different color)
  - State clears when audio ends
  - State clears when audio paused
  - State clears on error

**FR-053: Audio Auto-Stop**
- **Description:** The system shall stop previous audio when new one starts
- **Inputs:** User clicks play on different verse
- **Processing:**
  - Pause currently playing audio
  - Reset previous verse state
  - Start new audio
  - Set new playingVerseId
- **Outputs:** Single audio stream
- **Priority:** Medium
- **Acceptance Criteria:**
  - Previous audio stops immediately
  - New audio starts without overlap
  - UI state updates for both verses
  - No audio memory leaks

**FR-054: Audio Error Handling**
- **Description:** The system shall handle audio loading errors
- **Inputs:** Audio error events (404, network, format)
- **Processing:**
  - Log error details
  - Reset playingVerseId state
  - Show error message (optional)
- **Outputs:** Error state cleared
- **Priority:** Low
- **Acceptance Criteria:**
  - Missing audio files don't crash app
  - Network errors handled gracefully
  - User can retry playback
  - Error logged to console for debugging

---

### 3.7 Dynamic Translation

**Priority:** Medium

**Description:**
The system shall use AI to translate verses to Telugu on demand, maintaining spiritual context and meaning.

#### 3.7.1 Functional Requirements

**FR-060: Translation Request**
- **Description:** The system shall request Telugu translation when needed
- **Inputs:**
  - verse_id
  - English text
  - Hindi text
- **Processing:**
  - Check cache first (MongoDB)
  - If not cached, call Groq API
  - Construct translation prompt
  - Parse response
- **Outputs:** Telugu translation text
- **Priority:** Medium
- **Acceptance Criteria:**
  - Cache checked before API call
  - API called only if needed
  - Translation returns within 5 seconds
  - Translation is in Telugu script

**FR-061: Translation Prompt Engineering**
- **Description:** The system shall construct effective translation prompt
- **Inputs:**
  - English translation
  - Hindi translation (optional)
- **Processing:**
  - Build prompt with context:
    ```
    Translate this Bhagavad Gita verse to Telugu.
    Maintain the spiritual meaning and tone.

    English: {english}
    Hindi: {hindi}

    Provide only the Telugu translation, no explanation.
    ```
  - Send to Groq API
- **Outputs:** Groq API response
- **Priority:** Medium
- **Acceptance Criteria:**
  - Prompt includes both English and Hindi
  - Instructions clear and concise
  - Response format specified
  - Spiritual context emphasized

**FR-062: Translation Validation**
- **Description:** The system shall validate translation quality
- **Inputs:** Telugu text from API
- **Processing:**
  - Check for Telugu Unicode characters
  - Verify non-empty response
  - Ensure reasonable length (similar to source)
- **Outputs:**
  - Valid: Telugu text
  - Invalid: Error message
- **Priority:** Low
- **Acceptance Criteria:**
  - Empty translations rejected
  - Non-Telugu script detected
  - Length variance within 50% of source
  - Gibberish responses rejected

**FR-063: Translation Persistence**
- **Description:** The system shall save translations to database
- **Inputs:**
  - verse_id
  - Telugu text
- **Processing:**
  - Create/update document in telugu_translations
  - Use verse_id as unique key
  - Store timestamp
- **Outputs:** Database record
- **Priority:** Medium
- **Acceptance Criteria:**
  - Translation saved immediately
  - Subsequent requests use cached version
  - Cache never expires
  - Updates overwrite previous translation

---

## 4. EXTERNAL INTERFACE REQUIREMENTS

### 4.1 User Interfaces

#### 4.1.1 General UI Requirements

**UI-001: Responsive Design**
- The UI shall adapt to screen sizes:
  - Mobile: 320px - 767px
  - Tablet: 768px - 1023px
  - Desktop: 1024px and above
- Layout shall reorganize appropriately
- Touch targets shall be minimum 44x44 pixels on mobile
- Text shall be readable without zooming

**UI-002: Color Scheme**
- Primary color: Peacock blue (#0D9488 or similar)
- Background: White (#FFFFFF)
- Text: Dark gray (#1F2937)
- Sidebar: Dark gray (#111827)
- Accent: Red for voice active (#EF4444)
- Success: Green (#10B981)
- Error: Red (#EF4444)

**UI-003: Typography**
- Font family: System font stack (sans-serif)
- Heading sizes:
  - H1: 2rem (32px)
  - H2: 1.5rem (24px)
  - H3: 1.25rem (20px)
- Body text: 0.875rem - 1rem (14-16px)
- Line height: 1.5 - 1.75 for readability
- Sanskrit text: Devanagari-capable font

**UI-004: Accessibility**
- WCAG 2.1 Level AA compliance
- Keyboard navigation support
- Screen reader compatibility
- Alt text for images and icons
- Sufficient color contrast (4.5:1 minimum)
- Focus indicators visible

#### 4.1.2 Specific UI Components

**UI-010: Home/Landing Page**
- Hero section with app name and tagline
- Brief description of features
- Call-to-action buttons: "Get Started", "Sign In"
- Visual: Background image or illustration
- Responsive layout

**UI-011: Sign Up Page**
- Form fields:
  - Username (with validation feedback)
  - Email (with format validation)
  - Password (with strength indicator)
  - Confirm Password (with match validation)
- Submit button: "Create Account"
- Link to Sign In page
- Error messages inline
- Success redirects to chat

**UI-012: Sign In Page**
- Form fields:
  - Email or Username
  - Password
  - "Remember me" checkbox (optional)
- Submit button: "Sign In"
- Link to Sign Up page
- "Forgot Password" link (future)
- Error messages inline

**UI-013: Chat Interface - Main Area**
- Header bar:
  - App name/logo
  - Menu toggle (mobile)
  - User info (desktop)
- Messages area:
  - Scrollable message list
  - User messages: right-aligned, blue background
  - Assistant messages: left-aligned, white background
  - Timestamps subtle
  - Loading indicator during response
- Input area:
  - Textarea: auto-expanding, max 4 lines
  - Voice button: microphone icon
  - Send button: paper plane icon
  - Placeholder text dynamic

**UI-014: Chat Interface - Sidebar**
- Desktop: Always visible, 256px width
- Mobile: Slide-in drawer, full width
- Components:
  - "New Chat" button at top
  - "Recent Chats" section
  - Chat list with:
    - Question preview (2 lines max)
    - Date
    - Delete button (on hover)
  - User profile section at bottom
  - Logout button

**UI-015: Verse Card**
- Chapter and verse labels (badges)
- Audio play/pause button
- Sanskrit text in highlighted box
- Language toggle buttons (English, Hindi, Telugu)
- Selected language highlighted
- Translation text area
- Loading spinner for Telugu translation
- Card has subtle shadow and border
- Hover effect for interactivity

**UI-016: Delete Confirmation Modal**
- Overlay: Semi-transparent black (50% opacity)
- Modal:
  - Centered, max-width 448px
  - White background
  - Rounded corners
  - Shadow
- Content:
  - Red trash icon
  - "Delete Chat?" heading
  - Warning text
  - Question preview in gray box
  - Cancel button (gray)
  - Delete button (red)
- Dismissible via overlay click or Cancel button

**UI-017: Voice Input Feedback**
- Inactive state:
  - Gray microphone icon
  - Normal button styling
- Active state:
  - Red background
  - White microphone icon
  - Pulsing animation
  - Placeholder: "Listening..."
  - Textarea disabled
- Transition smooth (300ms)

**UI-018: Loading States**
- Chat history: Spinner in sidebar
- Message sending: "Thinking..." with spinner
- Telugu translation: Spinner in verse card
- Page load: Full-page spinner
- Button actions: Button disabled with spinner

**UI-019: Error States**
- Inline errors: Red text below input
- Toast notifications: Top-right corner, auto-dismiss
- Error messages: Friendly, non-technical
- Retry buttons where applicable

**UI-020: Empty States**
- No messages: Welcome message with suggested questions
- No chat history: "Start by asking a question!"
- No results: "No matches found"
- Each with appropriate icon/illustration

### 4.2 Hardware Interfaces

**HW-001: Microphone Input**
- **Interface:** Browser's getUserMedia API
- **Purpose:** Capture audio for voice input
- **Requirements:**
  - Microphone present on device
  - Browser permission granted
  - Sample rate: 16kHz or higher
  - Format: PCM, mono channel
- **Error Handling:** Graceful degradation if unavailable

**HW-002: Audio Output**
- **Interface:** HTML5 Audio element
- **Purpose:** Play verse recitations
- **Requirements:**
  - Speakers or headphones
  - MP3 codec support
  - Volume control accessible
- **Format:** MP3, 128kbps or higher

**HW-003: Display**
- **Interface:** Screen/monitor via browser
- **Purpose:** Render user interface
- **Requirements:**
  - Minimum resolution: 320x568 (iPhone SE)
  - Color depth: 24-bit minimum
  - Aspect ratio: Any (responsive design)

**HW-004: Input Devices**
- **Interface:** Mouse, keyboard, touchscreen
- **Purpose:** User interaction
- **Requirements:**
  - Keyboard: Standard layout, supports tab navigation
  - Mouse: Left-click, scroll wheel
  - Touch: Single tap, scroll gestures

### 4.3 Software Interfaces

#### 4.3.1 Frontend Interfaces

**SW-001: React Framework**
- **Component:** React 19.1.1
- **Purpose:** UI rendering and state management
- **Interface:** JSX components, hooks
- **Data Exchange:** Props, state, context

**SW-002: React Router**
- **Component:** react-router-dom v6
- **Purpose:** Client-side routing
- **Interface:** Route definitions, navigation hooks
- **Routes:**
  - `/` - Home
  - `/signin` - Login
  - `/signup` - Registration
  - `/chat` - Chat interface

**SW-003: Axios HTTP Client**
- **Component:** axios ^1.6.5
- **Purpose:** API communication
- **Base URL:** `process.env.REACT_APP_API_URL`
- **Headers:**
  - `Content-Type: application/json`
  - `Authorization: Bearer {token}`
- **Interceptors:** Auto-attach JWT, handle 401

**SW-004: Web Speech API**
- **Component:** Browser native API
- **Purpose:** Speech-to-text conversion
- **Interface:** SpeechRecognition object
- **Configuration:**
  - `continuous: false`
  - `interimResults: false`
  - `lang: 'en-US'`
- **Events:** onresult, onerror, onend

**SW-005: Tailwind CSS**
- **Component:** tailwindcss ^3.4.17
- **Purpose:** Styling and theming
- **Configuration:** tailwind.config.js
- **Custom Colors:** Peacock theme

**SW-006: Framer Motion**
- **Component:** framer-motion ^12.23.12
- **Purpose:** Animations and transitions
- **Usage:** Component animations, modal transitions

#### 4.3.2 Backend Interfaces

**SW-010: FastAPI Framework**
- **Component:** FastAPI (Python)
- **Purpose:** REST API server
- **Port:** 8000 (development)
- **Base Path:** `/api`
- **Documentation:** Auto-generated at `/docs`

**SW-011: MongoDB Database**
- **Component:** MongoDB 4.4+
- **Purpose:** Data persistence
- **Driver:** Motor (async)
- **Connection:**
  - URI: `MONGODB_URL` from env
  - Database: `DATABASE_NAME` from env
- **Collections:**
  - users
  - chat_history
  - telugu_translations

**SW-012: Groq LLM API**
- **Component:** Groq Cloud API
- **Purpose:** Text generation and translation
- **Endpoint:** `https://api.groq.com/v1/chat/completions`
- **Authentication:** API key in header
- **Model:** LLaMA or Mixtral
- **Request Format:** JSON
- **Response Format:** JSON with choices array

**SW-013: Pinecone Vector Database**
- **Component:** Pinecone Cloud API
- **Purpose:** Semantic search
- **Endpoint:** Region-specific
- **Authentication:** API key
- **Index:** `gita-index` (configured)
- **Dimension:** 768
- **Metric:** Cosine similarity
- **Request:** Vector query
- **Response:** Matches with scores and metadata

**SW-014: HuggingFace Transformers**
- **Component:** sentence-transformers
- **Purpose:** Text embeddings
- **Model:** all-mpnet-base-v2 or similar
- **Input:** Text string
- **Output:** 768-dimensional vector

**SW-015: JWT Library**
- **Component:** python-jose
- **Purpose:** Token generation and validation
- **Algorithm:** HS256
- **Secret:** `SECRET_KEY` from env
- **Expiry:** 30 minutes (configurable)

**SW-016: Bcrypt**
- **Component:** passlib[bcrypt]
- **Purpose:** Password hashing
- **Scheme:** bcrypt
- **Rounds:** 10 (configurable)
- **Salt:** Auto-generated

### 4.4 Communication Interfaces

**COM-001: HTTP/HTTPS Protocol**
- **Protocol:** HTTP 1.1 / HTTPS (production)
- **Port:**
  - Development: 8000 (backend), 3000 (frontend)
  - Production: 443 (HTTPS)
- **Methods:** GET, POST, DELETE
- **Headers:** Content-Type, Authorization, Accept
- **Status Codes:**
  - 200: OK
  - 201: Created
  - 400: Bad Request
  - 401: Unauthorized
  - 403: Forbidden
  - 404: Not Found
  - 500: Internal Server Error

**COM-002: RESTful API**
- **Architecture:** REST
- **Format:** JSON
- **Encoding:** UTF-8
- **Authentication:** Bearer token (JWT)
- **CORS:** Enabled for frontend origin

**COM-003: API Endpoints**

| Method | Endpoint | Purpose | Request | Response |
|--------|----------|---------|---------|----------|
| POST | /api/auth/register | Create user | {username, email, password} | {user, token} |
| POST | /api/auth/login | Authenticate | {email, password} | {user, token} |
| GET | /api/auth/me | Get current user | Headers: Auth | {user} |
| POST | /api/ask | Ask question | {question, top_k, threshold} | {answer, contexts} |
| GET | /api/chat-history | List chats | Params: skip, limit | {chats, total} |
| GET | /api/chat-history/{id} | Get chat | Path: id | {chat} |
| DELETE | /api/chat-history/{id} | Delete chat | Path: id | {message} |
| POST | /api/translate/telugu | Translate | {verse_id, english, hindi} | {telugu} |

**COM-004: WebSocket**
- **Status:** Not implemented (future)
- **Purpose:** Real-time updates, live chat (future feature)
- **Protocol:** WSS (secure)

**COM-005: CDN Communication**
- **Provider:** jsdelivr.net
- **Purpose:** Audio file delivery
- **Protocol:** HTTPS
- **Caching:** Browser cache enabled
- **Fallback:** None (graceful failure)

---

## 5. NON-FUNCTIONAL REQUIREMENTS

### 5.1 Performance Requirements

**NFR-001: Response Time**
- **Requirement:** The system shall respond to user actions within specified time limits
- **Metrics:**
  - Page load: < 3 seconds on 4G connection
  - Question submission: < 2 seconds
  - Verse search: < 1 second
  - Answer generation: < 3 seconds
  - Chat history load: < 1 second
  - Telugu translation: < 5 seconds (uncached)
  - Cached data: < 200ms
- **Priority:** High

**NFR-002: Concurrent Users**
- **Requirement:** The system shall support multiple simultaneous users
- **Metrics:**
  - Minimum: 50 concurrent users
  - Target: 500 concurrent users
  - Maximum (with scaling): 5000 concurrent users
- **Priority:** Medium

**NFR-003: Database Performance**
- **Requirement:** Database operations shall be efficient
- **Metrics:**
  - Query response: < 100ms for indexed queries
  - Write operations: < 50ms
  - Chat history pagination: < 500ms per page
- **Priority:** High

**NFR-004: API Rate Limits**
- **Requirement:** System shall handle external API rate limits gracefully
- **Metrics:**
  - Groq API: Within provider limits (configurable)
  - Pinecone API: Within provider limits
  - Queue requests if needed
  - Retry with exponential backoff
- **Priority:** High

**NFR-005: Client Performance**
- **Requirement:** Frontend shall be performant on target devices
- **Metrics:**
  - First Contentful Paint: < 1.5 seconds
  - Time to Interactive: < 3.5 seconds
  - Lighthouse Performance Score: > 85
  - Bundle size: < 1MB (gzipped)
- **Priority:** Medium

**NFR-006: Voice Recognition Latency**
- **Requirement:** Voice input shall have minimal delay
- **Metrics:**
  - Recognition start: < 500ms after button click
  - Transcription display: Real-time (< 100ms after speech end)
  - State update: < 100ms
- **Priority:** High

### 5.2 Safety Requirements

**NFR-010: Data Backup**
- **Requirement:** User data shall be backed up regularly
- **Frequency:** Daily automatic backups
- **Retention:** Minimum 7 days
- **Recovery:** < 4 hours for complete restoration
- **Priority:** High

**NFR-011: Graceful Degradation**
- **Requirement:** System shall degrade gracefully when services unavailable
- **Behavior:**
  - Groq API down: Show error, allow retry
  - Pinecone API down: Use fallback search or error message
  - MongoDB down: Show maintenance message
  - Audio CDN down: Hide play buttons or show error
- **Priority:** High

**NFR-012: Input Validation**
- **Requirement:** All user inputs shall be validated and sanitized
- **Validation:**
  - SQL injection prevention (using MongoDB)
  - XSS attack prevention (React escaping + sanitization)
  - CSRF protection (JWT stateless)
  - Maximum input lengths enforced
- **Priority:** Critical

**NFR-013: Error Logging**
- **Requirement:** Errors shall be logged for debugging
- **Logging:**
  - Server errors: Full stack trace
  - Client errors: Error message and stack
  - API errors: Request/response details
  - No sensitive data in logs (passwords, tokens)
- **Priority:** High

### 5.3 Security Requirements

**SR-001: Authentication Security**
- **Requirement:** User authentication shall be secure
- **Implementation:**
  - Passwords hashed with bcrypt (10+ rounds)
  - JWT tokens with HS256 algorithm
  - Token expiry: 30 minutes
  - Refresh token mechanism (future)
  - Account lockout after 5 failed attempts (future)
- **Priority:** Critical

**SR-002: Authorization**
- **Requirement:** Users shall only access their own data
- **Implementation:**
  - JWT token validation on all protected endpoints
  - User ID comparison for resource access
  - No privilege escalation possible
  - Role-based access control (future: admin role)
- **Priority:** Critical

**SR-003: Data Encryption**
- **Requirement:** Sensitive data shall be encrypted
- **Implementation:**
  - HTTPS for all communication (production)
  - Passwords hashed (never plain text)
  - JWT tokens signed
  - Database connection encrypted (optional)
- **Priority:** Critical

**SR-004: API Key Security**
- **Requirement:** API keys shall be protected
- **Implementation:**
  - Stored in environment variables only
  - Never committed to version control
  - Not exposed to client-side
  - Rotated periodically
- **Priority:** Critical

**SR-005: Input Sanitization**
- **Requirement:** All inputs shall be sanitized to prevent attacks
- **Implementation:**
  - MongoDB parameterized queries (no injection)
  - React automatic XSS protection
  - Pydantic validation on backend
  - Maximum length limits
  - Special character handling
- **Priority:** Critical

**SR-006: Session Management**
- **Requirement:** User sessions shall be secure
- **Implementation:**
  - JWT-based (stateless)
  - Token stored in memory or httpOnly cookie (not localStorage)
  - Logout clears token
  - No session fixation vulnerability
- **Priority:** High

**SR-007: CORS Policy**
- **Requirement:** Cross-Origin requests shall be controlled
- **Implementation:**
  - Whitelist allowed origins
  - Development: http://localhost:3000
  - Production: https://gitavani.example.com
  - No wildcard (*) in production
- **Priority:** High

**SR-008: Rate Limiting**
- **Requirement:** API shall have rate limiting to prevent abuse
- **Implementation:**
  - 100 requests per minute per IP (future)
  - 1000 requests per hour per user (future)
  - Temporary ban for repeated violations
- **Priority:** Medium

### 5.4 Software Quality Attributes

**NFR-020: Reliability**
- **Availability:** 99.5% uptime (target)
- **Mean Time Between Failures (MTBF):** > 720 hours
- **Mean Time To Repair (MTTR):** < 4 hours
- **Error Rate:** < 0.1% of requests
- **Priority:** High

**NFR-021: Maintainability**
- **Code Quality:**
  - Consistent coding standards (ESLint, Black formatter)
  - Comprehensive inline comments
  - Modular architecture
  - Function/component reusability
  - Code coverage: > 70% (target)
- **Documentation:**
  - API documentation (auto-generated)
  - Code documentation (docstrings)
  - User manual
  - Deployment guide
- **Priority:** High

**NFR-022: Usability**
- **Learnability:** New users complete first task in < 2 minutes
- **Efficiency:** Experienced users ask question in < 10 seconds
- **Error Prevention:** Clear validation and confirmation dialogs
- **User Satisfaction:** > 4.0/5.0 rating (target)
- **Accessibility:** WCAG 2.1 Level AA compliance
- **Priority:** High

**NFR-023: Scalability**
- **Horizontal Scaling:** Stateless backend allows multiple instances
- **Database Scaling:** MongoDB sharding support (future)
- **Caching:** Redis for session/translation cache (future)
- **CDN:** Static assets served from CDN (future)
- **Load Balancing:** Support for load balancer (future)
- **Priority:** Medium

**NFR-024: Portability**
- **Cross-Browser:** Chrome, Firefox, Safari, Edge (latest 2 versions)
- **Cross-Platform:** Windows, macOS, Linux, iOS, Android
- **Responsive:** Mobile, tablet, desktop screens
- **Independent Deployment:** Frontend and backend separately deployable
- **Priority:** High

**NFR-025: Testability**
- **Unit Testing:** Individual functions/components testable
- **Integration Testing:** API endpoints testable
- **E2E Testing:** User flows testable (future)
- **Mock Data:** Test data available for development
- **CI/CD:** Automated testing in pipeline (future)
- **Priority:** Medium

**NFR-026: Compatibility**
- **Browser Compatibility:**
  - Chrome 90+
  - Firefox 88+
  - Safari 14+
  - Edge 90+
  - Mobile browsers (last 2 years)
- **Screen Readers:** JAWS, NVDA, VoiceOver compatible
- **Voice Input:** Chrome, Edge, Safari (WebKit-based)
- **Priority:** High

**NFR-027: Localization Readiness**
- **UI Text:** Externalized for easy translation (future)
- **Date/Time:** Locale-aware formatting
- **Numbers:** Locale-aware formatting
- **Character Sets:** Full Unicode support
- **RTL Support:** Prepared for right-to-left languages (future)
- **Priority:** Low

### 5.5 Business Rules

**BR-001: Content Authenticity**
- **Rule:** All Bhagavad Gita verses must be authentic and accurately translated
- **Enforcement:** Source from verified corpus, manual review of translations
- **Priority:** Critical

**BR-002: Free Access**
- **Rule:** Core features must remain free for all users
- **Enforcement:** No paywall on question answering, verse reading
- **Premium Features (Future):** Advanced analytics, unlimited history, etc.
- **Priority:** High

**BR-003: No Advertisements**
- **Rule:** No commercial advertisements on spiritual content
- **Enforcement:** UI design excludes ad placements
- **Funding:** Donations or institutional support (future)
- **Priority:** High

**BR-004: Respectful Tone**
- **Rule:** All AI-generated responses must be respectful and appropriate
- **Enforcement:** Prompt engineering, content moderation
- **Monitoring:** User reporting mechanism (future)
- **Priority:** Critical

**BR-005: User Privacy**
- **Rule:** User data shall not be sold or shared with third parties
- **Enforcement:** Privacy policy, data handling procedures
- **Exceptions:** Legal requirements only
- **Priority:** Critical

**BR-006: Content Moderation**
- **Rule:** Inappropriate or offensive questions shall be handled gracefully
- **Enforcement:** Input filtering, AI safety measures
- **Response:** Polite decline or redirect to appropriate content
- **Priority:** High

**BR-007: Age Restriction**
- **Rule:** No age restriction; suitable for all ages
- **Enforcement:** Family-friendly content only
- **Monitoring:** Content review processes
- **Priority:** Medium

---

## 6. OTHER REQUIREMENTS

### 6.1 Database Requirements

**DB-001: Data Persistence**
- **Requirement:** User data must be persisted reliably
- **Implementation:** MongoDB with replication (production)
- **Backup:** Daily automated backups
- **Priority:** Critical

**DB-002: Database Schema**

**Users Collection:**
```json
{
  "_id": "ObjectId",
  "username": "string (unique, indexed)",
  "email": "string (unique, indexed)",
  "hashed_password": "string",
  "created_at": "datetime",
  "updated_at": "datetime"
}
```

**Chat History Collection:**
```json
{
  "_id": "ObjectId",
  "user_id": "string (indexed)",
  "question": "string",
  "answer": "string",
  "contexts": [
    {
      "id": "string",
      "chapter": "string",
      "verse": "string",
      "chapter_title": "string",
      "sanskrit": "string",
      "english": "string",
      "hindi": "string",
      "score": "float"
    }
  ],
  "created_at": "datetime (indexed)"
}
```

**Telugu Translations Collection:**
```json
{
  "_id": "ObjectId",
  "verse_id": "string (unique, indexed)",
  "telugu": "string",
  "created_at": "datetime"
}
```

**DB-003: Indexes**
- **users:**
  - Unique index on `email`
  - Unique index on `username`
- **chat_history:**
  - Index on `user_id`
  - Index on `created_at` (descending)
  - Compound index on `user_id + created_at`
- **telugu_translations:**
  - Unique index on `verse_id`

**DB-004: Data Integrity**
- **Constraints:**
  - Required fields enforced by Pydantic models
  - Unique constraints on indexes
  - Foreign key-like references (user_id)
- **Validation:** Server-side before database insert
- **Priority:** High

**DB-005: Data Migration**
- **Versioning:** Database schema version tracked
- **Migration Scripts:** Alembic or custom scripts (future)
- **Backward Compatibility:** Maintained during migrations
- **Priority:** Medium

### 6.2 Internationalization Requirements

**I18N-001: Language Support**
- **Current:** English (UI), Sanskrit, English, Hindi, Telugu (verses)
- **Future:** UI in Hindi, Telugu, Spanish, etc.
- **Implementation:** i18n library (react-i18next) ready
- **Priority:** Low (Future)

**I18N-002: Character Encoding**
- **Requirement:** Full Unicode support
- **Implementation:**
  - UTF-8 encoding throughout
  - Devanagari script (Sanskrit, Hindi)
  - Telugu script
- **Priority:** High

**I18N-003: Date/Time Formatting**
- **Requirement:** Locale-aware formatting
- **Implementation:**
  - JavaScript `Intl.DateTimeFormat`
  - User locale detection
  - Fallback to en-US
- **Priority:** Medium

**I18N-004: Right-to-Left (RTL)**
- **Requirement:** Support for RTL languages (future: Arabic, Hebrew)
- **Implementation:**
  - CSS logical properties
  - `dir="rtl"` attribute support
  - Mirror UI for RTL
- **Priority:** Low (Future)

### 6.3 Legal Requirements

**LEGAL-001: Privacy Policy**
- **Requirement:** Clear privacy policy published
- **Content:**
  - Data collected: email, username, chat history
  - Data usage: personalization, service improvement
  - Data sharing: none (except legal requirements)
  - User rights: access, deletion, export
- **Location:** Footer link, registration page
- **Priority:** High

**LEGAL-002: Terms of Service**
- **Requirement:** Terms of service agreement
- **Content:**
  - Acceptable use policy
  - Disclaimer of warranties
  - Limitation of liability
  - Intellectual property rights
  - Termination clauses
- **Acceptance:** Implicit on registration
- **Priority:** High

**LEGAL-003: GDPR Compliance**
- **Requirement:** Comply with EU data protection laws
- **Implementation:**
  - User consent for data collection
  - Right to be forgotten (account deletion)
  - Data export functionality
  - Data breach notification
- **Priority:** High (if serving EU users)

**LEGAL-004: CCPA Compliance**
- **Requirement:** Comply with California privacy laws
- **Implementation:**
  - Privacy notice at collection
  - Opt-out of data sale (N/A - we don't sell)
  - Access and deletion rights
- **Priority:** Medium (if serving California users)

**LEGAL-005: Copyright Compliance**
- **Requirement:** Respect copyright of Bhagavad Gita translations
- **Implementation:**
  - Use public domain or licensed translations
  - Attribution to translators
  - Verify license for all content
- **Priority:** Critical

**LEGAL-006: Disclaimer**
- **Requirement:** Spiritual guidance disclaimer
- **Content:**
  - "AI-generated content, not professional advice"
  - "For educational and informational purposes"
  - "Consult qualified teachers for serious guidance"
- **Location:** Footer, About page
- **Priority:** High

**LEGAL-007: Accessibility Compliance**
- **Requirement:** ADA/Section 508 compliance (if applicable)
- **Implementation:** WCAG 2.1 Level AA standards
- **Priority:** Medium

---

## 7. APPENDIX

### Appendix A: Glossary

**API (Application Programming Interface):** Interface for software components to communicate

**Bcrypt:** Password hashing algorithm with salt

**CDN (Content Delivery Network):** Distributed network for fast content delivery

**CORS (Cross-Origin Resource Sharing):** Mechanism to allow cross-domain requests

**Embedding:** Numerical vector representation of text

**GDPR (General Data Protection Regulation):** EU data privacy law

**JWT (JSON Web Token):** Compact token for secure information exchange

**LLM (Large Language Model):** AI model trained on text data for generation

**OAuth2:** Authorization framework for secure API access

**Pinecone:** Cloud-based vector database for similarity search

**RAG (Retrieval-Augmented Generation):** AI technique combining search and generation

**REST (Representational State Transfer):** Architectural style for web APIs

**Semantic Search:** Search based on meaning rather than keywords

**SPA (Single Page Application):** Web app loading single HTML page

**Vector Database:** Database optimized for vector similarity search

**Web Speech API:** Browser API for speech recognition and synthesis

### Appendix B: Use Case Diagrams

#### Use Case 1: User Registration

```
Actor: New User
Precondition: User has internet access
Main Flow:
  1. User navigates to Sign Up page
  2. User enters username, email, password
  3. System validates inputs
  4. System creates user account
  5. System returns JWT token
  6. User redirected to Chat page
Postcondition: User account created, user logged in
Alternative Flow:
  3a. Validation fails → show error, return to step 2
  4a. Username/email exists → show error, return to step 2
```

#### Use Case 2: Ask Question with Voice

```
Actor: Authenticated User
Precondition: User logged in, browser supports voice
Main Flow:
  1. User clicks microphone button
  2. Browser requests microphone permission
  3. User grants permission
  4. User speaks question
  5. System transcribes speech to text
  6. Text appears in input field
  7. User reviews and sends question
  8. System processes question (See Use Case 3)
Postcondition: Question sent for processing
Alternative Flow:
  3a. User denies permission → show error message
  5a. No speech detected → timeout, return to ready state
  5b. Recognition error → show error, return to ready state
```

#### Use Case 3: Process Question

```
Actor: System (Automated)
Precondition: Question received from user
Main Flow:
  1. System generates query expansions
  2. System creates embeddings
  3. System searches Pinecone for relevant verses
  4. System constructs prompt with context
  5. System calls Groq LLM for answer
  6. System formats response
  7. System saves to chat history (if user logged in)
  8. System displays answer and verses
Postcondition: User sees answer with verses
Alternative Flow:
  3a. Pinecone error → retry or show error
  5a. Groq error → retry or show error
  7a. Database error → log error, continue to display
```

#### Use Case 4: Delete Chat

```
Actor: Authenticated User
Precondition: User has chat history
Main Flow:
  1. User hovers over chat in sidebar
  2. Delete button appears
  3. User clicks delete button
  4. Confirmation modal appears
  5. User clicks "Delete" in modal
  6. System verifies ownership
  7. System deletes from database
  8. System updates UI (removes from sidebar)
  9. If currently viewing, clear messages
Postcondition: Chat permanently deleted
Alternative Flow:
  5a. User clicks "Cancel" → close modal, no action
  7a. Database error → show error, do not update UI
```

### Appendix C: Data Flow Diagrams

#### DFD Level 0: Context Diagram

```
┌──────────┐
│   User   │
└──────────┘
     │
     │ Questions, Actions
     ▼
┌────────────────┐         ┌─────────────┐
│  Gita Vani     │◄────────│  Groq LLM   │
│    System      │         └─────────────┘
└────────────────┘
     │    ▲                ┌─────────────┐
     │    └────────────────│  Pinecone   │
     │                     └─────────────┘
     │
     │                     ┌─────────────┐
     └─────────────────────│  MongoDB    │
     Answers, Verses       └─────────────┘
```

#### DFD Level 1: Question Processing

```
User
  │
  │ Question
  ▼
[Validate Input]
  │
  │ Valid Question
  ▼
[Generate Queries]──────► Groq API
  │
  │ Expanded Queries
  ▼
[Create Embeddings]
  │
  │ Vectors
  ▼
[Search Verses]──────────► Pinecone API
  │
  │ Relevant Verses
  ▼
[Generate Answer]────────► Groq API
  │
  │ Answer + Verses
  ▼
[Save to History]────────► MongoDB
  │
  │ Complete Response
  ▼
User
```

### Appendix D: Database Schema Details

**Collection: users**

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| _id | ObjectId | Primary Key | MongoDB auto-generated ID |
| username | String | Unique, 3-50 chars | User's chosen username |
| email | String | Unique, valid format | User's email address |
| hashed_password | String | Required | Bcrypt hashed password |
| created_at | DateTime | Auto-set | Account creation timestamp |
| updated_at | DateTime | Auto-update | Last update timestamp |

**Indexes:**
- `username_1` (unique)
- `email_1` (unique)

---

**Collection: chat_history**

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| _id | ObjectId | Primary Key | MongoDB auto-generated ID |
| user_id | String | Foreign Key | Reference to users._id |
| question | String | Required | User's original question |
| answer | String | Required | AI-generated answer |
| contexts | Array | Required | Retrieved verse objects |
| contexts[].id | String | - | Verse ID (e.g., "2.47") |
| contexts[].chapter | String | - | Chapter label |
| contexts[].verse | String | - | Verse number |
| contexts[].sanskrit | String | - | Sanskrit text |
| contexts[].english | String | - | English translation |
| contexts[].hindi | String | - | Hindi translation |
| contexts[].score | Float | - | Relevance score |
| created_at | DateTime | Auto-set | Conversation timestamp |

**Indexes:**
- `user_id_1`
- `created_at_-1` (descending)
- `user_id_1_created_at_-1` (compound)

---

**Collection: telugu_translations**

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| _id | ObjectId | Primary Key | MongoDB auto-generated ID |
| verse_id | String | Unique | Verse identifier (e.g., "2.47") |
| telugu | String | Required | Telugu translation text |
| created_at | DateTime | Auto-set | Translation creation time |

**Indexes:**
- `verse_id_1` (unique)

---

### Appendix E: API Request/Response Examples

**Example 1: User Registration**

**Request:**
```http
POST /api/auth/register
Content-Type: application/json

{
  "username": "spiritual_seeker",
  "email": "seeker@example.com",
  "password": "SecurePass123"
}
```

**Response (Success):**
```http
HTTP/1.1 201 Created
Content-Type: application/json

{
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "username": "spiritual_seeker",
    "email": "seeker@example.com"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

---

**Example 2: Ask Question**

**Request:**
```http
POST /api/ask
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Content-Type: application/json

{
  "question": "How to overcome fear?",
  "top_k": 5,
  "threshold": 0.2
}
```

**Response (Success):**
```http
HTTP/1.1 200 OK
Content-Type: application/json

{
  "question": "How to overcome fear?",
  "answer": "The Bhagavad Gita teaches that fear arises from attachment and ignorance...",
  "contexts": [
    {
      "id": "2-47",
      "chapter": "Chapter 2",
      "verse": "2.47",
      "chapter_title": "Sankhya Yoga",
      "sanskrit": "कर्मण्येवाधिकारस्ते मा फलेषु कदाचन",
      "english": "You have a right to perform your duty, but not to the fruits of action...",
      "hindi": "तुम्हारा अधिकार केवल कर्म करने में है, फल में कभी नहीं...",
      "score": 0.89
    }
  ]
}
```

---

**Example 3: Telugu Translation**

**Request:**
```http
POST /api/translate/telugu
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Content-Type: application/json

{
  "verse_id": "2-47",
  "english": "You have a right to perform your duty...",
  "hindi": "तुम्हारा अधिकार केवल कर्म करने में है..."
}
```

**Response (Success):**
```http
HTTP/1.1 200 OK
Content-Type: application/json

{
  "verse_id": "2-47",
  "telugu": "నీకు నీ కర్తవ్యం చేయడానికి మాత్రమే హక్కు ఉంది..."
}
```

---

## DOCUMENT APPROVAL

This Software Requirements Specification has been reviewed and approved by:

| Role | Name | Signature | Date |
|------|------|-----------|------|
| Project Manager | [Name] | _________ | ______ |
| Lead Developer | [Name] | _________ | ______ |
| QA Lead | [Name] | _________ | ______ |
| Stakeholder | [Name] | _________ | ______ |

---

**End of Document**

**Version:** 2.0
**Last Updated:** November 28, 2024
**Document Owner:** [Your Name/Team]
**Contact:** [email@example.com]

---

*This SRS document follows IEEE 830-1998 standard and serves as the definitive specification for the Gita Vani project.*
