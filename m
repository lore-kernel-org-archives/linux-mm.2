Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B41AD606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9644Sti
Received: by kanga.kvack.org (Postfix)
	id D7E7D6B05C0; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D074B6B05C3; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE4896B05C2; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 810606B05BF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 178CEA7A23
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:42 +0000 (UTC)
X-FDA: 85500272004.21.9D84FCC
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5428BA000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:40 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W9644Sti;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of 35ocQawcKCJc271I4FE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=35ocQawcKCJc271I4FE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245480;
	b=nDwxR9Uxmy8GfVdshZliwUPdbyJtykHmyEDDnacMeqVHZBhNbNBM5r6bFHMfe9eU60EU0y
	Ba2KiGbtDFAuLjn2gB2vCQ67KkrWT6Ez7dOUTm0ZJ7Qo1cYrsqLlvujY4/O+Q/MRCPuvSA
	WJTBBbAB6bBF608NZWv0BGDMemPNM/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AQyOYj3c7cbKC8yFSWKRHB3LMrRgDMShHxT53p5FC3s=;
	b=xFX+sW88ngTsTwEb99+eftx1IVCuY0l03iy20m/TI0wl5NOIPwpWo2YNPRFKeC5or4k2se
	EHzuKapDqucH9EXICg04AJUQIv1i57nkJtfTVTimbVbSehzgQFPxBIGR9pVS79Wp9NWEfh
	6OuozPPBdBXgl9n8ugqa5A6XFzUZ9js=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W9644Sti;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of 35ocQawcKCJc271I4FE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=35ocQawcKCJc271I4FE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--bgardon.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-55bf11583d9so376817b6e.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245479; x=1796850279; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQyOYj3c7cbKC8yFSWKRHB3LMrRgDMShHxT53p5FC3s=;
        b=W9644Sti3O+yj4gcV9eAQ61OBqF4D9yaa0MGqes6paygCGlJ6CabHm3hnt4pLp4SX6
         Cgk5B77FSZQ/PW3+BcGf7aflYw4gJKA3rCbgi0pG6p5ICvCyhbHBK+PXvyi2AXMyYPsj
         AF29PlR4l8J6W6kUMBIqsiP10JqrryNT8r/3d31MwDdQQmAoiPEoqPsO06eB3k5wJTxU
         +dIHR2RRo9RqBAAqP6a8yovoc0Wy02Q4aOG2r64Q/BjZuOEJQnSdB3DsdiETRdQoslYx
         8eeSdPB+/HJr41QxZ/8QoOwdfW1p6sETTlCJvwL3UqLHXTmiUxPCwiUeBy7NBZiCtbMd
         tleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245479; x=1796850279;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQyOYj3c7cbKC8yFSWKRHB3LMrRgDMShHxT53p5FC3s=;
        b=IRSa1irxkTP/ZxFrL+8JzNS/jgOHONm+Zr85NNmoUhivR0kF3A8BJgkYzokXv8Ai75
         aMoJ/9pefUHG05phfrFE9IpHiov6dVpWFNnZ18XO64uwFy0J4G/ge4FpDqfHZ2dD4EfX
         xL3DG/QfXR/BBwqeo/V3ATcqGoh+tWTY7UOVRR1OPwyR3bazszID1cbpPeVl3L/PhoN7
         7mLFIDtTjDZ7vCQMIfhwCvfBTNJZ98KZ+NMr5B6qLt1oRFnEl6lMn5JMJ+YMuYUiYDpj
         rimzoIDxMUM9lT7iZR1G5xDak79BBkcSrH8Pz5+PHBRYagmfEFDG3nMszRbmdKF0wTgV
         ELIQ==
X-Forwarded-Encrypted: i=1; AL+hErFhMzkNSU2TVdryH3YnSIgKA263s2xUsVBRib49U+fcM+euZuFP7W0a6ZZBrkcWN/Gxl7MxRwB+6g==@kvack.org
X-Gm-Message-State: APuU4Z+8qNq2oS27LJJf8XTRyuF9DFuHZ2M+PQbJ9bIjFkrL5j8qOrO3
	ZldHaUv5cbhK5qfNSj6eKzQlOj0WFGy94QDfQo+LJmTNPjUCwX7p5xmZerOutPkhNrANaDkqxNO
	Ui8Cir1xLEg==
X-Received: from oica8.prod.google.com ([2002:a05:6808:988:b0:57b:1d3a:4284])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f68:b0:4d6:9133:cff6
 with SMTP id 5614622812f47-57a0bb5403dmr34918616b6e.29.1796245478883; Wed, 02
 Dec 2026 13:04:38 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:02 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-13-bgardon@google.com>
Subject: [PATCH bpf-next v4 12/17] mm, bpf: introduce bpf_oom_proactive_kill()
 for proactive OOM prevention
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
	Ben Gardon <bgardon@google.com>, Michal Hocko <mhocko@suse.com>, 
	Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: p9cjzqy7f5qycjtpe7j3xqqfyu4uckm9
X-Rspamd-Queue-Id: 5428BA000E
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245480-346243
X-HE-Meta: U2FsdGVkX18zDKZeT7/nY53e2LNqOnyMgdQLEx5qEP75PQzitQL2T1Lih+BsEoJhbP30cFy/Ym10ifnzMEhXdbcuuUutHayDs43NJWZJQ0OAgrzZPQi1hGQo4n5CqH17rXezVTrLSSKS9y8+Umv+ziGfd7Hq+ILUisP1XYVJei82pxT6ksprkiEhx93rNY+8xSydL52BelSuLX4ilMngG2/2rZT1wPQDLWO5+c76zulDcxGx7h11F/zZw9k/5JOzxojLd8h6H+uvvA5T6kwK6fsJhDCUpH6l7PMqUS5kk/vI6sq1Rd2Mzg8TW0Zbp07tKd4SHa0QZQecCju8THsLUv9mqjoIqJA3g1KW9MLLcLKy+Nz0ei7SGBzY7kfPAd8M6Kzibkewy953S5TyN7jktr5Y0kfR0in77fl6i5XBkCZ5sEn1U9OX07ODddD2uuxuViPzkSEYJWCg4cl29xLFI1MDml5U9Kdtk3VfE2PG6I1rhRP4yBMMcwvymsKCeYeRNppEUXbt3aSqm4laMB4YTKp4mbrIhrkFhhnzUOaz6sSSqjpMKRTqSzzw9JL2/qllY8JkKtLs4QBFmYOpXzLp2IZIBUbV1Lh4tPR1i+hxA8LCR3OakRU+OidgrtxovUBgpes1yj+6jGE6B4VBgSU7uaUHXMPU2+tpbUxqwGqT7evL7g6ggXEUZjCfcnU0ePe2/xWdOWfxwVEr09ZGShE3VkOapY15i8zTmE1913hNvCrHHOYx/gLa6PONdFqujKCI5/vTECi2jrwM0QNddT6d87i/s/EkOdo4TQTnhy5jERSKt/fThacoAqFIAKtm3mGa14fmM2N6ajj3ndeL6yiWzqZuuTUQCQ5uR4EeB3A78cYfukSpOoW2gxkBlBVZSCTSaQP1ef6rc6cpE6SZqDvfUrOE2+nRl0rhBnSJHPh/MbbolNPN2hB/+9KTe1Y/ShFwMv8m4Ja2jDCI+m1mbiO
 tiyar0zo
 X52uV4dTuzCsqVDOHC24wPL+4IG8wjKtRx27GA5dBDqU/884SOLeb7+MQ08HDjLgOiU7Wpa3jWjz9FusWchIiPhQw9JEGd2H7P3K011d3iCOd4PkX1KyB7OTQCrAmw7oPyG839nBgpGIxQ7e+6KaU/UvpXVPBfmyqITO7fx+OXSMGQBrQmpfNloESBJTw3G7tPCaf5eIHRrZHIGF/86MSQFHsUnNh3kK9cyPMos3hsFsOuPdFD1zKHrczcBlPw60MSI0Egcp7uXlPkYIHcsidUVV2tVysYJB5zjZ606QCulvSedmsXm1JiFqHvs8gCJOBFu+Qhj00qruCUtbjqvHVvsqItmduXB+ABidhnySk4xbtvKl2ObU5eE9SVPC2IC5gLqPr1jKDAR9CtDiB1X8EMQO0AtldJ8Rmq24fNAb04VxNSZgXiT+Jp9N/2QzOdqEsW7jR7jsSA7uKW5PGjf7/FSE+z3zFUfLOnFXF8212KPZAHaQG41KjRL2HH/7BCx/lsUuQLbLqPWHiK8ItM+zSxl0E28wgwCZtEufGzV70CadR4LDTvaFSKdQXBIQBYQoMl3Zz9QsXmzv27fwHq1gq5W+Qs/L7f2gAPiYnKGPeGxca068nPGMogZvsYN2bikSGMGFemUHw0zuxtzns1L6EwFrTq6Oh58/mRCUoOZGHFgdsrSKMfzWjqWs8ud3zfEqpAaERLMPOJ+3S3cRADpgoCdsmAiYPpoD03hsDntFAclIMjG7zhZSktMuWS7pKMWqcqjTy7mRz2YAoMsn97F5M0fbggwA50BklzLQNe3KPYM9f5wMh+EXPvWLRZO+K9IBUjC1a+UZ2j3yTyZoKDRazGqW7NQqzGyAPIKYFWPcowF7LOuAIVt7Hn0D1VLKWv/92XtDD4J5WrHYlMgc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bpf_out_of_memory() invokes out_of_memory(), which falls back to
select_bad_process() if no attached bpf_oom_ops policy handles the event.
It cannot directly terminate a specific task chosen by a proactive
userspace/BPF policy.

Existing userspace options (pidfd_send_signal(SIGKILL) + process_mrelease()
or cgroup.kill) cannot atomically honor memory.oom.group expansion from
a chosen task, do not record memory.events oom_kill / oom_group_kill
counters or unified kernel OOM logging, and cannot be invoked directly
from a PSI tracepoint callback.

Add bpf_oom_proactive_kill to bpf_declare_oom_kfuncs. The function
synchronizes on oom_lock, validates that @task resides under a memcg
(if specified), and terminates @task through bpf_oom_kill_process(). Thus
asynchronous OOM memory reclamation, memcg OOM event counters,
and memory.oom.group semantics apply as usual.

Set oc->bpf_declared so dump_header() is skipped for proactive
terminations since there is no failed allocation stack,
meminfo snapshot, or task table to diagnose. dump_oom_victim() and
"Killed process" still record the target, origin memcg, and reason
string.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 include/linux/oom.h |  3 ++
 mm/oom_kill.c       | 71 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)

diff --git a/include/linux/oom.h b/include/linux/oom.h
index 168b64dfb6ad..2725f17c7b40 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -64,6 +64,7 @@ struct oom_control {
 
 	/* Declared via BPF outside an allocation failure */
 	bool bpf_declared;
+
 #endif
 };
 
@@ -77,6 +78,7 @@ static inline bool is_bpf_declared_oom(const struct oom_control *oc)
 {
 	return oc->bpf_declared;
 }
+
 #else
 static inline const char *oom_handler_name(const struct oom_control *oc)
 {
@@ -87,6 +89,7 @@ static inline bool is_bpf_declared_oom(const struct oom_control *oc)
 {
 	return false;
 }
+
 #endif
 
 extern struct mutex oom_lock;
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 21b88332a46a..42c986ec1520 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1384,6 +1384,76 @@ __bpf_kfunc int bpf_out_of_memory(struct mem_cgroup *memcg__nullable,
 	return ret;
 }
 
+/**
+ * bpf_oom_proactive_kill() - Terminate a task proactively outside of OOM
+ * @origin__nullable: memcg bounding OOM group and log attribution, or NULL
+ * @task: task to be terminated
+ * @message__str: reason string logged in dmesg
+ * @flags: bitmask of &enum bpf_oom_flags
+ *
+ * Terminate @task through the OOM machinery (asynchronous OOM memory
+ * reclamation, memcg OOM events, memory.oom.group recursive behavior, and
+ * single-line summary) without an allocation failure having occurred and
+ * without falling back to select_bad_process(). The full allocation-failure
+ * dump_header() report is suppressed because no page allocation failed.
+ *
+ * Synchronizes on oom_lock: waits (interruptible by fatal signals) when
+ * BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK is set, or returns -EBUSY immediately if
+ * oom_lock is contended.
+ *
+ * When @origin__nullable is non-NULL (and not the root memcg), @task must
+ * belong to @origin__nullable or one of its descendants, and
+ * mem_cgroup_get_oom_group() bounds any memory.oom.group expansion at
+ * @origin__nullable.
+ *
+ * Return: 0 on success, or a negative errno on failure.
+ */
+__bpf_kfunc int bpf_oom_proactive_kill(struct mem_cgroup *origin__nullable,
+				       struct task_struct *task,
+				       const char *message__str,
+				       u64 flags)
+{
+	struct oom_control oc = {
+		.gfp_mask = GFP_USER,
+		.order = 0,
+		.bpf_declared = true,
+	};
+	int ret;
+
+	if (flags & ~BPF_OOM_FLAGS_ALL)
+		return -EINVAL;
+
+	if (origin__nullable && mem_cgroup_is_root(origin__nullable))
+		origin__nullable = NULL;
+
+	if (origin__nullable &&
+	    !mem_cgroup_task_in_hierarchy(task, origin__nullable))
+		return -EINVAL;
+
+	oc.memcg = origin__nullable;
+	oc.constraint = origin__nullable ? CONSTRAINT_MEMCG : CONSTRAINT_NONE;
+
+	lockdep_assert_not_held(&oom_lock);
+	if (flags & BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK) {
+		ret = mutex_lock_killable(&oom_lock);
+		if (ret)
+			return ret;
+	} else if (!mutex_trylock(&oom_lock)) {
+		return -EBUSY;
+	}
+
+	if (oom_killer_disabled) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	ret = bpf_oom_kill_process(&oc, task, message__str);
+
+out_unlock:
+	mutex_unlock(&oom_lock);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_oom_kfuncs)
@@ -1413,6 +1483,7 @@ static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
 
 BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
 BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_oom_proactive_kill, KF_SLEEPABLE)
 BTF_KFUNCS_END(bpf_declare_oom_kfuncs)
 
 static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
-- 
2.56.1.911.g883d8bcb20-goog


