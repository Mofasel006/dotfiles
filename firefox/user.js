// ==========================================
// ১. INTEL GPU ও হার্ডওয়্যার এক্সিলারেশন
// ==========================================
user_pref("gfx.webrender.all", false);
user_pref("gfx.webrender.enabled", true);
user_pref("layers.acceleration.force-enabled", false);
user_pref("media.hardware-video-decoding.enabled", true);
user_pref("media.hardware-video-decoding.force-enabled", true);
user_pref("media.ffmpeg.vaapi.enabled", true);
user_pref("media.rdd-ffmpeg.enabled", true);
user_pref("widget.wayland.use-dmabuf-backbuffer", true);

// ==========================================
// ২. RAM OPTIMIZATION — 8GB Intel 13th Gen
// ==========================================
user_pref("browser.cache.disk.enable", false);
user_pref("browser.cache.memory.enable", true);
user_pref("browser.cache.memory.capacity", 262144);
user_pref("browser.tabs.unloadOnLowMemory", true);
user_pref("browser.low_commit_space_threshold_mb", 500);
user_pref("browser.sessionhistory.max_entries", 5);

// ==========================================
// ৩. TELEMETRY ও TRACKING বন্ধ
// ==========================================
user_pref("browser.ai.enabled", false);
user_pref("browser.translations.enable", false);
user_pref("pdfjs.enableAltText", false);
user_pref("toolkit.telemetry.enabled", false);
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("browser.ping-centre.telemetry", false);

// ==========================================
// ৪. CRASH PREVENTION
// ==========================================
user_pref("browser.tabs.crashReporting.sendReport", false);
user_pref("dom.ipc.processCount.webIsolated", 2);
user_pref("dom.ipc.processCount", 4);
user_pref("dom.suspend_inactive.enabled", true);
user_pref("browser.sessionstore.interval", 600000);
user_pref("browser.sessionstore.max_tabs_undo", 10);
user_pref("browser.sessionstore.resume_from_crash", true);
user_pref("browser.tabs.groups.smart.enabled", false);
user_pref("accessibility.force_disabled", 1);

// ==========================================
// ৫. NETWORK — Gmail + YouTube fast
// ==========================================
user_pref("network.dns.disablePrefetch", false);
user_pref("network.prefetch-next", true);
user_pref("network.http.speculative-parallel-limit", 6);
