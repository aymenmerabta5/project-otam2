# Project OTAM - Signature Verification System v2

A MATLAB-based signature verification and matching system that compares two signature images and determines whether they belong to the same person.

## Version 2 Improvements

This version includes significant improvements while maintaining 100% backward compatibility:

### ✨ New Features

- **Centralized Configuration**: All configuration parameters are now managed through `config.m`
- **Enhanced Input Validation**: Comprehensive validation with clear error messages
- **Improved Error Handling**: Better error recovery and user feedback throughout
- **Enhanced Visualization**: Redesigned layout with better colors, typography, and overlay comparison view
- **Better Console Output**: Formatted results with visual indicators and progress bars
- **Comprehensive Documentation**: All functions now include detailed help documentation

### 🔧 Code Quality Improvements

- Better function organization and naming consistency
- Enhanced error messages with specific failure points
- Improved code documentation with examples
- More robust handling of edge cases

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [How It Works](#how-it-works)
- [Script Documentation](#script-documentation)
- [Configuration](#configuration)
- [Output](#output)
- [Version 2 Changes](#version-2-changes)

---

## Overview

This system automates signature verification using image processing and pattern recognition techniques. It processes two signature images, extracts key features, and calculates a similarity score to determine if the signatures match.

**Use Cases:**
- Bank signature verification
- Document authentication
- Identity verification systems
- Forensic signature analysis

---

## Features

- Automatic image preprocessing (grayscale conversion, binarization, noise removal)
- Multiple feature extraction (geometric properties + Hu moments)
- Weighted similarity scoring
- Enhanced visual comparison output (v2)
- Configurable matching threshold
- Support for common image formats (JPG, PNG, BMP, etc.)
- Comprehensive error handling (v2)
- Centralized configuration management (v2)

---

## Requirements

- MATLAB R2018b or later
- Image Processing Toolbox

---

## Installation

1. Clone or download this repository
2. Open MATLAB
3. Navigate to the project directory:
   ```matlab
   cd D:\MyWork\Matlab\project-otam2
   ```

---

## Usage

### Basic Usage

```matlab
cd src
index  % Runs with default test images
```

### Custom Comparison

```matlab
verifySignatures('path/to/signature1.jpg', 'path/to/signature2.jpg', 70)
```

**Parameters:**
| Parameter | Type | Description |
|-----------|------|-------------|
| `imagePath1` | string | Path to the first signature image |
| `imagePath2` | string | Path to the second signature image |
| `threshold` | number | Similarity threshold (0-100). Default: 70 |

**Returns:**
| Output | Type | Description |
|--------|------|-------------|
| `isMatch` | boolean | True if signatures match |
| `similarity` | number | Overall similarity percentage (0-100) |
| `featureScores` | struct | Individual feature similarity scores |

### Example

```matlab
% Compare two signatures with 75% threshold
[isMatch, similarity, scores] = verifySignatures('sig1.png', 'sig2.png', 75);

% Display result
if isMatch
    fprintf('Signatures MATCH with %.1f%% confidence\n', similarity);
else
    fprintf('Signatures DO NOT MATCH (%.1f%% similarity)\n', similarity);
end
```

---

## Project Structure

```
project-otam2/
├── README.md                  # This documentation file
├── src/                       # Source code directory
    ├── index.m                # Entry point script
    ├── verifySignatures.m     # Main orchestration function
    ├── getConfig.m            # Configuration management (v2)
    ├── checkInputs.m           # Input validation utility (v2)
    ├── readSignature.m         # Image loading utility
    ├── prepareSignature.m      # Image preprocessing
    ├── computeFeatures.m       # Feature extraction
    ├── computeHuMoments.m      # Hu moments calculation
    ├── evaluateSimilarity.m    # Similarity computation
    ├── showResults.m           # Console output
    └── plotComparison.m        # Visual output generation
```

---

## How It Works

### Processing Pipeline

```
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  Load Images │ -> │ Preprocess   │ -> │   Extract    │
│              │    │  (clean up)  │    │   Features   │
└──────────────┘    └──────────────┘    └──────────────┘
                                               │
                                               v
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  Visualize   │ <- │   Display    │ <- │  Calculate   │
│   Results    │    │   Results    │    │  Similarity  │
└──────────────┘    └──────────────┘    └──────────────┘
```

### Step-by-Step Process

1. **Load Images** - Read signature image files and validate them
2. **Preprocess** - Convert to grayscale, binarize, resize to 200x200, remove noise, create skeleton
3. **Extract Features** - Calculate geometric properties and Hu moments
4. **Calculate Similarity** - Compare features using weighted scoring
5. **Make Decision** - Compare similarity score against threshold
6. **Display Results** - Print results to console (enhanced in v2)
7. **Visualize** - Generate comparison figure (enhanced in v2)

### Features Extracted

| Feature | Description | Weight |
|---------|-------------|--------|
| Hu Moments | 7 rotation/scale invariant shape descriptors | 50% |
| Area | Number of signature pixels | 15% |
| Eccentricity | How elongated the shape is (0=circle, 1=line) | 10% |
| Solidity | Ratio of area to convex hull area | 10% |
| Orientation | Angle of the major axis (-90 to 90 degrees) | 10% |
| Centroid | Center of mass position (x, y) | 5% |

### Why Hu Moments?

Hu moments are mathematical values that remain constant regardless of:
- **Translation** - Moving the signature
- **Rotation** - Rotating the signature
- **Scale** - Making the signature bigger or smaller

This makes them ideal for signature comparison since people rarely sign exactly the same way twice.

---

## Script Documentation

### index.m

**Purpose:** Entry point script to run the signature comparison.

**What it does:**
- Calls `verifySignatures()` with default test images
- Uses 80% similarity threshold
- Enhanced error handling (v2)

---

### verifySignatures.m

**Purpose:** Main orchestration function that controls the entire verification pipeline.

**Signature:**
```matlab
function [decision, similarity, features1, features2] = verifySignatures(path1, path2, threshold)
```

**Parameters:**
- `path1` - Path to first signature image (optional, default: 'signature1.jpg')
- `path2` - Path to second signature image (optional, default: 'signature2.jpg')
- `threshold` - Minimum similarity percentage for a match (default: 70)

**What it does:**
1. Validates inputs using `checkInputs()` (v2)
2. Loads configuration from `getConfig.m` (v2)
3. Loads both signature images
4. Preprocesses both images
5. Extracts features from both
6. Calculates similarity score
7. Displays text results (enhanced in v2)
8. Creates visualization (enhanced in v2)
9. Returns match decision and scores

**v2 Improvements:**
- Uses centralized configuration
- Comprehensive input validation
- Enhanced error handling with try-catch blocks
- Better error messages

---

### getConfig.m (v2)

**Purpose:** Centralized configuration management.

**Signature:**
```matlab
function config = getConfig(matchThreshold)
```

**Returns configuration struct with:**
- `imageSize` - Target image dimensions [200, 200]
- `noiseThreshold` - Minimum pixel area to keep (50)
- `matchThreshold` - Similarity threshold for match
- `weights` - Feature weights struct

**Example:**
```matlab
cfg = getConfig();        % Default config
cfg = getConfig(75);      % Custom threshold
```

---

### checkInputs.m (v2)

**Purpose:** Validate inputs for signature comparison.

**Signature:**
```matlab
function checkInputs(imagePath1, imagePath2, threshold)
```

**Validates:**
- Image file existence
- Threshold range (0-100)
- Input types

**Throws error if validation fails.**

---

### readSignature.m

**Purpose:** Safely load a signature image from file.

**v2 Improvements:**
- Enhanced error messages
- Better validation of image data
- More specific error handling

---

### prepareSignature.m

**Purpose:** Clean and standardize signature images for comparison.

**v2 Improvements:**
- Enhanced error handling with try-catch blocks
- Better validation of input image
- Graceful handling of optional operations (noise removal, hole filling)

---

### computeFeatures.m

**Purpose:** Extract measurable properties from a preprocessed signature.

**Features extracted:**
- Area, Centroid, Eccentricity, Solidity, Orientation
- Perimeter, Extent
- Hu Moments (7 values)

---

### computeHuMoments.m

**Purpose:** Calculate the 7 Hu invariant moments for a binary image.

**Mathematical basis:** Based on Hu's 1962 paper "Visual Pattern Recognition by Moment Invariants"

---

### evaluateSimilarity.m

**Purpose:** Compare features from two signatures and compute similarity score.

**Comparison methods:**
- Hu Moments: Log-scale comparison
- Area: Ratio-based
- Eccentricity/Solidity: Direct difference
- Orientation: Normalized by 180 degrees
- Centroid: Euclidean distance normalized by diagonal

---

### showResults.m

**Purpose:** Print comparison results to the MATLAB console.

**v2 Improvements:**
- Enhanced formatting with box-drawing characters
- Visual progress bars for feature similarities
- Margin calculation (difference from threshold)
- Better organized output sections

**Output format:**
```
╔═══════════════════════════════════════════════════════════╗
║   Signature Verification System v2 - Results              ║
╚═══════════════════════════════════════════════════════════╝

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  OVERALL RESULT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Decision:        ✓ [MATCH]
  Confidence:      85.30%
  Threshold:        70%
  Margin:          +15.30% (above threshold)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  FEATURE SIMILARITY BREAKDOWN
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Hu Moments        92.10%  ████████████████████████████░░░░
  Area              78.50%  ██████████████████████░░░░░░░░░░
  ...
```

---

### plotComparison.m

**Purpose:** Create a visual figure showing the comparison results.

**v2 Improvements:**
- Enhanced figure layout with better spacing
- Side-by-side overlay comparison view
- Improved color schemes and typography
- Gradient colors for feature bars
- Enhanced decision panel with shadow effects
- Better titles and annotations

**Figure layout:**
- Binary signatures (top left)
- Skeleton images (bottom left)
- Side-by-side comparison overlay (top right)
- Feature similarity bar chart (center right)
- Color-coded decision panel (bottom right)

---

## Configuration

### Using getConfig.m (v2)

```matlab
% Get default configuration
cfg = getConfig();

% Get configuration with custom threshold
cfg = getConfig(75);

% Modify configuration
cfg.imageSize = [300, 300];
cfg.noiseThreshold = 100;
```

### Adjusting the Match Threshold

```matlab
% Stricter matching (fewer false positives)
verifySignatures('sig1.jpg', 'sig2.jpg', 85);

% Looser matching (fewer false negatives)
verifySignatures('sig1.jpg', 'sig2.jpg', 60);
```

### Modifying Feature Weights

Edit `getConfig.m` to adjust how much each feature contributes:

```matlab
config.weights.huMoments = 0.50;    % Most important (shape)
config.weights.area = 0.15;          % Size matters
config.weights.eccentricity = 0.10;  % Elongation
config.weights.solidity = 0.10;     % Compactness
config.weights.orientation = 0.10;   % Angle
config.weights.centroid = 0.05;      % Position (least important)
```

**Note:** Weights should sum to 1.0

---

## Output

### Console Output (v2)

The system prints enhanced results including:
- Overall similarity percentage
- Match/No Match decision with visual indicator
- Margin above/below threshold
- Individual feature breakdown with progress bars

### Visual Output (v2)

A MATLAB figure window displays:
- Both signatures as binary images
- Both signatures as skeletons
- Side-by-side overlay comparison
- Enhanced bar chart comparing all features with gradient colors
- Color-coded result panel (green=match, red=no match) with shadow effects

### Programmatic Output

```matlab
[decision, similarity, features1, features2] = verifySignatures('sig1.jpg', 'sig2.jpg', 70);

% decision: 'MATCH' or 'NO MATCH'
% similarity: 0-100 percentage
% features1, features2: structs with individual feature scores
```

---

## Version 2 Changes

### New Files

- **`config.m`**: Centralized configuration management
- **`checkInputs.m`**: Input validation utility

### Enhanced Files

- **`verifySignatures.m`**: 
  - Uses centralized config
  - Enhanced error handling
  - Input validation
  
- **`plotComparison.m`**:
  - Redesigned layout
  - Overlay comparison view
  - Enhanced colors and typography
  
- **`showResults.m`**:
  - Enhanced formatting
  - Visual progress bars
  - Margin calculation
  
- **`readSignature.m`**:
  - Better error messages
  - Enhanced validation
  
- **`prepareSignature.m`**:
  - Improved error handling
  - Better validation

- **`index.m`**:
  - Enhanced error handling
  - Better user feedback

### Backward Compatibility

All changes maintain 100% backward compatibility. Existing function calls work exactly as before with the same inputs and outputs. The improvements are internal enhancements.

---

## Troubleshooting

### Common Issues

**"File not found" error**
- Verify the image path is correct
- Use absolute paths or ensure you're in the right directory
- Check file permissions

**Poor matching results**
- Try adjusting the threshold
- Ensure images are clear and well-lit
- Check that signatures are centered in the image

**"Image Processing Toolbox required" error**
- Install the Image Processing Toolbox from MATLAB Add-Ons

**Input validation errors (v2)**
- Check that image paths are valid strings
- Ensure threshold is between 0 and 100
- Verify image files exist before calling functions

---

## License

This project is for educational purposes.

---

## References

- Hu, M.K. (1962). "Visual Pattern Recognition by Moment Invariants"
- MATLAB Image Processing Toolbox Documentation
