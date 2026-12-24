locals {
  repositories = {
    "tallaintweb-dev"                          = false
    "tallaintweb-prod"                         = false
    "talliant-interview-agent"                 = false
    "talliant-interview-recording-egress"      = false
    "talliant-interview-recording-egress-prod" = false
    "talliant-interview-recording-egress-qa"   = false
    "talliant-interview-ui-prod"               = false
    "talliant-livekit-agent-prod"              = false
    "talliant-livekit-interview-ui"            = false
    "talliant-livekit-server"                  = false
    "talliant-prod-chatbot"                    = false
    "talliant-qa-interview-agent"              = false
    "talliant-qa-interview-ui"                 = true
    "talliant/egress-recorder/manual"          = false
    "talliant/kokoro-tts-dev"                  = false
    "talliant/kokoro-tts-prod"                 = false
    "talliant/kokoro-tts-qa"                   = false
    "talliantwebsite-api"                      = false
  }
}
