Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97D83606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ABPb9UE2
Received: by kanga.kvack.org (Postfix)
	id 11B466B060D; Thu, 17 Dec 2026 18:32:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D1FB6B060E; Thu, 17 Dec 2026 18:32:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E87116B060F; Thu, 17 Dec 2026 18:32:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 15BAB6B060D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:44 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 87A3040485
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
X-FDA: 85555077006.13.094954E
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by imf26.hostedemail.com (Postfix) with ESMTP id BD75A14000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ABPb9UE2;
	spf=pass (imf26.hostedemail.com: domain of 3GHEkawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=3GHEkawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550361;
	b=fGltetgBeNUlN/WUX+lIW/wu+1PxT6PxIKzTCQm22X4rPXkbbFprhVAS9Z/mewF/hMe2U8
	9P9kj8tzzq5+iOnk0AVTGar+ve9ZCs+LHl7VYG5Y9w8WNf7Da4TdRzG9/S+LwdpevHNC5H
	DeedsuhMPyQSeK0rfE1S5Jq2WiNQvUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c5OCJHGuTmuMsclJjtnypBMLxbMBf0Vjw1DN1/yWQpU=;
	b=mzHEHgyK+JPBYDBYRNeuat/l+Qa9o/tOVMCw/f6ctCrrdAlB/89K6EgctUSlfh6eV136Eb
	M8XkIzzVu7ZwIo4e2LwZ05GkXFS04bUzzNnY137/JTXkei6QWrlT4MuK3UCQauGxMaOb38
	Dffv+Oz2a6/CYuDWyajvA9MsZgdr3LU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ABPb9UE2;
	spf=pass (imf26.hostedemail.com: domain of 3GHEkawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=3GHEkawcKCOsOTNeQbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a68926c8c4so1456100fac.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550361; x=1798155161; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5OCJHGuTmuMsclJjtnypBMLxbMBf0Vjw1DN1/yWQpU=;
        b=ABPb9UE2vrTiGV8DuYcM9SbUyipJ/z4qPDvPhFid2UAb7agovngl6tU7OOz8EOu0XD
         R1UPpHDufUPhNNk/yA5PoRNAHVki1+JUI0pgssHrSSZxmo80J0pr3GtskZtGl902KJs6
         s7gb1Ut8+j4A33gcRBFIdec8GzEJAuSiAzFSCsPhG6HFjy/nyibNHNqYLpmkA4JiPEdp
         x6tob7I++gE2TgwejbtOwkjyDcFblKtShvzJwlVnJUJxNMvhdfP+xr6tMQiLQ3OhtiFq
         KfJIbrrnjMwBk4tITiNd/Hy9HgvyNWf4VeQZDMKtm6SZP1AgKpvK28+523Ihv7JBei2n
         ZYrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550361; x=1798155161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c5OCJHGuTmuMsclJjtnypBMLxbMBf0Vjw1DN1/yWQpU=;
        b=sa+5XgzRb4nK5EYnhEu3mmdmMj3EawDePt9CiKlepNwyCzHpPDCqy0JR12a9k4o1VL
         AjNC5aXOA6iRpCYy3s/NOJ1H+88KBP9TZ06vYkGlMoX5GbaRKcOzsHSnZ4O6YocYKpVe
         zumg+YIa8LAQCOGQ8NaQo08cm6QCJORApUdzpzjHYPtXrn4WZUAhHohmK/otR6ZW4zqj
         5URoVwimoFm7sYV8d6LGdBO2cTbGmFzCN7DaP9AwdOvrEKAW9Iha4bJnjHe8FKXD3tln
         x+/4aV3PNo1OVLsvcPpevNTJjqJ49DKYQZNMWz4Q3/d1CCPteRJegl2bFfPaemVW/DUz
         cHVQ==
X-Forwarded-Encrypted: i=1; AL+hErG6IJ/IhDM1vQNmLdFGoyy5u8qyoHjCtGtps0fCuJx4n/dchqhSRmjKA8e4tNdoVUxjp90qGPPk/w==@kvack.org
X-Gm-Message-State: AB4q+uHEH+cviblA3mGzYBHqvG1vc97bNa3lbIlLsLCVf3UpHg5Hqjy+
	DwuhU2AySiGy7PnU4Hlt7T9y9mvWTKjwrRIh8wcjNwSPAIMRQPgTN2gkRysaYKgOFeAzp3XSGdb
	i0KNMQ9/miA==
X-Received: from ionq16.prod.google.com ([2002:a5d:8510:0:b0:9e3:4940:4cc3])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b24:b0:573:b059:4d5
 with SMTP id 5614622812f47-583bfafbc53mr419189b6e.11.1797550360398; Thu, 17
 Dec 2026 15:32:40 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:44 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 15/36] bpf, preload, oomd: add bpf_preload_oomd_reactive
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
X-Stat-Signature: 57mo4pikzi3b6qpinghyuu1cuh71fbfn
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BD75A14000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797550361-692802
X-HE-Meta: U2FsdGVkX189fTWspU7BYlAC948YHuLY2GQz3bYLQNPyWwOXQhSLUsVi8OjU5Oa6x9PBsSDKFGh/29EyhTFX6zkbJf6cRKGDn8D32IGSvj1Wh7M5eUhfvND8NQeT/ERzngfDHf+XWGMZrLthTdzJCKBtbS9PimlL4hfeTojxaOsnMio+2mu0ZSgu5yiGo9Z7wQHexwnQvYDqa8j+8dfr2cEQNsI8rdriEDvRmL/Spa74fKuswh0PSa1GRV3DTi8cT6G8NigxgqV7/pNKfRAZ/0XP/mqVfSvLc8VZ8sNjw1j7cbr1t96mBUGjNhNHJcIus5JheNLEYul1lNsKCiy/Qqxu+cIbh+fKICua0kTq0MUpIjQ489A03PC2DuKRObWN+P/0dPHefTxCKRUcNVpRBLjjToVE43sVWbCi/8TPVDcbgKuslrHBsn6+f7B1dex0cDZ81iTW+owzM3ufD32XHTrFBFcxdWGxuqV8r/3vej5QNDp7s5xr1sZsOT70MIr/QejJgfoqVlOMPHhxH3gzmWHQB/jIegIhTJbc6ltyVCxTP3eGrtz46SRPm0EcOAjTOOG04luvUmAoYzVD6HLatxAVnTU3OPFPwKytWT2pByNZBNZMShzwuPYRwaJ6s6STuNqsOUSWqQ9GmlrONMfG6iuwGP/N+ZlTHY2kRmy18HqkfqGnzt4a/82AXOiLpt3exRqvI5DQ/nNLCMvHcUDOVYVmeLBPTUafG+ULaM5CYYvWE6yRTyiu48MfPq/QMjdPnuMK8Jz9ev7ou6O/LfUq4kSB/CvZNmaTSVBaz/VJm2JpNvGBGh8joX6otXSsCMXDlslhw+ztH3Tmsd82WmXcygRtZO14kAzAirvinxbANpuL2TpPPAgXjyE0AoCSW0hGfvmg3MBUlREsV1nMLOopAnKJ/8ylQjsq8+WZp55n1At1fbGU4Keurf+fPP0oocVCU48hElUOr93QAL1jB+G
 WFwGsRmA
 shhq+VbjX6IuvcG21vF1sPoqNw3ZRqKLds02UivLPLIbNiPLn9TbY0n3UhUu8AM/0mHxFIv8kkrMhsO+NJbSILOEfL3NhSI+UGKsF9bxoAlegr3nuz29mw9zh6PWZt/sDfjRUHqCGDO+NfqL5sgnWWJkmxsM366gQY8ucq/EcIjE5H9mQ9Lp6vQUf2Xc7vjUiAsjEDrNlNa6Vo7CQK17zsp3mcSovoxxtF5bxsh8CNQPtEOh8W2UxShuOXV+Xom4PL/q1iyXbMKGaiMwIRQRgdHgjd3dvSmXnbXmaA3zRCSQ6XGIsUzoGI8Qnjzm+LZYRWCMtG5wgOIM6LIQMCbX0MKxSoT3DTm55HJvlpkuQEF9kpmdGvsS9c02Gekv++TZWArMUwSVZxERQ3f6s2q2wpJptBtNQ/xfOhyoOmv8oo9wKLSTCQ30/JeE8ie/zCMWz5g8KVi1Df7jj0fCseqL/GZtYYOkfc/97tGVpoq0bTInBBggoiVUR7XeFvJmgIEPVXQY/H6l57nOF4s2CEU4rGeDoA8exdKMDcjMZ9/qXxCfHbTTKIck5UVcqLAgPc6cBq8C3yXpeYXt4euf6m9PrF+rGHNqttvTsi93NOovHIQ/zQ4oWjSwK8bR0514YwGsVNf1rmFLRnmNEnFuAbOP2GS29i7i+4ANZ9xsybcI9lGX5aA+YOmK8RH8yuI4AmNuokYiF1bCSvLwTWuXppzgbG3IfV6dlSZkpPfwlshKOr5YC0kiWtXakj68GHXx/U5BzCB56N0qd1ImZ0r0asSNp1FiB+aBqA3gchk9a1+r9C6S9TUsefnxzN8cjnv5mvnzSvbeUejEKaRcrVT5ZJulsN0n2KtJyEq0rs5A5RJgRDSvgt3eqB45EgCoJpgJmO44i+833nc4ALpMVPc1uzgDAUPRmvDEcs4UKQfXi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a facility to load and attach precompiled BPF OOMd
policies to the root cgroup at boot, and start their pgscan
sampling timer.

With CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y, the policy is attached by
default. The resulting link has a standard BPF link ID
so userspace can inspect it with bpftool link, detach it via
BPF_LINK_DETACH, or replace it with a different bpf_oom_ops map via
BPF_LINK_UPDATE.

Enable CONFIG_BPF_PRELOAD=y and CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y in
the BPF selftest config and add the builtin_oomd_reactive subtest in
test_oomd_reactive.

Based on a prototype patch from Alexei Starovoitov.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Replaced custom sysfs toggle, bpffs map pinning, and kernel-internal
  attach helper with Alexei's minimal boot-time lskel loader using
  oomd_reactive_bpf__attach() (target_fd == 0) and standard BPF link
  lifecycle, plus holding a uref on pgscan_timer and invoking start().
- Made CONFIG_BPF_PRELOAD_OOMD_REACTIVE bool, default-on at boot
  (documented bpf_preload_oomd_reactive.enabled in
  kernel-parameters.txt), and added BPF_LSM dependency.

---
 .../admin-guide/kernel-parameters.txt         |   6 +
 kernel/bpf/preload/Kconfig                    |   8 +
 kernel/bpf/preload/Makefile                   |   3 +
 .../bpf/preload/bpf_preload_oomd_reactive.c   | 103 ++++++++++++
 kernel/bpf/preload/oomd_preload.h             |  68 ++++++++
 tools/testing/selftests/bpf/config            |   2 +
 .../bpf/prog_tests/test_oomd_reactive.c       | 154 ++++++++++++++++++
 7 files changed, 344 insertions(+)
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_reactive.c
 create mode 100644 kernel/bpf/preload/oomd_preload.h

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..5e9f5559704f 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -676,6 +676,12 @@ Kernel parameters
 
 			See Documentation/bpf/signing.rst
 
+	bpf_preload_oomd_reactive.enabled=
+			[BPF] Control whether the built-in BPF OOMd reactive
+			policy (CONFIG_BPF_PRELOAD_OOMD_REACTIVE) is attached
+			to the root cgroup at boot.
+			Format: <bool> (default: 1)
+
 	bttv.card=	[HW,V4L] bttv (bt848 + bt878 based grabber cards)
 	bttv.radio=	Most important insmod options are available as
 			kernel args too.
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0bc96d6..7bcb67c72860 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,12 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD_REACTIVE
+	bool "Built-in BPF OOMd reactive policy"
+	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && BPF_EVENTS && BPF_LSM && DEBUG_INFO_BTF
+	help
+	  Attach the BPF OOMd reactive policy to the root cgroup at boot.
+	  bpf_preload_oomd_reactive.enabled=0 on the kernel command line
+	  turns it off.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 20f89cc0a0a6..4556a07e8700 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -5,3 +5,6 @@ LIBBPF_INCLUDE = $(srctree)/tools/lib
 obj-$(CONFIG_BPF_PRELOAD_UMD) += bpf_preload.o
 CFLAGS_bpf_preload_kern.o += -I$(LIBBPF_INCLUDE)
 bpf_preload-objs += bpf_preload_kern.o
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD_REACTIVE) += bpf_preload_oomd_reactive.o
+CFLAGS_bpf_preload_oomd_reactive.o += -I$(LIBBPF_INCLUDE)
diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
new file mode 100644
index 000000000000..cf4bb3b0876e
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/init.h>
+#include <linux/memcontrol.h>
+#include <linux/module.h>
+#include "oomd_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oomd/oomd_reactive.lskel-little-endian.h"
+#else
+#include "oomd/oomd_reactive.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd reactive policy at boot (default: 1)");
+
+static struct bpf_map *pgscan_timer_map;
+
+static int __init bpf_preload_oomd_reactive_init(void)
+{
+	struct oomd_reactive_bpf *skel;
+	struct bpf_prog *start_prog;
+	struct bpf_link *link = NULL;
+	int err;
+
+	if (!enabled || mem_cgroup_disabled()) {
+		enabled = false;
+		return 0;
+	}
+
+	skel = oomd_reactive_bpf__open();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	err = oomd_reactive_bpf__load(skel);
+	if (err)
+		goto out;
+
+	/*
+	 * Keep usercnt >= 1 on pgscan_timer so the periodic pgscan sampler's
+	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
+	 */
+	pgscan_timer_map = bpf_map_get_with_uref(skel->maps.pgscan_timer.map_fd);
+	if (IS_ERR(pgscan_timer_map)) {
+		err = PTR_ERR(pgscan_timer_map);
+		pgscan_timer_map = NULL;
+		goto out_close;
+	}
+
+	/* bpftool generates it with target_fd == 0 (root of cgroup ns) */
+	err = oomd_reactive_bpf__attach(skel);
+	if (err)
+		goto out_close;
+
+	/*
+	 * This reference keeps the policy attached. The link has an ID so
+	 * userspace can inspect it via bpftool link, detach it via
+	 * BPF_LINK_DETACH, or replace it via BPF_LINK_UPDATE.
+	 */
+	link = bpf_link_get_from_fd(skel->links.oomd_react_ops_fd);
+	oomd_preload_close_and_clear_fd(&skel->links.oomd_react_ops_fd);
+	if (IS_ERR(link)) {
+		err = PTR_ERR(link);
+		link = NULL;
+		goto out_close;
+	}
+
+	start_prog = bpf_prog_get_type(skel->progs.start.prog_fd,
+				       BPF_PROG_TYPE_SYSCALL);
+	if (IS_ERR(start_prog)) {
+		err = PTR_ERR(start_prog);
+		goto out_close;
+	}
+	err = oomd_preload_run_syscall_prog(start_prog);
+	bpf_prog_put(start_prog);
+
+out_close:
+	/*
+	 * Close all temporary fds explicitly because fd 0 may be allocated
+	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c).
+	 */
+	oomd_preload_close_and_clear_fd(&skel->progs.start.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->progs.oomd_reactive_oom.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.pgscan_timer.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.visited_cgroups.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.rodata_str1_1.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.bss.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.oomd_react_ops.map_fd);
+out:
+	oomd_reactive_bpf__destroy(skel);
+	if (err) {
+		oomd_preload_detach_and_put_link(&link);
+		oomd_preload_put_map_uref(&pgscan_timer_map);
+		pr_warn("failed to attach the reactive OOM policy: %d\n", err);
+	}
+	return err;
+}
+late_initcall_sync(bpf_preload_oomd_reactive_init);
diff --git a/kernel/bpf/preload/oomd_preload.h b/kernel/bpf/preload/oomd_preload.h
new file mode 100644
index 000000000000..0da8f3c22a3d
--- /dev/null
+++ b/kernel/bpf/preload/oomd_preload.h
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _BPF_PRELOAD_OOMD_PRELOAD_H
+#define _BPF_PRELOAD_OOMD_PRELOAD_H
+
+#include <linux/bpf.h>
+#include <linux/fdtable.h>
+#include <linux/filter.h>
+#include <linux/rcupdate_trace.h>
+
+static inline int oomd_preload_run_syscall_prog(struct bpf_prog *prog)
+{
+	int ret;
+
+	migrate_disable();
+	rcu_read_lock_trace();
+	ret = bpf_prog_run(prog, NULL);
+	rcu_read_unlock_trace();
+	migrate_enable();
+	return ret;
+}
+
+static inline void oomd_preload_close_and_clear_fd(int *fdp)
+{
+	if (*fdp >= 0) {
+		close_fd(*fdp);
+		*fdp = 0;
+	}
+}
+
+static inline int oomd_preload_take_map_ref(int fd, struct bpf_map **dst)
+{
+	struct bpf_map *map = bpf_map_get(fd);
+
+	if (IS_ERR(map))
+		return PTR_ERR(map);
+	*dst = map;
+	return 0;
+}
+
+static inline void oomd_preload_put_map(struct bpf_map **mapp)
+{
+	if (*mapp) {
+		bpf_map_put(*mapp);
+		*mapp = NULL;
+	}
+}
+
+static inline void oomd_preload_put_map_uref(struct bpf_map **mapp)
+{
+	if (*mapp) {
+		bpf_map_put_with_uref(*mapp);
+		*mapp = NULL;
+	}
+}
+
+static inline void oomd_preload_detach_and_put_link(struct bpf_link **linkp)
+{
+	struct bpf_link *link = *linkp;
+
+	if (!link)
+		return;
+	*linkp = NULL;
+	if (link->ops->detach)
+		link->ops->detach(link);
+	bpf_link_put(link);
+}
+
+#endif /* _BPF_PRELOAD_OOMD_PRELOAD_H */
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..bf88ff33d28b 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -8,6 +8,8 @@ CONFIG_BPF_JIT=y
 CONFIG_BPF_KPROBE_OVERRIDE=y
 CONFIG_BPF_LIRC_MODE2=y
 CONFIG_BPF_LSM=y
+CONFIG_BPF_PRELOAD=y
+CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y
 CONFIG_BPF_STREAM_PARSER=y
 CONFIG_BPF_SYSCALL=y
 # CONFIG_BPF_UNPRIV_DEFAULT_OFF is not set
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
index aa9293aa4758..f81ee90ddc26 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
@@ -704,6 +704,158 @@ static void run_user_oomd_pgscan_delta_test(bool wait_stale)
 	test_oomd_reactive__destroy(skel);
 }
 
+static int find_builtin_oomd_reactive_link(int *out_link_fd, int *out_map_fd)
+{
+	__u32 id = 0;
+
+	while (bpf_link_get_next_id(id, &id) == 0) {
+		struct bpf_link_info link_info = {};
+		struct bpf_map_info map_info = {};
+		__u32 link_len = sizeof(link_info);
+		__u32 map_len = sizeof(map_info);
+		int link_fd, map_fd;
+
+		link_fd = bpf_link_get_fd_by_id(id);
+		if (link_fd < 0)
+			continue;
+
+		if (bpf_link_get_info_by_fd(link_fd, &link_info, &link_len) ||
+		    link_info.type != BPF_LINK_TYPE_STRUCT_OPS ||
+		    !link_info.struct_ops.map_id) {
+			close(link_fd);
+			continue;
+		}
+
+		map_fd = bpf_map_get_fd_by_id(link_info.struct_ops.map_id);
+		if (map_fd < 0) {
+			close(link_fd);
+			continue;
+		}
+
+		if (!bpf_map_get_info_by_fd(map_fd, &map_info, &map_len) &&
+		    !strcmp(map_info.name, "oomd_react_ops")) {
+			*out_link_fd = link_fd;
+			*out_map_fd = map_fd;
+			return 0;
+		}
+
+		close(map_fd);
+		close(link_fd);
+	}
+
+	return -ENOENT;
+}
+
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
+	return c == 'Y' || c == '1';
+}
+
+static void run_builtin_oomd_reactive_test(void)
+{
+	/*
+	 * Verify the boot-attached CONFIG_BPF_PRELOAD_OOMD_REACTIVE policy
+	 * works out of the box using only cgroup xattrs (no user BPF load,
+	 * attach, or map configuration), is visible via BPF link iteration,
+	 * and supports BPF_LINK_UPDATE as well as target_fd=0 attach +
+	 * BPF_LINK_DETACH.
+	 */
+	struct oomd_cgroup_desc descs[] = {
+		{ .path = "/oomd_test", .max = 225 * MB },
+		{ .path = "/oomd_test/system.slice" },
+		{ .path = "/oomd_test/system.slice/critical.service",
+		  .target = 120 * MB, .xattr = XATTR_OMIT },
+		{ .path = "/oomd_test/workload.slice" },
+		{ .path = "/oomd_test/workload.slice/batch-a.service",
+		  .target = 35 * MB, .xattr = XATTR_AVOID },
+		{ .path = "/oomd_test/workload.slice/batch-b.service",
+		  .target = 35 * MB, .trigger = true,
+		  .expect_terminated = true },
+		{ .path = "/oomd_test/workload.slice/batch-c.service",
+		  .target = 15 * MB },
+		{ .path = "/oomd_test/workload.slice/exempt.service",
+		  .target = 30 * MB, .oom_score_adj = OOM_SCORE_ADJ_MIN },
+	};
+	struct test_oomd_reactive *skel = NULL;
+	struct bpf_link *extra_link = NULL;
+	int boot_link_fd = -1, boot_map_fd = -1;
+	int status = 0;
+	size_t i;
+
+	if (!param_enabled("/sys/module/bpf_preload_oomd_reactive/parameters/enabled")) {
+		printf("%s:SKIP: CONFIG_BPF_PRELOAD_OOMD_REACTIVE not enabled\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(find_builtin_oomd_reactive_link(&boot_link_fd,
+						       &boot_map_fd),
+		       "find_builtin_oomd_reactive_link"))
+		return;
+
+	if (setup_hierarchy(descs, ARRAY_SIZE(descs)))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&descs[5].worker),
+		       "start trigger task"))
+		goto cleanup;
+
+	if (!ASSERT_OK(wait_pid_terminated(descs[5].worker.pid, &status),
+		       "wait builtin oomd target"))
+		goto cleanup;
+	descs[5].worker.pid = -1;
+
+	if (!ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			 "builtin oomd terminated expected target"))
+		goto cleanup;
+
+	for (i = 0; i < ARRAY_SIZE(descs); i++) {
+		if (descs[i].worker.pid > 0) {
+			pid_t w = waitpid(descs[i].worker.pid, &status,
+					  WNOHANG);
+
+			if (w == descs[i].worker.pid)
+				descs[i].worker.pid = -1;
+			ASSERT_EQ(w, 0, "non-target task survived");
+		}
+	}
+
+	skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load_replacement"))
+		goto cleanup;
+
+	extra_link = bpf_map__attach_struct_ops(skel->maps.oomd_react_ops);
+	if (!ASSERT_OK_PTR(extra_link, "attach_struct_ops_target_fd_0"))
+		goto cleanup;
+	ASSERT_OK(bpf_link_detach(bpf_link__fd(extra_link)),
+		  "detach_extra_link");
+
+	ASSERT_OK(bpf_link_update(boot_link_fd,
+				  bpf_map__fd(skel->maps.oomd_react_ops), NULL),
+		  "update_boot_link");
+	ASSERT_OK(bpf_link_update(boot_link_fd, boot_map_fd, NULL),
+		  "restore_boot_link");
+
+cleanup:
+	bpf_link__destroy(extra_link);
+	if (boot_map_fd >= 0)
+		close(boot_map_fd);
+	if (boot_link_fd >= 0)
+		close(boot_link_fd);
+	test_oomd_reactive__destroy(skel);
+	cleanup_workers(descs, ARRAY_SIZE(descs));
+	cleanup_cgroup_environment();
+}
+
 void serial_test_oomd_reactive(void)
 {
 	if (test__start_subtest("user_oomd_xattrs"))
@@ -718,4 +870,6 @@ void serial_test_oomd_reactive(void)
 		run_user_oomd_pgscan_delta_test(false);
 	if (test__start_subtest("user_oomd_pgscan_stale"))
 		run_user_oomd_pgscan_delta_test(true);
+	if (test__start_subtest("builtin_oomd_reactive"))
+		run_builtin_oomd_reactive_test();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog


