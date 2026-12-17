Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F0BB606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L205WQ/Q
Received: by kanga.kvack.org (Postfix)
	id 90A016B0620; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F7E36B0623; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 622AF6B0624; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 014C76B0620
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:54 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3C897C0500
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:54 +0000 (UTC)
X-FDA: 85555077468.15.1051CE9
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7E867180008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="L205WQ/Q";
	spf=pass (imf16.hostedemail.com: domain of 3I3EkawcKCPYZeYpbmlemmejc.amkjglsv-kkitYai.mpe@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3I3EkawcKCPYZeYpbmlemmejc.amkjglsv-kkitYai.mpe@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550372;
	b=v9qo5S0qu6PZgwbnO49E7sFNdi/mzV4OJ1WLJacDCZUpfbjfz+QAvJgJj2Me8j8ankqd1f
	T/+HWDMc3iz/kLOi2PEAT/NmxhlvXC/biy6WO5IBGFsHpPl+oVnHfE+hXd5ufJcCyuBeIb
	FAg4YhGKU1Dgsdvo+NO1y0ORqGqlOOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550372;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lEYwQKfYy8joBrFg22/O3eKzFs3/VTwsXM0CDI+45Fk=;
	b=7tk52V3/Wy70FE3TwkQy6YxgIYHuS7M5o4NvCKTRgYDi4lwVC1SsLKkSd5wWLg3Tc0sA5M
	8NVXQZozjtUokq+GRVgC2TeVgqS1oPiHtUTn77PiddI34DYkRDyaeRUPhvzce9Ab2BoLII
	Tbpsw6kQdJamM8n9RxuHXyi+Ekh6lSU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="L205WQ/Q";
	spf=pass (imf16.hostedemail.com: domain of 3I3EkawcKCPYZeYpbmlemmejc.amkjglsv-kkitYai.mpe@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3I3EkawcKCPYZeYpbmlemmejc.amkjglsv-kkitYai.mpe@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fc242db57so1353803b6e.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550371; x=1798155171; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEYwQKfYy8joBrFg22/O3eKzFs3/VTwsXM0CDI+45Fk=;
        b=L205WQ/Q8WB+ixnHx7YXHltMiYbqAJYcpIAU41ZWLrA4pD+/zWde7SvJOfCyD5m7HR
         jWJpD93hnVBvZH9A+Uo3fp6KB8gMC4h6XvrwRFIfmtPZfoRBw3yKey6/yNh1x9oa89+P
         LwkH9J4sbZptz24siEu1s0NMkXywT/zTUh7kgXO5aoAYq6vNKYHDmIvR8UlXibXonCj/
         Cq8/Dx4/P+PtMevdYXbFmGTDL6ssx9o3sW+pi/q/o80k2Q0YfSxfutiHVjSwANvtL7ku
         2qHh1l+bsd9bW2fTFlxina+FrWNfzDJRQCFjHPupmAbVNCBL/9vpyMBbrJ0rZUUevMrT
         xa9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550371; x=1798155171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEYwQKfYy8joBrFg22/O3eKzFs3/VTwsXM0CDI+45Fk=;
        b=1A9tuQCWC9r413+ri3IyKn7x4Yv14F8z21zyiaPR9YNynxRLKY844z5ApifTGfgBKK
         89zMAwCCFFrieYLCi7XOajEvCMZvqk3vXD1wTiX9jyfk8wRxJEYQLAU3UEZ5Wkk79aY9
         UAeAJYBWQov3i7PJb+lPzJ2FOo94bi8B6D81nzTVcmHR/FROx4Gyab3fM1bmZMKXvnGF
         rcTQ3wuRoHzUddQEAOgvYHLAye3rrjjrwIg/Cf3uFg49QPHA7kGYXNuAq1HBmwOVTifc
         GECZJps8ZeFd2gDSJRiKm97BxSfJw9y8yVpBLcbAkADXxGdT+q7+IsrSxvHjk7K/iR8c
         G7Cg==
X-Forwarded-Encrypted: i=1; AL+hErGVRhRardHiGEkc9VLPSUepWjZqzLW7XQIwq/8FZFn2QmTT6/OEJX5mSEoA7QIiRAQYuujNIpRL7w==@kvack.org
X-Gm-Message-State: AB4q+uFnijMI2kpI7ZJUFtwwIIBbpmAU3x/5bBrwfEAoGw5XCS4P1eEU
	uEJrIX7vCOL76lLbPqKJ2T7ORP4eAmxCBUD3eTqe+8wEsDS13UKH2Cnxvw2H1BHLVqL8XD9k5to
	p7QKpFUWjYw==
X-Received: from ioxg24.prod.google.com ([2002:a05:6602:738:b0:9c7:7f8f:934f])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b90:b0:580:3b87:91aa
 with SMTP id 5614622812f47-582736d8c85mr2951326b6e.44.1797550371364; Thu, 17
 Dec 2026 15:32:51 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:53 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 24/36] bpf, preload, oomd: add bpf_preload_oomd_threshold
 boot loader
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7E867180008
X-Rspam-User:
X-Stat-Signature: qw6j5cdarurxb4eanynsx5pxz71aibt3
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550372-607817
X-HE-Meta: U2FsdGVkX197/4nWsCo1f2OhNFIHxNaYT8hEWm3OSk1VJ4fh20lQs6115LBV88JIWNMzFgxpQJad4ZIIhCR2dioI7kuXjs3gcFHDxdRYNqLMTtHgtegGfDyaW14GTOIL+04O3CnXE15Df8/EMrhk/Es+aUNftQGqOE1QQ9F+zomEQKjIVtV8nmq1gu/6FSfc+Rq6w5F6ukxzAjJfz861gmDUSryBvJlZnV3G/sfk0nL2EIQfNYq1AUfODfZZz3pzK1JxIYgb1SVdVG3Tbn3L0d3rrCnM802uFsVYcw6739qoyPNLSpFaPtJOthPUA4VnkNs3MC5kRyeJZFoR6jSYz4igDmwdeuMCTh20HGcxES4lIsIX+Df0Tf49JUDigTFxIw4WgmlsIan6rwVA76W45vRmZzEWB5oustf/776R3Lxk5gyW6hkL8ktuuqp19y7QSE/B2A+LGevbLus1irhJcOP9LEowwOrSlS+MQpC6vNwHTmd0Y+kXAq1l4rJZCtI0zW30lZb9PUMloLJcQxuw9Espx5HFhQrlubMRFFB83juXWMq7/njSBO6jCBqYsjf+iBtA/1QJAM/FKfkzIHUEGlFuyTZv0m2hRka4lsa21btLAbj0gqxMcuMa56gzo+8XaUungKtf7VhVUs+BnAGMsWOM9A5SKLWJ0fzR+uY/Ohfz/PSN2t0YcGzYTBm+rd9uE3H3sVS+2aBNK5PyGpc4RyH42bNr05I59M7lZc1sLvReSu4f71hApqK5hLB26TZvECYH7r2Sqbrl7093TFnnknuYEVOT8a9N7OKHYFPTK7J91IuyzEAsp4yT7r0CgtCm5Meah50rH4c0Zp1SEmLCWi2llTOAnAANgqqXbC30z/Mho6feh7QzwbT5519ItWduU8qA3FL4REsfAgQqAH0DsWpeWOOlqwaO2Vj6lvFFWEQI4IuIHZ0mc9yQaVEm8ATqffslTK+muqLUS9N0uwT
 1x+kExdA
 /A0U5ddLV+1gNV4+RCbxVixbV/BHjkFNeM0u5N6Rbu2kVKQdeRpRAb1nziBMEH75SB8STJ2ZeM95zTllCAYYUqvvDcvPwYfjabgpC6a/1/3/lEueZ6iE2D+6mb914uEGfowl4JtJ2RlG9ycTqwpEebO3zYYxJ23z3h/tgKw0yXdOSsVJ4bMTQ3gw71DTLziWbFuCQXs8E7X9RVJ2FOK2ho5Px1M0ZJMHfzNYXeNzdNa+6Av6Kc1Jh2d2I5Upz39NFnTwdqyQcIfzCKIB9+wXJxPZT6dmlJQfNUh0fesVa9w66C3LBZBxrkByje+D0BW7czihXUjgUH7G/2vqtx8nwXEVROT+EKkXpMlD3auL+UV/3o9EH3+th+CoWTYfmsyCPyfnGBml+clvkqnutiS7mhJyLpKiS5UItDc/Qf6V6W2rNuOG6BePiHKEZIXL2Hyt+nZdbcuUslIXlNuJN9uGwawRj+WQzVZ7ZU7Ba6AiEa9qMO9Mnp2H/bJPtSbqImmcRoPBmPitlsAiPaJreQc4plcBGyJztD5tTIMWYu66xjM31D4Ij2ltdKQsXZznRy/6bp5D5cBh+p6SXfMuGtBvxQYTaGZxSZqpWisrfE39XDN4StyPfsd0bDSwkQfw1AWctEUvGUa9t60pG2Ki5LexSDRNKCFElJ1+qew4u07/JEexk6UZfLqFMZMSful7sO9FLqNnP8bN2zu/FF88NJBCENEZ7O2y4XXVKk3c4dJVTzXMjKskdBG8bT9QhjIndfxtZMJ+zkf943tuRT+FxfNdO4+c9N5jyj0L4x0qG3t0pdXPghmOMWTn+VB9i4emnwt97R9P429wiBpxPsQHjuktKt5YiYr4VYM9+413SCYaz2IByZRdSBIEer6O09hYhP35348NCY75iS78eO5NGNbpVd26FL07y+rm3Ifzh7Fg9e1yq+dXYLnKq7OMqtD17AQSj+a89Ei5EJnO7Ye4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CONFIG_BPF_PRELOAD_OOMD_THRESHOLD to load and start the BPF OOMd
free memory threshold trigger at boot and expose its 2 maps in
init_user_ns bpffs (oomd_threshold_config, oomd_threshold_stats). Also register
oomd_proactive_min_priority and oomd_reactive_decisions from
bpf_preload_oomd_reactive so operators can tune proactive priority
floors and inspect decisions via bpffs.

free_mem_target starts at 0 (safe no-op until configured), and
operators can disable boot startup with
bpf_preload_oomd_threshold.enabled=0. Add a builtin_oomd_threshold
selftest verifying the boot-loaded threshold + reactive pair via
bpffs.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding the boot loader for the lightweight threshold
  trigger (no separate bpf_oom_ops link) and bpffs map pinning for
  oomd_reactive's proactive_min_priority and oomd_decisions maps.
---
 .../admin-guide/kernel-parameters.txt         |   6 +
 kernel/bpf/preload/Kconfig                    |  12 ++
 kernel/bpf/preload/Makefile                   |   3 +
 .../bpf/preload/bpf_preload_oomd_reactive.c   |  44 +++++-
 .../bpf/preload/bpf_preload_oomd_threshold.c  | 118 ++++++++++++++++
 tools/testing/selftests/bpf/config            |   1 +
 .../bpf/prog_tests/test_oomd_threshold.c      | 132 ++++++++++++++++++
 7 files changed, 315 insertions(+), 1 deletion(-)
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_threshold.c

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 5e9f5559704f..0e222357029c 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -682,6 +682,12 @@ Kernel parameters
 			to the root cgroup at boot.
 			Format: <bool> (default: 1)
 
+	bpf_preload_oomd_threshold.enabled=
+			[BPF] Control whether the built-in BPF OOMd free memory
+			threshold trigger (CONFIG_BPF_PRELOAD_OOMD_THRESHOLD) is
+			started at boot.
+			Format: <bool> (default: 1)
+
 	bttv.card=	[HW,V4L] bttv (bt848 + bt878 based grabber cards)
 	bttv.radio=	Most important insmod options are available as
 			kernel args too.
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index 7bcb67c72860..28a2c91534a7 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -26,4 +26,16 @@ config BPF_PRELOAD_OOMD_REACTIVE
 	  Attach the BPF OOMd reactive policy to the root cgroup at boot.
 	  bpf_preload_oomd_reactive.enabled=0 on the kernel command line
 	  turns it off.
+
+config BPF_PRELOAD_OOMD_THRESHOLD
+	bool "Built-in BPF OOMd free memory threshold trigger"
+	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && BPF_EVENTS && DEBUG_INFO_BTF && KALLSYMS_ALL
+	help
+	  Start the BPF OOMd proactive free memory threshold trigger at boot.
+	  When free memory drops below free_mem_target, it invokes
+	  bpf_out_of_memory() so attached bpf_oom_ops policies (such as
+	  CONFIG_BPF_PRELOAD_OOMD_REACTIVE) select and terminate a cgroup.
+	  free_mem_target starts at 0 (inactive until configured via bpffs or
+	  bpftool map). bpf_preload_oomd_threshold.enabled=0 on the kernel
+	  command line turns it off.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 4556a07e8700..988d1699d2e9 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -8,3 +8,6 @@ bpf_preload-objs += bpf_preload_kern.o
 
 obj-$(CONFIG_BPF_PRELOAD_OOMD_REACTIVE) += bpf_preload_oomd_reactive.o
 CFLAGS_bpf_preload_oomd_reactive.o += -I$(LIBBPF_INCLUDE)
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD_THRESHOLD) += bpf_preload_oomd_threshold.o
+CFLAGS_bpf_preload_oomd_threshold.o += -I$(LIBBPF_INCLUDE)
diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
index cf4bb3b0876e..847f20fdbf23 100644
--- a/kernel/bpf/preload/bpf_preload_oomd_reactive.c
+++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
@@ -4,6 +4,7 @@
 #include <linux/init.h>
 #include <linux/memcontrol.h>
 #include <linux/module.h>
+#include "bpf_preload.h"
 #include "oomd_preload.h"
 #if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
 #include "oomd/oomd_reactive.lskel-little-endian.h"
@@ -15,8 +16,34 @@ static bool enabled = true;
 module_param(enabled, bool, 0444);
 MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd reactive policy at boot (default: 1)");
 
+static struct bpf_map *proactive_min_priority_map;
+static struct bpf_map *decisions_map;
 static struct bpf_map *pgscan_timer_map;
 
+static int reactive_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_proactive_min_priority",
+		sizeof(maps[0].map_name));
+	maps[0].map = proactive_min_priority_map;
+	strscpy(maps[1].map_name, "oomd_reactive_decisions",
+		sizeof(maps[1].map_name));
+	maps[1].map = decisions_map;
+	return 0;
+}
+
+static struct bpf_preload_map_ops reactive_preload_ops = {
+	.preload = reactive_preload_maps,
+	.owner = THIS_MODULE,
+	.num_maps = 2,
+};
+
+static void free_maps(void)
+{
+	oomd_preload_put_map(&proactive_min_priority_map);
+	oomd_preload_put_map(&decisions_map);
+	oomd_preload_put_map_uref(&pgscan_timer_map);
+}
+
 static int __init bpf_preload_oomd_reactive_init(void)
 {
 	struct oomd_reactive_bpf *skel;
@@ -38,6 +65,16 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	if (err)
 		goto out;
 
+	err = oomd_preload_take_map_ref(skel->maps.proactive_min_priority.map_fd,
+					&proactive_min_priority_map);
+	if (err)
+		goto out_close;
+
+	err = oomd_preload_take_map_ref(skel->maps.oomd_decisions.map_fd,
+					&decisions_map);
+	if (err)
+		goto out_close;
+
 	/*
 	 * Keep usercnt >= 1 on pgscan_timer so the periodic pgscan sampler's
 	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
@@ -75,6 +112,10 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	}
 	err = oomd_preload_run_syscall_prog(start_prog);
 	bpf_prog_put(start_prog);
+	if (err)
+		goto out_close;
+
+	bpf_preload_maps_register(&reactive_preload_ops);
 
 out_close:
 	/*
@@ -85,6 +126,7 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);
 	oomd_preload_close_and_clear_fd(&skel->progs.oomd_reactive_oom.prog_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.pgscan_timer.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.proactive_min_priority.map_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.visited_cgroups.map_fd);
 	oomd_preload_close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
@@ -95,7 +137,7 @@ static int __init bpf_preload_oomd_reactive_init(void)
 	oomd_reactive_bpf__destroy(skel);
 	if (err) {
 		oomd_preload_detach_and_put_link(&link);
-		oomd_preload_put_map_uref(&pgscan_timer_map);
+		free_maps();
 		pr_warn("failed to attach the reactive OOM policy: %d\n", err);
 	}
 	return err;
diff --git a/kernel/bpf/preload/bpf_preload_oomd_threshold.c b/kernel/bpf/preload/bpf_preload_oomd_threshold.c
new file mode 100644
index 000000000000..1719e6380b7e
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd_threshold.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/init.h>
+#include <linux/memcontrol.h>
+#include <linux/module.h>
+#include "bpf_preload.h"
+#include "oomd_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oomd/oomd_threshold.lskel-little-endian.h"
+#else
+#include "oomd/oomd_threshold.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+MODULE_PARM_DESC(enabled, "Start built-in BPF OOMd free memory threshold trigger at boot (default: 1)");
+
+static struct bpf_map *config_map;
+static struct bpf_map *stats_map;
+static struct bpf_map *reclaim_timer_map;
+
+static int threshold_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_threshold_config",
+		sizeof(maps[0].map_name));
+	maps[0].map = config_map;
+	strscpy(maps[1].map_name, "oomd_threshold_stats",
+		sizeof(maps[1].map_name));
+	maps[1].map = stats_map;
+	return 0;
+}
+
+static struct bpf_preload_map_ops threshold_preload_ops = {
+	.preload = threshold_preload_maps,
+	.owner = THIS_MODULE,
+	.num_maps = 2,
+};
+
+static void free_maps(void)
+{
+	oomd_preload_put_map(&config_map);
+	oomd_preload_put_map(&stats_map);
+	oomd_preload_put_map_uref(&reclaim_timer_map);
+}
+
+static int __init bpf_preload_oomd_threshold_init(void)
+{
+	struct oomd_threshold_bpf *skel;
+	struct bpf_prog *start_prog = NULL;
+	int err;
+
+	if (!enabled || mem_cgroup_disabled()) {
+		enabled = false;
+		return 0;
+	}
+
+	skel = oomd_threshold_bpf__open();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	err = oomd_threshold_bpf__load(skel);
+	if (err)
+		goto out;
+
+	err = oomd_preload_take_map_ref(skel->maps.config.map_fd, &config_map);
+	if (err)
+		goto out_close;
+	err = oomd_preload_take_map_ref(skel->maps.stats.map_fd, &stats_map);
+	if (err)
+		goto out_close;
+
+	/*
+	 * Keep usercnt >= 1 on reclaim_timer so bpf_timer and bpf_wq stay
+	 * active after the skeleton fds are closed.
+	 */
+	reclaim_timer_map = bpf_map_get_with_uref(skel->maps.reclaim_timer.map_fd);
+	if (IS_ERR(reclaim_timer_map)) {
+		err = PTR_ERR(reclaim_timer_map);
+		reclaim_timer_map = NULL;
+		goto out_close;
+	}
+
+	start_prog = bpf_prog_get_type(skel->progs.start.prog_fd,
+				       BPF_PROG_TYPE_SYSCALL);
+	if (IS_ERR(start_prog)) {
+		err = PTR_ERR(start_prog);
+		start_prog = NULL;
+		goto out_close;
+	}
+	err = oomd_preload_run_syscall_prog(start_prog);
+	bpf_prog_put(start_prog);
+	if (err)
+		goto out_close;
+
+	bpf_preload_maps_register(&threshold_preload_ops);
+
+out_close:
+	/*
+	 * Close all temporary fds explicitly because fd 0 may be allocated
+	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c).
+	 */
+	oomd_preload_close_and_clear_fd(&skel->progs.start.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.reclaim_timer.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.config.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.stats.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.bss.map_fd);
+out:
+	oomd_threshold_bpf__destroy(skel);
+	if (err) {
+		free_maps();
+		pr_warn("failed to start threshold OOM trigger: %d\n", err);
+	}
+	return err;
+}
+late_initcall_sync(bpf_preload_oomd_threshold_init);
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index bf88ff33d28b..fcf6d71287a9 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -10,6 +10,7 @@ CONFIG_BPF_LIRC_MODE2=y
 CONFIG_BPF_LSM=y
 CONFIG_BPF_PRELOAD=y
 CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y
+CONFIG_BPF_PRELOAD_OOMD_THRESHOLD=y
 CONFIG_BPF_STREAM_PARSER=y
 CONFIG_BPF_SYSCALL=y
 # CONFIG_BPF_UNPRIV_DEFAULT_OFF is not set
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
index b2f8e3457d1e..4dc3989857fe 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <errno.h>
+#include <fcntl.h>
 #include <stdio.h>
 #include <string.h>
+#include <sys/mount.h>
 #include <sys/wait.h>
 #include <sys/xattr.h>
 #include <unistd.h>
@@ -800,6 +802,134 @@ static void test_clean_file_cache_credited(void)
 	ctx_cleanup(&ctx);
 }
 
+static bool param_enabled(const char *path)
+{
+	char c = 0;
+	int fd = open(path, O_RDONLY);
+
+	if (fd < 0)
+		return false;
+	if (read(fd, &c, 1) != 1)
+		c = 0;
+	close(fd);
+	return c == 'Y';
+}
+
+static void test_builtin_oomd_threshold(void)
+{
+	char bpffs_dir[] = "/tmp/oomd_thresh_bpffs_XXXXXX";
+	char path_buf[PATH_MAX], limit_buf[32];
+	bool created_bpffs = false, mounted_bpffs = false;
+	int cfg_fd = -1, stats_fd = -1;
+	int min_prio_fd = -1, dec_fd = -1, test_base_fd = -1;
+	unsigned long long test_base_id;
+	struct holder avoid_h, victim_h;
+	struct oomd_threshold_config def_cfg = {
+		.free_mem_target = 1,
+		.base_cgid = 1,
+	};
+	struct oomd_decision dec;
+	__u32 key = 0;
+	__u64 base_oom;
+
+	holder_init(&avoid_h);
+	holder_init(&victim_h);
+
+	if (!param_enabled("/sys/module/bpf_preload_oomd_threshold/parameters/enabled") ||
+	    !param_enabled("/sys/module/bpf_preload_oomd_reactive/parameters/enabled")) {
+		printf("%s:SKIP: built-in threshold/reactive OOMd not enabled\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto out;
+
+	test_base_fd = create_and_get_cgroup(TEST_BASE_CG);
+	if (!ASSERT_GE(test_base_fd, 0, "create_base"))
+		goto out;
+	snprintf(limit_buf, sizeof(limit_buf), "%lu", TEST_BASE_LIMIT);
+	if (!ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "memory.max", limit_buf),
+		       "set_base_max") ||
+	    !ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "cgroup.subtree_control",
+					 "+memory"), "enable_memory"))
+		goto out;
+	write_cgroup_file(TEST_BASE_CG, "memory.swap.max", "0");
+	test_base_id = get_cgroup_id(TEST_BASE_CG);
+	if (!ASSERT_GT(test_base_id, 0, "test_base_id"))
+		goto out;
+
+	if (!ASSERT_OK_PTR(mkdtemp(bpffs_dir), "mkdtemp_bpffs"))
+		goto out;
+	created_bpffs = true;
+	if (!ASSERT_OK(mount("bpf", bpffs_dir, "bpf", 0, NULL), "mount_bpffs"))
+		goto out;
+	mounted_bpffs = true;
+
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_threshold_config", bpffs_dir);
+	cfg_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_threshold_stats", bpffs_dir);
+	stats_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_proactive_min_priority", bpffs_dir);
+	min_prio_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_reactive_decisions", bpffs_dir);
+	dec_fd = bpf_obj_get(path_buf);
+	if (!ASSERT_GE(cfg_fd, 0, "open_config") ||
+	    !ASSERT_GE(stats_fd, 0, "open_stats") ||
+	    !ASSERT_GE(min_prio_fd, 0, "open_proactive_min_prio") ||
+	    !ASSERT_GE(dec_fd, 0, "open_decisions"))
+		goto out;
+
+	if (!ASSERT_OK(bpf_map_lookup_elem_flags(cfg_fd, &key, &def_cfg,
+						 BPF_F_LOCK),
+		       "read_default_config") ||
+	    !ASSERT_EQ(def_cfg.free_mem_target, 0, "default_target_zero") ||
+	    !ASSERT_EQ(def_cfg.base_cgid, 0, "default_base_zero"))
+		goto out;
+
+	if (spawn_holder(&avoid_h, "builtin_avoid", 24 * MB, 0) ||
+	    spawn_holder(&victim_h, "builtin_victim", 24 * MB, 0))
+		goto out;
+	if (!ASSERT_OK(set_cgroup_avoid(avoid_h.fd), "avoid_builtin"))
+		goto out;
+
+	base_oom = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED);
+	if (!ASSERT_OK(set_proactive_min_priority(min_prio_fd, 0), "set_pinned_min_prio") ||
+	    create_deficit(cfg_fd, test_base_id, 8 * MB))
+		goto out;
+
+	ASSERT_OK(wait_terminated(&victim_h), "builtin_victim_killed");
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED,
+				    base_oom),
+		    "builtin_oom_declared");
+	assert_survived(&avoid_h, "builtin_avoid_survived");
+	if (ASSERT_OK(read_decision(dec_fd, &dec), "read_builtin_decision"))
+		ASSERT_EQ(dec.target_cgid, victim_h.id, "builtin_target_cgid");
+out:
+	if (cfg_fd >= 0) {
+		set_threshold_config(cfg_fd, 0, 0);
+		close(cfg_fd);
+	}
+	if (min_prio_fd >= 0) {
+		set_proactive_min_priority(min_prio_fd, 0);
+		close(min_prio_fd);
+	}
+	if (stats_fd >= 0)
+		close(stats_fd);
+	if (dec_fd >= 0)
+		close(dec_fd);
+	if (mounted_bpffs)
+		ASSERT_OK(umount(bpffs_dir), "umount_bpffs");
+	if (created_bpffs)
+		rmdir(bpffs_dir);
+	holder_cleanup(&victim_h);
+	holder_cleanup(&avoid_h);
+	if (test_base_fd >= 0)
+		close(test_base_fd);
+	cleanup_cgroup_environment();
+}
+
 void serial_test_oomd_threshold(void)
 {
 	if (test__start_subtest("no_reclaim_above_target"))
@@ -814,4 +944,6 @@ void serial_test_oomd_threshold(void)
 		test_oom_group_and_reactive_allocation_oom();
 	if (test__start_subtest("clean_file_cache_credited"))
 		test_clean_file_cache_credited();
+	if (test__start_subtest("builtin_oomd_threshold"))
+		test_builtin_oomd_threshold();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog


