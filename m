Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E39D8606A69A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l/ztuZGa
Received: by kanga.kvack.org (Postfix)
	id 84E496B05BA; Wed,  2 Dec 2026 16:04:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D7546B05BB; Wed,  2 Dec 2026 16:04:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6784B6B05BC; Wed,  2 Dec 2026 16:04:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1981A6B05BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:36 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8D2A31A049E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:35 +0000 (UTC)
X-FDA: 85500271710.24.DC8051A
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf20.hostedemail.com (Postfix) with ESMTP id CB2031C0015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="l/ztuZGa";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 34IcQawcKCJEw1vCy9819916z.x97638FI-775Gvx5.9C1@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=34IcQawcKCJEw1vCy9819916z.x97638FI-775Gvx5.9C1@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245473;
	b=fLgdOGB/Hwj0jqL0TziJRsLKdWQGrLvRpK+72Qd8uI5lCKFRwdDm46Z3OV1i6Mz16hG+0r
	fX9iNIzBBuZrKEtRNINeOG+/e6vR0vozKPDa0u6CY+uB6q7qgU8wbJDiZfIVMKglo2Y0oy
	h27KLul4yvQWYPXcVlSb+V64bFZbCRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
	b=A/+USmnJH+vJpm7Ok1spluFmKKRnt8l8fJ7H03Tz2b9JWg5Pq/GQCyLGaVWhPInjLmez9q
	KfOB5hlgLBj4eKkFLPJFpmjJssnzMIdcd33LgTVFzpxTBYSpSk9CrD33/9nZlJ+gVHtydz
	Yv5JbTvZaCu9tOb7rrNpj6piJNQZto0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="l/ztuZGa";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 34IcQawcKCJEw1vCy9819916z.x97638FI-775Gvx5.9C1@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=34IcQawcKCJEw1vCy9819916z.x97638FI-775Gvx5.9C1@flex--bgardon.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-847e2926d94so24927804a34.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245473; x=1796850273; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
        b=l/ztuZGauBTpQUFw0PIHJrSUoJVpRvfDQrsDs32nUauxtMfFehZERlWQMuzNosJGrt
         qKZPkn8dw4LzqgiBPHyWbPmFzaMEp/4say96mV5Qbv8WkVyAHynKoN1f5cbJF6MeuX83
         3GkW7sIm2VvnbZpOTYexW1Wgu93ddEw5p8nS0SL749iWW16xDKtrwPBAt3HPGXANCshb
         npUbDDf/3UXcD3XtVeZe2z1CqstaJutIoOFg8iHJne2owQT5RsTO60ry+4wsFhXLhpj4
         ckR3VnboXPcubBfDb3bSFPOI34+/EzHb1dTXZujtPzBABgnzBMwbbitLmbBAWbN8oX2w
         A3LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245473; x=1796850273;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
        b=NvR6FCIqeuZq6vhwptyLzQI46zbrSsvc7JzkriobwLJhc9ulKX+9yBbf072JaLviBc
         JTIeCHVCl/yfp8huCO8JpJnJvkun+EkcRBQKn7Ou4WtTsetYzbknTKrv2ymt53Rok1yd
         0GLATpmDzcoum6UeyPQGxanfqhXfN1jkDzXjJXS3W4W4mDcZ6FFLKcAO6EsYLurTcQAQ
         PctlYxAHIrh/ZzcW/H9H0Fhhz/WT7T5O3mW+usNRfdEqjCf+CjFPXWxx7maiT6gMdMXv
         hhHt5pRLOR2KBp6froi+SjAODqo/5B3lnh98HeZ7/gELnr6SWQTlxQwI//XU26nfJKGV
         V/Bw==
X-Forwarded-Encrypted: i=1; AL+hErEuEepv7mjbqw6KuGwsTblRO3DUgssY2GXBR96Os1wO8Lw8lK/QoR+3YRl53hsyMbtqiGqOUGpEyQ==@kvack.org
X-Gm-Message-State: APuU4Z9iD3ZVHoPx1x5Aze3IrjKvjLmRsffz9he+hOeYFsBUtcf+IxrH
	BWW7ZLoFcO1o4Cw3CzrjZxNs0AQnlhXGTQGP1fX+aW7wCdrOYh20LsEHz9T6PzdmSJ7Rju5PI5+
	I8bcvWl9ukg==
X-Received: from iouw26.prod.google.com ([2002:a05:6602:35a:b0:9c7:75ad:5e83])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f2c:b0:4d6:90f4:48b4
 with SMTP id 5614622812f47-57a0cae5223mr43070255b6e.54.1796245472534; Wed, 02
 Dec 2026 13:04:32 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:58 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-9-bgardon@google.com>
Subject: [PATCH bpf-next v4 08/17] mm, bpf: allow calling bpf_out_of_memory()
 from a PSI tracepoint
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
	Ben Gardon <bgardon@google.com>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: trspa8f7gsps586pjt8mba89tqdr58uj
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CB2031C0015
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245473-560510
X-HE-Meta: U2FsdGVkX19Vn8IIHg3WBFc3nTrvE8NUpF92qdgb5OznUbq8h2qw4eYNBTfVw0kDWNOtSeblEwU2FsSuXL3pEHUZxPRIMHAN71DkbWH34VrWM0Ghh9bRqpiQ7WTpXPxFp7sBXB6bHVgqIZ2ZqDTOLIG4QXiGHFsDQY4tK5aNZJixDZH62Bxv8BS2jwy66SYYEzOJGkc907JMM4PCGwINzmaEoZbU5AH3ppB9qX+BpoQSkECwrTSxdRm5eJfIrGywOMOCiWD9/Qln0qHv3AviDe6JJ1JtFFkW5TflQRacjo0JVwwMO2C2dz9TiBuREa0Ct/6cBQw0EOldQOb48MW7aZAdFvW6t1F/AYnKCqMXYAGFvFgdrBiEIytShxCoISCZ9p4wrlwpsmcgiZUI2jfTQTWh2C6vng5enhuF8BikxtsdrsFuPjGF0AhH3MX5uKhPMUXdKjdxA7kO6lMJP4d09JwPtRGoBwzC7xA60hfo+EB1Vt8FbH8B8MUztJhW7xKokjm2eJQzIH4dS2GqN+zVHZhKScXmk/bDkfnLtVT3iWjqR0gMCJaiAI8+f7xT576+GE0nRxx+j6Ci7DHuSMnAJqqsLMjwkPOk6yHuunolzSFY1s/L/THj1ymnJ672werv/bJAqOJ2xmdpyRe3Q5Ssd1N2rZyo/RwthjDQpi4Zclhg8H5Ix4GfSrMklrehUy5d/I7wu1BuDX7GOQ003sQCWJTMJT4s95JWEJsEh5lZ0D6XQmYgF+DUc5Y02s4Dt+w62a0W1dUXOlDcV+8xqM8edf7KevHDFUhcvQh6FsIIJWd8kvXr2Xt/uNqKGIuepAHza01DSGo5lQIccd6k29YmRhLJG31xWCvQakOFtIO6rPuEPKPFnlt5oJGanbGOLxgs0udW6uV4qW3B2kPlR+CWXHVpJ9O7ur9rmapRH2YHUt3CPs6IvwsFogTzAQgQ1c893/yK5MgIVqIMIHvZxd4
 fr1dgCIo
 pQVb3/wrvjcdl/QGHcoiYgWKBXwF3AorRjERXeWTttbKXhwrRyaXLN2jGFocCTAYxXKANuo377UzCWL5Zynu/s4nk8uHIEyztbAPe8FnDwrKvM7tMlmiipZ7tdVkk3+lnqHuf3kChMKPDtXGsdqih2831klxfYQy2eeU1uSoaLVm5VbV//WWoyA8mfkFP+prxtGDym3Bwc+tLjtc+tfw8GEXrNM6yFdHHFosl7JxyVBA39IuaKqB3LID/xtxhyEnHd6UzDzfaerOaeBV6W/vTIoQWQfS9/ShBpMcHzP+lUhL14jId7zaB2lwfZjNaH05BSnOjyv8YTXscSlqT+kv4bFCgtzjG6k6hIVHc0WjlDeqDfqysfH4fwPrvnBMWyzquNJuvcpMzmAbdAh6WhO5HUG1wDayQuFpO1fzMR4omaUn8dhuCpnmAU4CnVER/wJRSRXb418Xlee9JG9twnub3MDdpAKb6hryZ6h4fxCSA5KZF5m8ogmvD0aeGLJ8F88YAkiQdZX1ms0k7kaaWJYZnv+xgf5puxug/Q9y87jRBaphyU23AdRGN1hCzIi0feqjzIH9Qqp9CHZx0LtwHayQqNMir3yrCo1dwo7XTEZthWyP4gqfc+7p8YZjIv/+0k2zm9viD/Zcfe6Cx4efkdjN6tlGCMwAmSG7XkaqqnRUCIPsavNe5wnMhEGCv3UP/d0c4/ZTK4pnRyfRba2gUcVKr85uBmgTtBvwmLENuRzdTWsZn8X5d4skyLzknn3HdbmdNp+xOfwwXcNVFcRENJydGx8CX5HzlW387AGuynDSvNtlUXLCYRhxN1MjsbxulJXiUOa0x/GzEQ+0U8zDcJ5r4+phithf2NSSQjXEn3Xg9NCtviwciP+mejrvYzfyeWtcdkkvAxXxNoXUwIVsMMCibAqJWDMMMCSfpGSd3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Register bpf_declare_oom_kfuncs on BPF_PROG_TYPE_TRACING with a
filter restricted to the btf_trace_psi_avgs_work_tp tracepoint.

psi_avgs_work() runs in workqueue context outside oom_lock, and because
bpf_out_of_memory() is KF_SLEEPABLE, tracepoint programs invoke it
asynchronously via a sleepable callback (such as bpf_task_work
or bpf_wq), avoiding any deadlock on oom_lock or avgs_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Registered directly on BPF_PROG_TYPE_TRACING with a tracing-only
  filter checking BPF_TRACE_RAW_TP and !prog->aux->dst_prog.
- Guarded with CONFIG_PSI && CONFIG_BPF_EVENTS and updated to
  btf_trace_psi_avgs_work_tp.

v3: https://lore.kernel.org/all/20260127024421.494929-16-roman.gushchin@linux.dev/

 mm/oom_kill.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 9b5df00f98ab..21b88332a46a 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1420,6 +1420,32 @@ static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
 	.set		= &bpf_declare_oom_kfuncs,
 };
 
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+BTF_ID_LIST_SINGLE(bpf_oom_trace_ids, typedef, btf_trace_psi_avgs_work_tp)
+
+static int bpf_declare_oom_tracing_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_declare_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (prog->type == BPF_PROG_TYPE_TRACING &&
+	    prog->expected_attach_type == BPF_TRACE_RAW_TP &&
+	    !prog->aux->dst_prog &&
+	    bpf_oom_trace_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_oom_trace_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_declare_oom_tracing_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+	.filter		= bpf_declare_oom_tracing_filter,
+};
+#endif /* CONFIG_PSI && CONFIG_BPF_EVENTS */
+
 static int __init bpf_oom_init(void)
 {
 	int err;
@@ -1438,6 +1464,15 @@ static int __init bpf_oom_init(void)
 		return err;
 	}
 
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING,
+					&bpf_declare_oom_tracing_kfunc_set);
+	if (err) {
+		pr_warn("error while registering tracing bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+#endif
+
 	return 0;
 }
 late_initcall(bpf_oom_init);
-- 
2.56.1.911.g883d8bcb20-goog


