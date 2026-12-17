Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FE28606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PA3LDk66
Received: by kanga.kvack.org (Postfix)
	id 7AA8D6B0624; Thu, 17 Dec 2026 18:32:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75B5E6B0625; Thu, 17 Dec 2026 18:32:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64B006B0628; Thu, 17 Dec 2026 18:32:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 188656B0624
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 17D2CA04C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:56 +0000 (UTC)
X-FDA: 85555077552.12.EF066C6
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf19.hostedemail.com (Postfix) with ESMTP id 501C31A0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:54 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PA3LDk66;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3JXEkawcKCPgglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3JXEkawcKCPgglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550374;
	b=jxDILYjvVaN8MVKeaRS1E00AmRRIluK5u3ZJETuPseVIAgXboVIHoCieU+jqoL+HdmHN5l
	2Jndy7X64+ZzBIKd/tK5XzY4GO7bgifl93Qld/XOoQQMkG7flsKAORb+9e4wDCGttDBkgu
	TdEmO5XaUllOtUl65BIrIls9nQeYlhM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+mbdqrryT7LlG8lG0K6yY1g6XF4RqCbuKxTXnB0iEX4=;
	b=uWrr3UUf5+x2WTRimgpJao1ZG5Vk2rHj12JtGjzObPiwM1a0lv46VDlEMPRPDg/UDVuUVn
	rxXmrIKq4eF10BjRrSOoiLf4nQSd96q2pOTxLvi43lvtkDgpkCiAjZ2UBU90VT5kAiaI3c
	uPFJcx/jCCH2mG8Cn0d+ssAlWWQ/Pmo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PA3LDk66;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3JXEkawcKCPgglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3JXEkawcKCPgglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57ea02bd004so1630087b6e.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550373; x=1798155173; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mbdqrryT7LlG8lG0K6yY1g6XF4RqCbuKxTXnB0iEX4=;
        b=PA3LDk66uOD8F/cgP7HFgXR0f9h2iz6/KWKLfHNZW53e7vD069YXoubV2iICeGVAvh
         WhLCaSDCQuGojVHc5z/GGmAMAKKVBcBX9W5SU5eP3Lw7NksONlx+YsRSFFG+FIsveMGD
         eulevlKpU4x9i23wyfinxv6G5VJ9+LyJK0Wan+imf4Z4FzJ9vyhsLoA4KZ6CwbeN/Zc2
         DAIrtvhbNTjE1J4jrOo9nkDBpCTRNg2Rt1oDixljbM1En925jQXa/TQXb5tQvg0ZEDlR
         VDr5Si5kCErZF7WlelXxS9sbseIvLcbn5zrW06Y+IVJVXTC5Ha5PM6+uumqOv7S+gP7w
         7Giw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550373; x=1798155173;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mbdqrryT7LlG8lG0K6yY1g6XF4RqCbuKxTXnB0iEX4=;
        b=aiQ4JYh7OP6UXuru++KBfcGqnwKceVYPSii/w6zo2gT1oSVySGfuuXBbmrvegwiCk9
         +EEfu/Wgqsu7Hy688luaDzJ+W0RxdjGAD9b4+Ky2pNtfKh+k7NbUmg4ru3js2ZWSlDXr
         CiqmII2j22bRYTsUS72OM6eqptaMNa/Af31BvEIl6Y9DsWNSOnSMRTisCjmeK79OKDwk
         +gYkIUc8DGp/0s0RQVNQmpYxlyHTODt94bSD55HLEPHyqGYeOXtYf7hG9EtE8MiU7wlh
         /jTVZUhaS/HEnh5cho3KLyxXSHWVHN+rRBQDkGU/I20rqKZGOWqzvku2rgoLtQOrv7mI
         xceA==
X-Forwarded-Encrypted: i=1; AL+hErGz4y7z+JAVOQocnaw79vNCS3Qn2lWnAy64HWwYn9tjO+uRCMV+8+CBXQOhWDtPjApUZ40fiZURCQ==@kvack.org
X-Gm-Message-State: AB4q+uEbkCzL+wbxsdTEIn4p4g09Ob30J6taeljCpQ2WI2GhO5al6hkQ
	XGf0Xl9Jrb6qPYxquHuQOBib3evNyrL4xtmeTL1+/a1K0icbDnUkgyoDEge4N8R+62D/rGlQmQJ
	HwiU3NmdIEw==
X-Received: from jaac17-n2.prod.google.com ([2002:a05:6638:c751:20b0:622:cefb:6bd5])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:179b:b0:580:4f2b:c46b
 with SMTP id 5614622812f47-5827244afe7mr2715913b6e.65.1797550373040; Thu, 17
 Dec 2026 15:32:53 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:54 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 25/36] sched/psi: add a tracepoint to psi_avgs_work()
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
X-Rspamd-Queue-Id: 501C31A0014
X-Stat-Signature: u4rw15j88oa6kg9yg3fj5ckxesw9uwde
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797550374-698537
X-HE-Meta: U2FsdGVkX18EP3xWLCU+eDh7dWDwuThL8HzSAe7lwlf81DAyvFfqBKCK7eootWQFYGLN3eEn31AM8gti7FmQtO0Vf9OMK/6XBjRylGaWzSORKrWJPAaW9Fs6hogOqfBrhSk3x5bnR8AvG/POjkPBrPaJ4LH2vEFW0WdXymaLJH9+JeJofQEggbVHKiteP1CysGdn2SSDlkkwUeUsLh04LUI17Hr67b6Tv72nJYdbLw+KmEV/Y38hOxAHg3YD9U3ud9NcI4l+s1sMGseQiPjJQspYWkSW0k0OWBI1n0le8rKtNBKa6MDY6hnr20WVEJBNt8hp/LrvrzMryAtKCNBYZPxDBy6p5pTps7iZodrCiT/iaGv3BBv3YpynOmFrCB5M9LWAVaLTk4jItd76P8iVyt94ErrKfm0pJ0j7eRRm6HbTPzVd/Sw5iX3j2tlVQii239ffvpLLe88mJ5wq8m/miQRlf7h9RVaV5Ri6Z6d6l1HFwK2CXTyg6/sqKHDKE4s2MacLs081RVkYCFf9Xc4ORvC78Gvv73UQPVgKOQT5lPid6azzvc9hoXbkoVrM16xdJqKm0OZM2n9PzUFlU6TsfSj98z48yY7Qo/4M7dH0V60e4HyleJ9aPa8B7X2j+PzBhe764Abr089iF5y6PJIPM66UE6M7HFiZ1dnfdTf27xTbLMc0WqInMS7xrk3QyIRKmh3NFrfrFA8vjxgZRxawt6X8nJCTpkY9+3UkxNs40YtqOFKCBWgmC1BPsP5nP4xrFfL2jzbVfyXKjzx0aiSBLACiMDgK9bNS6JePsfraMaEjBCy7E8RuCGrO2DOEp7e5YoqyVrEr/SqGuTYQDq4t8d1+U1KYDbR9dkydPpFMu5vyuJJT2RmSaKZAJrjJ3mZ+Dl3E267oGDozU6ylDI1FROgbw9YT6DwDDctunUvsEV6AK09iz1e9vDxu91B8uKtNX6xNqDchFSASGQU1iT9
 tUeUqVqm
 QoOszD50m9M7S4R5xKqDmT/j2/Z2cxJ5cvcs4FKtzgfnO8Ux4zfKx9ob9HLF0K1hnj8BaaEdBEsWKlwadw+rJgOzdoX/NRiMsE/9q16LLar6VC1gVbtqfCeMzK3lwhXUqSAVomQdJX4AJEhZG5eLZJv3HQ4brL8N0tRexvi/oo6eULiS/VF4ykvXp7Qn8NFPMwRSgQPYbTv+/l7jy2ZUNxARlXppgTUUuqL1B1ESl0sVJlJ+ukH6w+mXiLqhvsT4lzY1Z3GVWVuKturO7uy+FhRjNaD2oPAO6Yxw5vMeoUXboITH7CokLxkVViz88Qs7xG2iD+ayRyJdcRfkWAL4yIVEcuDFaHp/4Wq5ra8vzB5Z7pG38D2bthwG7vzHfY7tqqlfZB4ONYhVJKvs7dyxrA+ETRp3YBg+jlgKKDvjzVJmzVoGggVUmzdWxbx+f8alPFRBjAxTMLaRtzsH6H/3/LsjGkTKyY9YLmKK21l/KNArl1T1WUV/fJwXiDYVZtQJOV1DG2Vy1OWmxLv6iAynPPjnxa0rWbOf4F7Ce8MW0N3Ou9My7SZUYRqd0kQaHc6g1RvzQMqKnjQKtMxi7YdPkGZMEh6v8ETGMz5vzBIsGfE2QeS6GbENSu894+xDuSLJAO+yDEPvBH6LC79qO1ZMbxG1dhhTTFRO4wLiQwjHuu230LslaZ7SqmaLlc3sXbO6YKpTws4S8QRPHh16wBereqIm7jIJ9Tl1hl+5vgt6JMI0FdqQqgN+/24BNkfmVhgNm+eT+hnYIFJ765RQ8YqQtKQ3pw5JBRGsPhhkKIEHMlMur0DJ4x7ucQDuG2ccZxPge9F64XlHFzXFAR8eDl6+z7LiBSoq0A+M7Dy09/VAjicovlsiDpRiZ1e5ffaZlDyeTZzRKdc7imkLG6QGv9AvGK9fi55BHmEYFtcyZt43LpSBBYTUj8Ucjb24fQQ7AcVNp40zeoGFecMPYa/z3UDHswtyKfvFa
 hJk/H047
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
monitor memory pressure.

Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Switched from TRACE_EVENT() to bare DECLARE_TRACE() (psi_avgs_work_tp)
  so no pointer-only tracefs event ABI is exported.
- Added include/trace/events/psi.h to the PSI entry in MAINTAINERS.

v3: https://lore.kernel.org/all/20260127024421.494929-14-roman.gushchin@linux.dev/
---
 MAINTAINERS                |  1 +
 include/trace/events/psi.h | 19 +++++++++++++++++++
 kernel/cgroup/cgroup.c     |  8 +++++++-
 kernel/sched/psi.c         |  6 ++++++
 4 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 include/trace/events/psi.h

diff --git a/MAINTAINERS b/MAINTAINERS
index aed6a3f7f053..99f94a6b1648 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22398,6 +22398,7 @@ M:	Suren Baghdasaryan <surenb@google.com>
 R:	Peter Zijlstra <peterz@infradead.org>
 S:	Maintained
 F:	include/linux/psi*
+F:	include/trace/events/psi.h
 F:	kernel/sched/psi.c
 
 PROPELLER BUILD
diff --git a/include/trace/events/psi.h b/include/trace/events/psi.h
new file mode 100644
index 000000000000..838dc95c3401
--- /dev/null
+++ b/include/trace/events/psi.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM psi
+
+#if !defined(_TRACE_PSI_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_PSI_H
+
+#include <linux/tracepoint.h>
+
+struct psi_group;
+
+DECLARE_TRACE(psi_avgs_work,
+	TP_PROTO(struct psi_group *group),
+	TP_ARGS(group));
+
+#endif /* _TRACE_PSI_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..b734af7fae10 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5768,6 +5768,13 @@ static void css_free_rwork_fn(struct work_struct *work)
 		bpf_cgrp_storage_free(cgrp);
 
 		if (cgroup_parent(cgrp)) {
+			/*
+			 * Cancel and free PSI before dropping the parent ref so
+			 * psi_avgs_work() cannot observe a freed parent->psi
+			 * via group->parent.
+			 */
+			psi_cgroup_free(cgrp);
+
 			/*
 			 * We get a ref to the parent, and put the ref when
 			 * this cgroup is being freed, so it's guaranteed
@@ -5776,7 +5783,6 @@ static void css_free_rwork_fn(struct work_struct *work)
 			 */
 			cgroup_put(cgroup_parent(cgrp));
 			kernfs_put(cgrp->kn);
-			psi_cgroup_free(cgrp);
 			kfree(cgrp);
 		} else {
 			/*
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..d89c40902492 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -141,6 +141,10 @@
 #include <linux/psi.h>
 #include "sched.h"
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/psi.h>
+#undef CREATE_TRACE_POINTS
+
 static int psi_bug __read_mostly;
 
 DEFINE_STATIC_KEY_FALSE(psi_disabled);
@@ -607,6 +611,8 @@ static void psi_avgs_work(struct work_struct *work)
 				group->avg_next_update - now) + 1);
 	}
 
+	trace_psi_avgs_work_tp(group);
+
 	mutex_unlock(&group->avgs_lock);
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


