Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30F7960A2600
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAcJwJ8B
Received: by kanga.kvack.org (Postfix)
	id B81806B05B7; Wed,  2 Dec 2026 16:04:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE5016B05B8; Wed,  2 Dec 2026 16:04:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AC656B05B9; Wed,  2 Dec 2026 16:04:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 64A196B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B25D5804A7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:32 +0000 (UTC)
X-FDA: 85500271584.29.C99CFCB
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf19.hostedemail.com (Postfix) with ESMTP id E90651A000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QAcJwJ8B;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 33YcQawcKCI4tys9v65y66y3w.u64305CF-442Dsu2.69y@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=33YcQawcKCI4tys9v65y66y3w.u64305CF-442Dsu2.69y@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245471;
	b=e+AYHY9B5xPrPFZ3CyjC/qYUk7AuNG2sy6gKJXECCUVPfdvtbL1tErH3zvDqFNW9xQmgxo
	q2pIXroFk5izj8k6PQZ4zMo0SQjqY4y7+Vn4KNVQpB9R0EKwJ6QmyerllCcmIzmtSJvlnA
	g7P2qe9rTqDOii2/snrnjrDObPtq0GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
	b=bj48KpvN4WBrP7NS+Zf0dcHqHIEOPiomY6RJaAmVgL2q67WaiHKmHo7yrHoUTX+IrEFcGh
	ycjM7EbF/yH+NOomQ5rhBoNAfwkvdEAgFGa140lpuGCvLiytmhS1XP/TYQtlHCvdsKq76L
	doE+s8WoYoVIucpQiCG881KU9Uo4//Y=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QAcJwJ8B;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 33YcQawcKCI4tys9v65y66y3w.u64305CF-442Dsu2.69y@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=33YcQawcKCI4tys9v65y66y3w.u64305CF-442Dsu2.69y@flex--bgardon.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8632a144987so8617872a34.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245470; x=1796850270; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
        b=QAcJwJ8BrLwOaz87waYXlSIPXH9UvJkkjl8LuJivgHoGsi6M4u0bilAMbyEUOpzpBo
         9ETT8kBYFDZWJ747Au6tDeF4uYaFMmTT41Cty5Ux0cwT9uGMt59C6r6OXnLEpb7UGNFx
         Wac/MIGsNtRXfQaPQymoVSmZE/oINe8fVVd3zpqbps5wyI+cmbS4uHfqAIzP/tlS2sqe
         PfCR/d40913I3qGjZoEimn828Jc6En8icy/ByYPGWvzTw/SV8UH8IRjS9CVw2MQzZNuS
         L3VvUohFhi9L6QgFCJedLxC+qZi/pXgQsqLwSSMjZV1AMHwEztN1m7abIIzsjg+20PXJ
         X73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
        b=CpZnlM8tHqVMWd1Mqg17hHKDEXEpph3oA7StdSKAVlSUPrlUm5AtDmmS/GXfVRrty8
         vgaqE4ZeUGC+Wb5tX5Cgf1jThf3oh9tAV2AErTucIrCyoAsG2q+Z6GSoWBpRmAzynAvS
         Xnn3TRvi0LkckykhMVEYHhvXqkHANc3f3/BboV6JNw5AxZtzCddNUjhXSWrpZgoXZT/D
         f5ClR2wgAi9W7V4Fhoacu3mTd2Vie7ZL0s3JgW4Txz1SF+3GkpTpowc8dLXNgf2a7l3O
         I+7y0Mk5clRyUZbXDnOr+mcKU9zHEbPFwUUfH+il5wTK/8hFBvDmK5s7DhJCkkmzTQde
         Unfg==
X-Forwarded-Encrypted: i=1; AL+hErGV8aws90d0iXZXDCaI5epWNgKyq2m3bz3a935gJDwn6u5k+Mt7KAgUe8Ndxl9TwKLp4NW66rLflA==@kvack.org
X-Gm-Message-State: APuU4Z+L3dGnQsUKgvaXtOY9Mfb7MYAl+Rap37BEujy0FgvUeZR2OoNO
	YWGNuKjxlBe7N5xEazbuehLiVa2rQre0WvrzMNvoZrsRhtnaRnEynTzmlBh8WdggBVQVgGI1xGe
	/wSDHdxetZg==
X-Received: from jahl18-n2.prod.google.com ([2002:a05:6638:8c12:20b0:619:b583:7fd])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:50a1:b0:55b:f8cc:aef1
 with SMTP id 5614622812f47-57a0a930345mr41085290b6e.15.1796245469513; Wed, 02
 Dec 2026 13:04:29 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:56 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-7-bgardon@google.com>
Subject: [PATCH bpf-next v4 06/17] sched/psi: add a tracepoint to psi_avgs_work()
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, 
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: gqtm4nzbgaiep8ufsfhgwbabwgk5o98i
X-Rspamd-Queue-Id: E90651A000D
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245470-866838
X-HE-Meta: U2FsdGVkX1+umhnvYeI9sluj1844uMXnDAyddHjH6hEqVjZMfO00Y6QljK8Z2/sxHQATFlWu6Tx9ScYZwljvud5LyRfNJXajl1kZtt2jezQOIlfyLJ0v05PZ9adpcs2zakqF6WAIX7UGKNRi0FM1xgZrs2aVb0K4uppe2eIU7P0QgxNDKyw2vz+/j0LaYumrTmsDnFq9BEINTTjse63viXt3d0JWOUQp73ncHgiFsp5e54rRZ3zEZeItmyoYPMzhufp+KXFQP+o+QUkTringPdhmesplPrhhP7HflcQAqzir1MYjvWxIk+YF2KqsiD1p3iqzDru090BBG396WQ2/IaNnzB8PMcZIYBrWSRaCQruWNRTdzM7aj8E0A3hve2DEaGYwauRMl1ZNsj6kyfMXwLtJ+eVy91Jv7L7eqBstZY3Bwg+ZDjE4NhLYO42C2D5tDKmnxRKyc0n52wU6g50K/O8st6PKcyI1Vf9SSB/iiA11v0hwq6/cU9J1A61GASVa4uDmFKz3PDQwgR+XzWQyAbFd4dXBY6sgMfTObGV8rQi9zgfzxonn//o47EaUBBA4WdxHJZB40RlwbxmLyjUDq88pxkr9SVsEWBJiJHDoGGtPZlX8YgUgDxVwPeLtgdDiaZqJ6APptV3wsO+GSCZFqVVGIvRBDNJQudCj45O3GEdu0Y5i7G91cDQ6dLxqktqkxUKF+2cUAFVOpZraOlTgASckIveyVFAvQ6Seu/+FeQOLo422uLG6E9Tp0bV0AxxEKnyTnnfEQGgX3oMCG9pyv+J0TrsmTS2CHDrD7VLMP+kC0yyO8R9zft6Za9S5vU94iH58LNJ+mvhBd0RnE/lRhXeqnPkUm3eTUzp55wp8p6DJRC1v4aBbdpxZtBI4QbA69D94b5oSvuVbpzh1pc4ZfQjXm0iYuWvQBSATVAjXrL1uwO6PrmV54S8lNsIj6zlq39oGRnI9Xsc3OS4Zw2u
 xqCmHMCP
 YF5tyF66GM41NP6YRzm8HE8Nbrvlmg+EwqUag8Q3XIzlJEAkY38hZeD3rxTlDgbbCtJmpEKajuEMlB19qwvG5PvZcDPNpxWYggsT1qML6hBXAbIEjuBlyhN0YRZ2JXYTg8JW4Vpvb9eFvFwT2y14ZM1BPVjpN5QD5lAN4RGrPa7eW7Pg3rLv6MWHgOaVWt0oQiF7hBi2fnuyId2juVt6VpN3SIHUYo3I24En4uyBsX18XqGqZbpNqiPzeFVPiRQUp6LT+J0n3MH8q0DM3fnWzVh5oE03wmeSxJWQNKrO8neznpfj1iirAJsrtLsapw+nRoDvSpq2iT4Qc1lKhHByB/X1a8tAlXjF06UC6ySVXDAmwxxrV0jnIEHTJe7bD2Hwu8CvefvHb664E27yitkC0VClULQJkBXD5rKTRvCBxRPXssEJQ77Wo7Q5VKE7QiPiTUTf5u0huPDCnjh6Yzcsu/97JUuZly6DTS8IrmLrpDQEtO+w7I2atgRV03rCRH9nuFNqDCWT85yCnHogZMsjwmQ+Mffo+8yq8bGTGhzevxtIqaxbis1xlgnIc0+Y0cioR3NQREfbQD1GF3P8viU+ckst+EK/k2bMHTKd9a5On1yEfbg3Xbyto7ddOqnY0jm27fHLs7hZF5KSIFZs+37OvdbCQAa4pKHPy0mR+JAFhOoRGqFDpMGSFXpDuWlUW5qxJo/wzaGclZJ9nJV2BzYvXvK6VLYQPm1PkUY91R//mjbrFQY+Sc0j1eO/R8ktNj9Fss+/z9kpQSjyFzEpu4yK36qKlsz7DKQLi5xnAYw10MNHMYnUFm2OxP9gLS5ORP+oywmU4cqpUNpW24aNWTKOWdJch7ecBU1QzgEMhnKCpnBeO1z5HHMMRn5AyNRxN0zpkyTqcqIjCA9TqVYZBG5SemxZGgIKIze+LOLIOrn5lTBPoWNG2jVInpaW9eQekbpDK4Fxjy+EC2lWxdpjx622zlT6ZcbQx
 d72IUqrZ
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
v3 -> v4:
- Switched from TRACE_EVENT() to bare DECLARE_TRACE() (psi_avgs_work_tp)
  so no pointer-only tracefs event ABI is exported.
- Added include/trace/events/psi.h to the PSI entry in MAINTAINERS.

v3: https://lore.kernel.org/all/20260127024421.494929-14-roman.gushchin@linux.dev/

 MAINTAINERS                |  1 +
 include/trace/events/psi.h | 19 +++++++++++++++++++
 kernel/sched/psi.c         |  6 ++++++
 3 files changed, 26 insertions(+)
 create mode 100644 include/trace/events/psi.h

diff --git a/MAINTAINERS b/MAINTAINERS
index d4ef52c5594b..8bb61211b7f0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22397,6 +22397,7 @@ M:	Suren Baghdasaryan <surenb@google.com>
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
2.56.1.911.g883d8bcb20-goog


