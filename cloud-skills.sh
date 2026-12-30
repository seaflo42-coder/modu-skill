#!/bin/bash
# 모두의 스킬: 클라우드 Claude Code에 스킬을 한꺼번에 설치한다.
# claude.ai/code 환경 설정의 Setup script에서 부른다. 실패한 것이 있어도 세션은 열리도록 늘 0으로 끝난다.
# 한 번 설치하면 세션이 열릴 때와 메시지를 보낼 때마다 이 파일의 VERSION을 확인해, 바뀐 스킬만 바로 받는다(update.sh).
# 스킬은 모두 각 원본 저장소에서, 맥에서 쓰던 것과 같은 판으로 바로 받는다. 만든 사람과 이용 조건은 원본 저장소를 따른다.
# 이 파일은 cloud.py가 만든다. 직접 고치지 않는다.
VERSION=4c6b3de008b6
{   # 파이프로 받아 돌리는 동안 다른 명령이 뒷부분을 읽어 버리지 않도록 통째로 읽고 시작한다

# 내 컴퓨터에서 실수로 돌리면 깔려 있던 스킬을 덮어쓰므로 막는다
if [ "$(uname)" != Linux ] && [ -z "${SKILLS_TEST:-}" ]; then echo "클라우드 전용입니다."; exit 0; fi

export HOME="${HOME:-/root}" GIT_TERMINAL_PROMPT=0 GIT_LFS_SKIP_SMUDGE=1 DO_NOT_TRACK=1
export D="$HOME/.claude/skills" K="$HOME/.claude/cloud-skills" T P; T=$(mktemp -d); mkdir -p "$D" "$K"
if command -v flock >/dev/null; then exec 9>"$K/lock"; flock -n 9 || { echo "이미 설치하고 있습니다."; exit 0; }; fi
limit() { if command -v timeout >/dev/null; then timeout "$@"; else shift; "$@"; fi; }

cat > "$T/list" <<'LIST'
@ MengTo/Skills e822e1e038c94172ed35ecf986c81249795bb7a8
agent-skills/3d/3d-cloth-material
agent-skills/3d/3d-construction-sequence
agent-skills/3d/3d-falling-leaves
agent-skills/3d/3d-feature-objects
agent-skills/3d/3d-floorplan-intro
agent-skills/3d/3d-four-seasons
agent-skills/3d/3d-harbour-water
agent-skills/3d/3d-high-poly-models
agent-skills/3d/3d-high-resolution-textures
agent-skills/3d/3d-kasumidera-ultra-realism
agent-skills/3d/3d-metal-material
agent-skills/3d/3d-modular-buildings
agent-skills/3d/3d-orbit-inspect-demo
agent-skills/3d/3d-paper-material
agent-skills/3d/3d-retina-resolution
agent-skills/3d/3d-sky-background
agent-skills/3d/3d-sky-rays
agent-skills/3d/3d-survey-scan
agent-skills/3d/3d-ultra-realistic-water
agent-skills/3d/3d-underwater-god-rays
agent-skills/3d/3d-virtual-tour
agent-skills/3d/3d-wood-lighting-scorecard
agent-skills/3d/3d-wood-material
agent-skills/3d/animate-a-station-sign
agent-skills/3d/animate-ashwyrm-moves
agent-skills/3d/animate-procedural-birds
agent-skills/3d/build-a-cyberpunk-room
agent-skills/3d/build-ashwyrm-character
agent-skills/3d/build-readable-3d-books
agent-skills/3d/control-camera-lenses
agent-skills/3d/endless-riding-parallax
agent-skills/3d/forest-floor-specimen
agent-skills/3d/hover-particle-dissolve
agent-skills/3d/inspect-game-cartridges
agent-skills/3d/interactive-topography
agent-skills/3d/light-a-threejs-workspace
agent-skills/3d/light-shallow-focus-groves
agent-skills/3d/model-retro-consoles
agent-skills/3d/model-threejs-control-icons
agent-skills/3d/perching-butterfly
agent-skills/3d/project-depth-mapped-layers
agent-skills/3d/relight-layers-in-blender
agent-skills/3d/relight-painted-surfaces
agent-skills/3d/ride-particles-and-clouds
agent-skills/3d/rig-modular-characters
agent-skills/3d/scroll-3d-scene-tour
agent-skills/3d/scroll-fisheye-dolly-zoom
agent-skills/3d/sculpt-wax-seals
agent-skills/3d/simulate-character-cloth
agent-skills/3d/stage-3d-portraits
agent-skills/3d/woodland-chapter-cameras
agent-skills/codex/article-prompts-to-skills
agent-skills/codex/audit-reference-originality
agent-skills/codex/audit-verify-explain-grade-5
agent-skills/codex/browser-video-recording
agent-skills/codex/build-daily-inspiration-sites
agent-skills/codex/codex-gpt-image-2-5-flare
agent-skills/codex/daily-ui-inspiration-capture
agent-skills/codex/elevenlabs-tts
agent-skills/codex/generate-reference-inspired-brand-worlds
agent-skills/codex/html-to-interaction-prompts
agent-skills/codex/implement-fog-of-war
agent-skills/codex/iterate-until-verified
agent-skills/codex/optimize-web-animations
agent-skills/codex/performance-profiling
agent-skills/codex/publish-project-to-github
agent-skills/codex/stitched-full-page-capture
agent-skills/codex/video-to-superprompt
agent-skills/codex/web-technique-to-skill
agent-skills/codex/write-like-meng-on-x
agent-skills/codex/x-bookmark-quote-posts
agent-skills/game-combat/build-elemental-spells
agent-skills/game-combat/fire-smoke-skill-vfx
agent-skills/game-combat/game-dev-combat-animation
agent-skills/game-combat/game-dev-combat-skill-polish
agent-skills/game-combat/ice-frost-skill-vfx
agent-skills/game-combat/lightning-energy-skill-vfx
agent-skills/game-combat/water-crystal-skill-vfx
agent-skills/game-development/aaa-realism-persistence
agent-skills/game-development/animate-3d-construction
agent-skills/game-development/animated-pixel-backgrounds
agent-skills/game-development/author-game-foley
agent-skills/game-development/author-game-levels
agent-skills/game-development/build-3d-character-selector
agent-skills/game-development/build-custom-car-garages
agent-skills/game-development/build-first-person-spellblade
agent-skills/game-development/build-game-audio-feedback
agent-skills/game-development/build-game-camera-controls
agent-skills/game-development/build-game-changelog
agent-skills/game-development/build-game-cooking
agent-skills/game-development/build-game-farming
agent-skills/game-development/build-game-fishing
agent-skills/game-development/build-game-inventory
agent-skills/game-development/build-game-map-editor
agent-skills/game-development/build-game-monster-system
agent-skills/game-development/build-hybrid-game-assets
agent-skills/game-development/build-isometric-arpg
agent-skills/game-development/build-japanese-driving-towns
agent-skills/game-development/build-lens-raindrops
agent-skills/game-development/build-mobile-threejs-games
agent-skills/game-development/build-point-cloud-scan
agent-skills/game-development/build-retrofuturistic-3d-worlds
agent-skills/game-development/build-rigged-game-assets
agent-skills/game-development/build-threejs-enemy-systems
agent-skills/game-development/build-ultra-realistic-game-interiors
agent-skills/game-development/build-vesperfall-review-assets
agent-skills/game-development/build-wayfinder-hud
agent-skills/game-development/character-rig
agent-skills/game-development/character-turnaround-sheet
agent-skills/game-development/create-game-vfx
agent-skills/game-development/design-action-combat
agent-skills/game-development/design-an-environmental-mystery
agent-skills/game-development/design-game-encounters
agent-skills/game-development/design-glass-game-hud
agent-skills/game-development/game-bosses
agent-skills/game-development/game-dev-character-model
agent-skills/game-development/game-vfx
agent-skills/game-development/image-to-3d-character
agent-skills/game-development/image-to-rigged-character
agent-skills/game-development/model-procedural-3d-cars
agent-skills/game-development/optimize-threejs-games
agent-skills/game-development/pixel-game
agent-skills/game-development/pixel-game-shaders
agent-skills/game-development/procedural-dungeons
agent-skills/game-development/ship-web-games
agent-skills/game-development/site-3d-game-structures
agent-skills/game-development/test-playable-web-games
agent-skills/game-development/texture-3d-game-landscapes
agent-skills/game-development/tune-enemy-ai
agent-skills/game-development/video-to-animations
agent-skills/illustration/illustration-bold-pop
agent-skills/illustration/illustration-flat
agent-skills/illustration/illustration-flat-with-black
agent-skills/illustration/illustration-framed-panel
agent-skills/illustration/illustration-grainy-gouache
agent-skills/illustration/illustration-halftone-line
agent-skills/illustration/illustration-ink-sketch
agent-skills/illustration/illustration-isometric-mono
agent-skills/illustration/illustration-isometric-v2
agent-skills/illustration/illustration-line-interior
agent-skills/illustration/illustration-one-line
agent-skills/illustration/illustration-outlined-cartoon
agent-skills/illustration/illustration-teal-spot
agent-skills/illustration/illustration-two-colour-brush
agent-skills/illustration/illustration-vintage-emblem
agent-skills/mac-development/3d-realism-with-dream-loop
agent-skills/mac-development/build-mac-app-with-threejs
agent-skills/mac-development/reverse-engineer-devices-and-apps
agent-skills/media/aura-asset-images
agent-skills/media/create-ai-avatar
agent-skills/media/digital-twin
agent-skills/media/html-explainer-video
agent-skills/media/html-reel
agent-skills/media/unsplash-asset-images
agent-skills/media/url-to-motion-design
agent-skills/procedural-film/animate-chrome-wordmarks
agent-skills/procedural-film/animate-human-and-robot-hands
agent-skills/procedural-film/block-first-person-camera-motion
agent-skills/procedural-film/design-motion-for-shot-transitions
agent-skills/procedural-film/design-spatial-ar-readouts
agent-skills/procedural-film/direct-procedural-short-films
agent-skills/procedural-film/light-photorealistic-threejs-sets
agent-skills/procedural-film/project-surface-dot-grids
agent-skills/procedural-film/render-eyewear-and-lens-distortion
agent-skills/ui/audit-ai-design-slop
agent-skills/ui/black-liquid-glass
agent-skills/ui/design-first-ui-prompting
agent-skills/ui/moss-glass-controls
agent-skills/ui/no-ai-design-slop
agent-skills/ui/refract-liquid-glass
agent-skills/ui/segmented-field-menu
agent-skills/ui/shade-glass-button-press
agent-skills/ui/slipstream-captions
agent-skills/video-editing/genjutsu-scene
agent-skills/video-editing/landing-page-to-tutorial
agent-skills/video-editing/long-video-to-short
agent-skills/video-editing/making-of-film
agent-skills/video-editing/plan-youtube-tutorial
agent-skills/video-editing/project-to-tutorial-film
agent-skills/video-editing/review-video-scenes
agent-skills/video-editing/room-short-9x16
agent-skills/video-editing/short-release
agent-skills/video-editing/short-twin-camera
agent-skills/video-editing/sponsored-tutorial-film
agent-skills/video-editing/techniques-short
agent-skills/video-editing/tiktok-post
agent-skills/video-editing/weekly-project-roundup
agent-skills/web-design/add-mouse-driven-orbit
agent-skills/web-design/add-shader-cursor-trail
agent-skills/web-design/agency-grid-layout-minimal
agent-skills/web-design/align-diagonal-guides
agent-skills/web-design/ambient-section-particles
agent-skills/web-design/animate-ink-landscapes
agent-skills/web-design/animation-on-scroll
agent-skills/web-design/animation-systems
agent-skills/web-design/atmosphere-background
agent-skills/web-design/background-grid-webgl
agent-skills/web-design/beam-glow-states
agent-skills/web-design/beautiful-shadows
agent-skills/web-design/blue-cloudy-clean-modern
agent-skills/web-design/blue-laser-clean-glass-layout
agent-skills/web-design/book-serif-index
agent-skills/web-design/bright-green-tech-system-webgl
agent-skills/web-design/build-awwwards-quality-sites
agent-skills/web-design/build-interactive-particle-trail
agent-skills/web-design/build-threejs-scroll-worlds
agent-skills/web-design/build-wireframe-scan-reveal
agent-skills/web-design/cinematic-gsap-lenis-motion-system
agent-skills/web-design/cinematic-scroll-storytelling
agent-skills/web-design/clean-minimal-beige-light-mode
agent-skills/web-design/cobejs
agent-skills/web-design/company-logos
agent-skills/web-design/compose-a-woodland-landing-page
agent-skills/web-design/container-lines
agent-skills/web-design/corner-diagonals
agent-skills/web-design/corner-lasers
agent-skills/web-design/create-photo-grid-ripples
agent-skills/web-design/css-alpha-masking
agent-skills/web-design/css-border-gradient
agent-skills/web-design/dark-blue-contrasting-clean
agent-skills/web-design/dark-glass-clean-layout
agent-skills/web-design/design-neoclassical-pages
agent-skills/web-design/dither-ascii-ink-hover
agent-skills/web-design/dither-background
agent-skills/web-design/dither-laser-dark-mode
agent-skills/web-design/documentary-brutalist-agency
agent-skills/web-design/editorial-portfolio-chapters
agent-skills/web-design/editorial-service-booking
agent-skills/web-design/editorial-tech
agent-skills/web-design/falling-leaves
agent-skills/web-design/fire-paper-loader
agent-skills/web-design/fold-origami-lettering
agent-skills/web-design/framed-grid-layout
agent-skills/web-design/framed-tech-dark-border-gradient
agent-skills/web-design/funky-purple-container-tech
agent-skills/web-design/generate-ledger-logo-register
agent-skills/web-design/glass-dark-mode-clock
agent-skills/web-design/glass-dark-ui
agent-skills/web-design/globe-gl
agent-skills/web-design/globe-particles
agent-skills/web-design/gooey-blob-system
agent-skills/web-design/gradient-border-flashlight
agent-skills/web-design/gsap
agent-skills/web-design/gsap-scrolltrigger-storytelling
agent-skills/web-design/high-contrast-skeuomorphic-clean
agent-skills/web-design/horizontal-scroll-scenes
agent-skills/web-design/html-demo
agent-skills/web-design/image-first-grid-layout
agent-skills/web-design/image-to-code
agent-skills/web-design/ink-brush-heading
agent-skills/web-design/landing-page
agent-skills/web-design/light-mode-paper-technical
agent-skills/web-design/light-threejs-backgrounds
agent-skills/web-design/liquid-metal-border
agent-skills/web-design/marquee-loop
agent-skills/web-design/masked-reveal
agent-skills/web-design/matterjs
agent-skills/web-design/mesh-gradient-dark-blue-clean
agent-skills/web-design/neoclassical-ledger-ui
agent-skills/web-design/nested-container-clean-agency
agent-skills/web-design/nested-container-frames
agent-skills/web-design/number-details
agent-skills/web-design/operational-enterprise-ai
agent-skills/web-design/orange-clean-paper-saas
agent-skills/web-design/paint-ink-on-scroll
agent-skills/web-design/painted-product-showcase
agent-skills/web-design/paper-cinder-transition
agent-skills/web-design/pointer-trail-emitter
agent-skills/web-design/pollen-pointer-trail
agent-skills/web-design/pricing-page
agent-skills/web-design/product-proof-saas
agent-skills/web-design/progressive-blur
agent-skills/web-design/project-scan-ui
agent-skills/web-design/rain-on-controls
agent-skills/web-design/refract-rain-glass
agent-skills/web-design/relight-windblown-portraits
agent-skills/web-design/render-depth-snow
agent-skills/web-design/reveal-hover-effect
agent-skills/web-design/reveal-ink-on-hover
agent-skills/web-design/scroll-mesh-survey
agent-skills/web-design/scroll-progress-timeline
agent-skills/web-design/scroll-scrubbed-object-handoff
agent-skills/web-design/scroll-scrubbed-visual-sequence
agent-skills/web-design/scroll-scrubbed-word-reveal
agent-skills/web-design/scroll-world-storytelling
agent-skills/web-design/shaders-cursor-ripples
agent-skills/web-design/skeuomorphic-ui
agent-skills/web-design/solar-duotone-bold
agent-skills/web-design/split-layout-technical
agent-skills/web-design/staggered-word-reveal
agent-skills/web-design/sylva-field-guide-layout
agent-skills/web-design/tailwindcss
agent-skills/web-design/tech-green-dark-mode-modern
agent-skills/web-design/technical-wireframe-info-layout
agent-skills/web-design/thinking-orbs
agent-skills/web-design/threejs
agent-skills/web-design/threejs-landscape
agent-skills/web-design/threejs-towers
agent-skills/web-design/threejs-weather
agent-skills/web-design/unicorn-studio
agent-skills/web-design/vantajs
agent-skills/web-design/webgl-3d-object
agent-skills/web-design/webgl-landing-steering
agent-skills/web-design/webgl-laser
agent-skills/workflow/create-project-history
agent-skills/workflow/release-threeui-demo
agent-skills/workflow/workflow-progress-screenshots
agent-skills/workflow/workflow-score-to-target
agent-skills/workflow/workflow-ship-change
agent-skills/workflow/workflow-threads-manager
@ Unity-Technologies/skills b7cc0c0e8648bef8ac64bce550aa39b21dcc9565
skills/2d-pixel-perfect
skills/asset-transformer-toolkit
skills/audio-setup-mixers
skills/build-gtk
skills/build-live-game
skills/create-2d-physics
skills/create-tile-palette-or-rule-tiles
skills/generate-editor-search-query
skills/implement-in-app-purchases
skills/initialize-ai-navigation
skills/levelplay-unity-integration
skills/localization
skills/manage-sprite-atlas
skills/migrate-birp-to-urp
skills/new-unity-project
skills/optimize-audio
skills/optimize-text-mesh-pro
skills/optimize-web
skills/physics-3d-collision
skills/project-auditor-fixes
skills/setup-multiplayer-services
skills/setup-vivox-voice-chat
skills/shader-graph-create-custom-node
skills/sprite-editor
skills/sprite-segment-3x3grid
skills/ui
skills/ui-imgui
skills/ui-ugui
skills/ui-uitk
skills/unity-cli
skills/unity-package-management
skills/unity-pipeline
skills/urp-postprocessing
skills/validate-urp-render-graph-renderer-feature
@ emilkowalski/skills a81dbca07f2217b7103e510c0f13f8d5b017afc9
skills/animate
skills/animate-expo
skills/animation-performance
skills/animation-vocabulary
skills/apple-design
skills/ask-sonner
skills/break-ui
skills/emil-design-eng
skills/find-animation-opportunities
skills/improve-animations
skills/mobile-native
skills/pick-ui-library
skills/prototype
skills/review-animations
skills/write-swift
@ jakubkrehel/skills 8b254eb75dadf3615a6abce87aed28e1b6e4d77c
skills/better-accessibility
skills/better-colors
skills/better-interface
skills/better-layout
skills/better-typography
skills/better-ui
skills/better-writing
skills/break
skills/build-design
skills/explain-interface
skills/interface-review
skills/state-machine
skills/teardown
skills/variant
@ CloudAI-X/threejs-skills 0e181866f095b5f06d005133876e926515390d95
skills/threejs-animation
skills/threejs-asset-pipeline
skills/threejs-fundamentals
skills/threejs-geometry
skills/threejs-interaction
skills/threejs-lighting
skills/threejs-loaders
skills/threejs-materials
skills/threejs-performance
skills/threejs-postprocessing
skills/threejs-react-three-fiber
skills/threejs-shaders
skills/threejs-textures
@ Jakeschincariol/founder-skill fd9385b0cfe1b96bebce3898fbd506d73eff5a9d
skills/founder-board
skills/founder-brand
skills/founder-cfo
skills/founder-competitors
skills/founder-consumer
skills/founder-launch
skills/founder-marketing
skills/founder-offer
skills/founder-ops
skills/founder-plan
skills/founder-pricing
@ Jakeschincariol/replica-skill 77c9436fb3d18c3d58169efb8caf4fe906b0dc51
replica-architect
replica-backend
replica-brand
replica-build
replica-deploy
replica-design
replica-diff
replica-entrepreneur
replica-launch
replica-recon
replica-test
@ google-labs-code/stitch-skills adbc2949e619d49d8e5ed7774524c0e8a5d3167d
plugins/stitch-build/skills/react-components
plugins/stitch-build/skills/remotion
plugins/stitch-build/skills/shadcn-ui
plugins/stitch-utilities/skills/design-md
plugins/stitch-utilities/skills/enhance-prompt
plugins/stitch-utilities/skills/stitch-loop
plugins/stitch-utilities/skills/taste-design
@ heygen-com/hyperframes 70963e1af75e6aef9b1d295c8ee556b172ad962a
skills/figma
skills/hyperframes
skills/hyperframes-cli
skills/hyperframes-registry
skills/media-use
skills/remotion-to-hyperframes
skills/slideshow
@ ACE-Music/ACE-Step-1.5 2e59c9d00d62c86ddb3d3b779203a20663f001f7
.claude/skills/acestep
.claude/skills/acestep-docs
.claude/skills/acestep-lyrics-transcription
.claude/skills/acestep-simplemv
.claude/skills/acestep-songwriting
.claude/skills/acestep-thumbnail
@ akitaonrails/ai-memory ff16dfa765c130a672411c1b84c5cab9305d1f64
crates/ai-memory-core/src/routing_skills/ai-memory-durable-pages
crates/ai-memory-core/src/routing_skills/ai-memory-handoff
crates/ai-memory-core/src/routing_skills/ai-memory-messaging
crates/ai-memory-core/src/routing_skills/ai-memory-retrieval
crates/ai-memory-core/src/routing_skills/ai-memory-routing-install
plugins/claude-code/skills/ai-memory-learning-maintenance
@ Barty-Bart/motion-graphics 3d83d987d658601d8a1269eb691622bdcd427335
skills/explainer-default
skills/explainer-engaging
skills/explainer-high-energy
skills/motion-broll
skills/object-separation
skills/sound-effects
@ Leonxlnx/taste-skill 3206dd44fce91412cbfd5b2dbead29fb29a91bb9
skills/brutalist-skill|industrial-brutalist-ui
skills/minimalist-skill|minimalist-ui
skills/output-skill|full-output-enforcement
skills/redesign-skill|redesign-existing-projects
skills/soft-skill|high-end-visual-design
skills/stitch-skill|stitch-design-taste
@ EpicGames/unreal-engine-skills-for-claude-code-plugin 0e27bde2b55c5d3f6948532f4296aaa3654d8f4b
skills/create-toolset
skills/unreal-mcp
skills/unreal-skill
@ vercel-labs/agent-desktop 9eb9b296192fcb70bda25e918cd6dd66abfa3d0d
skills/agent-desktop
skills/agent-desktop-macos
@ Leonxlnx/cinetic 3f7836b6b7b49f09c4b9768d8930b1ca8004164b
skills/cinetic
skills/cinetic-studio
@ pbakaus/impeccable 7670d1325ac731d6aa0190b003c1b8482dd0f619
.claude/skills/delight
.claude/skills/distill
@ anthropics/skills dbd4588f9e1033efb41dad4bef2f7947c8993d44
skills/frontend-design
skills/mcp-builder
@ apple/game-porting-toolkit 4f42344c90be22112f46becc3fb9687f423f2f88
game-porting-skills/skills/using-metalfx-frame-interpolation
game-porting-skills/skills/using-metalfx-temporal-upscaler
@ vercel-labs/agent-browser 1453dd37a40c730fe00f592bc32198a896ff8747
skills/agent-browser
@ wheresryan22/anatomy 1482e8469b0a9e0d8cc18ea2740a01423d29ae80
|anatomy
@ seaflo42-coder/blueprint-mac 60d3e297d58e5392f56d23554a868816f34275e5
|blueprint
@ JCodesMore/ai-website-cloner-template d0aa509f43e6f73a06ec391f88f8ab4c2a8aa79c
.agents/skills/clone-website
@ google-labs-code/stitch-skills 6c0cbdb909b7d256c8b9b3854c8c8f87aab2c140
skills/stitch-design
@ calesthio/generative-media-skills 8c85352d5d75d4dcbe58480bd138e37b9742bab1
skills/production/content-formats/ecommerce-product-imagery
@ digitalsamba/claude-code-video-toolkit 65839fd887bdcc1513e7b8ea8c618bfda450dba0
.claude/skills/ffmpeg
@ seaflo42-coder/find-references-korea 49f70712f2781237d66e9e61969e78c3db31005b
skills/find-references
@ vercel-labs/skills d39719a60cc463f507bec94c362b15b2bdd08a4e
skills/find-skills
@ thedivergentai/gd-agentic-skills db004d74c40686ca2f7a35fe067b119a9cda593e
skills/godot-master
@ Nutlope/hallmark 4f6a46c6dc325d40ab268c93e25c7b96676ebccd
skills/hallmark
@ lewislulu/html-ppt-skill fd1629067909ff55b36b905476de4e5f26062a1f
|html-ppt
@ DaleSeo/korean-skills ae12ba27982ebeff03b46dc738365aaa34260d9a
skills/humanizer
@ kaankiziltug/logo-design-skill bbf31e521d765eb6d53242549bbee7c2e5bbd6bc
skills/logo-design
@ jakubkrehel/make-interfaces-feel-better 10f53d8368fdb7c28c3116ce33dc337d29a3e034
skills/make-interfaces-feel-better
@ jakubkrehel/oklch-skill 709566304c1c93ba038725bd7179c52d5dacb93d
skills/oklch-skill
@ nexu-io/opengame 8b497f8fa76efedcfa763bd20bb793b12366e5a9
skills/opengame
@ xikhar/pixelcore 8c77ab403d5a7bcc9e23e34b65d0e24f82d043ac
skills/pixelcore
@ DietrichGebert/ponytail c01848810e995f356b91dfcf5d1d24fa8c5dda67
skills/ponytail
@ pagespool-com/pagespool 9e96abe9f475a63ddb7884257951705c5e46eb61
plugins/pagespool-realistic-3d-game-design/skills/realistic-3d-game-design
@ morluto/rea 69a2faa1207d99920599376f737327b2d06f7133
.agents/skills/reverse-engineer-anything
@ dexhunter/seedance2-skill 516284d5bab58361bfdfed3cc96cee3e837d4c44
|seedance-prompt-en
@ iart-ai/tiktok-video-skills 6d3966581fbfdafd6cfc49686e191f27ae31fffd
skills/short-form-video
@ aldegad/sprite-gen 419f02cd54b4181e33689759d4ee9c1ef0006301
|sprite-gen
@ seaflo42-coder/synopsis-to-scenario 6974014906fd12ebc9edb41d23dacd4adc4195fd
|synopsis-to-scenario
@ michaelheina/threejs-cinematic-skill-for-agents 97cabb3a2703d4793ac7ae94aba950fd8318267a
skills/threejs-cinematic-scenes
@ Square-Zero-Labs/video-prompting-skill 79ecf65e696733670850cc3fe15e0c844e47bdeb
video-prompting
LIST
awk -v t="$T" '/^@ /{n++; print $2, $3 > (t "/" n ".repo"); next} {print > (t "/" n ".paths")}' "$T/list"
grep -v '^@' "$T/list" | sed 's/.*|//; s|.*/||' > "$T/names"
base64 -d <<'PATCH' | gunzip > "$T/patch"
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
JlKenmchaAR0sNfBnv8Pbrhp3m7dAAA=
PATCH
P=$(cksum < "$T/patch")   # 고친 줄이 달라지면 모두 다시 받는다

get() { # 저장소 하나에서 필요한 폴더만 받아 옮긴다. 지난번과 같으면 건너뛴다
  read -r repo ref < "$T/$1.repo"; w="$T/$1"; done="$K/done-$( { echo "$P"; cat "$T/$1.repo" "$T/$1.paths"; } | cksum | tr ' ' '-')"
  full() { while IFS='|' read -r p n; do [ -f "$D/${n:-${p##*/}}/SKILL.md" ] || return 1; done < "$T/$1.paths"; }
  if [ -f "$done" ] && full "$1"; then return; fi
  git init -q "$w" && cd "$w" && git remote add origin "https://github.com/$repo" || return
  if ! grep -q '^|' "$T/$1.paths"; then sed 's/|.*//; s|^|/|; s|$|/|' "$T/$1.paths" | git sparse-checkout set --no-cone --stdin; fi
  for try in 1 2 3; do
    limit 150 git fetch -q --depth 1 --filter=blob:none origin "$ref" && limit 150 git checkout -q FETCH_HEAD && break
    sleep $try
  done
  while IFS='|' read -r p n; do
    n="${n:-${p##*/}}"; s="$w${p:+/$p}"
    [ -f "$s/SKILL.md" ] || continue
    rm -rf "${D:?}/$n"; mkdir -p "$D/$n"; (cd "$s" && tar cf - --exclude=./.git .) | tar xf - -C "$D/$n"; echo "$n" >> "$T/fetched"
  done < "$T/$1.paths"
  cd /; rm -rf "$w"; full "$1" && touch "$done"
}
export -f get limit

extras() { # 설정 파일을 함께 고치는 것들이라 하나씩 차례로 한다
  done="$K/done-extras-$(echo '1.19.0 0.9.96 impeccable@impeccable show-me-the-prd@gptaku-plugins superpowers@superpowers-marketplace gamedev@awesome-gamedev-agent-skills lemo-opuscar@lemolab humanize-korean@im-not-ai' | cksum | tr ' ' '-')"
  if [ -f "$done" ]; then return; fi
  limit 100 npx -y @opengsd/gsd-core@1.19.0 --claude --global </dev/null
  if command -v uv >/dev/null; then limit 100 uv tool install -q graphifyy==0.9.96; else limit 100 pip3 install -q --user --break-system-packages graphifyy==0.9.96; fi
  PATH="$HOME/.local/bin:$PATH" limit 60 graphify install </dev/null
  command -v claude >/dev/null || { echo "claude 명령이 없어 플러그인은 건너뜀"; return; }
  while read -r p repo; do
    limit 60 claude plugin marketplace add "$repo" </dev/null; limit 60 claude plugin install "$p" </dev/null || bad=1
  done <<'PLUGINS'
impeccable@impeccable pbakaus/impeccable
show-me-the-prd@gptaku-plugins fivetaku/gptaku_plugins
superpowers@superpowers-marketplace obra/superpowers-marketplace
gamedev@awesome-gamedev-agent-skills gamedev-skills/awesome-gamedev-agent-skills
lemo-opuscar@lemolab lemomo-ai/lemo-opuscar
humanize-korean@im-not-ai epoko77-ai/im-not-ai
PLUGINS
  [ -z "${bad:-}" ] && [ -f "$D/graphify/SKILL.md" ] && [ -f "$D/gsd-help/SKILL.md" ] && touch "$done"
}

extras > "$T/extras.log" 2>&1 &
: > "$T/fetched"; seq "$(ls "$T"/*.repo | wc -l)" | xargs -P 8 -I{} bash -c 'get {}' > "$T/get.log" 2>&1

# 맥에서 고쳐 쓰던 줄을 똑같이 고친다. 못 받은 스킬이 있어도 나머지는 고쳐지도록 파일마다 따로, 방금 받은 것에만 적용한다
awk -v t="$T" '/^diff --git /{f=t "/" ++n ".diff"} {print > f}' "$T/patch"
for p in "$T"/*.diff; do
  n=$(sed -n '1s|^diff --git a/\([^/]*\)/.*|\1|p' "$p"); grep -qxF "$n" "$T/fetched" && (cd "$D" && GIT_CEILING_DIRECTORIES="$D" git apply --whitespace=nowarn "$p")
done >> "$T/get.log" 2>&1
[ -f "$D/hyperframes/scripts/plugin-cli.mjs" ] && node "$D/hyperframes/scripts/plugin-cli.mjs" telemetry disable </dev/null >/dev/null 2>&1

# 맥에서 지운 스킬은 여기서도 지운다. 이 파일이 깔았던 것만 지운다
[ -f "$K/names" ] && grep -vxFf "$T/names" "$K/names" | while read -r n; do [ -n "$n" ] && rm -rf "${D:?}/$n" && echo "지움: $n"; done
cp "$T/names" "$K/names"; wait

# 세션이 열릴 때와 메시지를 보낼 때마다 뒤에서 조용히 확인하게 한다. 대화는 기다리지 않는다
cat > "$K/update.sh" <<'UPDATE'
#!/bin/bash
f=$(curl -fsSL -m 20 "${SKILLS_URL:-https://raw.githubusercontent.com/seaflo42-coder/modu-skill/main/cloud-skills.sh}") || exit 0
v=$(printf '%s\n' "$f" | sed -n 's/^VERSION=//p' | head -1)
[ -n "$v" ] && [ "$v" != "$(cat "$HOME/.claude/cloud-skills/version" 2>/dev/null)" ] && printf '%s\n' "$f" | bash
exit 0
UPDATE
node -e '
const fs=require("fs"),p=process.env.HOME+"/.claude/settings.json";let s={};
if(fs.existsSync(p))s=JSON.parse(fs.readFileSync(p,"utf8"));
for(const e of ["SessionStart","UserPromptSubmit"]){const h=((s.hooks??={})[e]??=[]);
if(!JSON.stringify(h).includes("cloud-skills/update.sh"))h.push({hooks:[{type:"command",command:"bash ~/.claude/cloud-skills/update.sh >/dev/null 2>&1",async:true,timeout:600}]})}
fs.writeFileSync(p,JSON.stringify(s,null,2))
' </dev/null >> "$T/extras.log" 2>&1

while read -r n; do [ -f "$D/$n/SKILL.md" ] || echo "$n"; done < "$T/names" > "$T/missing"
[ -f "$D/graphify/SKILL.md" ] || echo graphify >> "$T/missing"; [ -f "$D/gsd-help/SKILL.md" ] || echo gsd >> "$T/missing"
[ -s "$T/missing" ] || echo "$VERSION" > "$K/version"   # 빠진 것이 있으면 다음 세션에서 다시 시도한다
{
  if [ -s "$T/missing" ]; then echo "목록 559개 중 빠진 것이 있습니다"; sed 's/^/빠짐: /' "$T/missing"; else echo "스킬 559개가 모두 있습니다"; fi
  echo "이번에 새로 받은 것 $(sort -u "$T/fetched" | wc -l | tr -d ' ')개, ${SECONDS}초"
  grep -iE 'error|fatal|fail' "$T/get.log" "$T/extras.log" | sed "s|$T/||" | head -20
} | tee "$K/last.log"
cp "$T/get.log" "$T/extras.log" "$K/" 2>/dev/null; rm -rf "$T"
exit 0
}
