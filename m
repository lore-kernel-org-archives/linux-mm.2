Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D40D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=My5mpKEW
Received: by kanga.kvack.org (Postfix)
	id 0A56B6B0625; Thu, 17 Dec 2026 18:32:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 036016B0628; Thu, 17 Dec 2026 18:32:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEB476B062C; Thu, 17 Dec 2026 18:32:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AE8116B0625
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:57 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 30F3BC04F8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:57 +0000 (UTC)
X-FDA: 85555077594.21.EDCF49C
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6A5C840006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:55 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=My5mpKEW;
	spf=pass (imf27.hostedemail.com: domain of 3JnEkawcKCPkchbsepohpphmf.dpnmjovy-nnlwbdl.psh@flex--bgardon.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3JnEkawcKCPkchbsepohpphmf.dpnmjovy-nnlwbdl.psh@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550375;
	b=t8WIQWnA5WE6HveAeE1WLTaV7bR9K0mrRIEJ85IW1jA/bVx3CEwJsyQlAO0/fJY5za3AMp
	27aXbC314thvlCgPXOwG7Q/gReontThnmYGazOHNhNZ8zEDkA8U6jTXvXPKFHRcp5r13kL
	ON7xMuvgk68Ty2xeVDdqDXytn1L4NXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
	b=gvcpZup+cpWLmHjlEfoB4KDXiEvu6oqLMPLmQq4FfK+lDjppS3EUgjVdq06pFOOOgBS1+a
	nVBV621Nd4g3F8s5/bM1LtPnIfGCyxT4oOigRvNZeEqNF/PGMKgTOozzxgQrrDL9xpP5hG
	KS/PIKU2MWaZaaVuwd+uuUX9jAGkScc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=My5mpKEW;
	spf=pass (imf27.hostedemail.com: domain of 3JnEkawcKCPkchbsepohpphmf.dpnmjovy-nnlwbdl.psh@flex--bgardon.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3JnEkawcKCPkchbsepohpphmf.dpnmjovy-nnlwbdl.psh@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-721c2283991so1137491eaf.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550374; x=1798155174; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
        b=My5mpKEWb5daFzpkg3fyHOVQHeoYJZn9+rHTMEsb/cM2UwiTBGI9yj73TojePHcHX/
         SsWgfyyz4EEqx8MpYW183oQMTMhfksvftzslPuA/S5TKw3hAnPu5lsJqoQY6FjJmUxlV
         G/186wiPDxUxmg8Q0Qn9beAFfIy9maLWgyUOBo+zF+XaeR3y8qLcYkAhLLkAtDxEPeHB
         1+pATxCWW/e9IRpmqxhwen4xrNFhkerOrYYaiOXQHfW/XnIKXidRCX8SK86z6nrxJe6v
         wg1NnhGsohPRoxwlSaDJyIqab2Met7+A4KuixM3P6qZizHYzk01BL/SylZ4qSbC5Np0u
         JMdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550374; x=1798155174;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
        b=Ndbl2fowbBSRD5gEVmQJAgmntomT6jqkh2mT1a5k/wkoD4Ojw7gtqrGxvpJCM9KMIS
         /muLmMnwe5IBy/yTrCaNdg//qH7ADSbKJdmZDbySDGNBmQnjp2CZV4hFTAE5f5TSqLTV
         P+bYObc8cNXVmbmog3JR1yDorYZRziUSR4OEcleuypyQwR7sPpzxlczrEh16xMTd2D4O
         vOzm6mGN8hyGJOf/uiX5afSLGiMggXn1+10XZfdLnW6Ce1FU3hG+Tw90eOhZ6f0AmWCQ
         +yIfMEaJKxvhQAgrGL0NSVr/KAWT4sGMa8PBWxHRC+esqA0V+ZPfo9MVxJjZzliZZI9B
         +lsg==
X-Forwarded-Encrypted: i=1; AL+hErH/NnWE7dO8MGfJgoTJlHjAt9tTLB0fFuT8qIM6KO9oHjYGEZcfsTZRN/QAPP1WAbHhFwFowckqGg==@kvack.org
X-Gm-Message-State: AB4q+uFINLUNPMMYSOqPJh+XVMSyPh22aoXyDZEw1GwoCnS04OP8A4dM
	8XgP3QevB2Ab6df2VoIzhmgEmWetMjNkyUGcF6/WT9oWtTBvsf/AmDCjlml9sJ7Nvt5bwT+IB5I
	/y45iJNxwfQ==
X-Received: from iopp11.prod.google.com ([2002:a05:6602:a1eb:b0:9eb:6433:315])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c85:b0:71e:183:4d37
 with SMTP id 006d021491bc7-725cd414dffmr2486384eaf.2.1797550374152; Thu, 17
 Dec 2026 15:32:54 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:55 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <f7267acfaf71a5dd4b844cfb901e908b5333ddae.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 26/36] sched/psi: add cgroup_id field to psi_group structure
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
X-Rspamd-Queue-Id: 6A5C840006
X-Rspam-User:
X-Stat-Signature: x6dq7gu3em3uopgg5k9j9nn5n9rkm6m6
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550375-492189
X-HE-Meta: U2FsdGVkX18rDMb8PXbFqbzimdFeB7ec5IRjIedM1lRlqTDCLlSXqco5y0KK9hEwFyAT9nyIIhqbKpLOeBG/JQIsvBxE/h9/XWM+TgbjQCDYOMZ9Io7jMjAECkY4RQ69xPJGnaIpD2y5fxtc2f8QSLudtRJ/e7Pr4UNqm5VM5sU6hkUQuFxJjzP8iG+XyECNynS4w7hFyqgeRWNe7Xl51OuIANvmXnvCvUsAPm3sLz4nrCPldYKjQlRUcVeEWnAC/o5Y91t9fL/4kO9UwPyzqIbMNdWDMGK4bqCOTqloM9tr4bAWyRLBHdPjeJxMxvmHiK5c1UBXnfYbysNPfz2Qkqy7WItrDQIhbQMLdplT3evAFCgjFU5FPZrpTj88qTICiNPOZD4HtnxgOs6QNMWtru00sSDMfLBnDdmKkV22p+pKSip4yyYG/1nEckKD+QKGW2wp1+BNNJ9EeHf391B0bIdTTqOEd+SlM1oje+4JRZV2T1BQDB9E44JgKSPrIRLa11+VX/NlMjSNAdSrs9o1PoLFJD5Sg1nU1YJu8GxS2TiI2p3NNxKEOv278URBrTvkhEC7FhveBHRrA0fyqazxujuh92Gn4P2Bpui/5FwbT/3K9d3fBGicWYjtryA8rrnV2FdGbek8z/dreOzZ+qZSY204biUOtv1DQEAH7TbBufBOuIRyRpMaiHF8aL8tCHO9MKLudOl2OorI/0A3ZCNsbdZlOzwM+l7u1Dyid+S0b/TbdfzwkXnNWoCAMn8dpZnPXjXFMD4T8mX4jzV0IiKrRVgPfj6JSs2UjRV4vLF3KhZoBgxoyudFgmICIu/CvYV96mSy6S3wzVvIWhEjAl8es7R8I27KdXLAQ2zzONh7GbIBWxurWLRk91o6lPZ1glxBGX1TuxGUip2pcwET7IcSowhom33oA6STX1S/C6COrDVVCJCh3mggpVcBtvFXk6ZX98Fvkt/P2B+/Oy3+Zcq
 HyvyM9sp
 BGJqIva6h/MopcLisNv+dsofnyadHW/8g6w5Tjvlh9IGZBEkxht/EHiy54JP9tLRW74DYV1T1CX+ysZNGdE9/uDYPxJAXyscusMwD9T9cCcTQKxZy/iBtZCrgBgJjz60rBYoYDqY/z0JROPdsYy1FLG8mTgaoGQjeH+/tYCEIQuePN7Ef2r4te0Y/WSRkJB/rnK+GDR2RBF7yho2c88ZToXZSImQ0pMDyi5iyxcstVwB4AIJ69s0udr104QLAMOpLUPa7eNIDNvUgHSx9fKcbgMq1eM4W3oY1zL9MHH1mmcVg/mizUiVDFP/9RQwhubh9gGuhOqrZHiZCvMimHY9xIDVGVjs0YkIjETilj8jh2tqwcbkvn/nb1gseS4iGXlTCLh5Nq60VDmXpPLwiFJ25vbd2t8TEG7xpxEgrsUkIDIlkFcHf6rIC3pX3NTTBQaicWMwmFPO+afDOzk9MFSfuQqGUyU83MTzny7fvTAmyUt1S4Q9koLQWiyFKdrIsBYCE6bqLk2Ue/MqN6y1TbxboKVQ2bWjS+s4lp4L0x333sZBEeRd7sqX/M5CL3M2UiSoYAtwEPTF1Y0JuJNNfdBLwZ3j/1L7ffY8AyRifjcYldaZygASeNdUxDjsI9S02YKpMboCpHrIu7jYYX0Aafu1Y/OFaPbZjON1CAkVDaCQLpJnBCZQqTbpYxga8YMIa3ah8XA9ggVCDbQX6ho9jRt0DYLP5Xwkgm7uog+r1cKMQ4Ek9oIvi0FlTxJm223Yk1hDsp4EssBbov9r/XLZJ0n/6v8fnWnh19SYH68OYDGFqUFkDaBW8MA1NiVj9W8PdKSkFRlOjd2LLwcLIQ87jsx7G0kH5FooaZpAEhNcbk0uIV/9LLb4LWOnQzRuXRP9HtQsijB+LygQ2gxKS2yOsDX7PWglW5fg202umswB9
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
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Guard cgroup_id with #ifdef CONFIG_CGROUPS and note root/psi_system
  aliasing (cgroup_id == 0).

v3: https://lore.kernel.org/all/20260127024421.494929-15-roman.gushchin@linux.dev/
---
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
2.98.0.rc1.299.g237ac43ce3-goog


