#!/bin/bash
# 모두의 스킬: 클라우드 Claude Code에 스킬을 한꺼번에 설치한다.
# 실패한 것이 있어도 세션은 열리도록 늘 0으로 끝난다.
# 개인 플러그인 my-skills의 훅이 클라우드 세션이 열릴 때와 메시지를 보낼 때마다 VERSION을 확인해, 바뀐 스킬만 바로 받는다.
# 그래서 환경마다 Setup script에 넣지 않아도 깔린다. 넣어 두면 세션이 열리자마자 다 있고, 플러그인 6개도 처음부터 보인다.
# 스킬은 모두 각 원본 저장소에서, 맥에서 쓰던 것과 같은 판으로 바로 받는다. 만든 사람과 이용 조건은 원본 저장소를 따른다.
# 이 파일은 cloud.py가 만든다. 직접 고치지 않는다.
VERSION=2c3476931dfb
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
@ baxatron-git/claude-game-design-suite 5dd265ac2b143d13683766cdaae9695d3d871909
core-loop-designer
economy-progression-designer
game-balance-analyst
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
@ gamedev-skills/awesome-gamedev-agent-skills 87a50afff22be42be0deb8f60c85fac1189794e4
skills/disciplines/game-ui-ux
skills/workflows/game-docs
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
@ pagespool-com/pagespool 5900063b0f07ac8e23986e30146d49ed4526a3bc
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
aDwBAA==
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

while read -r n; do [ -f "$D/$n/SKILL.md" ] || echo "$n"; done < "$T/names" > "$T/missing"
[ -f "$D/graphify/SKILL.md" ] || echo graphify >> "$T/missing"; [ -f "$D/gsd-help/SKILL.md" ] || echo gsd >> "$T/missing"
[ -s "$T/missing" ] || echo "$VERSION" > "$K/version"   # 빠진 것이 있으면 다음 세션에서 다시 시도한다
{
  if [ -s "$T/missing" ]; then echo "목록 564개 중 빠진 것이 있습니다"; sed 's/^/빠짐: /' "$T/missing"; else echo "스킬 564개가 모두 있습니다"; fi
  echo "이번에 새로 받은 것 $(sort -u "$T/fetched" | wc -l | tr -d ' ')개, ${SECONDS}초"
  grep -iE 'error|fatal|fail' "$T/get.log" "$T/extras.log" | sed "s|$T/||" | head -20
} | tee "$K/last.log"
cp "$T/get.log" "$T/extras.log" "$K/" 2>/dev/null; rm -rf "$T"
exit 0
}
