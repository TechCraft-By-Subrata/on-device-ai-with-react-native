# Course Curriculum

Course Title: On-Device AI with React Native: From AI Basics to Gemma 4 Inference
Course Sub-Title: Learn AI fundamentals, understand models and inference, and run Gemma 4 E2B directly on a mobile device.

This course teaches **AI concepts only to the depth required to build and understand the React Native app**. It should stay beginner-focused. Beginners do not need transformer mathematics first. They need a clear mental model, followed by a working implementation.

A good course promises:

> Build a React Native app that runs Gemma 4 E2B directly on the device, understand how an AI model processes a prompt, and measure real inference performance.

Gemma 4 E2B is suitable for this teaching approach because it is part of Google’s smaller, edge-oriented Gemma 4 lineup and supports text, image, and audio input with text output. Google DeepMind also positions Gemma 4 E2B and E4B as efficient open models for mobile and IoT devices, which makes E2B a strong fit for a beginner on-device React Native course.

The implementation track for this course should use the custom `react-native-gemma` package from the RNMastery package workspace.

That package should be presented as the primary React Native integration surface for the course.

At the course level, students should understand `react-native-gemma` as the package that gives the app:

* model download and storage checks
* model file lifecycle management
* model availability/status checks
* on-device text generation through a simple React Native API

The course does not need to teach the package internals in depth. It should teach how to use the package correctly inside a beginner-friendly app.

## Chapter series

The series alternates short theory lessons with practical app milestones so learners understand a concept and then immediately use it.

| Chapter | Type | Outcome |
|---|---|---|
| [Build the Chat Screen](https://techcraft-by-subrata.github.io/on-device-ai-with-react-native/book/01-build-mock-chat-ui.html) | Practical | Build the custom chat UI and connect it to mocked responses. |
| [AI and Generative AI Fundamentals](https://techcraft-by-subrata.github.io/on-device-ai-with-react-native/book/02-ai-generative-ai-fundamentals.html) | Theory | Understand the difference between the app, model, prompt, inference, and output. |
| Prepare the Mobile AI Project | Practical | Structure the two-screen app and add model-status placeholders. |
| Language Models, Tokens, and Quantization | Theory | Learn the vocabulary needed to work with an on-device model. |
| Build the Model Management Screen | Practical | Download, check, load, and remove the model. |
| How On-Device Inference Works | Theory | Understand the mobile inference stack and its constraints. |
| Replace the Mock with Gemma | Practical | Generate the first real response entirely on the device. |
| Streaming, Context, and Performance | Theory | Understand progressive output, conversation context, and useful metrics. |
| Stream and Measure Responses | Practical | Add streaming, cancellation, latency, and tokens-per-second reporting. |
| Prompting and Responsible AI | Theory | Write better prompts and understand small-model limitations. |
| Finish the Offline AI Assistant | Practical | Add controls, diagnostics, recovery states, and final polish. |

Links will be added to this table as each chapter is published.

# Module 1: What are AI, machine learning and generative AI?

## 1.1 Goal

Remove the confusion around commonly used AI terms.

## 1.2 Lessons

1. **Artificial intelligence in simple language**

   * AI as software that performs tasks requiring some form of intelligence
   * Traditional rule-based software versus AI-based software
   * Examples:

     * calculator
     * recommendation system
     * image classifier
     * chatbot

2. **AI versus machine learning**

   * AI is the larger field
   * Machine learning is one way of building AI
   * A machine-learning system learns patterns from examples

3. **Traditional machine learning versus generative AI**

   * Classification predicts a category
   * Regression predicts a value
   * Generative AI creates new output
   * Text generation, image generation, speech and code

4. **What is an AI model?**

   * A model is not the complete application
   * It is a learned mathematical system
   * The React Native app provides the UI, storage and controls
   * The model produces predictions

## 1.3 Beginner analogy

```text
Training = studying many examples

Model = what was learned

Prompt = the question

Inference = using what was learned to answer
```

## 1.4 Demo

Compare:

```ts
function getResponse(input: string) {
  if (input === 'hello') {
    return 'Hi';
  }

  return 'I do not understand';
}
```

with a model that can respond to many differently worded requests.

---

# Module 2: What is a language model?

### 2.1 Goal

Explain what Gemma is before discussing integration.

### 2.2 Lessons

1. **What is a language model?**

   * Software trained to recognise patterns in language
   * Predicts likely continuations
   * Generates one piece of text at a time

2. **What does LLM mean?**

   * Large Language Model
   * “Large” refers broadly to training data, model capacity and computation
   * A smaller on-device model may still be called an LLM

3. **What does multimodal mean?**

   * A model can accept more than one type of input
   * Text, image, audio or video
   * Output may still be text

4. **Gemini versus Gemma**

   * Gemini is Google’s hosted proprietary model family
   * Gemma is Google’s open-weight model family
   * Open weight does not mean the model is tiny or unrestricted in every possible way

5. **What is Gemma 4 E2B?**

   * A smaller Gemma 4 variant intended for resource-constrained use
   * Instruction-tuned variants are designed to follow user instructions
   * Explain `E2B`, `IT`, and `Thinking` separately

Google describes Gemma as a family of lightweight open models and Gemma 4 as supporting advanced reasoning and multimodal inputs. ([Google AI for Developers][2])

### 2.3 Practical exercise

Ask students to classify these as model, application, prompt or output:

```text
Gemma 4 E2B
“Summarise this paragraph”
The React Native chat screen
The generated summary
```

---

# Module 3: The essential AI vocabulary

This should be one of the most important modules.

## 3.1 Token

A token is a unit of text processed by the model.

It is not always:

* one word
* one character
* one sentence

For example:

```text
React Native is powerful
```

may be split conceptually into pieces such as:

```text
React | Native | is | power | ful
```

The exact split depends on the tokenizer.

### 3.1.1 Explain why tokens matter

* prompt length is measured in tokens
* generated output is measured in tokens
* memory and processing time depend partly on token count
* the model generates output token by token

### 3.1.2 Classroom activity

Show several sentences and ask students to guess which one probably uses more tokens.

---

## 3.2 Tokenizer

The tokenizer converts text into numerical token IDs.

```text
"Hello React Native"
        ↓ tokenizer
[1841, 9320, 14427]
```

The model does not directly read words as humans do. It operates on numerical representations.

Also explain **detokenization**:

```text
[1841, 9320, 14427]
        ↓ detokenizer
"Hello React Native"
```

---

## 3.3 Parameter

A parameter is a learned numerical value inside the model.

You can describe it as a tiny adjustable setting.

```text
Training changes billions of small numerical settings.

Those settings collectively store learned patterns.
```

Avoid saying that one parameter stores one fact. Knowledge is distributed across many parameters.

---

## 3.4 Weight

For a beginner course, explain that **weight is a type of model parameter**.

In everyday AI discussion, people often use *weights* and *parameters* almost interchangeably.

A useful distinction:

```text
Parameter = any learned numerical setting

Weight = a learned value used to influence a calculation
```

The downloadable model file contains these learned weights.

---

## 3.5 Model size

Explain three different meanings that beginners often mix up:

```text
2B parameters
Model file size on disk
Memory required while running
```

These are related but not identical.

A model can have approximately two billion parameters, but its file size depends on how each parameter is stored.

---

## 3.6 Precision

Explain:

* FP32
* FP16
* INT8
* INT4

Use a simple analogy:

```text
32-bit value = storing a number with more detail
4-bit value  = storing a rougher, compressed version
```

Lower precision can reduce:

* model file size
* memory usage
* computational cost

But it may affect accuracy or output quality.

---

## 3.7 Quantization

Quantization converts model weights into a lower-precision representation.

```text
Original model weights
        ↓ quantization
Smaller and more device-friendly weights
```

Explain that quantization is not ZIP compression. The model still performs calculations using the transformed numerical representation.

---

## 3.8 Context window

The context window is the maximum amount of tokenised information the model can consider during a request.

It may include:

* system instructions
* chat history
* current user prompt
* documents or retrieved text
* generated output, depending on the runtime

Use the whiteboard analogy:

> The context window is the model’s working whiteboard. When it becomes full, old material must be removed, summarised or replaced.

Gemma 4 supports context windows of up to 256K tokens at the model-family level, but an actual mobile deployment may use lower limits because of runtime and memory constraints. ([Google AI for Developers][1])

---

## 3.9 Prompt

A prompt is the input supplied to the model.

Teach that a prompt can contain:

* instruction
* context
* user data
* examples
* expected output format
* constraints

---

## 3.10 Inference

Inference means running a trained model to obtain an output.

```text
Prompt
  ↓
Tokenization
  ↓
Model computation
  ↓
Generated tokens
  ↓
Visible response
```

Important distinction:

```text
Training changes the model.

Inference uses the model.
```

The course app performs inference. It does not train Gemma.

---

## 3.11 Latency

Latency is how long the user waits.

Teach two useful measurements:

### 3.11.1 Time to first token

Time from pressing **Send** until the first generated token appears.

### 3.11.2 Total generation time

Time from pressing **Send** until the complete response is produced.

---

## 3.12 Tokens per second

Tokens per second measures generation speed.

```text
Generated tokens ÷ generation time
```

Example:

```text
60 generated tokens in 12 seconds
= 5 tokens per second
```

Explain that higher tokens per second generally feels faster, but response quality also matters.

---

## 3.13 Throughput

For a beginner mobile course, distinguish it briefly from latency:

* **Latency:** how long one request takes
* **Throughput:** how much work the system completes over time

Throughput matters more in servers handling many users. On a phone, latency and battery impact are usually more noticeable.

---

## 3.14 Temperature

Temperature influences output randomness.

* Lower temperature: more predictable
* Higher temperature: more varied
* It does not make the model literally smarter

---

## 3.15 Hallucination

A hallucination is a confident-looking response that is unsupported, fabricated or incorrect.

Explain:

> The model generates likely text. It does not automatically verify every statement against reality.

---

# Module 4: How text generation works

### 4.1 Goal

Give students a correct mental model without heavy mathematics.

### 4.2 Lessons

1. User writes a prompt
2. Tokenizer converts text to token IDs
3. Token IDs are transformed into numerical representations
4. Transformer layers process the sequence
5. Model produces probabilities for the next token
6. A decoding strategy selects a token
7. The token is appended
8. The process repeats

```text
Prompt: "React Native is"

Possible next-token probabilities:

powerful   35%
a          25%
used       15%
designed    8%
other      17%
```

The selected token becomes part of the next input:

```text
React Native is powerful
```

Then the model predicts again.

### 4.3 Explain without overclaiming

Do not teach:

> The model searches its database and retrieves the answer.

Teach:

> The model performs numerical calculations using learned language patterns and predicts the next token repeatedly.

### 4.4 Optional visual lesson

A step-by-step animation showing tokens appearing one by one would work very well here.

---

# Module 5: Training, fine-tuning and inference

### 5.0.1 Goal

Prevent learners from confusing model integration with model creation.

## 5.1 Training

* Starts with a model architecture
* Uses huge datasets
* Adjusts model parameters
* Requires substantial computation
* Produces learned weights

## 5.2 Fine-tuning

* Starts with an already trained model
* Further adjusts it for a task or domain
* Can improve style or task performance
* Still requires a training pipeline

## 5.3 Inference

* Loads existing weights
* Accepts an input
* Produces an output
* This is what the mobile app performs

Google describes fine-tuning as modifying model behaviour for a specific task or domain by changing its weights. ([Google AI for Developers][3])

### 5.3.1 Comparison

| Process            | Changes weights? | Used in course app? |
| ------------------ | ---------------: | ------------------: |
| Pre-training       |              Yes |                  No |
| Fine-tuning        |              Yes |                  No |
| Inference          |               No |                 Yes |
| Prompt engineering |               No |                 Yes |

---

# Module 6: Cloud AI versus on-device AI

### 6.0.1 Goal

Explain why the model is being run inside a React Native app.

## 6.1 Cloud inference

```text
React Native app
      ↓ internet
Cloud API
      ↓
Large hosted model
      ↓
Response
```

## 6.2 On-device inference

```text
React Native app
      ↓
Model stored on phone
      ↓
Local inference runtime
      ↓
Response
```

## 6.3 Compare them

| Concern                | Cloud model       | On-device model               |
| ---------------------- | ----------------- | ----------------------------- |
| Internet               | Usually required  | Can work offline              |
| Data movement          | Sent to a server  | Can remain on device          |
| Model capability       | Often larger      | Usually smaller               |
| API cost               | Often usage-based | No per-request cloud fee      |
| Initial app/model size | Smaller           | Larger                        |
| Device load            | Low               | CPU/GPU/NPU usage             |
| Battery impact         | Lower locally     | Can be significant            |
| Updates                | Server controlled | App/model update required     |
| Latency                | Includes network  | No network, but local compute |

Efficient on-device inference runtimes are designed to execute models on edge devices such as phones and embedded systems.

### 6.3.1 Important teaching point

On-device does not automatically mean:

* instant
* perfectly private
* free of security risks
* suitable for every phone

The app may still log prompts, synchronise data or use analytics unless deliberately designed not to.

---

# Module 7: Understanding the mobile AI stack

### 7.1 Goal

Show every layer between the React Native UI and the model.

```text
React Native UI
      ↓
React hook or service
      ↓
react-native-gemma
      ↓
Native bridge / New Architecture integration
      ↓
Device CPU, GPU or accelerator
      ↓
Gemma 4 E2B model weights
```

### 7.2 Explain the responsibilities

**React Native app**

* prompt input
* response display
* download UI
* progress UI
* cancellation
* settings

**react-native-gemma**

* JavaScript-facing model APIs used by the app
* model resource handling
* inference lifecycle
* text generation entry point for the app
* the primary package students work with in the course

**Native inference layer**

* loads and executes the model
* runs native operators
* uses supported device hardware

**Gemma model**

* contains architecture and trained weights
* produces token probabilities

The course should explain that `react-native-gemma` is the app-facing package students use throughout the implementation. In practice, students should use it to check storage, download the model, confirm the model file exists locally, and call the text-generation API. Internal runtime details should stay secondary unless they are needed for architecture understanding or debugging.

---

# Module 8: Project planning and device requirements

### 8.1 Lessons

1. Decide whether to use:

   * Expo development build
   * bare React Native

2. Confirm:

   * New Architecture support
   * package version compatibility
   * iOS deployment target
   * Android SDK requirements
   * physical device availability
   * free device storage

3. Explain why Expo Go is generally not sufficient for arbitrary native AI libraries such as `react-native-gemma`.

4. Explain simulator versus physical device:

   * simulator is useful for UI development
   * physical device gives meaningful inference, thermal and memory results

The course setup should validate that the custom `react-native-gemma` package works with the selected React Native project structure, React Native’s New Architecture, and the required model resource setup.

### 8.2 Deliverable

A device-readiness checklist.

---

# Module 9: Create the React Native project

### 9.1 Lessons

1. Create the application
2. Enable or confirm New Architecture
3. Install the custom `react-native-gemma` package
4. Install or configure any required model resource integration
5. Initialise `react-native-gemma` and verify its native module is available
6. Build iOS
7. Build Android
8. Verify the native setup before adding the model

The current setup should document exactly how `react-native-gemma` is initialised, how it locates or downloads model resources, and how the app calls its text-generation API. Because library APIs can change, pin course versions and provide a tested starter repository.

### 9.2 Teaching strategy

Do not introduce the model in the same lesson as complex native setup. First prove that the app builds correctly.

---

# Module 10: Model acquisition and lifecycle

### 10.1 Goal

Teach that model files are product resources, not ordinary JavaScript dependencies.

### 10.2 Lessons

1. Where model weights come from
2. Model licensing and acceptance
3. Pre-trained versus instruction-tuned checkpoints
4. Runtime-compatible model formats
5. Downloading versus bundling
6. File size and storage
7. Download progress
8. Integrity verification
9. Versioning
10. Removing and re-downloading a model

### 10.3 Suggested app states

```ts
type ModelStatus =
  | 'not-downloaded'
  | 'downloading'
  | 'downloaded'
  | 'loading'
  | 'ready'
  | 'generating'
  | 'error';
```

### 10.4 UX lessons

The user should always know:

* whether the model exists locally
* how large the download is
* whether loading is in progress
* whether inference is available
* why an error occurred

---

# Module 11: Load Gemma 4 E2B

### 11.1 Lessons

1. Select the compatible Gemma resource
2. Start the model load
3. Display load progress
4. Handle loading errors
5. Keep the model instance alive appropriately
6. Avoid loading the model repeatedly
7. Release resources when appropriate

### 11.2 Explain two different operations

```text
Download model
```

means copying model files to the device.

```text
Load model
```

means preparing model data in memory so it can execute.

This distinction is essential for beginners.

### 11.3 Practical exercise

Log:

```text
Download started
Download completed
Model loading started
Model ready
```

Then inspect the difference in timings.

---

# Module 12: Build the first inference screen

### 12.1 Minimum interface

* prompt text input
* Generate button
* response area
* loading indicator
* Clear button
* error message

### 12.2 Flow

```text
User enters prompt
      ↓
Validate input
      ↓
Check model readiness
      ↓
Start inference
      ↓
Receive generated output
      ↓
Render response
```

### 12.3 Suggested first prompts

```text
Explain React Native in one sentence.

Create three names for a fitness app.

Convert this sentence into a professional tone.

Write a JavaScript function that adds two numbers.
```

### 12.4 Avoid initially

* chat history
* image input
* audio input
* tools
* RAG
* agents

The first success should be one prompt producing one answer.

At this stage, students should call the text-generation API exposed by `react-native-gemma` rather than building custom native inference plumbing themselves.

---

# Module 13: Streaming token output

### 13.1 Goal

Show inference happening visibly.

### 13.2 Lessons

1. Non-streamed response
2. Streamed response
3. Updating the UI incrementally
4. Avoiding excessive React renders
5. Auto-scrolling
6. Cancellation
7. Handling partial output

### 13.3 Mental model

```text
The model does not usually create the entire paragraph at once.

It generates tokens progressively.
```

### 13.4 Important React Native topic

Do not call `setState` inefficiently for every tiny update without considering render cost. Buffering a few tokens or using a controlled update interval may create smoother UI.

---

# Module 14: Measure inference performance

This should be a highly practical module.

### 14.1 Metrics

1. Model download size
2. Model load time
3. Prompt token count
4. Generated token count
5. Time to first token
6. Total generation time
7. Tokens per second
8. Peak memory, where available
9. Battery consumption
10. Device temperature or throttling observations

### 14.2 Example result card

```text
Model: Gemma 4 E2B
Device: iPhone / Android model
Prompt tokens: 42
Output tokens: 96
Time to first token: 1.8 s
Generation speed: 7.4 tokens/s
Total time: 14.7 s
```

### 14.3 Teach warm and cold runs

**Cold run**

* model not yet loaded
* includes loading or initialisation overhead

**Warm run**

* model already in memory
* better reflects repeated inference

### 14.4 Experiment

Run the same prompt:

* immediately after launch
* after model warm-up
* with short output
* with long output
* with short context
* with long context

---

# Module 15: Generation controls

### 15.1 Lessons

1. Maximum output tokens
2. Temperature
3. Top-k
4. Top-p
5. Repetition penalty
6. Stop sequences
7. Seed, if supported
8. Thinking budget or reasoning controls, if supported by the selected runtime build

### 15.2 Beginner-friendly demonstrations

Use the same prompt with:

```text
Temperature: 0.1
Temperature: 0.7
Temperature: 1.2
```

Then compare:

* consistency
* creativity
* factual reliability
* repetition

Do not teach that one configuration is universally best.

---

# Module 16: Prompt engineering for small on-device models

### 16.1 Goal

Set realistic expectations for E2B.

### 16.2 Lessons

1. Give a clear role
2. State the task
3. Provide necessary context
4. Add constraints
5. Specify output format
6. Give one or two examples
7. Keep irrelevant context out
8. Break complex work into smaller steps

### 16.3 Weak prompt

```text
Tell me about React Native.
```

### 16.4 Better prompt

```text
You are teaching a beginner mobile developer.

Explain React Native in fewer than 120 words.

Include:
- what it is
- how it differs from React for the web
- one practical use case

Use simple language and no code.
```

### 16.5 Small-model lesson

A smaller model often benefits more from:

* explicit instructions
* bounded tasks
* structured output
* shorter context
* examples

---

# Module 17: Build a proper chat experience

### 17.1 Lessons

1. Message data structure
2. System prompt
3. User and assistant roles
4. Conversation history
5. Prompt templates
6. Context-window management
7. Clearing a conversation
8. Saving chat locally
9. Preventing duplicate requests
10. Cancelling generation

### 17.2 Suggested data model

```ts
type ChatMessage = {
  id: string;
  role: 'system' | 'user' | 'assistant';
  content: string;
  createdAt: number;
};
```

### 17.3 Context lesson

Do not continuously append unlimited chat history.

Teach strategies:

* keep the latest messages
* trim older messages
* summarise older context
* start a new session

---

# Module 18: Errors and debugging

### 18.1 Common errors

* model file not found
* download interrupted
* insufficient storage
* insufficient memory
* incompatible model format
* model not ready
* native build failure
* unsupported device
* generation cancelled
* app killed while loading
* corrupted model resource

### 18.2 Debugging layers

```text
UI problem?
React state problem?
Library API problem?
Native integration problem?
Model resource problem?
Device resource limitation?
```

### 18.3 Add a diagnostics screen

Show:

* app version
* React Native version
* library version
* platform
* device
* model version
* model status
* available storage, where accessible
* last error

---

# Module 19: Performance and mobile constraints

### 19.1 Lessons

1. Why inference consumes memory
2. Why phones heat up
3. Thermal throttling
4. Battery impact
5. Backgrounding behaviour
6. App lifecycle
7. Memory pressure
8. Long prompt costs
9. Long output costs
10. Device-to-device variation

### 19.2 Explain KV cache simply

During generation, the model stores useful information from earlier tokens so it does not recompute everything from zero.

```text
More context
   ↓
Larger working memory
   ↓
More memory pressure
```

You can introduce the name **KV cache** without teaching matrix mathematics.

### 19.3 Optimisation decisions

* reduce maximum output
* reduce retained context
* use an appropriate quantisation
* avoid simultaneous inference
* load only when needed
* unload during prolonged inactivity, depending on UX
* test on lower-end hardware

On-device inference must account for power limits and thermal throttling, not only raw model speed.

---

# Module 20: Privacy, security and responsible AI

### 20.1 Lessons

1. On-device privacy benefits
2. Sensitive prompt handling
3. Local logs
4. Analytics leakage
5. Screenshots and clipboard
6. Model-file integrity
7. Secure download URLs
8. User consent
9. Harmful or unsafe outputs
10. Hallucinations
11. Human review
12. Clear limitations

### 20.2 Important principle

```text
On-device inference reduces data transfer.

It does not automatically make the entire application private.
```

### 20.3 Student exercise

Audit the application for every place where prompt or response data could leave the device.

---

# Module 21: Add a practical use case

Instead of ending with a generic chatbot, build one focused feature.

For beginners, I recommend an **Offline React Native Learning Assistant**.

### 21.1 Features

* explain a React Native term
* simplify an error message
* generate a small code example
* convert an explanation into beginner language
* create interview questions
* work without internet

### 21.2 Guardrails

* state that generated code needs review
* limit response length
* ask for a focused task
* avoid presenting generated answers as guaranteed facts

---

# Module 22: Final project

## 22.1 Project: Offline AI Assistant with Gemma 4 E2B

### 22.1.1 Required features

* model download screen
* progress and model status
* model loading
* prompt input
* streamed response
* stop generation
* generation settings
* chat history
* clear conversation
* performance metrics
* offline indicator
* error handling
* privacy notice
