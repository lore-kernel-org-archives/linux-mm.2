Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39B07606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NASo0exY
Received: by kanga.kvack.org (Postfix)
	id 604166B05B9; Wed,  2 Dec 2026 16:04:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B4586B05BA; Wed,  2 Dec 2026 16:04:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A3186B05BB; Wed,  2 Dec 2026 16:04:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 04F426B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:34 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6732F1403AB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:34 +0000 (UTC)
X-FDA: 85500271668.27.3C8D8BC
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf06.hostedemail.com (Postfix) with ESMTP id A25C4180013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:32 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NASo0exY;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 334cQawcKCJAv0uBx8708805y.w86527EH-664Fuw4.8B0@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=334cQawcKCJAv0uBx8708805y.w86527EH-664Fuw4.8B0@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245472;
	b=GIFcMrRSwKSfQUDjeAXVd8K07kmRi9fhKsoDZ8xEDfAoKyn1jvfFZ7Q85m+DEfkpvlwZAt
	h80OIh+J4oO4ZCKbAnw3W7KBDxPCu4Jh1CsoZgo15Z7lvApbeK8Yk6YejwPTTyxQyDYHzC
	DzEZZI5+BalvsT3zanX8WwungpLl8gw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245472;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
	b=oSDs5ktVqrd09ubTX6aXdrvGyoMmdJ2fme6kacoovpA3I57D69LShcIXMHCPw1au3ymVcy
	HwqopcSffYjvYcad+gIgYiRoBKU95/aJzFaz5e8OBBh+GSOQTggV9/Vk39jF5AjIxffjsb
	H7edo45FHtFzAo0h8Mf1Xt9zjPN129c=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NASo0exY;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 334cQawcKCJAv0uBx8708805y.w86527EH-664Fuw4.8B0@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=334cQawcKCJAv0uBx8708805y.w86527EH-664Fuw4.8B0@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57eb946e261so4790630b6e.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245472; x=1796850272; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
        b=NASo0exYGioSMgydAYbC1r/VhlXAI/wrql6RGynsOu6YPN/ZC+4C2xP0N65b5pc0LU
         KHXcy56hDJuUceOnr3HtEfGMmFmp4lQwUaWLRzTqBrB9t+/QfmRHxqVhdAvBeBVvJwCy
         EW7u+bYoMhVNL9/D3jx8Qn+Qqnr2IbExw+9XHTotr5RLlmW/E72uAGcMYBBI3KqRd5j0
         AUDzcbLjTcqyu5otfAicp8E6m1Xv4IBhswPQectOhCPZiCdphsEtB41TB9sElGcOApir
         ByCqMiNF220Ci/y3iOmRypGPRdLOH/rHEdKP2oobnZfoYUF7CaWey58M8fNdzOJ/fhuC
         kw9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245472; x=1796850272;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
        b=lHzsOlVvlP+zfM1fFVNc9F6iekpRV9Xk7H1IhzBzjJEL4aJr5NTT3dz6F8hLxiGCGl
         NFG2RFPnGFnp0USmNad3DrLSxfiJ4hnG4ESJhNczHwwuSxY4StZpS6IG6jHv/h+w8iWx
         cRATUCcWfWNct4BHNHlVWef98B8DMa1Wv6qp7FD+tHJKJ265TkkUovTYICwbdkW//Rr8
         jgXgAnzxTtZYegbkk1FME7GL/KvqG3zzGc8quNsvU3ufzkvaFQpG734epZ1XWAa2hufz
         sj7LqPyY5Q9LUkHxEHmy6r5gbZsUMbDdh0G3gygy24sXBrUirA0Gz95FlrlMIdlApcCt
         3mNg==
X-Forwarded-Encrypted: i=1; AL+hErHQegj2WU2Si4Af1tUNmOYMzI9Qbv1B8akAh5VaAjq4KlAX84iGl2Fyxe9g1X5EU5mAfprDeP/ZjQ==@kvack.org
X-Gm-Message-State: APuU4Z8zbTdadrknd6NEW/Atlkw5DjF6paw+q05fhgf5c6CPjvh6giGa
	oeDaD8RZFF2u0VrEkPfN+6vNHOhTeko7U9zXkhULwmzv8TzoEIpxWf3wpFS74O/TgrZO8W2JKAq
	B8Ahr6ecRlA==
X-Received: from oifn11-n2.prod.google.com ([2002:a05:6808:884b:20b0:567:f1d2:6cb9])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f50:b0:574:9463:551d
 with SMTP id 5614622812f47-57a0c1a707amr47586315b6e.45.1796245471108; Wed, 02
 Dec 2026 13:04:31 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:57 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-8-bgardon@google.com>
Subject: [PATCH bpf-next v4 07/17] sched/psi: add cgroup_id field to psi_group structure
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
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: sg5qzgq7otiubou6xu6gygmwxxbiqr5z
X-Rspamd-Queue-Id: A25C4180013
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796245472-139992
X-HE-Meta: U2FsdGVkX18cJ1l6Ns4qHRU8x+nthB57is8uzLJFwmRHsB1fzmBJHV9UAb1XR8zNqKlmdOVe4BkTfsvrxIHv/ubP6waQv/aVhxb1EGVQbE9rmVPwWDXce5OQ50hy+ck1Hy8qZqy7lPTOJZUSoBNw3dELLkgt3u+1X+llAwWZb+ej3h+49jsmzX8dCfD+NxDwcJWAtyOjYrG1k2aXEPKl2qClZn39wrsxsK286AWtYTO0Ye597sm8uzOTf+Pa0lcs4kfHok5JggRkdSDp0ggYT/u/IzOLkIM22phBni7p2xUxqVh6GaBWXs07Cl0QRcjbOJGCLrDmEmIU9u8QSqRHz/4updJ1EgKmQE1mJxfGoudZWxhzs+JgkV/CXMoPRHwE0XTvyr0gqP0yu06NgYqUAgJrTOjerGl4uESq4UsihGhnsq85Qx2HxBsfvx+KXKPJZy9C+sk8P4oBjuQcN9kvWT/KSAfJ9IYZnrZ9T+Ex2ZM9ZEgUQQpzfSbgCAqzX5JihCd0lh/HpydyN5dvBg0I66VaCMmuDExqx3MU+ZmuFZfyaFVmDfWL5zpuLGJxHGcXmyxbb157jyZOHshZpgaSZCLuCjqO5y5rJZLyAhfa5S5TWEouOOpiwPuxsVu200hvsIxZeHoGam5d8sLeSUjFmOL7BaGl4gPKyVKC+Dnv3OmrIsBA2D7ZBX8PxbQuhI6fpalk3mxwwuraxeH/LVIAaqsilDdOH2bRnY1/dOphcxCon7onDIWQRB77+UICJTqpBkYXbmdhAxmJrMfX1KgCZz+NlsuPJTIY5KqhRkJzJXvKrfqUSv1PuqOXNDWxdycxyv4VRieQxUIZ7MizI18Hu8Jw1vR0gdRl7dje0Vb3Njii607kWPodPP71FEsU8aNFzRIO7P8N3BPfPdtFF5B6kmkszem8ey0FtyAQEB+E7sbaQLyM6x3gRNUJEqfQDqnoyoWA93X8+pMWskBqFEy
 8nGFGPlu
 G3+xjuA4sEx+xef+idrbbxME9W5vot+xuO1dUBvDoMhk12V1+cS8dJabBjYb+oYvjaBIQLACffMTjF9BKanIBDyonS2Whp19b9917Zmo7mFqMSjd5eEHobGiLIo1libXoqSuCvgmgL3cZuR0mUIwTK+5lAv4PoL0Z14XVzj7/GBPoonU7+niVMu15cmT5ip8GG5VhDzN9S/vkyZKZ7wMKbYurUj2v/VrPWtfKrXI+Z8INpSbCS+iepuB/FLWCuYgCGXY8bdGvNEIcN+QvvYfmyii1ezp7rgA7/irGz++8NY4Miv2O7Dv3coXt3bVfZlJQ8zxMeRgfcyL0vOTcri98J+W7NUShgXEOdWZ9/aVSxXRJZ6SRF7POWPyyndeBDMuLSTnOwlE2WFuZxMOgPkyPy82CgIN0khpC9L4SF5Emt6Z/BCBrnasCEej6SJgqDLP8R6tgdnyJU2K+h74OI/PksqotcabTwghcs0oBtk786HZrr8Yy/jR0SqAhLGPvGBXbtFQF4POF36y/B68mEFT9duozQZuXDLo/YAKl7DML52JgYx0qz5TP3VOlOyRfdK8CX/g4fdCFrfnkHlVyl/pj3o+YDZy5C4qHHVnSVxeLwQVio3R9Xv4qMAM4zB2XydLvgzkqdZ6YJ18+YgNo+81V2KRbvDKF+IU6hrzWmqFS6Yq0ptlXbokgDHh8jOnT2BAaBZycva71P6OOceQFrYbFp9S8+D89gQ2FXSvvuT1mn4y1sJklUAnWyp6HjMHh20FpVYtfsU3XFiX86LIew5lSD0mIje8MrBzDTk3xZZmDvahOJeoGHJKrCQkCfgWO8R86M4+viFpgBaIJHPDpAHodzOhNDIV78saQP5rLBOGeUHXekZFd8Y5U4uqhCs6pSXrKawk5p6nxOrzr2SgvX4Gi6z4ENzzLE55DVPVQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Allow a BPF program attached to a PSI tracepoint to identify the associated
memory cgroup, store cgroup_id inside struct psi_group.

Note that the root cgroup aliases psi_system and keeps cgroup_id == 0.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Guard cgroup_id with #ifdef CONFIG_CGROUPS and note root/psi_system
  aliasing (cgroup_id == 0).

v3: https://lore.kernel.org/all/20260127024421.494929-15-roman.gushchin@linux.dev/

 include/linux/psi_types.h | 6 ++++++
 kernel/sched/psi.c        | 1 +
 2 files changed, 7 insertions(+)

diff --git a/include/linux/psi_types.h b/include/linux/psi_types.h
index dd10c22299ab..597f6fabf688 100644
--- a/include/linux/psi_types.h
+++ b/include/linux/psi_types.h
@@ -159,6 +159,12 @@ struct psi_trigger {
 
 struct psi_group {
 	struct psi_group *parent;
+
+#ifdef CONFIG_CGROUPS
+	/* Cgroup id for non-root cgroups; 0 for root (aliases psi_system) */
+	u64 cgroup_id;
+#endif
+
 	bool enabled;
 
 	/* Protects data used by the aggregator */
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index d89c40902492..571266028a50 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -1119,6 +1119,7 @@ int psi_cgroup_alloc(struct cgroup *cgroup)
 	if (!cgroup->psi)
 		return -ENOMEM;
 
+	cgroup->psi->cgroup_id = cgroup_id(cgroup);
 	cgroup->psi->pcpu = alloc_percpu(struct psi_group_cpu);
 	if (!cgroup->psi->pcpu) {
 		kfree(cgroup->psi);
-- 
2.56.1.911.g883d8bcb20-goog


