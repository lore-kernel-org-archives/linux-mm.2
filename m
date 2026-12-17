Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 917C4606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ilAwiA11
Received: by kanga.kvack.org (Postfix)
	id 8BB9C6B0605; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86E7B6B0609; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 698B96B0605; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1D6AB6B0606
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 321A4C04F6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:25 +0000 (UTC)
X-FDA: 85555076250.04.AF0710C
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf25.hostedemail.com (Postfix) with ESMTP id 63237A0005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:23 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ilAwiA11;
	spf=pass (imf25.hostedemail.com: domain of 3BnEkawcKCNk6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3BnEkawcKCNk6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550343;
	b=JnhnDDufcTm2mEdN+RBkQNQp2eRnyL40zthPuZkfZV/aSNDdAQA8OtxLkn0jKoSaZLqHDf
	1Kfmv1/BUCpJeVCUPBLPA6KqB1h3uPE1UgHMgCb3/2tBsLNbpBWxpgVTqkStYrkEyzyWtY
	J2XBJtDW1pw/vI8nWmXiKy5xc40AyQc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=80YwD+wBDEWhIJzNlByCgOoZybRq/UCAkvsOpMK6pGI=;
	b=DRORKIHRUlPgcQASpZCxGYmZNtlZyJwEGbioiEecJwtbhxdiK2PctYIDg0wv8Q2nreS1x5
	lfwJLwK0twRLzgQ3xHZzcrlLWDMqviYHAQsQMqWSH27BbxUYEGHTuLmIdm5FJLU1MR5Gid
	+EkspHEZIyKTIC63FvcYkneOvMoFqpc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ilAwiA11;
	spf=pass (imf25.hostedemail.com: domain of 3BnEkawcKCNk6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3BnEkawcKCNk6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86452e0ce56so1525623a34.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550342; x=1798155142; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80YwD+wBDEWhIJzNlByCgOoZybRq/UCAkvsOpMK6pGI=;
        b=ilAwiA111br7/9EQXN7qbjK6yUTHKu9vkxRqtUqUQFgH+YfeFJpxsm8vHneZvgvCHU
         YjaMJQoZsHJ4Ss3oWeyUQFgb3+Jbm5cGgFcFQTvJmswMHwBCqYhI6VYet50rFAS8T4Y+
         7Brzdu5TANiqRbW6fnJtzxOlWdD42vC+hx0qaQH0tQirwvHMulmdLi1t4l4uMGfGVAVY
         pP/I8/1OAHqO0txq9dKrzyD2dL7ghndua4CLauDe26TAuC2uQqNunMqDu0VIOfoYW7+p
         MA0uOB/I2yI18guVGTdXlGDfiutndcX/pb1UO3qeKCSYEnqUGT0+JO+Ys4BYWwRCGWoy
         rrvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550342; x=1798155142;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80YwD+wBDEWhIJzNlByCgOoZybRq/UCAkvsOpMK6pGI=;
        b=ez/9PtdiyzeUtur6w3su3g0XYtl5A9gNykWxYnluM+MfxKtPIRF1FVVb7lDPUgaxnI
         i3LUG8V0I///RaUE9+R6wx/6Z0JKAiFvM0dVdZLKnWn9dWDZk5odKOuF1XDs4lFQ/8It
         C5L0W4qSfVGcoaHuf9hMshc3AE4SDF5YTCUog1xHsR9SSGdVm1Jr05TiVZtOPfO4nU/3
         LFBDSFB7SQMfQ9Ze82iL5lOq9xtMR9VISeekKpxNt8FpfajzE/zuseu+jcadIPtdqRM8
         p26DWUlOIuYddwmKRW0DmDtRZEgVkJcliQuQP2uHcVPO9S7vWWjK+KHbI3yfHbaUTB6g
         ayeA==
X-Forwarded-Encrypted: i=1; AL+hErGG4hd/Z9JZGaHz0yOiy3sL16cWP1XPcvdGVYKcWa14zrTy9QLE27XTLy7rU8ltmuYOcivGcCsFOQ==@kvack.org
X-Gm-Message-State: AB4q+uGWsYQ+cZUevAQXs+OmcCGPrY3kaPkhoYZHJmQs5nSVO1SLk3x9
	yZF1stJr6Nam+8QarJY7rQkB3Q6GxUCtlpKtAf2awrgQFsd+njtxSuCbxjyjcX9lt9oaObgZdY5
	bpTVIpJmpKg==
X-Received: from jabda8.prod.google.com ([2002:a05:6638:4a48:b0:624:7c64:5767])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:f05:b0:4e4:627a:e0a5
 with SMTP id 5614622812f47-582732bbd9cmr2808913b6e.40.1797550342225; Thu, 17
 Dec 2026 15:32:22 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:30 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <ebf1e0d13a0f4347e927be434ff6fac4aa492122.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 01/36] bpf: mark struct oom_control's memcg field
 as TRUSTED_OR_NULL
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 63237A0005
X-Stat-Signature: mjxz4kkckp3ghdch5bsjeazuxeqcr1gd
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550343-206915
X-HE-Meta: U2FsdGVkX19/hKrljGh8LOl2C5lyoi59JvpeS7dtY1zp99zfsN+Md4L5tJpFQhw949PfG5H0cvjHgDBpGCBHcEOoark82mzWTS96r6iGiKMilvtxPrWeEOeJTN1eCW1M/S1oD2ie0GMIhhng9aY/u6yLcMoYrWTGJzOvVxt0tbW9gzAgs3Y1v8LmcHeF7jzZjNPmTfk0iHXYC8YdFy5i7d0Fw8TO2Z1t+xaueHrG1VzT2dFlBcaARyhxj5byqNj0TTtm7inWgCKhVoStIuUg11LduhajT1GUGOeqwSdNVWJkeI4YSDGsPCZ+9pK3romwfaa07dna5ioLNsDoT2SLk63EOsrGfNF5mxW5IXTwW4UhijaOZLlm8jhAFnUUIMqnsnmP1l7ee5qNME8pBc1wMkxxaswVcEcD/zeuwVow5FQ1pzajZIIqvywk8bh6flKA6UdIHaiRDUYUxVFmXCGbXk7RrEC4ujelsaqNoZ3DfYJHfmQBZrWJmytVk67CtlCZbht4X+35PRbsuU0uvFINlONNG0jTq55IF7sSwuwgcL8a0KycZEHw3A+ybe0wiFdWmx5dIxz/ATcvq12MovJh44WHqfJtYtVyVquOn7jl8+rbUv9ebJbh+FfE8snEalclQ50ToP70PQ6k7K/JZI3Bph08UaVUIlvIn6ZMGmwx/EvDEvBSz/S343jsNbsCzZN5ov5GM/BjCiHfrvd+IFNN6lGfPHlUg6WtxZfEP/2/SYBlIQtUdOZEBR0suWvX520WEhepPmcL3XinLMSBi08D6Upg1kdvJGdJLLClxE7p1irhrc6dlZrvqt61UQVvoK8vNsZ6wwQ+v0Nz3fCyORljZ+/cUURFfoxI26NRn1t0zGK/z7L7JuRXLUSnlUzo5IwijzcS1ShAt+vvllEoH/JUGbqRNYpOxeLxJW5Pa+6aWpsAuQuPNBBOOOXkvhqlhmUEpIddbmI6xnrynebFXuD
 DUXnaEXb
 x0UDebgOHOCPfxTfCjCsftdlB3d3GAyQZp09AKbfrCoiWUkqW1kEEXSO6LC2lvq1RlU8mzUJeo/ZrtGNfWlptDNpGsX/WwapPCplHvXlsg/aZGqp0jpRJft58hrciS8a2ypghLEC1nG73j8czGQDFPg46TBYtTp6mVcp5sS5v9MbsFLm60q4lPoJd7Xa3o7RCZcga0bE58Gu/h9vURP5qLPLQIjluP47CXrCAGsIsmKtHgU76OGmBSbuzoU9laKtRoKfLCJwiRiN7+R3vcXhfguGiWBuY+CAZsTKnZzdj/csLByesOtN1yrJ5rNphWdh3aYLWwFcfppwM1keGYCqr7I3Y1q2lsZprJUywb3XUphg/lbVz6TUTnbrRaRUWb4kWa5O0TwXR+Ig+5G2RHfA4EWWgDpTxPSqCu68o3Fb9Lax2KbItHcRP7HCabcS9YY1WSjyMsNSShBRtpFuUUN5ZopUUe5z92+j85mQg99b52atwYiGqLLLEBzJZ6LR2te2CAes+4CEwXJHqi5g95GMYB6H9xznzwD12N08urpCgza23qUXkBnryTEmFaTDW01XcFIU4UBXA8BhI+MUTMOXidKMDbg3yGOtBMCfepNBf/P/vhmyqLQ38e0y67Xg3C0WSSUgVTIKqIYCZSZv58SiO0k5Oc/FGdGVxQZsL2a1Lpcx7Go5r2KRklHR4G+CbOWaHkCogkOy77O3m4zH9jmuqLQIH2/7vq5MPR1QF01XLgmjHfhn/rmauXfsynUBpLDwZiiWF1jK2Sai8KJb0absFUt4KoqflbcK+wbu+4KDMt852976gfHxYgRRurzcRx7Id08OnOVL+fgxvkhW7uNu7zhLtGwKVCoMehFc3SkZ8D3Ux1DrJ4QIX5ApCpXvV+iH7xDRyINRqcG8Sh1bJC1x19dPw56CWh8CcNhSObkh5lhoa1dC9K/k6YmDAhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Struct oom_control is used to describe the OOM context.
Its memcg field defines the scope of OOM: it's NULL for global
OOMs and a valid memcg pointer for memcg-scoped OOMs.
Teach bpf verifier to recognize it as trusted or NULL pointer.
It will provide the bpf OOM handler a trusted memcg pointer,
which for example is required for iterating the memcg's subtree.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Acked-by: Yafang Shao <laoar.shao@gmail.com>
Acked-by: Matt Bobrowski <mattbobrowski@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Fix commit message typo ("It's" -> "Its").

v3: https://lore.kernel.org/all/20260127024421.494929-6-roman.gushchin@linux.dev/
---
 kernel/bpf/verifier.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index cc2aa0391b43..81ad79307b77 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7109,6 +7109,10 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control) {
+	struct mem_cgroup *memcg;
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -7156,6 +7160,7 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct dentry));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct linux_binprm));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control));
 
 	return btf_nested_type_is_trusted(&env->log, reg, field_name, btf_id,
 					  "__safe_trusted_or_null");
-- 
2.98.0.rc1.299.g237ac43ce3-goog


