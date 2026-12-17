Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FE25606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NbeIOFuC
Received: by kanga.kvack.org (Postfix)
	id DC5486B062D; Thu, 17 Dec 2026 18:33:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4E7B6B062F; Thu, 17 Dec 2026 18:33:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3E366B0630; Thu, 17 Dec 2026 18:33:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2BA396B062D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:00 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8CBB3140512
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:59 +0000 (UTC)
X-FDA: 85555077678.10.F414A4E
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by imf30.hostedemail.com (Postfix) with ESMTP id C64E98000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:57 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NbeIOFuC;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3KHEkawcKCPsejdugrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--bgardon.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3KHEkawcKCPsejdugrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550377;
	b=5jQ1JISZfHfpynmVNyCft4yZn4f/SLnIjCBJemxdoWWWrsLhtvVTUAzHj+J0VHNhpq0Kmi
	r/faI+CGGPFz5ySdEse0HvSkmbqYh4e0eWaHC6Y6Frt2YZypK3JyS0BEWDewt71WyMQM24
	iOb+O1sekVFh27xW7y/OLr+XY/4EVMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550377;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gv1h9v+zbCO7pg9QzNEDkUAfHEzqbN7fhJ1fposjOnE=;
	b=YPDNnhqqNxxTDXjjxVdwKc5+3ZqXt3oPWwv8La4FLs94buEqwmBa19PJguM+vMJkyVkvxZ
	z/6tsKBmtr4PxMatQYHVo+UY+bm4t8XyGa0kRKbZl6smmqgt+y76yg8CPMxeNfkTMYCpNE
	fh/zjPSobmPp3KO+8se+cABUEnjY6pI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NbeIOFuC;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3KHEkawcKCPsejdugrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--bgardon.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3KHEkawcKCPsejdugrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--bgardon.bounces.google.com
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so1583065fac.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550377; x=1798155177; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gv1h9v+zbCO7pg9QzNEDkUAfHEzqbN7fhJ1fposjOnE=;
        b=NbeIOFuCKIdJtUUXVKchsOGQ4HE5HxZdFM7SduyXOs4lGsdsKl2h34zSjBTOLCHMeL
         f+BFeLKjK7VuLqGTGJ8WCrnsNs1iDC4ezJgDdrIiRHeQIu85R2ARE4TkrTK2RC8ef/jg
         aTfkWOL1ZNqtT6TJC7dSSOPbFs/pDhXGPf/j+3TPU1N++j/4fXgaT0DsyPZw7CIq+pJv
         l5/OFHGl2VxlXSgKBKRoXN9+V6pPzglyMTeTfAG9jhwVS0AFWhpbvdQ/fLGmfx+fo8AH
         0GiOaVbNC/j2uFr4Z4jnOOrubwULDCh5jkPPbyD4UwXh/O8ANE+rDU08ZjqoOsUCfn9x
         tKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550377; x=1798155177;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gv1h9v+zbCO7pg9QzNEDkUAfHEzqbN7fhJ1fposjOnE=;
        b=xygUO+kgyQmtsCZhnTwIwUDZD/8+47Kb8YFrYJk+Y6GiBqiBd2Oze1XT2nmEowYwtt
         cjiqyw2UiJwx/krSdHGMmTOh8G7hXr6zF1i3uGZnO9AEmMnLxHjScxiV9OC33G3YVkfC
         Y5ibPjUdsEyCNnduZ+AKg4Ync6STW+f57/SiEzA3pn/d7YPIM25mx+X0wlbJn3Rf+FWq
         DbC2dnmrTFLOQOuwWAgkhe/Jk7L6wyXYh0587pjmeYGjI5oNeZiILfiuMkGDFd5E5HiJ
         S/Nqe17ZJMfmKOlQGXs8PDnKbaYsC5jjurHynWCOaNy77ITrZr7TTeuXWWZ8k5rjO6uJ
         Kf8A==
X-Forwarded-Encrypted: i=1; AL+hErE6XnVxp4pTwmfbClQGpPhXd1v+pBUeC76DC8Miphz3leA8ivoXG+k7qjT76kHxxppjwWdGM8T/yw==@kvack.org
X-Gm-Message-State: AB4q+uHn5c2UpJFI44PhrQ8mRzTVkQBG1ELNYxROiuTpEoD9TuDjGs3k
	57i/f0FOxhZGHnYk8umE/5w0+nrWArgnlAB7BWSlI5/fM68+aZxm0JghP5u1XkgQ0xZ5nc7Ohns
	nYeL/FitrOg==
X-Received: from ioms15.prod.google.com ([2002:a5d:928f:0:b0:9eb:7456:2e0d])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c3c8:b0:532:d9f5:1de6
 with SMTP id 5614622812f47-5827296a73emr2715894b6e.65.1797550376583; Thu, 17
 Dec 2026 15:32:56 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:57 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <194f9f6395ce9543e504daeed8269fa296d6d493.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 28/36] mm, bpf: allow calling bpf_out_of_memory()
 from a PSI tracepoint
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
X-Rspamd-Queue-Id: C64E98000C
X-Stat-Signature: apqmh1ryyigkerqpeszz1hunepb6s46o
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797550377-553038
X-HE-Meta: U2FsdGVkX182v92aUHIJ8QDtQscrJ354P2prmx/TRFaLphJA+gs22AYDxFJTnw/JPhgrR0HGkAaVtoEDx6G0rGkl1HXUKsysij6xOAS0oD4yT0i1s6bpnSZE0ggS64dTRyvMeg0qvVsNduxbjUXvyJHz99r+Dv5r3x+oueH+4m+i1RwhbLu0tm+DlRkCgc/kRO9w5JiLn/CWT0QQMqV45Loofg2st+HFSSAH5RSI45imULO9YnhRHXiKnEWTUVi3HYTmJ+7DqO74FYvkW1WjxGRLwZU5VgKDs8mTQEBwNqZmGFFTH5XZ4oMyN3BFDRrIfSvRL2fA3oXbmogA5yiT/5BrIdC1gNgOu9zKIhRBM1b4Wxt75ZjezgOD3IdlBKYs7QdsPLqZAYyeTF7p9SmiG0SbQDdr2nbXUKtPRmCYHTwDFDp3801/NJVx4i/y6xWMufBcECGeRaaI9d18PSxHYXqIN0yPWFaWT+NMnsVNlp8B9poAmXi7ZLeX8Kby5ZcN7IQmkwbxL/eeGD9GAF4XXhkAuYcvEZKxhlnQTxnR1iZL7V1JPNCeCqWo2h7/yxj/6vCDlgOwwYtMSKslrowA4sY2Cqt4urPNLOA0g+1l8iHrkWKKpIASM3/GeuMtzD1hJredSH/H0Myeve11ujXfuQ5TPQb0BVH3NC+hVYB1Tw+YWZH+5PxQYRGN5MFVEKOwmPiCBgiwG3CPx2ih/s2my19BG/kowNs4BUDzLkh00tKhI8xXb1Apj6JuNtRmgX9ajOyo1ON+4W4OVmv+qoGy4x4nHp9+wX56a60feyFJGaZb3xLkaGXlGA4oz3cdLfM+pPi/WFMabRss5LGlbxIcj2vJ/rWT/A8AvrKaWNdDv4Dk69SoxSpLH+KI54Lzu7bqglL9C1CI70JLiiE6hVc804Nmf7rPgOb+7isuiouqQOOewaHVRdTRnsYwmRpbaAoyJuIPkicNViaNm0KI5id
 zXTCfJWR
 JozluO36sXvDkCfcLo88q8r1plSssUNVYYXTDqFJYafQ3kRJzy1nJdS4fHNeJdBalDicXNrGLIVrINhS47vuGFLiaLC2QxOAFCArhaSA40QjEke0WPOdbVu7MVPh3DsA00i2Fcm3J1WRxrAw/cc7J0hQmmSkXZO4J0Etx6lToblG16rPSRU5FPdvCNSesHwrFIH6LmH2l6MerXrn8PGuD7zB6RWRZkejS71QJc37lC0HfFE5dys8+wrUsKsGi12ebrd2uYS6XFly3Uf4LSRLoPb3iYeUdQ3Htw+kQAxQ/f9rbfleSQazKYnFw74b7MsoKxQy1dxqhSyKP++arg4fhZ3prycm2oIGR1OYDAuKgFJvXaV9wj1dWLS97R8jZPovBLEfu1yM78AhkFHpdnrnlaVH7/xIJcKlHIoul9WEzKqKhbh1qGeSv7F9PP1HCHoPL9X/nATFsl9Si+YTrMWxiFrWmR9XFZUrJtj2aIIea2SFLE1ZEiR2gAI+wbzcf3+fVeGB4KOA7r8B4s6tNSQtXj9mCiFQAauDnXpG3Ur20ZWRHz3un3si8QD9YocyvMm+mR/75CRHNMtQNM6+PeVovWdkCSR0SXALezn4cTgD6LmL1XhkZDgCoRqaJ+JS8Fa1v4f/eMeC9iypyhro1J3SJ6NCR3kW/5jWIjYoqpbqs97M3OJTCnZ/w93ESrlE4vPGyXQ8YyJ5c6PQSyxCCAe8gLIR7W4b0I7gw9lJtygGSFzoDd8ghKwsZCqIAhSAkHKF0ldT63ZzBSYcwc7o6vvz1HEsxH7pI7VgXHExQRoHt/Z/SfnCCsw2dEM7lTD7jNDrcBAomErZ47IzWQ40fyjXMG7yOUPvAJ4LGxSChmaDqYRA6PNQUf7GNpC8WbkQVoWoGKSJCEoFFm9gPFm9csIZkHOkGQBTNhEgbISKFiJR63NYP7sA=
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
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Registered directly on BPF_PROG_TYPE_TRACING with a tracing-only
  filter checking BPF_TRACE_RAW_TP and !prog->aux->dst_prog.
- Guarded with CONFIG_PSI && CONFIG_BPF_EVENTS and updated to
  btf_trace_psi_avgs_work_tp.

v3: https://lore.kernel.org/all/20260127024421.494929-16-roman.gushchin@linux.dev/
---
 mm/oom_kill.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 70e6e56bb2fa..90d6dc7dfa0b 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1450,6 +1450,35 @@ static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
 	.filter		= bpf_declare_oom_syscall_filter,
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
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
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
@@ -1468,6 +1497,15 @@ static int __init bpf_oom_init(void)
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
2.98.0.rc1.299.g237ac43ce3-goog


