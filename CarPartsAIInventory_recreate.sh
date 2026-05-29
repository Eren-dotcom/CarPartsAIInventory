#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="CarPartsAIInventory"
mkdir -p "$PROJECT_DIR"
cd "$PROJECT_DIR"

cat > '.gitignore' <<'EOF'
*.iml
.gradle/
local.properties
.idea/
captures/
.externalNativeBuild/
.cxx/
build/
**/build/
*.apk
*.aab
EOF

cat > 'CATALOG_IMPORT_GUIDE.md' <<'EOF'
# Massive Indian Catalog Import Guide

This project now includes a **Room-based offline catalog architecture** designed for a large Indian passenger-car spare-parts catalog.

## What is built

- Brand master table
- Vehicle master table
- Part master table
- Part full-text search (FTS4) table
- Fitment mapping table
- Sync/import event log table
- CSV import pipeline
- JSON import pipeline
- Sample Indian seed catalog generator
- Sync-capable endpoint flow
- Paged search results for large catalogs
- Vehicle-fitment filter UI

## Supported import fields

### Core fields
- brand
- model
- variant
- yearStart
- yearEnd
- fuelType
- engineCode
- bodyType
- transmission
- partNumber
- partName
- category
- oemOrAftermarket
- supplier
- mrp
- stock
- warrantyMonths
- fitmentNotes
- alternatePartNumbers
- hsnCode
- gstRate
- imageUrl
- syncSource

## Included templates

Inside `app/src/main/assets/catalog_templates/`:

- `indian_spares_catalog_template.csv`
- `indian_vehicle_catalog_template.csv`
- `seed_catalog_manifest.json`

## In-app flow

Open the **Catalog** tab.

You can:
- seed a sample Indian catalog
- import a CSV file
- import a JSON file
- test sync readiness or call a live endpoint
- clear the offline catalog
- search catalog with FTS
- filter by make/model/fuel/category
- browse paged results

## Current goal of Option B + Phase C

This stage is **catalog-ready architecture + advanced search UI**, not proprietary data bundling.

That means:
- the app is now ready for massive import
- the schema is designed for scale
- paging and search are ready
- sync logging is ready
- later you can connect supplier APIs or licensed data feeds

## Best next step

When you get access to real source data, use one of these:

1. Licensed API catalog
2. Supplier CSV/Excel export
3. Internal ERP export
4. Normalized JSON feed

## Recommended next upgrade

- image-rich product media cache
- WorkManager background sync
- delta sync / update strategy
- Room FTS ranking refinements
- supersession graph and alternates explorer
- diagram + image viewer for OEM assemblies
EOF

cat > 'FINAL_STABILIZATION_REPORT.md' <<'EOF'
# Final Stabilization Report

## What was stabilized in this pass

- Added **Live CameraX continuous scanner** for professional workshop scanning
- Improved scanner workflow with **Inventory mode** and **Catalogue mode**
- Added automatic **scan-to-catalog handoff**
- Improved visual separation between **Local Inventory** and **Master Catalogue**
- Added richer theme and better visual hierarchy
- Added image-ready catalog result cards with **Coil** support
- Centralized top-level tab state inside `MainViewModel` for cleaner navigation flow
- Kept offline import, FTS search, paging, and sync-ready catalog architecture intact

## Current practical status

### Strong prototype / advanced starter
The app is now a stronger development build for Android Studio with:
- inventory workflow
- live scanning workflow
- invoice OCR workflow
- catalog import workflow
- FTS search workflow
- clearer UX separation

### Still recommended before production release
- build and run inside Android Studio on real device
- test CameraX lifecycle on multiple phones
- test Room migrations after future schema changes
- test remote endpoint responses with real supplier data
- replace placeholders with actual images/diagrams
- do release build checks and Play Store prep

## Suggested next release-hardening pass

1. compile verification on local Android Studio
2. real device QA
3. crash/error handling polish
4. navigation animation polish
5. WorkManager sync jobs
6. image cache and diagram viewer
EOF

cat > 'IMPLEMENTATION_STATUS.md' <<'EOF'
# Implementation Status

## Built now

- Release build-type and network hardening
- Network security config and cleartext disabled
- Debug StrictMode via application class
- Premium refreshed UI theme and visual dashboard/catalog cards
- Clear separation between **Local Inventory** and **Master Catalogue** workflows
- Dashboard with stock, scan, job, invoice, and vehicle snapshot
- Inventory screen with natural search
- Voice search trigger
- QR + barcode scan using ML Kit barcode scanning
- **Live CameraX continuous scanner panel**
- Scanner workflow switch for **Inventory mode** and **Catalogue mode**
- Local product lookup from scanned code
- Remote product lookup hook from scanned code
- Scan history list
- Add stock / sell / create invoice line actions from scanned product
- Import remote lookup result as a new part
- OCR image import via ML Kit
- Manual / WhatsApp invoice paste
- Offline invoice parser
- Save parsed invoice into stock
- Offline assistant replies
- Optional cloud AI connector hooks
- VIN helper
- Persistent in-memory garage list
- Service jobs and quote generation
- Supplier comparison insights
- Duplicate part detection
- Counterfeit warning heuristics
- Dead stock and low stock insights
- Warranty fields
- Exploded diagram module placeholder
- Room-based offline catalog database
- Brand / vehicle / part / fitment schema
- Catalog sync-event logging
- CSV importer for large catalog files
- JSON importer for large catalog files
- Sample Indian seed catalog generator
- Catalog sync-ready settings and basic endpoint sync flow
- Phase C: Room FTS search index
- Phase C: paged catalog browsing with Paging 3
- Phase C: vehicle-fitment filter UI
- Phase C: premium catalog search cards and hero graphics
- **Image-ready catalog cards with Coil support**

## Hook / starter implementations

- Gemini cloud call
- OpenRouter cloud call
- Remote product lookup endpoint integration
- REST catalog sync concept
- JSON streaming ingestion concept
- Catalog endpoint sync readiness

## Planned next if you want another pass

- shared element transitions and advanced motion polish
- PDF text extraction
- Real diagram image assets
- Authentication and sync backend
- Full offline model bundle with MediaPipe / Gemma
- WorkManager scheduled sync for suppliers
- Delta sync / conflict rules / supersession chains
- true image-rich product gallery and diagram browser
- offline cached thumbnails and image zoom viewer

## Why some items are marked as hooks

A few features need one of these to become fully production ready:
- your real supplier catalog or licensed API
- your real sync endpoint and API keys
- PDF libraries
- camera testing on a real device
- database migration and app-specific business rules
EOF

cat > 'README.md' <<'EOF'
# Car Parts AI Inventory

A native Android app starter built in **Kotlin + Jetpack Compose** for a car parts inventory and catalog workflow.

## What is included

- More premium refreshed UI theme and visual cards
- Separate **Local Inventory** and **Master Catalogue** workspaces inside the app
- Inventory dashboard
- Natural language part search
- Voice search launcher
- QR + barcode scan flow
- **Live CameraX continuous scanner**
- Local product lookup after scan
- Optional remote product lookup after scan
- Scan history
- Inventory actions after scan
  - add stock
  - sell one unit
  - create invoice line
  - import remote product as new part
- Supplier comparison for scanned part
- Duplicate warning for scanned part
- Linked service jobs for scanned part
- Manual + OCR invoice ingestion
- WhatsApp text invoice import
- Offline parser for invoice fields
- Offline local assistant logic
- Optional cloud AI fallback (Gemini or OpenRouter)
- VIN decoder helper and garage memory
- Service job hub
- Quote generator
- Supplier price comparison dashboard
- Duplicate part detection
- Counterfeit / suspicious price warnings
- Warranty fields on parts
- Massive Indian catalog import-ready architecture
- Room-based offline catalog database
- CSV + JSON catalog importer
- Sample Indian seed catalog generator
- Catalog sync-ready endpoint settings
- Phase C catalog search UI
- Room FTS full-text catalog search
- Vehicle-fitment filters (make/model/fuel/category)
- Paging-ready large catalog browsing
- Image-ready catalog cards with Coil support
- Exploded diagram placeholder module
- Catalog ingestion ideas screen

## Separate Inventory and Catalogue

The app now clearly separates two workflows:

### 1) Local Inventory
For day-to-day workshop operations:
- stock
- barcode scan actions
- invoices
- quick product actions
- service workflow

### 2) Master Catalogue
For large imported or synced spare-parts catalogs:
- fitment search
- make/model/fuel/category filtering
- FTS full-text lookup
- large CSV/JSON imports
- sync-ready catalog architecture

The **Scanner** screen now supports both **Inventory mode** and **Catalogue mode**.

## Massive catalog architecture

The project includes a **Room-based offline catalog module** for a large Indian passenger-car spares database.

### Built tables
- brands
- vehicles
- parts
- parts FTS index
- fitments
- sync/import events

### What you can do now
- seed a sample Indian catalog
- import CSV catalog files
- import JSON catalog files
- keep a local offline catalog database
- search catalog data with FTS
- filter catalog by make/model/fuel/category
- browse paged results for large datasets
- prepare for online supplier sync later

### Included templates
Inside `app/src/main/assets/catalog_templates/`:
- `indian_spares_catalog_template.csv`
- `indian_vehicle_catalog_template.csv`
- `seed_catalog_manifest.json`

See also:
- `CATALOG_IMPORT_GUIDE.md`
- `FINAL_STABILIZATION_REPORT.md`
- `RELEASE_HARDENING_REPORT.md`

## Project structure

- `app/src/main/java/com/arena/carpartsai/MainActivity.kt`
- `app/src/main/java/com/arena/carpartsai/MainViewModel.kt`
- `app/src/main/java/com/arena/carpartsai/data/*`
- `app/src/main/java/com/arena/carpartsai/ai/*`
- `app/src/main/java/com/arena/carpartsai/catalog/*`
- `app/src/main/java/com/arena/carpartsai/ui/*`
- `app/src/main/java/com/arena/carpartsai/ui/theme/*`

## Live scan flow

Current flow:
1. Open **Scanner** tab.
2. Use **Live smart scanner** for continuous CameraX scanning.
3. Keep the code inside the center guide area.
4. Choose workflow:
   - **Inventory mode**
   - **Catalogue mode**
5. The app decodes QR or barcode using ML Kit.
6. You can:
   - update local stock
   - create invoice lines
   - send scanned code into the master catalogue search
   - perform remote lookup

You can still also:
- capture a single image
- pick a product-code image
- scan invoice images with OCR

## Catalog search flow

Current flow:
1. Open **Catalog** tab.
2. Seed a sample Indian catalog or import CSV/JSON.
3. Search using part name, part number, alternate code, or fitment text.
4. Narrow results using:
   - make
   - model
   - fuel type
   - category
5. Browse paged results optimized for larger catalogs.

## Remote lookup endpoint format

Configure this in **Settings**:
- Product lookup endpoint URL
- Product lookup API key (optional)

Expected remote behavior:
- GET `your-endpoint?code=SCANNED_VALUE`
- Return JSON fields such as:
  - `name`
  - `brand`
  - `partNumber`
  - `price`
  - `stock`
  - `supplier`
  - `description`
  - `url`
  - `imageUrl` (optional for richer cards)

The parser also accepts similar aliases like `sku`, `productName`, `vendor`, or `productUrl`.

## Catalog sync settings

In **Settings**, you can also store:
- Catalog sync endpoint URL
- Catalog sync API key

This stage includes:
- offline import
- FTS search
- paging
- basic endpoint sync capability

## How OCR works

This starter uses **ML Kit Text Recognition**.

Current flow:
1. Open **Scanner** tab.
2. Tap **Pick invoice image**.
3. Choose an image from gallery.
4. OCR text is extracted offline.
5. The rule-based parser tries to detect:
   - supplier
   - invoice number
   - date
   - total
   - line items
6. Save invoice to update inventory stock.

## How cloud fallback works

Go to **Settings** and add:
- provider: Gemini or OpenRouter
- API key
- model name

Then open **Assistant** tab and tap **Use cloud fallback**.

## Important notes

This project is designed to be a practical starter and demo app.

### Already implemented locally
- Offline search
- Offline recommendations
- Offline VIN helper
- Offline duplicate detection
- Offline quote generation
- Offline stock insights
- Offline invoice parsing
- Offline QR/barcode-to-product matching
- Live CameraX scanning
- Offline Room catalog import architecture
- Room FTS catalog search with fitment filters

### Optional upgrades you can add next in Android Studio
- true motion animations and shared transitions
- PDF ingestion pipeline
- On-device LLM model bundle (Gemma / MediaPipe)
- Supplier sync API hardening
- Authentication / multi-user support
- WorkManager-based scheduled catalog sync
- Delta sync and conflict resolution for suppliers
- image/diagram galleries for catalog records
- offline cached product thumbnails and OEM diagram viewer

## Open in Android Studio

1. Open the `CarPartsAIInventory` folder.
2. Let Android Studio sync Gradle.
3. Build and run on a device or emulator.

## ZIP package

A zip file is generated in the workspace when requested.
EOF

cat > 'RELEASE_HARDENING_REPORT.md' <<'EOF'
# Release Hardening Report

## Hardening changes added

### Android app config
- Added dedicated `debug` and `release` build types
- Added project-level `proguard-rules.pro`
- Enabled `buildConfig` generation
- Added lint checks for release builds
- Added `.gitignore` cleanup support

### Manifest and platform hardening
- Added `CarPartsAiApp` application class
- Added `network_security_config.xml`
- Disabled cleartext traffic with `android:usesCleartextTraffic="false"`
- Wired backup and data extraction rules into manifest

### Runtime hardening
- Added `StrictMode` in debug builds through `CarPartsAiApp`
- Centralized tab state in `MainViewModel` for cleaner navigation behavior
- Improved scan-to-catalog flow for fewer navigation inconsistencies

### Network hardening
- Added default connect/read timeouts for cloud/product lookup calls
- Added cache disabling and redirect following on HTTP requests
- Added safer response reading with null-safe streams
- Added connection disconnect cleanup in finally blocks
- Added default `Accept: application/json` behavior

### UI/workflow hardening
- Preserved separation between Inventory and Catalogue workflows
- Kept live scanner and catalog search paths stable during navigation
- Improved release-facing theme polish and visual consistency

## Still recommended before a public release

1. Open in Android Studio and perform full Gradle sync
2. Run on at least one real Android phone
3. Test CameraX scanner lifecycle on device rotation / background-foreground
4. Test release build variant explicitly
5. Validate CSV/JSON import with real large files
6. Validate remote endpoints with real supplier data
7. Review privacy policy / Play Store compliance if publishing

## Honest readiness status after hardening

- **Good advanced development build:** Yes
- **Safer than earlier versions:** Yes
- **Fully production-certified:** No
- **Needs real build + device QA before publish:** Yes
EOF

mkdir -p 'app'
cat > 'app/build.gradle.kts' <<'EOF'
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
    id("com.google.devtools.ksp")
}

android {
    namespace = "com.arena.carpartsai"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.arena.carpartsai"
        minSdk = 26
        targetSdk = 35
        versionCode = 5
        versionName = "1.5.0"
    }

    buildFeatures {
        compose = true
        buildConfig = true
    }

    buildTypes {
        debug {
            applicationIdSuffix = ".debug"
            versionNameSuffix = "-debug"
            isDebuggable = true
        }
        release {
            isDebuggable = false
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    lint {
        checkReleaseBuilds = true
        abortOnError = false
    }

    packaging {
        resources {
            excludes += "/META-INF/{AL2.0,LGPL2.1}"
        }
    }
}

dependencies {
    implementation(platform("androidx.compose:compose-bom:2024.10.01"))
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.activity:activity-compose:1.9.3")
    implementation("androidx.lifecycle:lifecycle-runtime-ktx:2.8.7")
    implementation("androidx.lifecycle:lifecycle-viewmodel-compose:2.8.7")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.8.1")

    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.ui:ui-tooling-preview")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-extended")

    implementation("androidx.room:room-runtime:2.6.1")
    implementation("androidx.room:room-ktx:2.6.1")
    implementation("androidx.room:room-paging:2.6.1")
    ksp("androidx.room:room-compiler:2.6.1")

    implementation("androidx.paging:paging-runtime-ktx:3.3.2")
    implementation("androidx.paging:paging-compose:3.3.2")

    implementation("androidx.camera:camera-core:1.4.1")
    implementation("androidx.camera:camera-camera2:1.4.1")
    implementation("androidx.camera:camera-lifecycle:1.4.1")
    implementation("androidx.camera:camera-view:1.4.1")

    implementation("io.coil-kt:coil-compose:2.7.0")

    implementation("com.google.mlkit:text-recognition:16.0.1")
    implementation("com.google.mlkit:barcode-scanning:17.3.0")

    debugImplementation("androidx.compose.ui:ui-tooling")
}
EOF

mkdir -p 'app'
cat > 'app/proguard-rules.pro' <<'EOF'
# Project-specific release hardening rules

# Keep Room entities/daos generated access paths
-keep class androidx.room.** { *; }
-keep class com.arena.carpartsai.catalog.** { *; }

# Keep CameraX and ML Kit models referenced reflectively
-keep class androidx.camera.** { *; }
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn androidx.camera.**

# Keep Coil model loading
-keep class coil.** { *; }
-dontwarn coil.**

# Keep kotlinx coroutine debug metadata safe in release
-dontwarn kotlinx.coroutines.**
EOF

mkdir -p 'app/src/main'
cat > 'app/src/main/AndroidManifest.xml' <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.RECORD_AUDIO" />
    <uses-permission android:name="android.permission.CAMERA" />

    <application
        android:name=".CarPartsAiApp"
        android:allowBackup="true"
        android:dataExtractionRules="@xml/data_extraction_rules"
        android:fullBackupContent="@xml/backup_rules"
        android:label="@string/app_name"
        android:networkSecurityConfig="@xml/network_security_config"
        android:supportsRtl="true"
        android:theme="@style/Theme.CarPartsAIInventory"
        android:usesCleartextTraffic="false">
        <activity
            android:name=".MainActivity"
            android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>

</manifest>
EOF

mkdir -p 'app/src/main/assets/catalog_templates'
cat > 'app/src/main/assets/catalog_templates/indian_spares_catalog_template.csv' <<'EOF'
brand,model,variant,yearStart,yearEnd,fuelType,engineCode,bodyType,transmission,partNumber,partName,category,oemOrAftermarket,supplier,mrp,stock,warrantyMonths,fitmentNotes,alternatePartNumbers,hsnCode,gstRate,imageUrl,syncSource
MARUTI,Swift,ZXI,2018,2026,Petrol,K12M,Hatchback,Manual,MRT-SWIFT-ZXI-001,Front Brake Pad Set - Swift,Brakes,OEM,Maruti Genuine Parts,1499,12,6,Swift ZXI petrol India fitment,MRT-SWIFT-ZXI-001A|MRT-SWIFT-ZXI-001B,87083000,18,,CSV Template
HYUNDAI,Creta,SX,2020,2026,Diesel,U2CRDI,SUV,Automatic,HYU-CRETA-SX-002,Oil Filter - Creta,Filters,Aftermarket,India Aftermarket Network,349,24,3,Creta SX diesel India fitment,HYU-CRETA-SX-002A,84212300,18,,CSV Template
TATA,Nexon,Fearless,2022,2026,Petrol,REVOTRON,SUV,Manual,TAT-NEXON-FEA-003,Front Shock Absorber - Nexon,Suspension,OEM,Tata Genuine Parts,2199,7,6,Nexon petrol fitment,TAT-NEXON-FEA-003A|TAT-NEXON-FEA-003B,87088000,18,,CSV Template
EOF

mkdir -p 'app/src/main/assets/catalog_templates'
cat > 'app/src/main/assets/catalog_templates/indian_vehicle_catalog_template.csv' <<'EOF'
brand,model,variant,yearStart,yearEnd,fuelType,engineCode,bodyType,transmission
MARUTI,Swift,ZXI,2018,2026,Petrol,K12M,Hatchback,Manual
HYUNDAI,Creta,SX,2020,2026,Diesel,U2CRDI,SUV,Automatic
TATA,Nexon,Fearless,2022,2026,Petrol,REVOTRON,SUV,Manual
MAHINDRA,XUV700,AX7,2021,2026,Diesel,MHAWK,SUV,Automatic
TOYOTA,Innova Crysta,GX,2019,2026,Diesel,2GD,MPV,Manual
EOF

mkdir -p 'app/src/main/assets/catalog_templates'
cat > 'app/src/main/assets/catalog_templates/seed_catalog_manifest.json' <<'EOF'
{
  "name": "Indian Spares Catalog Seed Manifest",
  "description": "Template manifest for bulk Indian spare-parts catalog import into the Room-based offline catalog architecture.",
  "supportedFormats": ["csv", "json"],
  "recommendedFields": [
    "brand",
    "model",
    "variant",
    "yearStart",
    "yearEnd",
    "fuelType",
    "engineCode",
    "bodyType",
    "transmission",
    "partNumber",
    "partName",
    "category",
    "oemOrAftermarket",
    "supplier",
    "mrp",
    "stock",
    "warrantyMonths",
    "fitmentNotes",
    "alternatePartNumbers",
    "hsnCode",
    "gstRate",
    "imageUrl",
    "syncSource"
  ],
  "notes": [
    "Use one row per part-vehicle fitment when importing via CSV.",
    "For JSON imports, keys like name/productName/title and partNumber/sku/code are accepted.",
    "catalogSyncUrl in app settings can later be used for full remote sync."
  ]
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai'
cat > 'app/src/main/java/com/arena/carpartsai/CarPartsAiApp.kt' <<'EOF'
package com.arena.carpartsai

import android.app.Application
import android.os.StrictMode

class CarPartsAiApp : Application() {
    override fun onCreate() {
        super.onCreate()
        if (BuildConfig.DEBUG) {
            StrictMode.setThreadPolicy(
                StrictMode.ThreadPolicy.Builder()
                    .detectDiskReads()
                    .detectDiskWrites()
                    .detectNetwork()
                    .penaltyLog()
                    .build()
            )
            StrictMode.setVmPolicy(
                StrictMode.VmPolicy.Builder()
                    .detectLeakedClosableObjects()
                    .detectActivityLeaks()
                    .penaltyLog()
                    .build()
            )
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai'
cat > 'app/src/main/java/com/arena/carpartsai/MainActivity.kt' <<'EOF'
package com.arena.carpartsai

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.material3.Surface
import com.arena.carpartsai.ui.CarPartsInventoryApp
import com.arena.carpartsai.ui.theme.ArenaTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            ArenaTheme {
                Surface {
                    CarPartsInventoryApp()
                }
            }
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai'
cat > 'app/src/main/java/com/arena/carpartsai/MainViewModel.kt' <<'EOF'
package com.arena.carpartsai

import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.arena.carpartsai.ai.AiToolkit
import com.arena.carpartsai.ai.CloudAiGateway
import com.arena.carpartsai.ai.ProductLookupGateway
import com.arena.carpartsai.data.AppSettings
import com.arena.carpartsai.data.CloudProvider
import com.arena.carpartsai.data.Invoice
import com.arena.carpartsai.data.InvoiceLine
import com.arena.carpartsai.data.JobStatus
import com.arena.carpartsai.data.ParsedInvoiceDraft
import com.arena.carpartsai.data.Part
import com.arena.carpartsai.data.ProductLookupResult
import com.arena.carpartsai.data.SampleData
import com.arena.carpartsai.data.ScanHistoryItem
import com.arena.carpartsai.data.ServiceJob
import com.arena.carpartsai.data.VehicleProfile
import kotlinx.coroutines.launch
import kotlin.random.Random

class MainViewModel : ViewModel() {
    val parts = mutableStateListOf<Part>().apply { addAll(SampleData.parts) }
    val invoices = mutableStateListOf<Invoice>()
    val vehicles = mutableStateListOf<VehicleProfile>().apply { addAll(SampleData.vehicles) }
    val jobs = mutableStateListOf<ServiceJob>().apply { addAll(SampleData.jobs) }
    val diagrams = mutableStateListOf<com.arena.carpartsai.data.Diagram>().apply { addAll(SampleData.diagrams) }
    val ideas = SampleData.ideas
    val offers = SampleData.offers
    val scanHistory = mutableStateListOf<ScanHistoryItem>()

    var selectedTab by mutableIntStateOf(0)

    var query by mutableStateOf("")
    var scannedText by mutableStateOf("")
    var invoiceDraft by mutableStateOf(ParsedInvoiceDraft())
    var assistantPrompt by mutableStateOf("")
    var assistantReply by mutableStateOf("Ask the offline assistant anything about stock, parts, jobs, VIN, or scans.")
    var cloudReply by mutableStateOf("Cloud fallback reply will appear here when enabled.")
    var cloudBusy by mutableStateOf(false)
    var settings by mutableStateOf(AppSettings())

    var scanResult by mutableStateOf<ProductLookupResult?>(null)
    var catalogSearchSeed by mutableStateOf("")
    var remoteLookupBusy by mutableStateOf(false)
    var remoteLookupMessage by mutableStateOf("Remote lookup is ready when a product lookup URL is configured.")

    fun searchResults(): List<Part> = AiToolkit.searchParts(parts, query)

    fun lowStockParts(): List<Part> = parts.filter { it.stock <= it.reorderLevel }

    fun addPart(
        name: String,
        partNumber: String,
        brand: String,
        category: String,
        stock: String,
        reorderLevel: String,
        supplier: String,
        unitPrice: String,
        vehicleTags: String,
        barcode: String,
        description: String,
        warrantyMonths: String
    ) {
        if (name.isBlank() || partNumber.isBlank()) return
        parts.add(
            0,
            Part(
                id = "P${Random.nextInt(1000, 9999)}",
                name = name,
                partNumber = partNumber,
                brand = brand.ifBlank { "Generic" },
                category = category.ifBlank { "Misc" },
                stock = stock.toIntOrNull() ?: 0,
                reorderLevel = reorderLevel.toIntOrNull() ?: 1,
                supplier = supplier.ifBlank { "Unknown Supplier" },
                unitPrice = unitPrice.toDoubleOrNull() ?: 0.0,
                monthlyDemand = 1,
                vehicleTags = vehicleTags.split(",").map { it.trim() }.filter { it.isNotBlank() },
                barcode = barcode,
                description = description,
                warrantyMonths = warrantyMonths.toIntOrNull() ?: 0
            )
        )
    }

    fun onOcrTextReceived(text: String) {
        scannedText = text
        invoiceDraft = AiToolkit.parseInvoiceText(text, parts)
    }

    fun saveParsedInvoice(source: String = "OCR / manual") {
        if (invoiceDraft.rawText.isBlank()) return
        val lines = invoiceDraft.lines
        invoices.add(
            0,
            Invoice(
                id = "INV${Random.nextInt(1000, 9999)}",
                supplier = invoiceDraft.supplier.ifBlank { "Unknown Supplier" },
                invoiceNumber = invoiceDraft.invoiceNumber.ifBlank { "DRAFT-${Random.nextInt(100, 999)}" },
                date = invoiceDraft.date.ifBlank { "Today" },
                total = if (invoiceDraft.total > 0) invoiceDraft.total else lines.sumOf { it.unitPrice * it.quantity },
                source = source,
                lines = lines
            )
        )
        lines.forEach { line ->
            val index = parts.indexOfFirst { it.id == line.matchedPartId }
            if (index >= 0) {
                val part = parts[index]
                parts[index] = part.copy(stock = part.stock + line.quantity)
            }
        }
    }

    fun onCodeDetected(code: String, format: String) {
        val result = AiToolkit.createScanResult(parts, code, format)
        catalogSearchSeed = code
        scanResult = result
        remoteLookupMessage = result.sourceNote
        scanHistory.add(
            0,
            ScanHistoryItem(
                id = "SCAN${Random.nextInt(1000, 9999)}",
                code = code,
                format = format,
                title = result.localPart?.name ?: result.remoteName.ifBlank { code },
                timestamp = java.text.SimpleDateFormat("dd/MM HH:mm", java.util.Locale.getDefault()).format(java.util.Date()),
                note = result.sourceNote
            )
        )
    }


    fun sendCurrentScanToCatalog() {
        val code = scanResult?.code ?: return
        catalogSearchSeed = code
        selectedTab = 6
    }

    fun openCatalogWorkspace(prefill: String = "") {
        if (prefill.isNotBlank()) {
            catalogSearchSeed = prefill
        }
        selectedTab = 6
    }

    fun lookupScannedCodeOnline() {
        val current = scanResult ?: run {
            remoteLookupMessage = "Scan a product code first."
            return
        }
        remoteLookupBusy = true
        remoteLookupMessage = "Looking up remote product details..."
        viewModelScope.launch {
            try {
                val remote = ProductLookupGateway.lookup(settings, current.code, current.format)
                scanResult = current.copy(
                    remoteName = remote.remoteName.ifBlank { current.remoteName },
                    remoteBrand = remote.remoteBrand.ifBlank { current.remoteBrand },
                    remotePartNumber = remote.remotePartNumber.ifBlank { current.remotePartNumber },
                    remotePrice = remote.remotePrice ?: current.remotePrice,
                    remoteStock = remote.remoteStock ?: current.remoteStock,
                    remoteSupplier = remote.remoteSupplier.ifBlank { current.remoteSupplier },
                    remoteDescription = remote.remoteDescription.ifBlank { current.remoteDescription },
                    remoteUrl = remote.remoteUrl.ifBlank { current.remoteUrl },
                    parsedFields = current.parsedFields + remote.parsedFields,
                    sourceNote = listOf(current.sourceNote, remote.sourceNote).filter { it.isNotBlank() }.joinToString(" • ")
                )
                remoteLookupMessage = scanResult?.sourceNote ?: "Remote lookup finished."
            } catch (exception: Exception) {
                remoteLookupMessage = exception.message ?: "Remote lookup failed"
            }
            remoteLookupBusy = false
        }
    }

    fun addOneUnitFromScan() {
        val current = scanResult?.localPart ?: return
        val index = parts.indexOfFirst { it.id == current.id }
        if (index >= 0) {
            val item = parts[index]
            parts[index] = item.copy(stock = item.stock + 1)
            refreshScanLocalPart(item.id)
        }
    }

    fun sellOneUnitFromScan() {
        val current = scanResult?.localPart ?: return
        val index = parts.indexOfFirst { it.id == current.id }
        if (index >= 0) {
            val item = parts[index]
            val next = (item.stock - 1).coerceAtLeast(0)
            parts[index] = item.copy(stock = next)
            refreshScanLocalPart(item.id)
        }
    }

    fun createInvoiceLineFromScan() {
        val current = scanResult?.localPart ?: return
        invoices.add(
            0,
            Invoice(
                id = "INV${Random.nextInt(1000, 9999)}",
                supplier = current.supplier,
                invoiceNumber = "SCAN-${Random.nextInt(100, 999)}",
                date = "Today",
                total = current.unitPrice,
                source = "Scanned product quick entry",
                lines = listOf(
                    InvoiceLine(
                        rawText = current.name,
                        detectedCode = current.partNumber,
                        description = current.name,
                        quantity = 1,
                        unitPrice = current.unitPrice,
                        matchedPartId = current.id
                    )
                )
            )
        )
    }

    fun importRemoteScanAsPart() {
        val current = scanResult ?: return
        if (current.localPart != null) return
        val name = current.remoteName.ifBlank { current.parsedFields["name"].orEmpty() }
        val partNumber = current.remotePartNumber.ifBlank { current.code }
        if (name.isBlank()) return
        parts.add(
            0,
            Part(
                id = "P${Random.nextInt(1000, 9999)}",
                name = name,
                partNumber = partNumber,
                brand = current.remoteBrand.ifBlank { current.parsedFields["brand"].orEmpty().ifBlank { "Imported" } },
                category = "Scanned",
                stock = current.remoteStock ?: 0,
                reorderLevel = 1,
                supplier = current.remoteSupplier.ifBlank { "Remote Lookup" },
                unitPrice = current.remotePrice ?: 0.0,
                monthlyDemand = 1,
                vehicleTags = emptyList(),
                barcode = current.code,
                description = current.remoteDescription.ifBlank { current.parsedFields["description"].orEmpty() },
                warrantyMonths = 0
            )
        )
        onCodeDetected(current.code, current.format)
    }

    private fun refreshScanLocalPart(partId: String) {
        val current = scanResult ?: return
        val updated = parts.firstOrNull { it.id == partId } ?: return
        scanResult = current.copy(localPart = updated)
    }

    fun relatedPartsForScan(): List<Part> {
        val part = scanResult?.localPart ?: return emptyList()
        return AiToolkit.suggestRelatedParts(part, parts)
    }

    fun duplicateWarningsForScan(): List<Pair<Part, Part>> {
        val part = scanResult?.localPart ?: return emptyList()
        return AiToolkit.detectDuplicates(parts).filter { it.first.id == part.id || it.second.id == part.id }
    }

    fun supplierCardsForScan(): List<com.arena.carpartsai.data.InsightCard> {
        val code = scanResult?.localPart?.partNumber ?: scanResult?.remotePartNumber ?: return emptyList()
        return AiToolkit.compareSupplierOffers(offers).filter { it.title.contains(code) }
    }

    fun linkedJobsForScan(): List<ServiceJob> {
        val part = scanResult?.localPart ?: return emptyList()
        return jobs.filter { job ->
            job.suggestedPartNumbers.any { AiToolkit.normalize(it) == AiToolkit.normalize(part.partNumber) } ||
                AiToolkit.recommendPartsForJob(job, parts, vehicles.firstOrNull { it.id == job.vehicleId }).any { it.id == part.id }
        }
    }

    fun askOfflineAssistant(prompt: String) {
        assistantPrompt = prompt
        assistantReply = AiToolkit.answerOfflinePrompt(prompt, parts, vehicles, jobs)
    }

    fun askCloudAssistant() {
        if (!settings.useCloudFallback) {
            cloudReply = "Cloud fallback is disabled in Settings."
            return
        }
        val prompt = assistantPrompt.ifBlank { "Summarize low stock, jobs, duplicate parts, and scan-readiness in this inventory app." }
        cloudBusy = true
        cloudReply = "Sending request..."
        viewModelScope.launch {
            try {
                cloudReply = CloudAiGateway.ask(settings, prompt)
            } catch (exception: Exception) {
                cloudReply = exception.message ?: "Cloud request failed"
            }
            cloudBusy = false
        }
    }

    fun addVehicle(vin: String, registration: String, nickname: String) {
        if (vin.isBlank()) return
        val decoded = AiToolkit.decodeVin(vin)
        vehicles.add(
            0,
            VehicleProfile(
                id = "V${Random.nextInt(1000, 9999)}",
                nickname = nickname.ifBlank { "Garage Vehicle" },
                vin = vin,
                registration = registration,
                make = decoded.substringBefore('•').trim(),
                model = decoded.substringAfter('•', "Unknown model").substringBefore('•').trim(),
                year = decoded.takeLastWhile { it.isDigit() }.ifBlank { "Unknown" },
                engine = "To be confirmed",
                notes = decoded
            )
        )
    }

    fun addJob(title: String, vehicleId: String, complaint: String, mechanic: String) {
        if (title.isBlank() || complaint.isBlank()) return
        val job = ServiceJob(
            id = "J${Random.nextInt(1000, 9999)}",
            title = title,
            vehicleId = vehicleId,
            complaint = complaint,
            mechanic = mechanic.ifBlank { "Unassigned" },
            status = JobStatus.Draft
        )
        jobs.add(0, job)
    }

    fun markJobDone(jobId: String) {
        val index = jobs.indexOfFirst { it.id == jobId }
        if (index >= 0) jobs[index] = jobs[index].copy(status = JobStatus.Done)
    }

    fun updateSettings(
        useOfflineAi: Boolean = settings.useOfflineAi,
        useCloudFallback: Boolean = settings.useCloudFallback,
        cloudProvider: CloudProvider = settings.cloudProvider,
        apiKey: String = settings.apiKey,
        cloudModel: String = settings.cloudModel,
        productLookupUrl: String = settings.productLookupUrl,
        productLookupApiKey: String = settings.productLookupApiKey,
        catalogSyncUrl: String = settings.catalogSyncUrl,
        catalogSyncApiKey: String = settings.catalogSyncApiKey
    ) {
        settings = settings.copy(
            useOfflineAi = useOfflineAi,
            useCloudFallback = useCloudFallback,
            cloudProvider = cloudProvider,
            apiKey = apiKey,
            cloudModel = cloudModel,
            productLookupUrl = productLookupUrl,
            productLookupApiKey = productLookupApiKey,
            catalogSyncUrl = catalogSyncUrl,
            catalogSyncApiKey = catalogSyncApiKey
        )
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ai'
cat > 'app/src/main/java/com/arena/carpartsai/ai/AiToolkit.kt' <<'EOF'
package com.arena.carpartsai.ai

import com.arena.carpartsai.data.AppSettings
import com.arena.carpartsai.data.CloudProvider
import com.arena.carpartsai.data.InsightCard
import com.arena.carpartsai.data.InvoiceLine
import com.arena.carpartsai.data.ParsedInvoiceDraft
import com.arena.carpartsai.data.Part
import com.arena.carpartsai.data.ProductLookupResult
import com.arena.carpartsai.data.ServiceJob
import com.arena.carpartsai.data.SupplierOffer
import com.arena.carpartsai.data.VehicleProfile
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.util.Locale
import javax.net.ssl.HttpsURLConnection
import kotlin.math.max

object AiToolkit {
    fun normalize(text: String): String =
        text.lowercase(Locale.getDefault()).replace("[^a-z0-9]".toRegex(), "")

    fun searchParts(parts: List<Part>, query: String): List<Part> {
        if (query.isBlank()) return parts.sortedBy { it.name }
        val tokens = query.lowercase(Locale.getDefault()).split(" ").filter { it.isNotBlank() }
        return parts.map { part ->
            val haystack = buildString {
                append(part.name.lowercase(Locale.getDefault()))
                append(' ')
                append(part.partNumber.lowercase(Locale.getDefault()))
                append(' ')
                append(part.brand.lowercase(Locale.getDefault()))
                append(' ')
                append(part.category.lowercase(Locale.getDefault()))
                append(' ')
                append(part.vehicleTags.joinToString(" ").lowercase(Locale.getDefault()))
                append(' ')
                append(part.description.lowercase(Locale.getDefault()))
                append(' ')
                append(part.barcode)
                append(' ')
                append(part.alternativeCodes.joinToString(" ").lowercase(Locale.getDefault()))
            }
            val score = tokens.sumOf { token ->
                when {
                    haystack.contains(token) && part.partNumber.lowercase(Locale.getDefault()).contains(token) -> 5
                    haystack.contains(token) && part.name.lowercase(Locale.getDefault()).contains(token) -> 4
                    haystack.contains(token) -> 2
                    normalize(haystack).contains(normalize(token)) -> 1
                    else -> 0
                }
            }
            part to score
        }.filter { it.second > 0 }.sortedByDescending { it.second }.map { it.first }
    }

    fun findLocalPartByCode(parts: List<Part>, code: String): Part? {
        val target = normalize(code)
        return parts.firstOrNull { part ->
            normalize(part.barcode) == target ||
                normalize(part.partNumber) == target ||
                part.alternativeCodes.any { normalize(it) == target }
        }
    }

    fun createScanResult(parts: List<Part>, rawValue: String, format: String): ProductLookupResult {
        val localPart = findLocalPartByCode(parts, rawValue)
        val payload = parseQrPayload(rawValue)
        val parsedFields = payload.second
        return ProductLookupResult(
            code = rawValue,
            format = format,
            rawValue = rawValue,
            payloadType = payload.first,
            sourceNote = buildString {
                append(if (localPart != null) "Matched local inventory" else "No local match yet")
                if (payload.first == "url") append(" • QR contains a URL")
                if (payload.first == "json") append(" • QR contains structured JSON data")
            },
            localPart = localPart,
            remoteName = parsedFields["name"].orEmpty(),
            remoteBrand = parsedFields["brand"].orEmpty(),
            remotePartNumber = parsedFields["partNumber"].orEmpty().ifBlank { parsedFields["sku"].orEmpty() },
            remotePrice = parsedFields["price"]?.toDoubleOrNull(),
            remoteStock = parsedFields["stock"]?.toIntOrNull(),
            remoteSupplier = parsedFields["supplier"].orEmpty(),
            remoteDescription = parsedFields["description"].orEmpty(),
            remoteUrl = parsedFields["url"].orEmpty(),
            parsedFields = parsedFields
        )
    }

    private fun parseQrPayload(rawValue: String): Pair<String, Map<String, String>> {
        val trimmed = rawValue.trim()
        if (trimmed.startsWith("http://") || trimmed.startsWith("https://")) {
            return "url" to mapOf("url" to trimmed)
        }
        if (trimmed.startsWith("{") && trimmed.endsWith("}")) {
            return try {
                val json = JSONObject(trimmed)
                val fields = mutableMapOf<String, String>()
                val iterator = json.keys()
                while (iterator.hasNext()) {
                    val key = iterator.next()
                    fields[key] = json.optString(key)
                }
                "json" to fields
            } catch (_: Exception) {
                "text" to emptyMap()
            }
        }
        return "text" to emptyMap()
    }

    fun detectDuplicates(parts: List<Part>): List<Pair<Part, Part>> {
        val pairs = mutableListOf<Pair<Part, Part>>()
        for (i in parts.indices) {
            for (j in i + 1 until parts.size) {
                val left = parts[i]
                val right = parts[j]
                val normalizedMatch = normalize(left.partNumber) == normalize(right.partNumber)
                val nameMatch = normalize(left.name) == normalize(right.name)
                val sameBrand = normalize(left.brand) == normalize(right.brand)
                if ((normalizedMatch || nameMatch) && sameBrand) {
                    pairs += left to right
                }
            }
        }
        return pairs
    }

    fun stockInsights(parts: List<Part>): List<InsightCard> {
        val lowStock = parts.filter { it.stock <= it.reorderLevel }
        val deadStock = parts.filter { it.stock > max(it.reorderLevel * 3, 10) && it.monthlyDemand <= 4 }
        val fastMoving = parts.sortedByDescending { it.monthlyDemand }.take(3)
        val ideas = mutableListOf<InsightCard>()
        if (lowStock.isNotEmpty()) {
            ideas += InsightCard(
                title = "Low stock alert",
                detail = lowStock.joinToString { "${it.name} (${it.stock})" },
                severity = "High"
            )
        }
        if (deadStock.isNotEmpty()) {
            ideas += InsightCard(
                title = "Dead stock watch",
                detail = deadStock.joinToString { "${it.name} has ${it.stock} units with demand ${it.monthlyDemand}/month" },
                severity = "Medium"
            )
        }
        if (fastMoving.isNotEmpty()) {
            ideas += InsightCard(
                title = "Fast movers",
                detail = fastMoving.joinToString { "${it.name}: ${it.monthlyDemand}/month" },
                severity = "Info"
            )
        }
        return ideas
    }

    fun suggestRelatedParts(target: Part, parts: List<Part>): List<Part> {
        return parts.filter {
            it.id != target.id &&
                (it.category == target.category ||
                    it.vehicleTags.any(target.vehicleTags::contains))
        }.take(3)
    }

    fun recommendPartsForJob(job: ServiceJob, parts: List<Part>, vehicle: VehicleProfile?): List<Part> {
        val complaint = job.complaint.lowercase(Locale.getDefault())
        val tags = vehicle?.let { listOf(it.make, it.model, it.year, it.engine) } ?: emptyList()
        return parts.filter { part ->
            part.vehicleTags.any { tag -> tags.any { target -> tag.contains(target, ignoreCase = true) || target.contains(tag, ignoreCase = true) } } ||
                complaint.contains(part.category.lowercase(Locale.getDefault())) ||
                complaint.contains("brake") && part.category == "Brakes" ||
                complaint.contains("filter") && part.category == "Filters" ||
                complaint.contains("clutch") && part.category == "Transmission"
        }.distinctBy { it.id }.take(5)
    }

    fun quoteText(job: ServiceJob, parts: List<Part>, vehicle: VehicleProfile?): String {
        val lines = parts.joinToString("\n") { "• ${it.name} (${it.partNumber}) - ₹${it.unitPrice}" }
        val total = parts.sumOf { it.unitPrice }
        val vehicleLine = vehicle?.let { "Vehicle: ${it.make} ${it.model} ${it.year}" } ?: "Vehicle: Not linked"
        return buildString {
            appendLine("Quotation")
            appendLine(job.title)
            appendLine(vehicleLine)
            appendLine("Complaint: ${job.complaint}")
            appendLine()
            appendLine(lines)
            appendLine()
            appendLine("Estimated total: ₹${"%.2f".format(total)}")
        }
    }

    fun parseInvoiceText(rawText: String, parts: List<Part>): ParsedInvoiceDraft {
        val lines = rawText.lines().map { it.trim() }.filter { it.isNotBlank() }
        val invoiceNumber = Regex("(?i)(invoice|bill)\\s*(no\\.?|#)?\\s*[:\\-]?\\s*([A-Z0-9\\-/]+)")
            .find(rawText)?.groupValues?.getOrNull(3).orEmpty()
        val supplier = lines.firstOrNull()?.takeIf { it.any(Char::isLetter) }.orEmpty()
        val date = Regex("(\\b\\d{1,2}[/-]\\d{1,2}[/-]\\d{2,4}\\b)").find(rawText)?.value.orEmpty()
        val total = Regex("(?i)(total|grand total|net amount)\\s*[:\\-]?\\s*(₹|rs\\.?|inr)?\\s*([0-9]+(?:\\.[0-9]{1,2})?)")
            .find(rawText)?.groupValues?.lastOrNull()?.toDoubleOrNull() ?: 0.0

        val parsedLines = lines.mapNotNull { line ->
            val probableCode = Regex("[A-Z0-9\\-]{4,}").find(line)?.value.orEmpty()
            val quantity = Regex("(?<!\\d)(\\d{1,3})(?!\\d)").findAll(line).mapNotNull { it.value.toIntOrNull() }.toList().getOrNull(0) ?: 1
            val price = Regex("(\\d+\\.\\d{1,2}|\\d{3,6})").findAll(line).mapNotNull { it.value.toDoubleOrNull() }.toList().lastOrNull() ?: 0.0
            val matched = findLocalPartByCode(parts, probableCode)
            if (probableCode.length >= 4 && line.any(Char::isLetter)) {
                InvoiceLine(
                    rawText = line,
                    detectedCode = probableCode,
                    description = matched?.name ?: line,
                    quantity = quantity,
                    unitPrice = price,
                    matchedPartId = matched?.id
                )
            } else {
                null
            }
        }.distinctBy { it.rawText }

        val notes = buildList {
            if (parsedLines.isEmpty()) add("Could not confidently identify item rows. Paste or scan clearer invoice text.")
            if (invoiceNumber.isBlank()) add("Invoice number not confidently detected.")
            if (date.isBlank()) add("Date not confidently detected.")
            if (total == 0.0) add("Total not confidently detected.")
        }

        return ParsedInvoiceDraft(
            supplier = supplier,
            invoiceNumber = invoiceNumber,
            date = date,
            total = total,
            rawText = rawText,
            lines = parsedLines,
            notes = notes
        )
    }

    fun decodeVin(vin: String): String {
        val clean = vin.trim().uppercase(Locale.getDefault())
        if (clean.length != 17) return "VIN should be 17 characters"
        val make = when {
            clean.startsWith("MA3") -> "Maruti Suzuki"
            clean.startsWith("MBJ") -> "Toyota"
            clean.startsWith("MAL") -> "Hyundai"
            clean.startsWith("ME4") -> "Honda Motorcycle"
            else -> "Unknown make"
        }
        val yearCode = clean[9]
        val year = mapOf(
            'K' to "2019", 'L' to "2020", 'M' to "2021", 'N' to "2022", 'P' to "2023", 'R' to "2024", 'S' to "2025", 'T' to "2026"
        )[yearCode] ?: "Unknown year"
        return "$make • model family decoded from VIN • likely year $year"
    }

    fun compareSupplierOffers(offers: List<SupplierOffer>): List<InsightCard> {
        return offers.groupBy { it.partNumber }.map { (partNumber, list) ->
            val cheapest = list.minByOrNull { it.price }
            val costliest = list.maxByOrNull { it.price }
            val detail = if (cheapest != null && costliest != null) {
                "Cheapest ${cheapest.supplier} at ₹${cheapest.price}; highest ${costliest.supplier} at ₹${costliest.price}"
            } else {
                "No offer data"
            }
            InsightCard(
                title = "Supplier comparison for $partNumber",
                detail = detail,
                severity = "Info"
            )
        }
    }

    fun counterfeitWarnings(parts: List<Part>, offers: List<SupplierOffer>): List<InsightCard> {
        val warnings = mutableListOf<InsightCard>()
        detectDuplicates(parts).forEach { (left, right) ->
            warnings += InsightCard(
                title = "Duplicate code family",
                detail = "${left.partNumber} and ${right.partNumber} look similar. Verify authenticity and packaging.",
                severity = "Medium"
            )
        }
        offers.groupBy { it.partNumber }.forEach { (code, group) ->
            val min = group.minOfOrNull { it.price } ?: return@forEach
            val max = group.maxOfOrNull { it.price } ?: return@forEach
            if (min > 0 && max / min > 1.25) {
                warnings += InsightCard(
                    title = "Large supplier price spread",
                    detail = "$code has >25% price difference across suppliers. Check source and counterfeit risk.",
                    severity = "High"
                )
            }
        }
        return warnings
    }

    fun answerOfflinePrompt(
        prompt: String,
        parts: List<Part>,
        vehicles: List<VehicleProfile>,
        jobs: List<ServiceJob>
    ): String {
        val q = prompt.lowercase(Locale.getDefault())
        return when {
            "low stock" in q -> {
                val low = parts.filter { it.stock <= it.reorderLevel }
                if (low.isEmpty()) "No low stock items right now."
                else "Low stock items: ${low.joinToString { "${it.name} (${it.stock})" }}"
            }
            "dead stock" in q || "slow" in q -> {
                val dead = parts.filter { it.stock > it.reorderLevel * 3 && it.monthlyDemand <= 4 }
                if (dead.isEmpty()) "No dead stock warning right now."
                else "Dead stock watch: ${dead.joinToString { it.name }}"
            }
            "scan" in q || "barcode" in q || "qr" in q -> {
                "You can scan QR or barcode in the Scanner tab. The app first checks local inventory, then optional remote product lookup, and shows supplier compare, duplicates, jobs, and stock actions."
            }
            "swift" in q || "brake" in q || "innova" in q || "filter" in q -> {
                val matches = searchParts(parts, prompt).take(5)
                if (matches.isEmpty()) "No direct match found. Try with brand, vehicle, or part code."
                else matches.joinToString(separator = "\n") { "• ${it.name} | ${it.partNumber} | stock ${it.stock}" }
            }
            "vin" in q -> {
                val vin = Regex("[A-HJ-NPR-Z0-9]{17}").find(prompt.uppercase(Locale.getDefault()))?.value
                if (vin == null) "Paste a 17-character VIN to decode."
                else decodeVin(vin)
            }
            "job" in q || "service" in q -> {
                val draftJobs = jobs.filter { it.status.name != "Done" }
                if (draftJobs.isEmpty()) "No open jobs right now."
                else draftJobs.joinToString(separator = "\n") { job ->
                    val vehicle = vehicles.firstOrNull { it.id == job.vehicleId }
                    "• ${job.title} for ${vehicle?.nickname ?: "Unknown vehicle"} (${job.status})"
                }
            }
            else -> {
                "Offline AI summary:\n" +
                    "• Inventory items: ${parts.size}\n" +
                    "• Vehicles in garage: ${vehicles.size}\n" +
                    "• Open jobs: ${jobs.count { it.status != com.arena.carpartsai.data.JobStatus.Done }}\n" +
                    "Ask about low stock, dead stock, VIN, scans, brake pads, filters, or jobs."
            }
        }
    }
}

private const val NETWORK_CONNECT_TIMEOUT_MS = 15_000
private const val NETWORK_READ_TIMEOUT_MS = 20_000

private fun HttpURLConnection.harden(timeoutConnect: Int = NETWORK_CONNECT_TIMEOUT_MS, timeoutRead: Int = NETWORK_READ_TIMEOUT_MS) {
    connectTimeout = timeoutConnect
    readTimeout = timeoutRead
    useCaches = false
    instanceFollowRedirects = true
    setRequestProperty("Accept", "application/json")
}

object CloudAiGateway {
    suspend fun ask(settings: AppSettings, prompt: String): String = withContext(Dispatchers.IO) {
        if (settings.apiKey.isBlank()) return@withContext "Cloud API key missing. Add it in Settings."
        return@withContext when (settings.cloudProvider) {
            CloudProvider.Gemini -> askGemini(settings.apiKey, settings.cloudModel, prompt)
            CloudProvider.OpenRouter -> askOpenRouter(settings.apiKey, settings.cloudModel, prompt)
        }
    }

    private fun askGemini(apiKey: String, model: String, prompt: String): String {
        val url = URL("https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey")
        val connection = (url.openConnection() as HttpsURLConnection).apply {
            requestMethod = "POST"
            doOutput = true
            harden()
            setRequestProperty("Content-Type", "application/json")
        }
        val body = JSONObject().apply {
            put("contents", JSONArray().put(
                JSONObject().put("parts", JSONArray().put(JSONObject().put("text", prompt)))
            ))
        }
        connection.outputStream.use { it.write(body.toString().toByteArray()) }
        val response = readResponse(connection)
        return try {
            val json = JSONObject(response)
            json.optJSONArray("candidates")
                ?.optJSONObject(0)
                ?.optJSONObject("content")
                ?.optJSONArray("parts")
                ?.optJSONObject(0)
                ?.optString("text")
                .orEmpty()
                .ifBlank { response }
        } catch (_: Exception) {
            response
        }
    }

    private fun askOpenRouter(apiKey: String, model: String, prompt: String): String {
        val url = URL("https://openrouter.ai/api/v1/chat/completions")
        val connection = (url.openConnection() as HttpsURLConnection).apply {
            requestMethod = "POST"
            doOutput = true
            harden()
            setRequestProperty("Content-Type", "application/json")
            setRequestProperty("Authorization", "Bearer $apiKey")
        }
        val body = JSONObject().apply {
            put("model", model)
            put("messages", JSONArray().put(JSONObject().put("role", "user").put("content", prompt)))
        }
        connection.outputStream.use { it.write(body.toString().toByteArray()) }
        val response = readResponse(connection)
        return try {
            val json = JSONObject(response)
            json.optJSONArray("choices")
                ?.optJSONObject(0)
                ?.optJSONObject("message")
                ?.optString("content")
                .orEmpty()
                .ifBlank { response }
        } catch (_: Exception) {
            response
        }
    }

    private fun readResponse(connection: HttpURLConnection): String {
        return try {
            val stream = if (connection.responseCode in 200..299) connection.inputStream else connection.errorStream
            stream?.bufferedReader()?.use { it.readText() }.orEmpty()
        } finally {
            connection.disconnect()
        }
    }
}

object ProductLookupGateway {
    suspend fun lookup(settings: AppSettings, code: String, format: String): ProductLookupResult = withContext(Dispatchers.IO) {
        if (settings.productLookupUrl.isBlank()) {
            return@withContext ProductLookupResult(
                code = code,
                format = format,
                rawValue = code,
                sourceNote = "No remote product lookup URL configured in Settings"
            )
        }

        val encodedCode = URLEncoder.encode(code, "UTF-8")
        val endpoint = if (settings.productLookupUrl.contains("?")) {
            "${settings.productLookupUrl}&code=$encodedCode"
        } else {
            "${settings.productLookupUrl}?code=$encodedCode"
        }

        val connection = (URL(endpoint).openConnection() as HttpURLConnection).apply {
            requestMethod = "GET"
            harden()
            if (settings.productLookupApiKey.isNotBlank()) {
                setRequestProperty("Authorization", "Bearer ${settings.productLookupApiKey}")
                setRequestProperty("X-API-Key", settings.productLookupApiKey)
            }
        }
        val response = readResponse(connection)
        parseLookupResponse(code, format, response)
    }

    private fun parseLookupResponse(code: String, format: String, response: String): ProductLookupResult {
        return try {
            val root = response.trim()
            val json = when {
                root.startsWith("[") -> JSONArray(root).optJSONObject(0) ?: JSONObject()
                else -> JSONObject(root)
            }
            val data = json.optJSONObject("data") ?: json.optJSONObject("product") ?: json
            ProductLookupResult(
                code = code,
                format = format,
                rawValue = code,
                payloadType = "remote",
                sourceNote = "Fetched from remote lookup endpoint",
                remoteName = firstString(data, "name", "productName", "title"),
                remoteBrand = firstString(data, "brand", "manufacturer"),
                remotePartNumber = firstString(data, "partNumber", "sku", "code"),
                remotePrice = firstString(data, "price", "mrp", "salePrice").toDoubleOrNull(),
                remoteStock = firstString(data, "stock", "qty", "quantity").toIntOrNull(),
                remoteSupplier = firstString(data, "supplier", "vendor", "distributor"),
                remoteDescription = firstString(data, "description", "details", "summary"),
                remoteUrl = firstString(data, "url", "productUrl", "link"),
                parsedFields = buildMap {
                    put("name", firstString(data, "name", "productName", "title"))
                    put("brand", firstString(data, "brand", "manufacturer"))
                    put("partNumber", firstString(data, "partNumber", "sku", "code"))
                    put("price", firstString(data, "price", "mrp", "salePrice"))
                    put("stock", firstString(data, "stock", "qty", "quantity"))
                    put("supplier", firstString(data, "supplier", "vendor", "distributor"))
                    put("description", firstString(data, "description", "details", "summary"))
                    put("url", firstString(data, "url", "productUrl", "link"))
                    put("imageUrl", firstString(data, "imageUrl", "image", "thumbnail"))
                }.filterValues { it.isNotBlank() }
            )
        } catch (_: Exception) {
            ProductLookupResult(
                code = code,
                format = format,
                rawValue = code,
                payloadType = "remote",
                sourceNote = response.take(220)
            )
        }
    }

    private fun firstString(json: JSONObject, vararg keys: String): String {
        keys.forEach { key ->
            val value = json.optString(key)
            if (value.isNotBlank()) return value
        }
        return ""
    }

    private fun readResponse(connection: HttpURLConnection): String {
        return try {
            val stream = if (connection.responseCode in 200..299) connection.inputStream else connection.errorStream
            stream?.bufferedReader()?.use { it.readText() }.orEmpty()
        } finally {
            connection.disconnect()
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ai'
cat > 'app/src/main/java/com/arena/carpartsai/ai/BarcodeEngine.kt' <<'EOF'
package com.arena.carpartsai.ai

import android.content.Context
import android.graphics.Bitmap
import android.net.Uri
import com.google.mlkit.vision.barcode.Barcode
import com.google.mlkit.vision.barcode.BarcodeScanning
import com.google.mlkit.vision.common.InputImage

object BarcodeEngine {
    fun scanBitmap(
        bitmap: Bitmap,
        onSuccess: (rawValue: String, format: String) -> Unit,
        onError: (String) -> Unit
    ) {
        val image = InputImage.fromBitmap(bitmap, 0)
        processImage(image, onSuccess, onError)
    }

    fun scanUri(
        context: Context,
        uri: Uri,
        onSuccess: (rawValue: String, format: String) -> Unit,
        onError: (String) -> Unit
    ) {
        try {
            val image = InputImage.fromFilePath(context, uri)
            processImage(image, onSuccess, onError)
        } catch (exception: Exception) {
            onError(exception.message ?: "Could not read barcode image")
        }
    }

    private fun processImage(
        image: InputImage,
        onSuccess: (rawValue: String, format: String) -> Unit,
        onError: (String) -> Unit
    ) {
        val scanner = BarcodeScanning.getClient()
        scanner.process(image)
            .addOnSuccessListener { barcodes ->
                val barcode = barcodes.firstOrNull { !it.rawValue.isNullOrBlank() }
                if (barcode?.rawValue.isNullOrBlank()) {
                    onError("No QR or barcode detected")
                } else {
                    onSuccess(barcode!!.rawValue!!, barcodeFormatName(barcode))
                }
                scanner.close()
            }
            .addOnFailureListener {
                onError(it.message ?: "Barcode scan failed")
                scanner.close()
            }
    }

    private fun barcodeFormatName(barcode: Barcode): String {
        return when (barcode.format) {
            Barcode.FORMAT_QR_CODE -> "QR Code"
            Barcode.FORMAT_AZTEC -> "Aztec"
            Barcode.FORMAT_CODE_128 -> "Code 128"
            Barcode.FORMAT_CODE_39 -> "Code 39"
            Barcode.FORMAT_CODE_93 -> "Code 93"
            Barcode.FORMAT_CODABAR -> "Codabar"
            Barcode.FORMAT_DATA_MATRIX -> "Data Matrix"
            Barcode.FORMAT_EAN_13 -> "EAN-13"
            Barcode.FORMAT_EAN_8 -> "EAN-8"
            Barcode.FORMAT_ITF -> "ITF"
            Barcode.FORMAT_PDF417 -> "PDF417"
            Barcode.FORMAT_UPC_A -> "UPC-A"
            Barcode.FORMAT_UPC_E -> "UPC-E"
            else -> "Unknown"
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ai'
cat > 'app/src/main/java/com/arena/carpartsai/ai/OcrEngine.kt' <<'EOF'
package com.arena.carpartsai.ai

import android.content.Context
import android.net.Uri
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.latin.TextRecognizerOptions

object OcrEngine {
    fun recognizeText(
        context: Context,
        uri: Uri,
        onSuccess: (String) -> Unit,
        onError: (String) -> Unit
    ) {
        try {
            val image = InputImage.fromFilePath(context, uri)
            val recognizer = TextRecognition.getClient(TextRecognizerOptions.DEFAULT_OPTIONS)
            recognizer.process(image)
                .addOnSuccessListener {
                    onSuccess(it.text)
                    recognizer.close()
                }
                .addOnFailureListener {
                    onError(it.message ?: "OCR failed")
                    recognizer.close()
                }
        } catch (exception: Exception) {
            onError(exception.message ?: "Could not open image")
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/catalog'
cat > 'app/src/main/java/com/arena/carpartsai/catalog/CatalogDao.kt' <<'EOF'
package com.arena.carpartsai.catalog

import androidx.paging.PagingSource
import androidx.room.Dao
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query

@Dao
interface CatalogDao {
    @Insert(onConflict = OnConflictStrategy.IGNORE)
    suspend fun insertBrand(entity: CatalogBrandEntity): Long

    @Query("SELECT * FROM catalog_brands WHERE brandCode = :brandCode LIMIT 1")
    suspend fun findBrandByCode(brandCode: String): CatalogBrandEntity?

    @Insert(onConflict = OnConflictStrategy.IGNORE)
    suspend fun insertVehicle(entity: CatalogVehicleEntity): Long

    @Query("SELECT * FROM catalog_vehicles WHERE vehicleKey = :vehicleKey LIMIT 1")
    suspend fun findVehicleByKey(vehicleKey: String): CatalogVehicleEntity?

    @Insert(onConflict = OnConflictStrategy.IGNORE)
    suspend fun insertPart(entity: CatalogPartEntity): Long

    @Query("SELECT * FROM catalog_parts WHERE partNumber = :partNumber LIMIT 1")
    suspend fun findPartByNumber(partNumber: String): CatalogPartEntity?

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsertPartFts(entity: CatalogPartFtsEntity)

    @Query("SELECT * FROM catalog_parts_fts WHERE rowid = :rowId LIMIT 1")
    suspend fun findPartFts(rowId: Long): CatalogPartFtsEntity?

    @Insert(onConflict = OnConflictStrategy.IGNORE)
    suspend fun insertFitment(entity: CatalogFitmentEntity)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertSyncEvent(entity: CatalogSyncEventEntity)

    @Query("SELECT COUNT(*) FROM catalog_brands")
    suspend fun countBrands(): Int

    @Query("SELECT COUNT(*) FROM catalog_vehicles")
    suspend fun countVehicles(): Int

    @Query("SELECT COUNT(*) FROM catalog_parts")
    suspend fun countParts(): Int

    @Query("SELECT COUNT(*) FROM catalog_fitments")
    suspend fun countFitments(): Int

    @Query("SELECT * FROM catalog_sync_events ORDER BY createdAt DESC LIMIT :limit")
    suspend fun recentSyncEvents(limit: Int): List<CatalogSyncEventEntity>

    @Query("SELECT * FROM catalog_parts ORDER BY updatedAt DESC LIMIT :limit")
    suspend fun recentParts(limit: Int): List<CatalogPartEntity>

    @Query("SELECT DISTINCT make FROM catalog_vehicles ORDER BY make")
    suspend fun distinctMakes(): List<String>

    @Query("SELECT DISTINCT model FROM catalog_vehicles WHERE (:make = '' OR make = :make) ORDER BY model")
    suspend fun distinctModels(make: String): List<String>

    @Query("SELECT DISTINCT fuelType FROM catalog_vehicles ORDER BY fuelType")
    suspend fun distinctFuelTypes(): List<String>

    @Query("SELECT DISTINCT category FROM catalog_parts ORDER BY category")
    suspend fun distinctCategories(): List<String>

    @Query(
        """
        SELECT 
            p.id AS partId,
            p.partNumber,
            p.partName,
            p.brandName,
            p.category,
            p.oemOrAftermarket,
            p.supplier,
            p.mrp,
            p.stock,
            p.imageUrl,
            v.make,
            v.model,
            v.variant,
            v.yearStart,
            v.yearEnd,
            v.fuelType,
            v.bodyType,
            v.transmission,
            COALESCE(f.notes, p.fitmentNotes) AS fitmentNotes,
            p.alternatePartNumbers
        FROM catalog_parts p
        JOIN catalog_fitments f ON f.partId = p.id
        JOIN catalog_vehicles v ON v.id = f.vehicleId
        WHERE (:make = '' OR v.make = :make)
          AND (:model = '' OR v.model = :model)
          AND (:fuelType = '' OR v.fuelType = :fuelType)
          AND (:category = '' OR p.category = :category)
        ORDER BY v.make, v.model, p.partName
        """
    )
    fun browseCatalogPaging(
        make: String,
        model: String,
        fuelType: String,
        category: String
    ): PagingSource<Int, CatalogSearchResult>

    @Query(
        """
        SELECT 
            p.id AS partId,
            p.partNumber,
            p.partName,
            p.brandName,
            p.category,
            p.oemOrAftermarket,
            p.supplier,
            p.mrp,
            p.stock,
            p.imageUrl,
            v.make,
            v.model,
            v.variant,
            v.yearStart,
            v.yearEnd,
            v.fuelType,
            v.bodyType,
            v.transmission,
            COALESCE(f.notes, p.fitmentNotes) AS fitmentNotes,
            p.alternatePartNumbers
        FROM catalog_parts_fts
        JOIN catalog_parts p ON p.id = catalog_parts_fts.rowid
        JOIN catalog_fitments f ON f.partId = p.id
        JOIN catalog_vehicles v ON v.id = f.vehicleId
        WHERE catalog_parts_fts MATCH :ftsQuery
          AND (:make = '' OR v.make = :make)
          AND (:model = '' OR v.model = :model)
          AND (:fuelType = '' OR v.fuelType = :fuelType)
          AND (:category = '' OR p.category = :category)
        ORDER BY p.partName
        """
    )
    fun searchCatalogPaging(
        ftsQuery: String,
        make: String,
        model: String,
        fuelType: String,
        category: String
    ): PagingSource<Int, CatalogSearchResult>

    @Query("DELETE FROM catalog_fitments")
    suspend fun clearFitments()

    @Query("DELETE FROM catalog_parts_fts")
    suspend fun clearPartFts()

    @Query("DELETE FROM catalog_parts")
    suspend fun clearParts()

    @Query("DELETE FROM catalog_vehicles")
    suspend fun clearVehicles()

    @Query("DELETE FROM catalog_brands")
    suspend fun clearBrands()
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/catalog'
cat > 'app/src/main/java/com/arena/carpartsai/catalog/CatalogDatabase.kt' <<'EOF'
package com.arena.carpartsai.catalog

import android.content.Context
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase

@Database(
    entities = [
        CatalogBrandEntity::class,
        CatalogVehicleEntity::class,
        CatalogPartEntity::class,
        CatalogPartFtsEntity::class,
        CatalogFitmentEntity::class,
        CatalogSyncEventEntity::class
    ],
    version = 2,
    exportSchema = false
)
abstract class CatalogDatabase : RoomDatabase() {
    abstract fun catalogDao(): CatalogDao

    companion object {
        @Volatile
        private var INSTANCE: CatalogDatabase? = null

        fun getInstance(context: Context): CatalogDatabase {
            return INSTANCE ?: synchronized(this) {
                INSTANCE ?: Room.databaseBuilder(
                    context.applicationContext,
                    CatalogDatabase::class.java,
                    "car_parts_catalog.db"
                ).fallbackToDestructiveMigration().build().also { INSTANCE = it }
            }
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/catalog'
cat > 'app/src/main/java/com/arena/carpartsai/catalog/CatalogModels.kt' <<'EOF'
package com.arena.carpartsai.catalog

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Fts4
import androidx.room.Index
import androidx.room.PrimaryKey

@Entity(
    tableName = "catalog_brands",
    indices = [Index(value = ["brandCode"], unique = true)]
)
data class CatalogBrandEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val brandCode: String,
    val name: String,
    val country: String = "India",
    val segment: String = "Passenger Car",
    val active: Boolean = true,
    val updatedAt: Long = System.currentTimeMillis()
)

@Entity(
    tableName = "catalog_vehicles",
    foreignKeys = [
        ForeignKey(
            entity = CatalogBrandEntity::class,
            parentColumns = ["id"],
            childColumns = ["brandId"],
            onDelete = ForeignKey.CASCADE
        )
    ],
    indices = [
        Index(value = ["brandId"]),
        Index(value = ["vehicleKey"], unique = true),
        Index(value = ["make", "model", "variant"])
    ]
)
data class CatalogVehicleEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val brandId: Long,
    val vehicleKey: String,
    val make: String,
    val model: String,
    val variant: String,
    val yearStart: Int,
    val yearEnd: Int,
    val fuelType: String,
    val engineCode: String,
    val bodyType: String,
    val transmission: String,
    val market: String = "India",
    val updatedAt: Long = System.currentTimeMillis()
)

@Entity(
    tableName = "catalog_parts",
    indices = [
        Index(value = ["partNumber"], unique = true),
        Index(value = ["normalizedPartNumber"]),
        Index(value = ["category"]),
        Index(value = ["brandName"])
    ]
)
data class CatalogPartEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val partNumber: String,
    val normalizedPartNumber: String,
    val partName: String,
    val brandName: String,
    val category: String,
    val oemOrAftermarket: String,
    val supplier: String,
    val mrp: Double,
    val stock: Int,
    val warrantyMonths: Int,
    val fitmentNotes: String,
    val alternatePartNumbers: String,
    val hsnCode: String,
    val gstRate: Double,
    val imageUrl: String,
    val syncSource: String,
    val updatedAt: Long = System.currentTimeMillis()
)

@Fts4(tableName = "catalog_parts_fts")
data class CatalogPartFtsEntity(
    @PrimaryKey
    @ColumnInfo(name = "rowid")
    val rowId: Long,
    val partNumber: String,
    val partName: String,
    val brandName: String,
    val category: String,
    val supplier: String,
    val vehicleText: String,
    val alternatePartNumbers: String,
    val fitmentNotes: String
)

@Entity(
    tableName = "catalog_fitments",
    primaryKeys = ["partId", "vehicleId"],
    foreignKeys = [
        ForeignKey(
            entity = CatalogPartEntity::class,
            parentColumns = ["id"],
            childColumns = ["partId"],
            onDelete = ForeignKey.CASCADE
        ),
        ForeignKey(
            entity = CatalogVehicleEntity::class,
            parentColumns = ["id"],
            childColumns = ["vehicleId"],
            onDelete = ForeignKey.CASCADE
        )
    ],
    indices = [Index(value = ["vehicleId"]), Index(value = ["partId"])]
)
data class CatalogFitmentEntity(
    val partId: Long,
    val vehicleId: Long,
    val fitmentType: String = "Direct",
    val confidence: Int = 100,
    val notes: String = ""
)

@Entity(tableName = "catalog_sync_events")
data class CatalogSyncEventEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val source: String,
    val status: String,
    val importedBrands: Int,
    val importedVehicles: Int,
    val importedParts: Int,
    val importedFitments: Int,
    val note: String,
    val createdAt: Long = System.currentTimeMillis()
)

data class CatalogImportRow(
    val brand: String,
    val model: String,
    val variant: String,
    val yearStart: Int,
    val yearEnd: Int,
    val fuelType: String,
    val engineCode: String,
    val bodyType: String,
    val transmission: String,
    val partNumber: String,
    val partName: String,
    val category: String,
    val oemOrAftermarket: String,
    val supplier: String,
    val mrp: Double,
    val stock: Int,
    val warrantyMonths: Int,
    val fitmentNotes: String,
    val alternatePartNumbers: String,
    val hsnCode: String,
    val gstRate: Double,
    val imageUrl: String,
    val syncSource: String
)

data class CatalogStats(
    val brandCount: Int = 0,
    val vehicleCount: Int = 0,
    val partCount: Int = 0,
    val fitmentCount: Int = 0
)

data class CatalogImportResult(
    val success: Boolean,
    val source: String,
    val importedBrands: Int,
    val importedVehicles: Int,
    val importedParts: Int,
    val importedFitments: Int,
    val message: String
)

data class CatalogSearchResult(
    @ColumnInfo(name = "partId") val partId: Long,
    val partNumber: String,
    val partName: String,
    val brandName: String,
    val category: String,
    val oemOrAftermarket: String,
    val supplier: String,
    val mrp: Double,
    val stock: Int,
    val imageUrl: String,
    val make: String,
    val model: String,
    val variant: String,
    val yearStart: Int,
    val yearEnd: Int,
    val fuelType: String,
    val bodyType: String,
    val transmission: String,
    val fitmentNotes: String,
    val alternatePartNumbers: String
)

data class CatalogFilterOptions(
    val makes: List<String> = emptyList(),
    val models: List<String> = emptyList(),
    val fuelTypes: List<String> = emptyList(),
    val categories: List<String> = emptyList()
)
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/catalog'
cat > 'app/src/main/java/com/arena/carpartsai/catalog/CatalogRepository.kt' <<'EOF'
package com.arena.carpartsai.catalog

import android.content.Context
import android.net.Uri
import androidx.paging.Pager
import androidx.paging.PagingConfig
import androidx.paging.PagingData
import androidx.room.withTransaction
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL

class CatalogRepository(context: Context) {
    private val database = CatalogDatabase.getInstance(context)
    private val dao = database.catalogDao()

    suspend fun getStats(): CatalogStats = withContext(Dispatchers.IO) {
        CatalogStats(
            brandCount = dao.countBrands(),
            vehicleCount = dao.countVehicles(),
            partCount = dao.countParts(),
            fitmentCount = dao.countFitments()
        )
    }

    suspend fun getFilterOptions(selectedMake: String = ""): CatalogFilterOptions = withContext(Dispatchers.IO) {
        CatalogFilterOptions(
            makes = dao.distinctMakes(),
            models = dao.distinctModels(selectedMake),
            fuelTypes = dao.distinctFuelTypes(),
            categories = dao.distinctCategories()
        )
    }

    fun searchPager(
        query: String,
        make: String,
        model: String,
        fuelType: String,
        category: String
    ): Flow<PagingData<CatalogSearchResult>> {
        val cleanedMake = make.trim()
        val cleanedModel = model.trim()
        val cleanedFuel = fuelType.trim()
        val cleanedCategory = category.trim()
        val normalizedQuery = query.trim()

        return Pager(
            config = PagingConfig(pageSize = 25, prefetchDistance = 8, enablePlaceholders = false),
            pagingSourceFactory = {
                if (normalizedQuery.isBlank()) {
                    dao.browseCatalogPaging(cleanedMake, cleanedModel, cleanedFuel, cleanedCategory)
                } else {
                    dao.searchCatalogPaging(toFtsQuery(normalizedQuery), cleanedMake, cleanedModel, cleanedFuel, cleanedCategory)
                }
            }
        ).flow
    }

    suspend fun recentEvents(limit: Int = 6): List<CatalogSyncEventEntity> = withContext(Dispatchers.IO) {
        dao.recentSyncEvents(limit)
    }

    suspend fun recentParts(limit: Int = 10): List<CatalogPartEntity> = withContext(Dispatchers.IO) {
        dao.recentParts(limit)
    }

    suspend fun seedIndianCatalog(): CatalogImportResult = withContext(Dispatchers.IO) {
        importRows(
            rows = CatalogSeedBuilder.buildSampleRows(),
            source = "Seed Indian catalog"
        )
    }

    suspend fun importFromUri(context: Context, uri: Uri): CatalogImportResult = withContext(Dispatchers.IO) {
        val raw = context.contentResolver.openInputStream(uri)?.bufferedReader()?.use { it.readText() }
            ?.replace("\uFEFF", "")
            ?.trim()
            ?: return@withContext CatalogImportResult(
                success = false,
                source = "File import",
                importedBrands = 0,
                importedVehicles = 0,
                importedParts = 0,
                importedFitments = 0,
                message = "Could not read selected file"
            )

        importFromRaw(raw, "File import")
    }

    suspend fun syncFromEndpoint(url: String, apiKey: String): CatalogImportResult = withContext(Dispatchers.IO) {
        if (url.isBlank()) {
            return@withContext CatalogImportResult(
                success = false,
                source = "Catalog sync",
                importedBrands = 0,
                importedVehicles = 0,
                importedParts = 0,
                importedFitments = 0,
                message = "Catalog sync URL is empty"
            )
        }

        return@withContext try {
            val connection = (URL(url).openConnection() as HttpURLConnection).apply {
                requestMethod = "GET"
                connectTimeout = 20_000
                readTimeout = 20_000
                useCaches = false
                instanceFollowRedirects = true
                setRequestProperty("Accept", "application/json")
                if (apiKey.isNotBlank()) {
                    setRequestProperty("Authorization", "Bearer $apiKey")
                    setRequestProperty("X-API-Key", apiKey)
                }
            }
            val raw = try {
                val stream = if (connection.responseCode in 200..299) connection.inputStream else connection.errorStream
                stream?.bufferedReader()?.use { it.readText() }.orEmpty().trim()
            } finally {
                connection.disconnect()
            }
            if (connection.responseCode !in 200..299) {
                val failed = CatalogImportResult(
                    success = false,
                    source = "Catalog sync",
                    importedBrands = 0,
                    importedVehicles = 0,
                    importedParts = 0,
                    importedFitments = 0,
                    message = raw.take(220).ifBlank { "Catalog sync failed with HTTP ${connection.responseCode}" }
                )
                logEvent(failed)
                failed
            } else {
                importFromRaw(raw, "Catalog sync")
            }
        } catch (exception: Exception) {
            val failed = CatalogImportResult(
                success = false,
                source = "Catalog sync",
                importedBrands = 0,
                importedVehicles = 0,
                importedParts = 0,
                importedFitments = 0,
                message = exception.message ?: "Catalog sync failed"
            )
            logEvent(failed)
            failed
        }
    }

    suspend fun clearCatalog(): CatalogImportResult = withContext(Dispatchers.IO) {
        database.withTransaction {
            dao.clearFitments()
            dao.clearPartFts()
            dao.clearParts()
            dao.clearVehicles()
            dao.clearBrands()
        }
        val result = CatalogImportResult(
            success = true,
            source = "Clear catalog",
            importedBrands = 0,
            importedVehicles = 0,
            importedParts = 0,
            importedFitments = 0,
            message = "Catalog tables cleared"
        )
        logEvent(result)
        result
    }

    private suspend fun importFromRaw(raw: String, source: String): CatalogImportResult {
        val rows = when {
            raw.startsWith("[") -> parseJsonArray(raw)
            raw.startsWith("{") -> parseJsonObject(raw)
            else -> parseCsv(raw)
        }

        if (rows.isEmpty()) {
            val failed = CatalogImportResult(
                success = false,
                source = source,
                importedBrands = 0,
                importedVehicles = 0,
                importedParts = 0,
                importedFitments = 0,
                message = "No valid catalog rows found in source"
            )
            logEvent(failed)
            return failed
        }
        return importRows(rows, source)
    }

    private suspend fun importRows(rows: List<CatalogImportRow>, source: String): CatalogImportResult {
        var newBrands = 0
        var newVehicles = 0
        var newParts = 0
        var newFitments = 0

        database.withTransaction {
            val brandCache = mutableMapOf<String, Long>()
            val vehicleCache = mutableMapOf<String, Long>()
            val partCache = mutableMapOf<String, Long>()

            rows.forEach { row ->
                val brandCode = normalizeCode(row.brand)
                val brandId = brandCache[brandCode] ?: run {
                    val inserted = dao.insertBrand(
                        CatalogBrandEntity(
                            brandCode = brandCode,
                            name = row.brand.trim().ifBlank { "Unknown" }
                        )
                    )
                    val resolved = if (inserted > 0) {
                        newBrands += 1
                        inserted
                    } else {
                        dao.findBrandByCode(brandCode)?.id ?: 0L
                    }
                    brandCache[brandCode] = resolved
                    resolved
                }

                val vehicleKey = listOf(
                    brandCode,
                    normalizeCode(row.model),
                    normalizeCode(row.variant),
                    row.yearStart,
                    row.yearEnd,
                    normalizeCode(row.engineCode)
                ).joinToString("-")

                val vehicleId = vehicleCache[vehicleKey] ?: run {
                    val inserted = dao.insertVehicle(
                        CatalogVehicleEntity(
                            brandId = brandId,
                            vehicleKey = vehicleKey,
                            make = row.brand,
                            model = row.model,
                            variant = row.variant,
                            yearStart = row.yearStart,
                            yearEnd = row.yearEnd,
                            fuelType = row.fuelType,
                            engineCode = row.engineCode,
                            bodyType = row.bodyType,
                            transmission = row.transmission
                        )
                    )
                    val resolved = if (inserted > 0) {
                        newVehicles += 1
                        inserted
                    } else {
                        dao.findVehicleByKey(vehicleKey)?.id ?: 0L
                    }
                    vehicleCache[vehicleKey] = resolved
                    resolved
                }

                val partNumber = row.partNumber.trim()
                val partId = partCache[partNumber] ?: run {
                    val inserted = dao.insertPart(
                        CatalogPartEntity(
                            partNumber = partNumber,
                            normalizedPartNumber = normalizeCode(partNumber),
                            partName = row.partName,
                            brandName = row.brand,
                            category = row.category,
                            oemOrAftermarket = row.oemOrAftermarket,
                            supplier = row.supplier,
                            mrp = row.mrp,
                            stock = row.stock,
                            warrantyMonths = row.warrantyMonths,
                            fitmentNotes = row.fitmentNotes,
                            alternatePartNumbers = row.alternatePartNumbers,
                            hsnCode = row.hsnCode,
                            gstRate = row.gstRate,
                            imageUrl = row.imageUrl,
                            syncSource = row.syncSource.ifBlank { source }
                        )
                    )
                    val resolved = if (inserted > 0) {
                        newParts += 1
                        inserted
                    } else {
                        dao.findPartByNumber(partNumber)?.id ?: 0L
                    }
                    partCache[partNumber] = resolved
                    resolved
                }

                dao.insertFitment(
                    CatalogFitmentEntity(
                        partId = partId,
                        vehicleId = vehicleId,
                        notes = row.fitmentNotes
                    )
                )
                newFitments += 1

                val vehicleText = listOf(row.brand, row.model, row.variant, row.fuelType, row.engineCode, row.bodyType, row.transmission)
                    .joinToString(" ")
                val existingFts = dao.findPartFts(partId)
                val mergedVehicleText = mergeSearchText(existingFts?.vehicleText.orEmpty(), vehicleText)
                val mergedNotes = mergeSearchText(existingFts?.fitmentNotes.orEmpty(), row.fitmentNotes)
                val mergedAlternates = mergeSearchText(existingFts?.alternatePartNumbers.orEmpty(), row.alternatePartNumbers)
                dao.upsertPartFts(
                    CatalogPartFtsEntity(
                        rowId = partId,
                        partNumber = partNumber,
                        partName = row.partName,
                        brandName = row.brand,
                        category = row.category,
                        supplier = row.supplier,
                        vehicleText = mergedVehicleText,
                        alternatePartNumbers = mergedAlternates,
                        fitmentNotes = mergedNotes
                    )
                )
            }
        }

        val result = CatalogImportResult(
            success = true,
            source = source,
            importedBrands = newBrands,
            importedVehicles = newVehicles,
            importedParts = newParts,
            importedFitments = newFitments,
            message = "Imported ${rows.size} rows into catalog architecture"
        )
        logEvent(result)
        return result
    }

    private suspend fun logEvent(result: CatalogImportResult) {
        dao.insertSyncEvent(
            CatalogSyncEventEntity(
                source = result.source,
                status = if (result.success) "Success" else "Failed",
                importedBrands = result.importedBrands,
                importedVehicles = result.importedVehicles,
                importedParts = result.importedParts,
                importedFitments = result.importedFitments,
                note = result.message
            )
        )
    }

    private fun parseJsonArray(raw: String): List<CatalogImportRow> {
        val array = JSONArray(raw)
        val rows = mutableListOf<CatalogImportRow>()
        for (index in 0 until array.length()) {
            val obj = array.optJSONObject(index) ?: continue
            jsonToRow(obj)?.let(rows::add)
        }
        return rows
    }

    private fun parseJsonObject(raw: String): List<CatalogImportRow> {
        val json = JSONObject(raw)
        val data = json.optJSONArray("data")
        if (data != null) return parseJsonArray(data.toString())
        return listOfNotNull(jsonToRow(json))
    }

    private fun jsonToRow(obj: JSONObject): CatalogImportRow? {
        val brand = firstString(obj, "brand", "make")
        val model = firstString(obj, "model")
        val partNumber = firstString(obj, "partNumber", "sku", "code")
        val partName = firstString(obj, "partName", "name", "title")
        if (brand.isBlank() || model.isBlank() || partNumber.isBlank() || partName.isBlank()) return null
        return CatalogImportRow(
            brand = brand,
            model = model,
            variant = firstString(obj, "variant", "trim", "grade").ifBlank { "Standard" },
            yearStart = firstString(obj, "yearStart", "fromYear").toIntOrNull() ?: 2015,
            yearEnd = firstString(obj, "yearEnd", "toYear").toIntOrNull() ?: 2026,
            fuelType = firstString(obj, "fuelType", "fuel").ifBlank { "Petrol" },
            engineCode = firstString(obj, "engineCode", "engine").ifBlank { "Unknown" },
            bodyType = firstString(obj, "bodyType").ifBlank { "Passenger" },
            transmission = firstString(obj, "transmission").ifBlank { "Manual" },
            partNumber = partNumber,
            partName = partName,
            category = firstString(obj, "category").ifBlank { "Misc" },
            oemOrAftermarket = firstString(obj, "oemOrAftermarket", "type").ifBlank { "OEM" },
            supplier = firstString(obj, "supplier", "vendor").ifBlank { "Unknown Supplier" },
            mrp = firstString(obj, "mrp", "price").toDoubleOrNull() ?: 0.0,
            stock = firstString(obj, "stock", "qty").toIntOrNull() ?: 0,
            warrantyMonths = firstString(obj, "warrantyMonths", "warranty").toIntOrNull() ?: 0,
            fitmentNotes = firstString(obj, "fitmentNotes", "notes"),
            alternatePartNumbers = firstString(obj, "alternatePartNumbers", "alternates"),
            hsnCode = firstString(obj, "hsnCode", "hsn"),
            gstRate = firstString(obj, "gstRate", "gst").toDoubleOrNull() ?: 18.0,
            imageUrl = firstString(obj, "imageUrl", "image"),
            syncSource = firstString(obj, "syncSource", "source").ifBlank { "JSON import" }
        )
    }

    private fun parseCsv(raw: String): List<CatalogImportRow> {
        val lines = raw.lines().filter { it.isNotBlank() }
        if (lines.isEmpty()) return emptyList()
        val headers = splitCsvLine(lines.first()).map { it.trim() }
        return lines.drop(1).mapNotNull { line ->
            val values = splitCsvLine(line)
            val map = headers.mapIndexed { index, header ->
                header to values.getOrElse(index) { "" }
            }.toMap()
            val brand = map["brand"].orEmpty()
            val model = map["model"].orEmpty()
            val partNumber = map["partNumber"].orEmpty()
            val partName = map["partName"].orEmpty()
            if (brand.isBlank() || model.isBlank() || partNumber.isBlank() || partName.isBlank()) {
                null
            } else {
                CatalogImportRow(
                    brand = brand,
                    model = model,
                    variant = map["variant"].orEmpty().ifBlank { "Standard" },
                    yearStart = map["yearStart"].toIntOrNull() ?: 2015,
                    yearEnd = map["yearEnd"].toIntOrNull() ?: 2026,
                    fuelType = map["fuelType"].orEmpty().ifBlank { "Petrol" },
                    engineCode = map["engineCode"].orEmpty().ifBlank { "Unknown" },
                    bodyType = map["bodyType"].orEmpty().ifBlank { "Passenger" },
                    transmission = map["transmission"].orEmpty().ifBlank { "Manual" },
                    partNumber = partNumber,
                    partName = partName,
                    category = map["category"].orEmpty().ifBlank { "Misc" },
                    oemOrAftermarket = map["oemOrAftermarket"].orEmpty().ifBlank { "OEM" },
                    supplier = map["supplier"].orEmpty().ifBlank { "Unknown Supplier" },
                    mrp = map["mrp"].toDoubleOrNull() ?: 0.0,
                    stock = map["stock"].toIntOrNull() ?: 0,
                    warrantyMonths = map["warrantyMonths"].toIntOrNull() ?: 0,
                    fitmentNotes = map["fitmentNotes"].orEmpty(),
                    alternatePartNumbers = map["alternatePartNumbers"].orEmpty(),
                    hsnCode = map["hsnCode"].orEmpty(),
                    gstRate = map["gstRate"].toDoubleOrNull() ?: 18.0,
                    imageUrl = map["imageUrl"].orEmpty(),
                    syncSource = map["syncSource"].orEmpty().ifBlank { "CSV import" }
                )
            }
        }
    }

    private fun splitCsvLine(line: String): List<String> {
        val result = mutableListOf<String>()
        val current = StringBuilder()
        var inQuotes = false
        var index = 0
        while (index < line.length) {
            val char = line[index]
            when {
                char == '"' -> inQuotes = !inQuotes
                char == ',' && !inQuotes -> {
                    result.add(current.toString().trim())
                    current.clear()
                }
                else -> current.append(char)
            }
            index++
        }
        result.add(current.toString().trim())
        return result
    }

    private fun mergeSearchText(existing: String, incoming: String): String {
        if (incoming.isBlank()) return existing
        if (existing.isBlank()) return incoming
        return listOf(existing, incoming).distinct().joinToString(" ")
    }

    private fun firstString(json: JSONObject, vararg keys: String): String {
        keys.forEach { key ->
            val value = json.optString(key)
            if (value.isNotBlank()) return value
        }
        return ""
    }

    private fun normalizeCode(value: String): String =
        value.trim().uppercase().replace("[^A-Z0-9]".toRegex(), "")

    private fun toFtsQuery(query: String): String {
        return query.split(" ")
            .map { it.trim() }
            .filter { it.isNotBlank() }
            .joinToString(" AND ") { "${it.replace("\"", "")}*" }
            .ifBlank { "*" }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/catalog'
cat > 'app/src/main/java/com/arena/carpartsai/catalog/CatalogSeedBuilder.kt' <<'EOF'
package com.arena.carpartsai.catalog

object CatalogSeedBuilder {
    private val brandModels = linkedMapOf(
        "MARUTI" to listOf("Alto 800", "WagonR", "Swift", "Dzire", "Baleno", "Brezza", "Ertiga"),
        "HYUNDAI" to listOf("Grand i10", "i20", "Venue", "Creta", "Verna"),
        "TATA" to listOf("Tiago", "Altroz", "Punch", "Nexon", "Harrier", "Safari"),
        "MAHINDRA" to listOf("Bolero", "Scorpio", "XUV300", "XUV700", "Thar"),
        "TOYOTA" to listOf("Glanza", "Innova", "Fortuner", "Urban Cruiser", "Etios"),
        "HONDA" to listOf("Amaze", "City", "Jazz", "WR-V", "Brio"),
        "KIA" to listOf("Sonet", "Seltos", "Carens"),
        "RENAULT" to listOf("Kwid", "Triber", "Kiger", "Duster"),
        "NISSAN" to listOf("Magnite", "Sunny", "Terrano", "Micra"),
        "VOLKSWAGEN" to listOf("Polo", "Vento", "Taigun", "Virtus"),
        "SKODA" to listOf("Rapid", "Slavia", "Kushaq", "Laura"),
        "FORD" to listOf("Figo", "Aspire", "EcoSport", "Endeavour"),
        "CHEVROLET" to listOf("Beat", "Sail", "Cruze", "Enjoy"),
        "FIAT" to listOf("Punto", "Linea", "Avventura"),
        "MG" to listOf("Hector", "Astor", "Gloster", "Comet EV", "ZS EV"),
        "JEEP" to listOf("Compass", "Meridian")
    )

    private val partTemplates = listOf(
        PartTemplate("Front Brake Pad Set", "Brakes", "OEM", 1450.0, 8, 6, "87083000"),
        PartTemplate("Rear Brake Shoe Kit", "Brakes", "Aftermarket", 980.0, 6, 6, "87083000"),
        PartTemplate("Oil Filter", "Filters", "OEM", 320.0, 14, 3, "84212300"),
        PartTemplate("Air Filter", "Filters", "Aftermarket", 540.0, 10, 3, "84213100"),
        PartTemplate("Cabin Filter", "Filters", "Aftermarket", 450.0, 7, 3, "84213990"),
        PartTemplate("Spark Plug Set", "Ignition", "Aftermarket", 760.0, 9, 0, "85111000"),
        PartTemplate("Clutch Kit", "Transmission", "OEM", 2850.0, 4, 12, "87089300"),
        PartTemplate("Front Shock Absorber", "Suspension", "Aftermarket", 1890.0, 5, 6, "87088000"),
        PartTemplate("Wheel Bearing Kit", "Wheel Drive", "Aftermarket", 1330.0, 6, 6, "84822090"),
        PartTemplate("Radiator Hose", "Cooling", "OEM", 690.0, 8, 3, "40093100"),
        PartTemplate("Alternator Belt", "Engine", "Aftermarket", 570.0, 10, 0, "40103990"),
        PartTemplate("Fuel Pump Module", "Fuel", "OEM", 3980.0, 3, 6, "84133090")
    )

    fun supportedBrandNames(): List<String> = brandModels.keys.toList()

    fun buildSampleRows(): List<CatalogImportRow> {
        val rows = mutableListOf<CatalogImportRow>()
        brandModels.forEach { (brand, models) ->
            models.forEachIndexed { modelIndex, model ->
                val variants = listOf("Base", "Mid", "Top")
                variants.forEachIndexed { variantIndex, variant ->
                    val yearStart = 2015 + (modelIndex % 5)
                    val yearEnd = 2026
                    val fuelType = when {
                        model.contains("EV") -> "Electric"
                        variantIndex == 2 && (brand == "MAHINDRA" || brand == "TOYOTA") -> "Diesel"
                        else -> "Petrol"
                    }
                    val engineCode = when (fuelType) {
                        "Diesel" -> "D${model.take(2).uppercase()}${variantIndex + 1}"
                        "Electric" -> "EV${model.take(2).uppercase()}${variantIndex + 1}"
                        else -> "P${model.take(2).uppercase()}${variantIndex + 1}"
                    }
                    val bodyType = when {
                        model.contains("Fortuner") || model.contains("Harrier") || model.contains("Safari") || model.contains("Thar") || model.contains("Compass") || model.contains("Meridian") || model.contains("Creta") || model.contains("Seltos") || model.contains("Venue") || model.contains("Kushaq") || model.contains("Taigun") || model.contains("Nexon") || model.contains("Punch") || model.contains("Astor") || model.contains("Gloster") -> "SUV"
                        model.contains("Ertiga") || model.contains("Carens") || model.contains("Innova") || model.contains("Enjoy") || model.contains("Triber") -> "MPV"
                        else -> "Hatch/Sedan"
                    }
                    val transmission = if (variantIndex == 2) "Automatic" else "Manual"
                    partTemplates.forEachIndexed { partIndex, template ->
                        val modelCode = model.replace("[^A-Za-z0-9]".toRegex(), "").uppercase().take(6)
                        val variantCode = variant.take(1).uppercase()
                        val partNumber = "$brand-$modelCode-$variantCode-${partIndex + 1}".replace(" ", "")
                        rows += CatalogImportRow(
                            brand = brand,
                            model = model,
                            variant = variant,
                            yearStart = yearStart,
                            yearEnd = yearEnd,
                            fuelType = fuelType,
                            engineCode = engineCode,
                            bodyType = bodyType,
                            transmission = transmission,
                            partNumber = partNumber,
                            partName = "${template.name} - $model",
                            category = template.category,
                            oemOrAftermarket = template.kind,
                            supplier = if (template.kind == "OEM") "$brand Genuine Parts" else "India Aftermarket Network",
                            mrp = template.baseMrp + (variantIndex * 55) + (modelIndex * 10),
                            stock = template.stock + (variantIndex * 2),
                            warrantyMonths = template.warrantyMonths,
                            fitmentNotes = "$model $variant ($fuelType) fitment for India-market vehicles.",
                            alternatePartNumbers = "$partNumber-A,$partNumber-B",
                            hsnCode = template.hsnCode,
                            gstRate = 18.0,
                            imageUrl = "",
                            syncSource = "Seeded Indian catalog"
                        )
                    }
                }
            }
        }
        return rows
    }

    private data class PartTemplate(
        val name: String,
        val category: String,
        val kind: String,
        val baseMrp: Double,
        val stock: Int,
        val warrantyMonths: Int,
        val hsnCode: String
    )
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/data'
cat > 'app/src/main/java/com/arena/carpartsai/data/Models.kt' <<'EOF'
package com.arena.carpartsai.data

enum class CloudProvider { Gemini, OpenRouter }
enum class JobStatus { Draft, InProgress, Done }
enum class IdeaStatus { Built, Hook, Planned }

data class Part(
    val id: String,
    val name: String,
    val partNumber: String,
    val brand: String,
    val category: String,
    val stock: Int,
    val reorderLevel: Int,
    val supplier: String,
    val unitPrice: Double,
    val monthlyDemand: Int,
    val vehicleTags: List<String>,
    val barcode: String = "",
    val alternativeCodes: List<String> = emptyList(),
    val description: String = "",
    val warrantyMonths: Int = 0
)

data class ProductLookupResult(
    val code: String,
    val format: String,
    val rawValue: String,
    val payloadType: String = "text",
    val sourceNote: String = "",
    val localPart: Part? = null,
    val remoteName: String = "",
    val remoteBrand: String = "",
    val remotePartNumber: String = "",
    val remotePrice: Double? = null,
    val remoteStock: Int? = null,
    val remoteSupplier: String = "",
    val remoteDescription: String = "",
    val remoteUrl: String = "",
    val parsedFields: Map<String, String> = emptyMap()
)

data class ScanHistoryItem(
    val id: String,
    val code: String,
    val format: String,
    val title: String,
    val timestamp: String,
    val note: String
)

data class InvoiceLine(
    val rawText: String,
    val detectedCode: String,
    val description: String,
    val quantity: Int,
    val unitPrice: Double,
    val matchedPartId: String? = null
)

data class Invoice(
    val id: String,
    val supplier: String,
    val invoiceNumber: String,
    val date: String,
    val total: Double,
    val source: String,
    val lines: List<InvoiceLine>
)

data class ParsedInvoiceDraft(
    val supplier: String = "",
    val invoiceNumber: String = "",
    val date: String = "",
    val total: Double = 0.0,
    val rawText: String = "",
    val lines: List<InvoiceLine> = emptyList(),
    val notes: List<String> = emptyList()
)

data class VehicleProfile(
    val id: String,
    val nickname: String,
    val vin: String,
    val registration: String,
    val make: String,
    val model: String,
    val year: String,
    val engine: String,
    val notes: String = ""
)

data class ServiceJob(
    val id: String,
    val title: String,
    val vehicleId: String,
    val complaint: String,
    val mechanic: String,
    val status: JobStatus,
    val suggestedPartNumbers: List<String> = emptyList(),
    val notes: String = "",
    val estimatedValue: Double = 0.0
)

data class Diagram(
    val id: String,
    val title: String,
    val assembly: String,
    val hotspots: List<String>,
    val note: String
)

data class InsightCard(
    val title: String,
    val detail: String,
    val severity: String
)

data class SupplierOffer(
    val partNumber: String,
    val supplier: String,
    val price: Double
)

data class AiIdea(
    val title: String,
    val description: String,
    val status: IdeaStatus
)

data class AppSettings(
    val useOfflineAi: Boolean = true,
    val useCloudFallback: Boolean = true,
    val cloudProvider: CloudProvider = CloudProvider.Gemini,
    val apiKey: String = "",
    val cloudModel: String = "gemini-3.5-flash",
    val productLookupUrl: String = "",
    val productLookupApiKey: String = "",
    val catalogSyncUrl: String = "",
    val catalogSyncApiKey: String = ""
)
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/data'
cat > 'app/src/main/java/com/arena/carpartsai/data/SampleData.kt' <<'EOF'
package com.arena.carpartsai.data

object SampleData {
    val parts = listOf(
        Part(
            id = "P1",
            name = "Front Brake Pad Set",
            partNumber = "BPS-SW19-F",
            brand = "Boswin",
            category = "Brakes",
            stock = 12,
            reorderLevel = 6,
            supplier = "Metro Auto Hub",
            unitPrice = 1550.0,
            monthlyDemand = 9,
            vehicleTags = listOf("Swift 2019", "Swift Petrol", "Maruti"),
            barcode = "890100000001",
            alternativeCodes = listOf("SW19FPAD", "BP-SW-2019-F", "QR-SWIFT-BRAKE-01"),
            description = "Low-noise ceramic compound for front axle.",
            warrantyMonths = 6
        ),
        Part(
            id = "P2",
            name = "Oil Filter Diesel",
            partNumber = "OF-INN-D2",
            brand = "FilterMax",
            category = "Filters",
            stock = 4,
            reorderLevel = 8,
            supplier = "Prime Lubes & Parts",
            unitPrice = 320.0,
            monthlyDemand = 18,
            vehicleTags = listOf("Innova 2.4", "Innova Diesel", "Toyota"),
            barcode = "890100000002",
            alternativeCodes = listOf("INNOVA-OIL-D", "OFD24", "QR-INNOVA-OIL-02"),
            description = "Spin-on filter for diesel engines.",
            warrantyMonths = 3
        ),
        Part(
            id = "P3",
            name = "Clutch Plate Kit",
            partNumber = "CP-HY-EON",
            brand = "DriveSure",
            category = "Transmission",
            stock = 2,
            reorderLevel = 4,
            supplier = "Metro Auto Hub",
            unitPrice = 2850.0,
            monthlyDemand = 3,
            vehicleTags = listOf("Hyundai Eon", "Hyundai Petrol"),
            barcode = "890100000003",
            alternativeCodes = listOf("HYEONCLUTCH", "CP-EON"),
            description = "Pressure plate + clutch disc kit.",
            warrantyMonths = 12
        ),
        Part(
            id = "P4",
            name = "Spark Plug Set",
            partNumber = "SP-KTM-4",
            brand = "Ignix",
            category = "Ignition",
            stock = 40,
            reorderLevel = 12,
            supplier = "Spark Central",
            unitPrice = 640.0,
            monthlyDemand = 4,
            vehicleTags = listOf("KTM 390", "Motorcycle"),
            barcode = "890100000004",
            description = "Iridium set for performance engines.",
            warrantyMonths = 0
        ),
        Part(
            id = "P5",
            name = "Rear Brake Shoe",
            partNumber = "BS-SW19-R",
            brand = "Boswin",
            category = "Brakes",
            stock = 15,
            reorderLevel = 5,
            supplier = "Metro Auto Hub",
            unitPrice = 990.0,
            monthlyDemand = 5,
            vehicleTags = listOf("Swift 2019", "Maruti"),
            barcode = "890100000005",
            description = "Rear brake shoe replacement set.",
            warrantyMonths = 6
        ),
        Part(
            id = "P6",
            name = "Front Brake Pad Set",
            partNumber = "BP-SW-2019-F",
            brand = "Boswin",
            category = "Brakes",
            stock = 3,
            reorderLevel = 5,
            supplier = "Alternate Trade Links",
            unitPrice = 1490.0,
            monthlyDemand = 9,
            vehicleTags = listOf("Swift 2019", "Maruti"),
            barcode = "890100000006",
            description = "Possible duplicate code variant for same brake pad.",
            warrantyMonths = 6
        )
    )

    val vehicles = listOf(
        VehicleProfile(
            id = "V1",
            nickname = "Sharma Garage Swift",
            vin = "MA3EJKD1S00123456",
            registration = "UP32AB1234",
            make = "Maruti",
            model = "Swift",
            year = "2019",
            engine = "1.2 Petrol",
            notes = "Regular service customer"
        ),
        VehicleProfile(
            id = "V2",
            nickname = "Taxi Innova",
            vin = "MBJ11A1234K567890",
            registration = "DL1RT8890",
            make = "Toyota",
            model = "Innova",
            year = "2021",
            engine = "2.4 Diesel",
            notes = "Fleet vehicle"
        )
    )

    val jobs = listOf(
        ServiceJob(
            id = "J1",
            title = "Front brake service",
            vehicleId = "V1",
            complaint = "Braking noise and vibration",
            mechanic = "Aman",
            status = JobStatus.InProgress,
            suggestedPartNumbers = listOf("BPS-SW19-F", "BS-SW19-R"),
            notes = "Inspect disc wear before delivery",
            estimatedValue = 3400.0
        ),
        ServiceJob(
            id = "J2",
            title = "Periodic diesel service",
            vehicleId = "V2",
            complaint = "Engine oil service and filters",
            mechanic = "Rizwan",
            status = JobStatus.Draft,
            suggestedPartNumbers = listOf("OF-INN-D2"),
            notes = "Customer asked for fuel filter check too",
            estimatedValue = 2200.0
        )
    )

    val diagrams = listOf(
        Diagram(
            id = "D1",
            title = "Swift Front Brake Assembly",
            assembly = "Brake assembly",
            hotspots = listOf("Pad", "Shim", "Caliper pin", "Disc"),
            note = "Use this screen for exploded diagram references and fitment walk-throughs."
        ),
        Diagram(
            id = "D2",
            title = "Innova Filter Stack",
            assembly = "Engine service",
            hotspots = listOf("Oil filter", "Air filter", "Fuel filter"),
            note = "Supports service-job hub with part kit suggestions."
        )
    )

    val offers = listOf(
        SupplierOffer("BPS-SW19-F", "Metro Auto Hub", 1550.0),
        SupplierOffer("BPS-SW19-F", "Alternate Trade Links", 1490.0),
        SupplierOffer("OF-INN-D2", "Prime Lubes & Parts", 320.0),
        SupplierOffer("OF-INN-D2", "FleetCare Distributors", 345.0),
        SupplierOffer("CP-HY-EON", "Metro Auto Hub", 2850.0),
        SupplierOffer("CP-HY-EON", "Clutch World", 2990.0)
    )

    val ideas = listOf(
        AiIdea("QR + barcode scanner", "Scan product QR or barcode and fetch local/remote details.", IdeaStatus.Built),
        AiIdea("Barcode + OCR hybrid scanner", "Search by barcode and also read printed text from part labels.", IdeaStatus.Built),
        AiIdea("WhatsApp invoice import", "Paste invoice text shared from chat and parse into structured fields.", IdeaStatus.Built),
        AiIdea("Voice search", "Use speech-to-search for parts and stock lookups.", IdeaStatus.Built),
        AiIdea("Multi-language descriptions", "Normalize local-language item text into searchable English records.", IdeaStatus.Built),
        AiIdea("Service job templates", "Reusable jobs with prefilled parts and notes.", IdeaStatus.Built),
        AiIdea("Supplier price comparison", "Show cheapest supplier and price spread per part.", IdeaStatus.Built),
        AiIdea("Counterfeit warning flags", "Alert when suspiciously low-priced duplicate part codes appear.", IdeaStatus.Built),
        AiIdea("Auto quotation generator", "Create a quick customer quote from suggested parts.", IdeaStatus.Built),
        AiIdea("Pending delivery reminders", "Reorder and low-stock alerts on dashboard.", IdeaStatus.Built),
        AiIdea("Warranty tracker", "Store warranty period with part and service usage.", IdeaStatus.Built),
        AiIdea("Dead stock alerts", "Highlight overstocked or slow-moving items.", IdeaStatus.Built),
        AiIdea("Related parts suggestions", "Offer bundles like brake pad + brake shoe + cleaner.", IdeaStatus.Built),
        AiIdea("Camera OCR with ML Kit", "Pick an image and extract invoice text offline.", IdeaStatus.Built),
        AiIdea("Cloud AI fallback", "Optional Gemini or OpenRouter integration when internet is available.", IdeaStatus.Hook),
        AiIdea("Remote product lookup API", "Call supplier catalog API after scan when item is not in local inventory.", IdeaStatus.Hook),
        AiIdea("PDF ingestion pipeline", "UI space reserved; add PdfRenderer or PDF parser next.", IdeaStatus.Planned)
    )
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ui'
cat > 'app/src/main/java/com/arena/carpartsai/ui/AppUi.kt' <<'EOF'
@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)

package com.arena.carpartsai.ui

import android.content.Intent
import android.net.Uri
import android.speech.RecognizerIntent
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.weight
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.ScrollableTabRow
import androidx.compose.material3.Switch
import androidx.compose.material3.Tab
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.arena.carpartsai.MainViewModel
import com.arena.carpartsai.ai.AiToolkit
import com.arena.carpartsai.ai.BarcodeEngine
import com.arena.carpartsai.ai.OcrEngine
import com.arena.carpartsai.data.CloudProvider
import com.arena.carpartsai.data.Diagram
import com.arena.carpartsai.data.IdeaStatus
import com.arena.carpartsai.data.Part
import com.arena.carpartsai.data.ProductLookupResult
import com.arena.carpartsai.data.ScanHistoryItem
import com.arena.carpartsai.data.ServiceJob
import com.arena.carpartsai.data.VehicleProfile
import java.util.Locale

@Composable
fun CarPartsInventoryApp(viewModel: MainViewModel = viewModel()) {
    val tabs = listOf(
        "Dashboard",
        "Inventory",
        "Scanner",
        "Assistant",
        "Garage",
        "Jobs",
        "Catalog",
        "Insights",
        "Settings"
    )
    val selectedTab = viewModel.selectedTab

    Scaffold(
        topBar = {
            Column {
                TopAppBar(
                    title = {
                        Column {
                            Text("Car Parts AI Inventory")
                            Text(
                                "Inventory, QR/barcode scan, OCR, jobs, and optional cloud fallback",
                                style = MaterialTheme.typography.bodySmall
                            )
                        }
                    },
                    colors = TopAppBarDefaults.topAppBarColors(
                        containerColor = MaterialTheme.colorScheme.surfaceContainer
                    )
                )
                ScrollableTabRow(selectedTabIndex = selectedTab) {
                    tabs.forEachIndexed { index, title ->
                        Tab(selected = selectedTab == index, onClick = { viewModel.selectedTab = index }, text = { Text(title) })
                    }
                }
            }
        }
    ) { padding ->
        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
        ) {
            when (selectedTab) {
                0 -> DashboardScreen(viewModel)
                1 -> InventoryScreen(viewModel)
                2 -> ScannerScreen(viewModel)
                3 -> AssistantScreen(viewModel)
                4 -> GarageScreen(viewModel)
                5 -> JobsScreen(viewModel)
                6 -> CatalogScreen(viewModel)
                7 -> InsightsScreen(viewModel)
                else -> SettingsScreen(viewModel)
            }
        }
    }
}

@Composable
private fun DashboardScreen(viewModel: MainViewModel) {
    val insights = AiToolkit.stockInsights(viewModel.parts)
    ScreenColumn {
        PremiumOverviewBanner()
        Spacer(Modifier.height(12.dp))
        InventoryCatalogSplitCard()
        Spacer(Modifier.height(12.dp))
        Text("Operations snapshot", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), modifier = Modifier.fillMaxWidth()) {
            StatCard("Parts", viewModel.parts.size.toString(), Modifier.weight(1f))
            StatCard("Low stock", viewModel.lowStockParts().size.toString(), Modifier.weight(1f))
            StatCard("Scans", viewModel.scanHistory.size.toString(), Modifier.weight(1f))
        }
        Spacer(Modifier.height(12.dp))
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), modifier = Modifier.fillMaxWidth()) {
            StatCard("Open jobs", viewModel.jobs.count { it.status != com.arena.carpartsai.data.JobStatus.Done }.toString(), Modifier.weight(1f))
            StatCard("Invoices", viewModel.invoices.size.toString(), Modifier.weight(1f))
            StatCard("Vehicles", viewModel.vehicles.size.toString(), Modifier.weight(1f))
        }
        Spacer(Modifier.height(16.dp))
        SectionTitle("Low stock & reorder reminders")
        viewModel.lowStockParts().forEach {
            InventoryMiniCard(it, highlight = true)
            Spacer(Modifier.height(8.dp))
        }
        Spacer(Modifier.height(8.dp))
        SectionTitle("Inventory intelligence")
        insights.forEach { InsightRow(it.title, it.detail, it.severity) }
        Spacer(Modifier.height(8.dp))
        SectionTitle("Latest scans")
        if (viewModel.scanHistory.isEmpty()) {
            EmptyHint("Scan a QR or barcode in the Scanner tab.")
        } else {
            viewModel.scanHistory.take(4).forEach {
                ScanHistoryCard(it)
                Spacer(Modifier.height(8.dp))
            }
        }
    }
}

@Composable
private fun InventoryScreen(viewModel: MainViewModel) {
    val context = LocalContext.current
    val voiceLauncher = rememberLauncherForActivityResult(ActivityResultContracts.StartActivityForResult()) { result ->
        val spoken = result.data?.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS)?.firstOrNull()
        if (!spoken.isNullOrBlank()) viewModel.query = spoken
    }

    var name by remember { mutableStateOf("") }
    var partNo by remember { mutableStateOf("") }
    var brand by remember { mutableStateOf("") }
    var category by remember { mutableStateOf("") }
    var stock by remember { mutableStateOf("") }
    var reorder by remember { mutableStateOf("") }
    var supplier by remember { mutableStateOf("") }
    var price by remember { mutableStateOf("") }
    var vehicles by remember { mutableStateOf("") }
    var barcode by remember { mutableStateOf("") }
    var description by remember { mutableStateOf("") }
    var warranty by remember { mutableStateOf("") }
    val results = viewModel.searchResults()

    ScreenColumn {
        Text("Inventory & natural search", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
            OutlinedTextField(
                value = viewModel.query,
                onValueChange = { viewModel.query = it },
                modifier = Modifier.weight(1f),
                label = { Text("Search by name, vehicle, part code, or barcode") }
            )
            Button(onClick = {
                val intent = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).apply {
                    putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                    putExtra(RecognizerIntent.EXTRA_LANGUAGE, Locale.getDefault())
                }
                voiceLauncher.launch(intent)
            }) { Text("Voice") }
        }
        Spacer(Modifier.height(8.dp))
        Text("Examples: front brake pad for Swift 2019, 890100000002, OF-INN-D2", style = MaterialTheme.typography.bodySmall)
        Spacer(Modifier.height(16.dp))
        SectionTitle("Add or normalize a part")
        LabeledField("Part name", name) { name = it }
        LabeledField("Part number", partNo) { partNo = it }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            LabeledField("Brand", brand, Modifier.weight(1f)) { brand = it }
            LabeledField("Category", category, Modifier.weight(1f)) { category = it }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            LabeledField("Stock", stock, Modifier.weight(1f)) { stock = it }
            LabeledField("Reorder level", reorder, Modifier.weight(1f)) { reorder = it }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            LabeledField("Supplier", supplier, Modifier.weight(1f)) { supplier = it }
            LabeledField("Unit price", price, Modifier.weight(1f)) { price = it }
        }
        LabeledField("Vehicle tags (comma separated)", vehicles) { vehicles = it }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            LabeledField("Barcode / QR value", barcode, Modifier.weight(1f)) { barcode = it }
            LabeledField("Warranty months", warranty, Modifier.weight(1f)) { warranty = it }
        }
        LabeledField("Description", description, minLines = 2) { description = it }
        Button(onClick = {
            viewModel.addPart(name, partNo, brand, category, stock, reorder, supplier, price, vehicles, barcode, description, warranty)
            name = ""
            partNo = ""
            brand = ""
            category = ""
            stock = ""
            reorder = ""
            supplier = ""
            price = ""
            vehicles = ""
            barcode = ""
            description = ""
            warranty = ""
        }) { Text("Save part") }
        Spacer(Modifier.height(16.dp))
        SectionTitle("Search results")
        if (results.isEmpty()) {
            EmptyHint("No items found.")
        } else {
            results.forEach {
                InventoryFullCard(it, AiToolkit.suggestRelatedParts(it, viewModel.parts))
                Spacer(Modifier.height(8.dp))
            }
        }
    }
}

@Composable
private fun ScannerScreen(viewModel: MainViewModel) {
    val context = LocalContext.current
    var manualText by remember { mutableStateOf("") }
    var scanMode by remember { mutableStateOf("Inventory") }

    val captureCodeLauncher = rememberLauncherForActivityResult(ActivityResultContracts.TakePicturePreview()) { bitmap ->
        if (bitmap != null) {
            BarcodeEngine.scanBitmap(
                bitmap = bitmap,
                onSuccess = { value, format -> viewModel.onCodeDetected(value, format) },
                onError = { viewModel.remoteLookupMessage = it }
            )
        }
    }
    val pickCodeImageLauncher = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null) {
            BarcodeEngine.scanUri(
                context = context,
                uri = uri,
                onSuccess = { value, format -> viewModel.onCodeDetected(value, format) },
                onError = { viewModel.remoteLookupMessage = it }
            )
        }
    }
    val pickInvoiceImageLauncher = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null) {
            OcrEngine.recognizeText(
                context = context,
                uri = uri,
                onSuccess = { viewModel.onOcrTextReceived(it) },
                onError = { viewModel.scannedText = it }
            )
        }
    }

    LaunchedEffect(viewModel.scannedText) {
        if (viewModel.scannedText.isNotBlank()) manualText = viewModel.scannedText
    }

    ScreenColumn {
        Text("QR / barcode scan + invoice OCR", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        LiveCameraScannerPanel(
            title = "Live smart scanner",
            subtitle = "Continuous CameraX scanner for fast workshop use. Inventory and catalogue workflows are separated below.",
            onCodeDetected = { value, format ->
                viewModel.onCodeDetected(value, format)
                if (scanMode == "Catalogue") {
                    viewModel.sendCurrentScanToCatalog()
                }
            }
        )
        Spacer(Modifier.height(12.dp))
        SectionTitle("Product scan workflow")
        Text(
            "Scan product QR or barcode, fetch local inventory details first, or send the code into the catalogue search workspace.",
            style = MaterialTheme.typography.bodySmall
        )
        Spacer(Modifier.height(8.dp))
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            FilterChip(selected = scanMode == "Inventory", onClick = { scanMode = "Inventory" }, label = { Text("Inventory mode") })
            FilterChip(selected = scanMode == "Catalogue", onClick = { scanMode = "Catalogue" }, label = { Text("Catalogue mode") })
        }
        Spacer(Modifier.height(8.dp))
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { captureCodeLauncher.launch(null) }) { Text("Capture code") }
            OutlinedButton(onClick = { pickCodeImageLauncher.launch("image/*") }) { Text("Pick code image") }
            OutlinedButton(onClick = { viewModel.lookupScannedCodeOnline() }) { Text(if (viewModel.remoteLookupBusy) "Looking up..." else "Remote lookup") }
            OutlinedButton(onClick = { viewModel.sendCurrentScanToCatalog() }) { Text("Send to catalogue") }
        }
        Spacer(Modifier.height(8.dp))
        EmptyHint(viewModel.remoteLookupMessage)
        Spacer(Modifier.height(16.dp))
        SectionTitle("Current scan result")
        ScanResultCard(viewModel)
        Spacer(Modifier.height(16.dp))
        SectionTitle("Scan history")
        if (viewModel.scanHistory.isEmpty()) {
            EmptyHint("No scans yet.")
        } else {
            viewModel.scanHistory.take(8).forEach {
                ScanHistoryCard(it)
                Spacer(Modifier.height(8.dp))
            }
        }
        Spacer(Modifier.height(16.dp))
        SectionTitle("Invoice and bill OCR")
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { pickInvoiceImageLauncher.launch("image/*") }) { Text("Pick invoice image") }
            OutlinedButton(onClick = { viewModel.onOcrTextReceived(manualText) }) { Text("Parse text") }
            OutlinedButton(onClick = { viewModel.saveParsedInvoice("OCR / manual") }) { Text("Save invoice") }
        }
        Spacer(Modifier.height(8.dp))
        LabeledField(
            label = "OCR or pasted invoice text",
            value = manualText,
            onValueChange = { manualText = it },
            minLines = 8
        )
        Card(modifier = Modifier.fillMaxWidth()) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text("Supplier: ${viewModel.invoiceDraft.supplier.ifBlank { "Not found" }}")
                Text("Invoice no: ${viewModel.invoiceDraft.invoiceNumber.ifBlank { "Not found" }}")
                Text("Date: ${viewModel.invoiceDraft.date.ifBlank { "Not found" }}")
                Text("Total: ₹${viewModel.invoiceDraft.total}")
                if (viewModel.invoiceDraft.notes.isNotEmpty()) {
                    Text("Parser notes", fontWeight = FontWeight.SemiBold)
                    viewModel.invoiceDraft.notes.forEach { Text("• $it") }
                }
            }
        }
        Spacer(Modifier.height(8.dp))
        if (viewModel.invoiceDraft.lines.isEmpty()) {
            EmptyHint("No invoice lines parsed yet.")
        } else {
            viewModel.invoiceDraft.lines.forEach { line ->
                Card(modifier = Modifier.fillMaxWidth()) {
                    Column(Modifier.padding(16.dp)) {
                        Text(line.detectedCode, fontWeight = FontWeight.SemiBold)
                        Text(line.description)
                        Text("Qty ${line.quantity} • ₹${line.unitPrice} • matched: ${line.matchedPartId ?: "new part"}")
                    }
                }
                Spacer(Modifier.height(8.dp))
            }
        }
    }
}

@Composable
private fun ScanResultCard(viewModel: MainViewModel) {
    val context = LocalContext.current
    val result = viewModel.scanResult
    if (result == null) {
        EmptyHint("Scan a product code to view details, supplier compare, duplicate check, and inventory actions.")
        return
    }
    val localPart = result.localPart
    val title = localPart?.name ?: result.remoteName.ifBlank { result.remotePartNumber.ifBlank { result.code } }
    val partNumber = localPart?.partNumber ?: result.remotePartNumber.ifBlank { result.code }
    val brand = localPart?.brand ?: result.remoteBrand
    val stock = localPart?.stock?.toString() ?: result.remoteStock?.toString().orEmpty()
    val price = localPart?.unitPrice?.toString() ?: result.remotePrice?.toString().orEmpty()
    val description = localPart?.description ?: result.remoteDescription
    val relatedParts = viewModel.relatedPartsForScan()
    val supplierCards = viewModel.supplierCardsForScan()
    val duplicates = viewModel.duplicateWarningsForScan()
    val linkedJobs = viewModel.linkedJobsForScan()

    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text(title, style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
            Text("Code: ${result.code} • ${result.format}")
            Text("Payload: ${result.payloadType} • ${result.sourceNote}")
            if (brand.isNotBlank()) Text("Brand: $brand")
            Text("Part number: $partNumber")
            if (stock.isNotBlank()) Text("Stock: $stock")
            if (price.isNotBlank()) Text("Price: ₹$price")
            if (description.isNotBlank()) Text(description)
            if (result.parsedFields.isNotEmpty()) {
                Text("QR fields", fontWeight = FontWeight.SemiBold)
                result.parsedFields.forEach { (key, value) ->
                    Text("• $key: $value")
                }
            }
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                if (localPart != null) {
                    Button(onClick = { viewModel.addOneUnitFromScan() }) { Text("Add stock +1") }
                    OutlinedButton(onClick = { viewModel.sellOneUnitFromScan() }) { Text("Sell -1") }
                    OutlinedButton(onClick = { viewModel.createInvoiceLineFromScan() }) { Text("Create invoice line") }
                }
                if (localPart == null && (result.remoteName.isNotBlank() || result.parsedFields["name"]?.isNotBlank() == true)) {
                    Button(onClick = { viewModel.importRemoteScanAsPart() }) { Text("Import as new part") }
                }
                OutlinedButton(onClick = { viewModel.sendCurrentScanToCatalog() }) { Text("Search in catalogue") }
                val openUrl = result.remoteUrl.ifBlank { if (result.payloadType == "url") result.code else "" }
                if (openUrl.isNotBlank()) {
                    OutlinedButton(onClick = {
                        context.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(openUrl)))
                    }) { Text("Open QR URL") }
                }
            }

            if (relatedParts.isNotEmpty()) {
                Text("Related parts", fontWeight = FontWeight.SemiBold)
                relatedParts.forEach { Text("• ${it.name} (${it.partNumber})") }
            }
            if (supplierCards.isNotEmpty()) {
                Text("Supplier comparison", fontWeight = FontWeight.SemiBold)
                supplierCards.forEach { Text("• ${it.detail}") }
            }
            if (duplicates.isNotEmpty()) {
                Text("Duplicate warnings", fontWeight = FontWeight.SemiBold)
                duplicates.forEach { Text("• ${it.first.partNumber} looks close to ${it.second.partNumber}") }
            }
            if (linkedJobs.isNotEmpty()) {
                Text("Linked service jobs", fontWeight = FontWeight.SemiBold)
                linkedJobs.forEach { Text("• ${it.title} (${it.status})") }
            }
        }
    }
}

@Composable
private fun AssistantScreen(viewModel: MainViewModel) {
    ScreenColumn {
        Text("Parts copilot", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        LabeledField("Ask inventory assistant", viewModel.assistantPrompt, minLines = 4) {
            viewModel.assistantPrompt = it
        }
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            listOf(
                "Show low stock items",
                "Find brake pad for Swift 2019",
                "How do scans work?",
                "Decode VIN MA3EJKD1S00123456",
                "Summarize open jobs"
            ).forEach { prompt ->
                FilterChip(
                    selected = false,
                    onClick = {
                        viewModel.assistantPrompt = prompt
                        viewModel.askOfflineAssistant(prompt)
                    },
                    label = { Text(prompt) }
                )
            }
        }
        Spacer(Modifier.height(8.dp))
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { viewModel.askOfflineAssistant(viewModel.assistantPrompt) }) { Text("Run offline AI") }
            OutlinedButton(onClick = { viewModel.askCloudAssistant() }) { Text(if (viewModel.cloudBusy) "Cloud busy..." else "Use cloud fallback") }
        }
        Spacer(Modifier.height(16.dp))
        SectionTitle("Offline AI reply")
        Card(modifier = Modifier.fillMaxWidth()) { Text(viewModel.assistantReply, modifier = Modifier.padding(16.dp)) }
        Spacer(Modifier.height(16.dp))
        SectionTitle("Optional cloud reply")
        Card(modifier = Modifier.fillMaxWidth()) { Text(viewModel.cloudReply, modifier = Modifier.padding(16.dp)) }
    }
}

@Composable
private fun GarageScreen(viewModel: MainViewModel) {
    var vin by remember { mutableStateOf("") }
    var registration by remember { mutableStateOf("") }
    var nickname by remember { mutableStateOf("") }

    ScreenColumn {
        Text("Garage, VIN, and saved vehicle memory", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        LabeledField("VIN", vin) { vin = it.uppercase(Locale.getDefault()) }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            LabeledField("Registration", registration, Modifier.weight(1f)) { registration = it }
            LabeledField("Nickname", nickname, Modifier.weight(1f)) { nickname = it }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { viewModel.addVehicle(vin, registration, nickname) }) { Text("Save vehicle") }
            OutlinedButton(onClick = { if (vin.isNotBlank()) nickname = AiToolkit.decodeVin(vin) }) { Text("Decode VIN") }
        }
        Spacer(Modifier.height(16.dp))
        viewModel.vehicles.forEach {
            VehicleCard(it, viewModel.parts)
            Spacer(Modifier.height(8.dp))
        }
    }
}

@Composable
private fun JobsScreen(viewModel: MainViewModel) {
    var title by remember { mutableStateOf("") }
    var complaint by remember { mutableStateOf("") }
    var mechanic by remember { mutableStateOf("") }
    var selectedVehicleId by remember { mutableStateOf(viewModel.vehicles.firstOrNull()?.id.orEmpty()) }

    ScreenColumn {
        Text("Service job hub", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        LabeledField("Job title", title) { title = it }
        LabeledField("Complaint / customer note", complaint, minLines = 3) { complaint = it }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            LabeledField("Mechanic", mechanic, Modifier.weight(1f)) { mechanic = it }
            LabeledField("Vehicle id", selectedVehicleId, Modifier.weight(1f)) { selectedVehicleId = it }
        }
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            viewModel.vehicles.forEach { vehicle ->
                FilterChip(selected = selectedVehicleId == vehicle.id, onClick = { selectedVehicleId = vehicle.id }, label = { Text(vehicle.nickname) })
            }
        }
        Spacer(Modifier.height(8.dp))
        Button(onClick = { viewModel.addJob(title, selectedVehicleId, complaint, mechanic) }) { Text("Create job") }
        Spacer(Modifier.height(16.dp))
        viewModel.jobs.forEach { job ->
            JobCard(job, viewModel.vehicles.firstOrNull { it.id == job.vehicleId }, viewModel.parts, onDone = { viewModel.markJobDone(job.id) })
            Spacer(Modifier.height(8.dp))
        }
    }
}

@Composable
private fun CatalogScreen(viewModel: MainViewModel) {
    ScreenColumn {
        Text("Catalog ingestion, sync, and exploded diagrams", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        FeatureLine("Pre-compiled local catalog asset", IdeaStatus.Built)
        FeatureLine("Offline Room catalog database", IdeaStatus.Built)
        FeatureLine("Massive CSV / JSON import pipeline", IdeaStatus.Built)
        FeatureLine("REST / online catalog sync hook", IdeaStatus.Hook)
        FeatureLine("JSON streaming ingestion path", IdeaStatus.Hook)
        FeatureLine("Visual exploded assembly diagrams", IdeaStatus.Built)
        Spacer(Modifier.height(16.dp))
        CatalogSearchPanel(prefillQuery = viewModel.catalogSearchSeed)
        Spacer(Modifier.height(16.dp))
        CatalogInfrastructurePanel(viewModel)
        Spacer(Modifier.height(16.dp))
        SectionTitle("Exploded diagram references")
        viewModel.diagrams.forEach {
            DiagramCard(it)
            Spacer(Modifier.height(8.dp))
        }
    }
}

@Composable
private fun InsightsScreen(viewModel: MainViewModel) {
    val stock = AiToolkit.stockInsights(viewModel.parts)
    val duplicates = AiToolkit.detectDuplicates(viewModel.parts)
    val supplierCards = AiToolkit.compareSupplierOffers(viewModel.offers)
    val warningCards = AiToolkit.counterfeitWarnings(viewModel.parts, viewModel.offers)

    ScreenColumn {
        Text("Analytics, duplicates, and supplier comparison", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        SectionTitle("Stock insights")
        stock.forEach { InsightRow(it.title, it.detail, it.severity) }
        Spacer(Modifier.height(8.dp))
        SectionTitle("Duplicate cleaner")
        if (duplicates.isEmpty()) {
            EmptyHint("No duplicate part families detected.")
        } else {
            duplicates.forEach { (left, right) ->
                Card(modifier = Modifier.fillMaxWidth()) {
                    Column(Modifier.padding(16.dp)) {
                        Text("${left.partNumber} ⇄ ${right.partNumber}", fontWeight = FontWeight.SemiBold)
                        Text("${left.name} / ${right.name}")
                        Text("Review spelling, code formatting, and supplier origin.")
                    }
                }
                Spacer(Modifier.height(8.dp))
            }
        }
        Spacer(Modifier.height(8.dp))
        SectionTitle("Supplier price comparison")
        supplierCards.forEach { InsightRow(it.title, it.detail, it.severity) }
        Spacer(Modifier.height(8.dp))
        SectionTitle("Counterfeit warnings")
        warningCards.forEach { InsightRow(it.title, it.detail, it.severity) }
    }
}

@Composable
private fun SettingsScreen(viewModel: MainViewModel) {
    var apiKey by remember { mutableStateOf(viewModel.settings.apiKey) }
    var model by remember { mutableStateOf(viewModel.settings.cloudModel) }
    var lookupUrl by remember { mutableStateOf(viewModel.settings.productLookupUrl) }
    var lookupKey by remember { mutableStateOf(viewModel.settings.productLookupApiKey) }
    var catalogUrl by remember { mutableStateOf(viewModel.settings.catalogSyncUrl) }
    var catalogKey by remember { mutableStateOf(viewModel.settings.catalogSyncApiKey) }

    ScreenColumn {
        Text("Settings", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(12.dp))
        SettingToggle("Offline AI enabled", viewModel.settings.useOfflineAi) { viewModel.updateSettings(useOfflineAi = it) }
        SettingToggle("Cloud fallback enabled", viewModel.settings.useCloudFallback) { viewModel.updateSettings(useCloudFallback = it) }
        Spacer(Modifier.height(12.dp))
        Text("Cloud provider")
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            listOf(CloudProvider.Gemini, CloudProvider.OpenRouter).forEach { provider ->
                FilterChip(
                    selected = viewModel.settings.cloudProvider == provider,
                    onClick = { viewModel.updateSettings(cloudProvider = provider) },
                    label = { Text(provider.name) }
                )
            }
        }
        Spacer(Modifier.height(8.dp))
        LabeledField("AI API key", apiKey) {
            apiKey = it
            viewModel.updateSettings(apiKey = it)
        }
        LabeledField("AI model", model) {
            model = it
            viewModel.updateSettings(cloudModel = it)
        }
        Spacer(Modifier.height(8.dp))
        SectionTitle("Remote product lookup after scan")
        LabeledField("Product lookup endpoint URL", lookupUrl, minLines = 2) {
            lookupUrl = it
            viewModel.updateSettings(productLookupUrl = it)
        }
        LabeledField("Product lookup API key", lookupKey) {
            lookupKey = it
            viewModel.updateSettings(productLookupApiKey = it)
        }
        EmptyHint("Example remote endpoint behavior: GET your-endpoint?code=SCANNED_VALUE and return JSON fields like name, brand, partNumber, price, stock, supplier, description, url.")
        Spacer(Modifier.height(12.dp))
        SectionTitle("Massive catalog sync settings")
        LabeledField("Catalog sync endpoint URL", catalogUrl, minLines = 2) {
            catalogUrl = it
            viewModel.updateSettings(catalogSyncUrl = it)
        }
        LabeledField("Catalog sync API key", catalogKey) {
            catalogKey = it
            viewModel.updateSettings(catalogSyncApiKey = it)
        }
        EmptyHint("Use this for large supplier sync later. The new catalog module is ready for offline import now and endpoint sync next.")
        Spacer(Modifier.height(16.dp))
        SectionTitle("Built feature checklist")
        viewModel.ideas.forEach {
            FeatureLine(it.title, it.status)
        }
    }
}

@Composable
private fun ScreenColumn(content: @Composable ColumnScope.() -> Unit) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(16.dp),
        verticalArrangement = Arrangement.Top,
        content = content
    )
}

@Composable
private fun StatCard(title: String, value: String, modifier: Modifier = Modifier) {
    Card(modifier = modifier) {
        Column(Modifier.padding(16.dp)) {
            Text(title, style = MaterialTheme.typography.labelLarge)
            Text(value, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.Bold)
        }
    }
}

@Composable
private fun InventoryMiniCard(part: Part, highlight: Boolean = false) {
    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = if (highlight) CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.errorContainer) else CardDefaults.cardColors()
    ) {
        Row(Modifier.padding(16.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text(part.name, fontWeight = FontWeight.SemiBold)
                Text("${part.partNumber} • ${part.brand} • ${part.category}")
            }
            Text("${part.stock}/${part.reorderLevel}")
        }
    }
}

@Composable
private fun InventoryFullCard(part: Part, related: List<Part>) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            Text("${part.name} (${part.partNumber})", fontWeight = FontWeight.SemiBold)
            Text("${part.brand} • ${part.category} • Supplier: ${part.supplier}")
            Text("Stock ${part.stock} • Reorder ${part.reorderLevel} • ₹${part.unitPrice}")
            if (part.barcode.isNotBlank()) Text("Barcode/QR: ${part.barcode}")
            if (part.vehicleTags.isNotEmpty()) Text("Vehicles: ${part.vehicleTags.joinToString()}")
            if (part.description.isNotBlank()) Text(part.description)
            Text("Warranty: ${part.warrantyMonths} months")
            if (related.isNotEmpty()) Text("Related suggestions: ${related.joinToString { it.partNumber }}", style = MaterialTheme.typography.bodySmall)
        }
    }
}

@Composable
private fun VehicleCard(vehicle: VehicleProfile, parts: List<Part>) {
    val suggestions = parts.filter { part -> part.vehicleTags.any { tag -> tag.contains(vehicle.make, true) || tag.contains(vehicle.model, true) || tag.contains(vehicle.year, true) } }.take(4)
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            Text(vehicle.nickname, fontWeight = FontWeight.SemiBold)
            Text("${vehicle.make} ${vehicle.model} ${vehicle.year} • ${vehicle.registration}")
            Text("VIN: ${vehicle.vin}")
            Text(vehicle.notes)
            if (suggestions.isNotEmpty()) Text("Suggested parts: ${suggestions.joinToString { it.partNumber }}")
        }
    }
}

@Composable
private fun JobCard(job: ServiceJob, vehicle: VehicleProfile?, allParts: List<Part>, onDone: () -> Unit) {
    val suggested = AiToolkit.recommendPartsForJob(job, allParts, vehicle)
    val quote = AiToolkit.quoteText(job, suggested, vehicle)
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text(job.title, fontWeight = FontWeight.SemiBold)
            Text("Vehicle: ${vehicle?.nickname ?: job.vehicleId}")
            Text("Complaint: ${job.complaint}")
            Text("Mechanic: ${job.mechanic} • Status: ${job.status}")
            if (suggested.isNotEmpty()) {
                Text("Suggested parts: ${suggested.joinToString { it.partNumber }}")
                Text(quote, style = MaterialTheme.typography.bodySmall)
            }
            if (job.status != com.arena.carpartsai.data.JobStatus.Done) {
                TextButton(onClick = onDone) { Text("Mark done") }
            }
        }
    }
}

@Composable
private fun DiagramCard(diagram: Diagram) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            Text(diagram.title, fontWeight = FontWeight.SemiBold)
            Text("Assembly: ${diagram.assembly}")
            Text("Hotspots: ${diagram.hotspots.joinToString()}")
            Text(diagram.note)
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(100.dp)
                    .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(12.dp))
                    .background(MaterialTheme.colorScheme.surfaceVariant, RoundedCornerShape(12.dp)),
                contentAlignment = Alignment.Center
            ) {
                Text("Exploded diagram placeholder")
            }
        }
    }
}

@Composable
private fun ScanHistoryCard(item: ScanHistoryItem) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp)) {
            Text(item.title, fontWeight = FontWeight.SemiBold)
            Text("${item.code} • ${item.format} • ${item.timestamp}")
            Text(item.note, style = MaterialTheme.typography.bodySmall)
        }
    }
}


@Composable
private fun InventoryCatalogSplitCard() {
    Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
        Card(modifier = Modifier.weight(1f), colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.primaryContainer)) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text("📦 Local Inventory", fontWeight = FontWeight.Bold)
                Text("Stock, sales, scan actions, invoices, and workshop operations live here.", style = MaterialTheme.typography.bodySmall)
            }
        }
        Card(modifier = Modifier.weight(1f), colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.secondaryContainer)) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text("🧭 Master Catalogue", fontWeight = FontWeight.Bold)
                Text("Large offline parts catalog, fitment search, imports, and supplier sync live here.", style = MaterialTheme.typography.bodySmall)
            }
        }
    }
}

@Composable
private fun PremiumOverviewBanner() {
    Card(modifier = Modifier.fillMaxWidth(), colors = CardDefaults.cardColors(containerColor = Color.Transparent)) {
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .background(
                    brush = Brush.linearGradient(
                        colors = listOf(Color(0xFF111827), Color(0xFF1D4ED8), Color(0xFF0F766E))
                    ),
                    shape = RoundedCornerShape(24.dp)
                )
                .padding(18.dp)
        ) {
            Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text("🏁 Smart Garage Command Center", color = Color.White, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
                Text(
                    "Beautiful offline-first inventory, scan workflows, service jobs, and large catalog architecture in one place.",
                    color = Color.White.copy(alpha = 0.92f)
                )
            }
        }
    }
}

@Composable
private fun SectionTitle(title: String) {
    Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
}

@Composable
private fun InsightRow(title: String, detail: String, severity: String) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp)) {
            Text(title, fontWeight = FontWeight.SemiBold)
            Text(detail)
            Text(
                "Severity: $severity",
                style = MaterialTheme.typography.bodySmall,
                color = when (severity) {
                    "High" -> Color(0xFFB00020)
                    "Medium" -> Color(0xFF9C6A00)
                    else -> MaterialTheme.colorScheme.primary
                }
            )
        }
    }
    Spacer(Modifier.height(8.dp))
}

@Composable
private fun FeatureLine(title: String, status: IdeaStatus) {
    Row(
        modifier = Modifier.fillMaxWidth(),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.SpaceBetween
    ) {
        Text(title, modifier = Modifier.weight(1f))
        val color = when (status) {
            IdeaStatus.Built -> Color(0xFF1B5E20)
            IdeaStatus.Hook -> Color(0xFF9C6A00)
            IdeaStatus.Planned -> Color(0xFF1565C0)
        }
        Box(
            modifier = Modifier
                .background(color.copy(alpha = 0.12f), RoundedCornerShape(16.dp))
                .padding(horizontal = 10.dp, vertical = 6.dp)
        ) {
            Text(status.name, color = color)
        }
    }
    Spacer(Modifier.height(8.dp))
}

@Composable
private fun SettingToggle(title: String, checked: Boolean, onChecked: (Boolean) -> Unit) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(16.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween
        ) {
            Text(title)
            Switch(checked = checked, onCheckedChange = onChecked)
        }
    }
}

@Composable
private fun EmptyHint(text: String) {
    Card(modifier = Modifier.fillMaxWidth(), colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant)) {
        Text(text, modifier = Modifier.padding(16.dp))
    }
}

@Composable
private fun LabeledField(
    label: String,
    value: String,
    modifier: Modifier = Modifier.fillMaxWidth(),
    minLines: Int = 1,
    onValueChange: (String) -> Unit
) {
    OutlinedTextField(
        value = value,
        onValueChange = onValueChange,
        label = { Text(label) },
        modifier = modifier,
        minLines = minLines
    )
    Spacer(Modifier.height(8.dp))
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ui'
cat > 'app/src/main/java/com/arena/carpartsai/ui/CatalogInfrastructurePanel.kt' <<'EOF'
@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)

package com.arena.carpartsai.ui

import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.weight
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.arena.carpartsai.MainViewModel
import com.arena.carpartsai.catalog.CatalogImportResult
import com.arena.carpartsai.catalog.CatalogPartEntity
import com.arena.carpartsai.catalog.CatalogRepository
import com.arena.carpartsai.catalog.CatalogSeedBuilder
import com.arena.carpartsai.catalog.CatalogStats
import com.arena.carpartsai.catalog.CatalogSyncEventEntity
import kotlinx.coroutines.launch

@Composable
fun CatalogInfrastructurePanel(viewModel: MainViewModel) {
    val context = LocalContext.current
    val repository = remember { CatalogRepository(context) }
    val scope = rememberCoroutineScope()

    var stats by remember { mutableStateOf(CatalogStats()) }
    var events by remember { mutableStateOf(emptyList<CatalogSyncEventEntity>()) }
    var recentParts by remember { mutableStateOf(emptyList<CatalogPartEntity>()) }
    var lastResult by remember {
        mutableStateOf(
            CatalogImportResult(
                success = true,
                source = "Catalog architecture",
                importedBrands = 0,
                importedVehicles = 0,
                importedParts = 0,
                importedFitments = 0,
                message = "Import-ready massive Indian catalog architecture is configured."
            )
        )
    }

    fun refresh() {
        scope.launch {
            stats = repository.getStats()
            events = repository.recentEvents()
            recentParts = repository.recentParts()
        }
    }

    LaunchedEffect(Unit) { refresh() }

    val csvPicker = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null) {
            scope.launch {
                lastResult = repository.importFromUri(context, uri)
                refresh()
            }
        }
    }
    val jsonPicker = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null) {
            scope.launch {
                lastResult = repository.importFromUri(context, uri)
                refresh()
            }
        }
    }

    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
        CatalogSectionTitle("Massive Indian catalog infrastructure")
        Card(modifier = Modifier.fillMaxWidth()) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Text("Offline + sync-ready catalog architecture", fontWeight = FontWeight.SemiBold)
                Text(
                    "Built for large Indian passenger-car spare-parts catalogs with brand/model/variant/year, part master, fitment mapping, import pipeline, and sync logging.",
                    style = MaterialTheme.typography.bodyMedium
                )
                Text(
                    "Seed coverage includes Indian-market brands such as ${CatalogSeedBuilder.supportedBrandNames().joinToString()}",
                    style = MaterialTheme.typography.bodySmall
                )
            }
        }

        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), modifier = Modifier.fillMaxWidth()) {
            StatTile("Brands", stats.brandCount.toString(), Modifier.weight(1f))
            StatTile("Vehicles", stats.vehicleCount.toString(), Modifier.weight(1f))
            StatTile("Parts", stats.partCount.toString(), Modifier.weight(1f))
            StatTile("Fitments", stats.fitmentCount.toString(), Modifier.weight(1f))
        }

        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = {
                scope.launch {
                    lastResult = repository.seedIndianCatalog()
                    refresh()
                }
            }) {
                Text("Seed sample Indian catalog")
            }
            OutlinedButton(onClick = { csvPicker.launch("text/*") }) {
                Text("Import CSV")
            }
            OutlinedButton(onClick = { jsonPicker.launch("application/json") }) {
                Text("Import JSON")
            }
            OutlinedButton(onClick = {
                scope.launch {
                    lastResult = repository.syncFromEndpoint(
                        url = viewModel.settings.catalogSyncUrl,
                        apiKey = viewModel.settings.catalogSyncApiKey
                    )
                    refresh()
                }
            }) {
                Text("Test sync readiness")
            }
            OutlinedButton(onClick = {
                scope.launch {
                    lastResult = repository.clearCatalog()
                    refresh()
                }
            }) {
                Text("Clear catalog")
            }
        }

        Card(
            modifier = Modifier.fillMaxWidth(),
            colors = CardDefaults.cardColors(containerColor = if (lastResult.success) MaterialTheme.colorScheme.surfaceVariant else MaterialTheme.colorScheme.errorContainer)
        ) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text(lastResult.source, fontWeight = FontWeight.SemiBold)
                Text(lastResult.message)
                Text(
                    "New brands ${lastResult.importedBrands} • vehicles ${lastResult.importedVehicles} • parts ${lastResult.importedParts} • fitments ${lastResult.importedFitments}",
                    style = MaterialTheme.typography.bodySmall
                )
            }
        }

        Card(modifier = Modifier.fillMaxWidth()) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text("Template files added to project assets", fontWeight = FontWeight.SemiBold)
                Text("• app/src/main/assets/catalog_templates/indian_spares_catalog_template.csv")
                Text("• app/src/main/assets/catalog_templates/indian_vehicle_catalog_template.csv")
                Text("• app/src/main/assets/catalog_templates/seed_catalog_manifest.json")
                Text(
                    "You can upload a CSV/JSON export later and import it directly into the app architecture.",
                    style = MaterialTheme.typography.bodySmall
                )
            }
        }

        if (recentParts.isNotEmpty()) {
            CatalogSectionTitle("Recent catalog parts")
            recentParts.take(8).forEach { part ->
                Card(modifier = Modifier.fillMaxWidth()) {
                    Column(Modifier.padding(16.dp)) {
                        Text(part.partName, fontWeight = FontWeight.SemiBold)
                        Text("${part.partNumber} • ${part.brandName} • ${part.category}")
                        Text("₹${part.mrp} • stock ${part.stock} • ${part.oemOrAftermarket}")
                    }
                }
                Spacer(Modifier.height(6.dp))
            }
        }

        if (events.isNotEmpty()) {
            CatalogSectionTitle("Catalog import and sync history")
            events.forEach { event ->
                Card(modifier = Modifier.fillMaxWidth()) {
                    Column(Modifier.padding(16.dp)) {
                        Text("${event.source} • ${event.status}", fontWeight = FontWeight.SemiBold)
                        Text(
                            "Brands ${event.importedBrands} • Vehicles ${event.importedVehicles} • Parts ${event.importedParts} • Fitments ${event.importedFitments}",
                            style = MaterialTheme.typography.bodySmall
                        )
                        Text(event.note, style = MaterialTheme.typography.bodySmall)
                    }
                }
                Spacer(Modifier.height(6.dp))
            }
        }
    }
}

@Composable
private fun StatTile(title: String, value: String, modifier: Modifier = Modifier) {
    Card(modifier = modifier) {
        Column(Modifier.padding(16.dp)) {
            Text(title, style = MaterialTheme.typography.labelLarge)
            Spacer(Modifier.height(4.dp))
            Text(value, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        }
    }
}

@Composable
private fun CatalogSectionTitle(title: String) {
    Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ui'
cat > 'app/src/main/java/com/arena/carpartsai/ui/CatalogSearchPanel.kt' <<'EOF'
@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)

package com.arena.carpartsai.ui

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.wrapContentWidth
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.AssistChip
import androidx.compose.material3.AssistChipDefaults
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.FilterChip
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import coil.compose.AsyncImage
import androidx.paging.LoadState
import androidx.paging.compose.collectAsLazyPagingItems
import com.arena.carpartsai.catalog.CatalogFilterOptions
import com.arena.carpartsai.catalog.CatalogRepository
import com.arena.carpartsai.catalog.CatalogSearchResult

@Composable
fun CatalogSearchPanel(prefillQuery: String = "") {
    val context = androidx.compose.ui.platform.LocalContext.current
    val repository = remember { CatalogRepository(context) }

    var query by remember { mutableStateOf(prefillQuery) }
    var selectedMake by remember { mutableStateOf("") }
    var selectedModel by remember { mutableStateOf("") }
    var selectedFuel by remember { mutableStateOf("") }
    var selectedCategory by remember { mutableStateOf("") }
    var filters by remember { mutableStateOf(CatalogFilterOptions()) }

    LaunchedEffect(prefillQuery) {
        if (prefillQuery.isNotBlank() && prefillQuery != query) {
            query = prefillQuery
        }
    }

    LaunchedEffect(selectedMake) {
        filters = repository.getFilterOptions(selectedMake)
        if (selectedModel.isNotBlank() && selectedModel !in filters.models) selectedModel = ""
        if (selectedFuel.isNotBlank() && selectedFuel !in filters.fuelTypes) selectedFuel = ""
        if (selectedCategory.isNotBlank() && selectedCategory !in filters.categories) selectedCategory = ""
    }

    val pagingItems = remember(query, selectedMake, selectedModel, selectedFuel, selectedCategory) {
        repository.searchPager(query, selectedMake, selectedModel, selectedFuel, selectedCategory)
    }.collectAsLazyPagingItems()

    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
        CatalogHeroCard()

        OutlinedTextField(
            value = query,
            onValueChange = { query = it },
            modifier = Modifier.fillMaxWidth(),
            label = { Text("Search 100k+ / 500k+ parts by name, part no, alternates, fitment") },
            supportingText = { Text("FTS-powered search, vehicle filters, and paging-ready results") }
        )

        FilterSection(
            title = "Make",
            values = filters.makes,
            selected = selectedMake,
            onSelect = {
                selectedMake = it
                selectedModel = ""
            }
        )
        FilterSection(
            title = "Model",
            values = filters.models,
            selected = selectedModel,
            onSelect = { selectedModel = it }
        )
        FilterSection(
            title = "Fuel",
            values = filters.fuelTypes,
            selected = selectedFuel,
            onSelect = { selectedFuel = it }
        )
        FilterSection(
            title = "Category",
            values = filters.categories,
            selected = selectedCategory,
            onSelect = { selectedCategory = it }
        )

        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            AssistChip(
                onClick = {
                    query = ""
                    selectedMake = ""
                    selectedModel = ""
                    selectedFuel = ""
                    selectedCategory = ""
                },
                label = { Text("Clear filters") },
                colors = AssistChipDefaults.assistChipColors(containerColor = MaterialTheme.colorScheme.primaryContainer)
            )
            AssistChip(onClick = { query = "brake pad" }, label = { Text("Try: brake pad") })
            AssistChip(onClick = { query = "oil filter" }, label = { Text("Try: oil filter") })
            AssistChip(onClick = { query = "clutch kit" }, label = { Text("Try: clutch kit") })
        }

        when (pagingItems.loadState.refresh) {
            is LoadState.Loading -> {
                Box(modifier = Modifier.fillMaxWidth().padding(24.dp), contentAlignment = Alignment.Center) {
                    CircularProgressIndicator()
                }
            }
            is LoadState.Error -> {
                EmptyCatalogHint("Catalog search failed. Check imported data or sync source.")
            }
            else -> {
                if (pagingItems.itemCount == 0) {
                    EmptyCatalogHint("No catalog results yet. Seed a sample catalog or import CSV/JSON in the Catalog tab.")
                } else {
                    Text(
                        "Paged catalog results: ${pagingItems.itemCount}+ loaded",
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.primary
                    )
                    LazyColumn(verticalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.height(520.dp)) {
                        items(pagingItems.itemCount) { index ->
                            val item = pagingItems[index]
                            if (item != null) {
                                CatalogSearchResultCard(item)
                            }
                        }
                        if (pagingItems.loadState.append is LoadState.Loading) {
                            item {
                                Box(modifier = Modifier.fillMaxWidth().padding(16.dp), contentAlignment = Alignment.Center) {
                                    CircularProgressIndicator()
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun CatalogHeroCard() {
    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = Color.Transparent)
    ) {
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .background(
                    brush = Brush.linearGradient(
                        colors = listOf(Color(0xFF0F172A), Color(0xFF1D4ED8), Color(0xFF14B8A6))
                    ),
                    shape = RoundedCornerShape(24.dp)
                )
                .padding(18.dp)
        ) {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Text("🚗 Massive Catalog Search", color = Color.White, fontWeight = FontWeight.Bold, fontSize = 22.sp)
                Text(
                    "Phase C adds full-text catalog search, vehicle-fitment filters, paging-ready browsing, and a cleaner premium UI for large Indian spare-parts catalogs.",
                    color = Color.White.copy(alpha = 0.92f)
                )
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    MetricPill("FTS Search")
                    MetricPill("Vehicle Fitment")
                    MetricPill("Paging")
                    MetricPill("Sync Ready")
                }
            }
        }
    }
}

@Composable
private fun MetricPill(text: String) {
    Box(
        modifier = Modifier
            .background(Color.White.copy(alpha = 0.16f), RoundedCornerShape(16.dp))
            .padding(horizontal = 10.dp, vertical = 6.dp)
    ) {
        Text(text, color = Color.White, fontSize = 12.sp)
    }
}

@Composable
private fun FilterSection(title: String, values: List<String>, selected: String, onSelect: (String) -> Unit) {
    if (values.isEmpty()) return
    Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(title, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold)
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            FilterChip(
                selected = selected.isBlank(),
                onClick = { onSelect("") },
                label = { Text("All") }
            )
            values.take(18).forEach { value ->
                FilterChip(
                    selected = selected == value,
                    onClick = { onSelect(value) },
                    label = { Text(value) }
                )
            }
        }
    }
}

@Composable
private fun CatalogSearchResultCard(item: CatalogSearchResult) {
    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surface)
    ) {
        Row(Modifier.padding(16.dp), horizontalArrangement = Arrangement.spacedBy(14.dp)) {
            if (item.imageUrl.isNotBlank()) {
                AsyncImage(
                    model = item.imageUrl,
                    contentDescription = item.partName,
                    modifier = Modifier
                        .width(96.dp)
                        .height(96.dp)
                        .background(MaterialTheme.colorScheme.surfaceVariant, RoundedCornerShape(18.dp))
                )
            } else {
                Box(
                    modifier = Modifier
                        .width(96.dp)
                        .height(96.dp)
                        .background(
                            Brush.linearGradient(listOf(Color(0xFFDCE7FF), Color(0xFFC7F9F1))),
                            RoundedCornerShape(18.dp)
                        ),
                    contentAlignment = Alignment.Center
                ) {
                    Text(item.category.take(2).uppercase(), color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold)
                }
            }
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Box(
                        modifier = Modifier
                            .background(MaterialTheme.colorScheme.primaryContainer, RoundedCornerShape(14.dp))
                            .padding(horizontal = 10.dp, vertical = 6.dp)
                    ) {
                        Text(item.category, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.SemiBold)
                    }
                    Spacer(Modifier.width(8.dp))
                    Text(item.brandName, color = MaterialTheme.colorScheme.secondary, fontWeight = FontWeight.Medium)
                }
                Text(item.partName, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                Text("${item.partNumber} • ${item.oemOrAftermarket} • Supplier: ${item.supplier}")
                Text("Fitment: ${item.make} ${item.model} ${item.variant} (${item.yearStart}-${item.yearEnd}) • ${item.fuelType} • ${item.transmission}")
                if (item.fitmentNotes.isNotBlank()) {
                    Text(item.fitmentNotes, style = MaterialTheme.typography.bodySmall)
                }
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("₹${item.mrp}", style = MaterialTheme.typography.titleLarge, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold)
                    Box(
                        modifier = Modifier
                            .background(
                                if (item.stock > 5) Color(0xFFD1FAE5) else Color(0xFFFDE68A),
                                RoundedCornerShape(14.dp)
                            )
                            .padding(horizontal = 12.dp, vertical = 6.dp)
                    ) {
                        Text("Stock ${item.stock}")
                    }
                }
                if (item.alternatePartNumbers.isNotBlank()) {
                    Text("Alternates: ${item.alternatePartNumbers}", style = MaterialTheme.typography.bodySmall)
                }
            }
        }
    }
}

@Composable
private fun EmptyCatalogHint(text: String) {
    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant)
    ) {
        Text(text, modifier = Modifier.padding(16.dp))
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ui'
cat > 'app/src/main/java/com/arena/carpartsai/ui/LiveCameraScannerPanel.kt' <<'EOF'
package com.arena.carpartsai.ui

import android.Manifest
import android.content.pm.PackageManager
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageAnalysis
import androidx.camera.core.Preview
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.camera.view.PreviewView
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.core.content.ContextCompat
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import com.google.mlkit.vision.barcode.BarcodeScanning
import com.google.mlkit.vision.common.InputImage
import java.util.concurrent.Executors

@Composable
fun LiveCameraScannerPanel(
    title: String,
    subtitle: String,
    onCodeDetected: (value: String, format: String) -> Unit
) {
    val context = LocalContext.current
    val lifecycleOwner = LocalLifecycleOwner.current
    val previewView = remember {
        PreviewView(context).apply {
            scaleType = PreviewView.ScaleType.FILL_CENTER
        }
    }
    val cameraProviderFuture = remember { ProcessCameraProvider.getInstance(context) }
    val executor = remember { Executors.newSingleThreadExecutor() }
    var hasPermission by remember {
        mutableStateOf(
            ContextCompat.checkSelfPermission(context, Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED
        )
    }
    var statusText by remember { mutableStateOf("Point camera at QR or barcode") }
    var lastScanValue by remember { mutableStateOf("") }
    var lastScanTime by remember { mutableLongStateOf(0L) }

    val permissionLauncher = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
        hasPermission = granted
    }

    DisposableEffect(hasPermission) {
        if (!hasPermission) {
            onDispose { }
        } else {
            val scanner = BarcodeScanning.getClient()
            val preview = Preview.Builder().build().also {
                it.surfaceProvider = previewView.surfaceProvider
            }
            val analysis = ImageAnalysis.Builder()
                .setBackpressureStrategy(ImageAnalysis.STRATEGY_KEEP_ONLY_LATEST)
                .build()

            analysis.setAnalyzer(executor) { imageProxy ->
                val mediaImage = imageProxy.image
                if (mediaImage == null) {
                    imageProxy.close()
                    return@setAnalyzer
                }
                val input = InputImage.fromMediaImage(mediaImage, imageProxy.imageInfo.rotationDegrees)
                scanner.process(input)
                    .addOnSuccessListener { barcodes ->
                        val detected = barcodes.firstOrNull { !it.rawValue.isNullOrBlank() }
                        val value = detected?.rawValue.orEmpty()
                        val now = System.currentTimeMillis()
                        if (value.isNotBlank() && (value != lastScanValue || now - lastScanTime > 1800)) {
                            lastScanValue = value
                            lastScanTime = now
                            statusText = "Detected: $value"
                            val format = when (detected?.format) {
                                com.google.mlkit.vision.barcode.common.Barcode.FORMAT_QR_CODE -> "QR Code"
                                com.google.mlkit.vision.barcode.common.Barcode.FORMAT_CODE_128 -> "Code 128"
                                com.google.mlkit.vision.barcode.common.Barcode.FORMAT_EAN_13 -> "EAN-13"
                                com.google.mlkit.vision.barcode.common.Barcode.FORMAT_UPC_A -> "UPC-A"
                                com.google.mlkit.vision.barcode.common.Barcode.FORMAT_UPC_E -> "UPC-E"
                                else -> "Barcode"
                            }
                            onCodeDetected(value, format)
                        }
                    }
                    .addOnCompleteListener { imageProxy.close() }
            }

            val mainExecutor = ContextCompat.getMainExecutor(context)
            cameraProviderFuture.addListener({
                runCatching {
                    val provider = cameraProviderFuture.get()
                    provider.unbindAll()
                    provider.bindToLifecycle(lifecycleOwner, CameraSelector.DEFAULT_BACK_CAMERA, preview, analysis)
                }.onFailure {
                    statusText = it.message ?: "Camera start failed"
                }
            }, mainExecutor)

            onDispose {
                runCatching {
                    analysis.clearAnalyzer()
                    scanner.close()
                    cameraProviderFuture.get().unbindAll()
                }
            }
        }
    }

    DisposableEffect(Unit) {
        onDispose {
            executor.shutdown()
        }
    }

    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(containerColor = Color.Transparent)
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .background(
                    brush = Brush.linearGradient(listOf(Color(0xFF020617), Color(0xFF0F172A), Color(0xFF1E3A8A))),
                    shape = RoundedCornerShape(24.dp)
                )
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            Text(title, color = Color.White, style = MaterialTheme.typography.titleLarge)
            Text(subtitle, color = Color.White.copy(alpha = 0.84f), style = MaterialTheme.typography.bodySmall)

            if (hasPermission) {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(280.dp)
                        .background(Color.Black, RoundedCornerShape(20.dp)),
                    contentAlignment = Alignment.Center
                ) {
                    AndroidView(
                        factory = { previewView },
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(280.dp)
                    )
                    Box(
                        modifier = Modifier
                            .fillMaxWidth(0.78f)
                            .height(160.dp)
                            .background(Color.White.copy(alpha = 0.06f), RoundedCornerShape(18.dp)),
                        contentAlignment = Alignment.Center
                    ) {
                        Text("Align code inside this area", color = Color.White.copy(alpha = 0.85f))
                    }
                }
                Text(statusText, color = Color.White, style = MaterialTheme.typography.bodySmall)
            } else {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(180.dp)
                        .background(Color(0xFF111827), RoundedCornerShape(20.dp)),
                    contentAlignment = Alignment.Center
                ) {
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        Text("Camera permission required", color = Color.White)
                        Spacer(Modifier.height(8.dp))
                        Button(onClick = { permissionLauncher.launch(Manifest.permission.CAMERA) }) {
                            Text("Grant camera access")
                        }
                    }
                }
            }
        }
    }
}
EOF

mkdir -p 'app/src/main/java/com/arena/carpartsai/ui/theme'
cat > 'app/src/main/java/com/arena/carpartsai/ui/theme/ArenaTheme.kt' <<'EOF'
package com.arena.carpartsai.ui.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp

private val LightColors = lightColorScheme(
    primary = Color(0xFF1D4ED8),
    onPrimary = Color.White,
    primaryContainer = Color(0xFFDCE7FF),
    onPrimaryContainer = Color(0xFF0F172A),
    secondary = Color(0xFF0F766E),
    onSecondary = Color.White,
    secondaryContainer = Color(0xFFD8FBF7),
    onSecondaryContainer = Color(0xFF042F2E),
    tertiary = Color(0xFF7C3AED),
    background = Color(0xFFF8FAFC),
    surface = Color.White,
    surfaceVariant = Color(0xFFF1F5F9),
    outline = Color(0xFFCBD5E1),
    error = Color(0xFFB91C1C),
    errorContainer = Color(0xFFFEE2E2)
)

private val DarkColors = darkColorScheme(
    primary = Color(0xFF60A5FA),
    onPrimary = Color(0xFF082F49),
    primaryContainer = Color(0xFF1E3A8A),
    secondary = Color(0xFF2DD4BF),
    tertiary = Color(0xFFC4B5FD),
    background = Color(0xFF020617),
    surface = Color(0xFF0F172A),
    surfaceVariant = Color(0xFF111827),
    outline = Color(0xFF334155),
    error = Color(0xFFFCA5A5)
)

private val ArenaShapes = Shapes(
    small = RoundedCornerShape(14.dp),
    medium = RoundedCornerShape(20.dp),
    large = RoundedCornerShape(28.dp)
)

@Composable
fun ArenaTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = if (isSystemInDarkTheme()) DarkColors else LightColors,
        typography = Typography(),
        shapes = ArenaShapes,
        content = content
    )
}
EOF

mkdir -p 'app/src/main/res/values'
cat > 'app/src/main/res/values/strings.xml' <<'EOF'
<resources>
    <string name="app_name">Car Parts AI Inventory</string>
</resources>
EOF

mkdir -p 'app/src/main/res/values'
cat > 'app/src/main/res/values/themes.xml' <<'EOF'
<resources>
    <style name="Theme.CarPartsAIInventory" parent="Theme.Material3.DayNight.NoActionBar" />
</resources>
EOF

mkdir -p 'app/src/main/res/xml'
cat > 'app/src/main/res/xml/backup_rules.xml' <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<full-backup-content />
EOF

mkdir -p 'app/src/main/res/xml'
cat > 'app/src/main/res/xml/data_extraction_rules.xml' <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<data-extraction-rules>
    <cloud-backup />
    <device-transfer />
</data-extraction-rules>
EOF

mkdir -p 'app/src/main/res/xml'
cat > 'app/src/main/res/xml/network_security_config.xml' <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <base-config cleartextTrafficPermitted="false">
        <trust-anchors>
            <certificates src="system" />
        </trust-anchors>
    </base-config>
</network-security-config>
EOF

cat > 'build.gradle.kts' <<'EOF'
plugins {
    id("com.android.application") version "8.5.2" apply false
    id("org.jetbrains.kotlin.android") version "2.0.21" apply false
    id("org.jetbrains.kotlin.plugin.compose") version "2.0.21" apply false
    id("com.google.devtools.ksp") version "2.0.21-1.0.27" apply false
}
EOF

cat > 'gradle.properties' <<'EOF'
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
android.useAndroidX=true
kotlin.code.style=official
android.nonTransitiveRClass=true
EOF

cat > 'settings.gradle.kts' <<'EOF'
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "CarPartsAIInventory"
include(":app")
EOF

echo "Project recreated in $PROJECT_DIR"
