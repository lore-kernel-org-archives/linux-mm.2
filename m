Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B996606A681
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EBOtFTmm
Received: by kanga.kvack.org (Postfix)
	id 73C1E6B05B1; Wed,  2 Dec 2026 16:04:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EC766B05B2; Wed,  2 Dec 2026 16:04:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B4496B05B3; Wed,  2 Dec 2026 16:04:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1ED5C6B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7CFB0404A5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:23 +0000 (UTC)
X-FDA: 85500271206.23.3940629
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf14.hostedemail.com (Postfix) with ESMTP id AD00A100011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:21 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EBOtFTmm;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 31IcQawcKCIUkpj0mxwpxxpun.lxvurw36-vvt4jlt.x0p@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=31IcQawcKCIUkpj0mxwpxxpun.lxvurw36-vvt4jlt.x0p@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245461;
	b=tGddmwMnB88ZTxkhBy09jrTQ9Iw9oMtjXdmoqc7jwEvM7cM6Qi4OgfQjUslsOkpPNEIas8
	Mg9uW6NB5qyQE26/tSFdW4j2vSexnNMf5kzke/GX/zB/FLvaUy5f7hcNYhFawgzpRqvr7R
	DZVXE2rZ47aGkoKn/SkwX96mx3+rGrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
	b=5cavedFrn54urkMnP24lpPX6p3Etl2p/xYZ2m68fEg6HOA0MfDeZJ3ohVcJpZJmmQOSnmp
	dnfDbYDVk9PXMTeUTDZPWGpY2OC7hWSpkSkFufH02fXgb0/dit6x+l/3OlVvwprl1/idh0
	9cVcas81C17D9P0s7QHS3x7WfY2lTFI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EBOtFTmm;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 31IcQawcKCIUkpj0mxwpxxpun.lxvurw36-vvt4jlt.x0p@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=31IcQawcKCIUkpj0mxwpxxpun.lxvurw36-vvt4jlt.x0p@flex--bgardon.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso16150251b6e.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245461; x=1796850261; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
        b=EBOtFTmmBkAN/I+kkh0Za5+6W1cv/J2+56vCO5StaHN0hZAVFPyke4OWd8QdNI5vao
         heHP8VTu+7eT5A17/S8e9dNDuL6VaBDqfUwEMOYc7dyGFNG9pqXq+hACaoeSzHYz3+aH
         jBfUeYe+AAYafxxCpnM94Hh5KdKMdGlXTIxQwSLSmdGVlJBXiUW+zrKu++HCUIQsVwXp
         KHhzbcNN4USc+DvMJ0hA1moCk8chGyaoP0gaHKXLM2+b56rblNi2bosvSbZQzJAqk5+N
         AJmVe98wQ5/dpQZkRpj5yAFI9AeXZbmzFRrN8kZvTFC7LrGckKhjtDLGwAlQxplRsXeC
         wS5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245461; x=1796850261;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
        b=wTw0mVTmPhWMyR+WXYXxMEBTs8y1aT4/DvHrF291i6bVSlPIbSkC8dw8cU6/O0F8/I
         2XfQkGt8JMdVZJ2QB15NNZMmUHzv9wEYaDNhlm0Hex2yRexCl4AWTu8W8DqCFl7Dr+BS
         2KggiOSAL+C27jWjljyp7ZaFyHTvCnVIXsuh4e06xhUqdYPstSy6aZ2cVWWv4lw6mrIA
         uZfUWxf0OukbYIg5GFPFdAnEnwOyqucYGLS7TXZWDbaBSh2CS1GT32vs3F1gesWWiq/0
         iNg8UHJKUU4oFm0lekasH87Mb1tM9jU3uu/oZ4m3vcKO+QKaCmrF+DREz808FQ+0ld8/
         NcFQ==
X-Forwarded-Encrypted: i=1; AL+hErEHr8fFfDT+0m0j0/No2nW3hrOn2INBZ9RwxtbWXGLXGBuaAVebEeMfD1afvFUXAYKLRl3CciyPMg==@kvack.org
X-Gm-Message-State: APuU4Z9M35a5JSUPsgzjiHPLaZNQBVNfUONtOxdXOQnT7rxBtL0S6lpj
	MbKEp9E4E4P1IfVuXuJP5esT+LXnaxPR/v1YS6uxBwbLBnphOA4AEM8T1vQezznIFw9hITFhs8V
	2p/aUaR1Ajw==
X-Received: from jagd4-n2.prod.google.com ([2002:a05:6639:4:20b0:61c:bc1d:7f6c])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:244e:b0:4f5:aa1c:d934
 with SMTP id 5614622812f47-57a0a71998fmr47771334b6e.38.1796245460319; Wed, 02
 Dec 2026 13:04:20 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:51 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-2-bgardon@google.com>
Subject: [PATCH bpf-next v4 01/17] bpf: mark struct oom_control's memcg field
 as TRUSTED_OR_NULL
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
	Ben Gardon <bgardon@google.com>, John Fastabend <john.fastabend@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: yrcy855ymjz5r3od1pknmwfpgkjifajr
X-Rspamd-Queue-Id: AD00A100011
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796245461-186545
X-HE-Meta: U2FsdGVkX18ZCUEPrt9zw7PJe14C6ctwwEKWm6sk+rI9PppHjpVj7Yi3Az9ZV2MTN5pC6RWr1IqVSbyBwPaH3Ke32iLHkQ9EHKbHPG9MsSWvzm34xhIYbWCu8eroKOlyB1Vp2APED02jU6ZK9iTashuwgJ5WkS+y7o4xVJqOkJVBY9oraXkK2/2hGwSP16pEO+TESEOI4IFnYlioddBG4ut5iyYykQ5N/nzupg1nDc6tJJeB0wuszpLbdFPDIyBsscjxaE18jqYIaeoBFB6Ame5+DKUPqjnJzWMOtnkl6zSu6BkHSZzGPL5rQze/nqpVvyZg4Avr9NbNEbLdQCS/NpHoaPGZd7i8bC0GbYp2sQODATiMSt/un7n4IfY/G/fVj9OQLzAs+wJM43nU17sBa1+QmXG8uO25qQMGNXUSsZnwNL1bTqisH4Y+S0wneB+yJrtMQjAs8ZuWhuQ94J1bv5bquNPHnIXsMwAtB2X0bG3kHuGz0L4tiArv5wcWbMTXQZt8iBsmpmzJfJUtXrGNELyNxckKozB+5bSyck02e/K0cqqMt36wjlRcuy/mjKAbwoLeYEH730ihrbNoKyIyV5YNxD8GSZLpyKGhCsDFnQSNPenmPhpvO5ahTKGHnqaC4FDpNM37o6wShJ7iopjlt0BincSqecs8nm2DUvBCM8vvG+VRqiuF3LhYWSjrirWqIQB69W0+hJp/LCUPGf2Jpx0NJFh3PIOTgBb8diHMaAMCOIOm0yVatBwHcNEup5wA6Ve3ihyWPByj5Yk2pzntGiaZYBb2xwuWUp/gPnXae4RSHJBM4YzleEIX1JI2fSyp3x9GM3e1iItO/KG02ctvj/GkJ1uR0t8urQKRNoLMGSiL7hfzgfaFzita/W5szVZdX7d/YpE25hsMVlx9ikNLGr8YdqLlGkbtCCrIbErw4J9N+YZZ7eIa+aG2Pe0/yIzFWsHuhWSaTMsUELiEdDz
 pgHHo3jS
 n0fPojrsKuEpk/qYR8oqJqZHLxz1Sv5BiC13Jj+nnDA/03WvI7kvBuBIEFMrLhJlSc4fAtDU1/KYvd/CwdxenW6r3WEazNOU795gckg4uK8PPwxG23nrYKjoly9gWWWPZXHF2z3iDpptiYQIO4MTi3Q4l8ZlAJXXeMt/YkMI1CU9UNOeMCfvlZS8eBg4Seu0K3NxTTX3YyG7QaElfAc9EJvYCIixCx+WxWsC5pIM3cYa7crvDpfOflSu+0KBOpCZ2XPG47iZsTFWKQ6RezkOR5lRRio7dsRIekuyY8/QQX6wbblPd2iTK/J1QeF65m9iDu8VlPPoL5w88GEhZXcOmeIZfJclzBu4olC59nJK2a4kgsB2UGpKxby3iPOH0pDy6Oh6IEGSIdV69I9jjx/HsT74Hyuw/2poySXuo0dDsTLMBcEy9QG3zWD+WJyNE5SKbw9EM4iLpDzyUQp6/IuekOYietriVBVKkzvhi50Dmpo46X1piIrGnPpkmX2kZQkFWrwsvyrK7aIxVTqjhdeBTo98Vza3XC+5GFef43MM/BgYmmO0+wdn+Eb+7ooCBAmDX54d8TSGpdCnfT8AiYSmSJMpImHmgIoURPIpyzqqIzA26FY2B8HeaL/H3vgWwSS/6j7zGBH/QXw4evt8eRrLqgdGiuJ3P2yMlBkiqXBDV2zKcO14ivSylppGD2dJAvbeazW4Boc2qLH46GSKzcxvNQ7QLtcWqAEmMP2qtH3cg9sSmwAgbXHLqTAiUZaifRNkA8yDEhqlswJTrAv+kruF8WJsXQdh6spW+ms3N86NpHE0bhSUM4baZn3NJ+ejqisVEqT+r+pSHgl2N40RlIvVdCYoeUKIuqNcHHtILii/Bm5W12itu/v8NTfTvdN9wqCzz5qEbk86cEcCm3mKAX84keglMO6Q9bziRBXCETRGbabS7ax+Lcu3yjbbPxYyytzgcuLor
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

 kernel/bpf/verifier.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 8021afe783b6..6e7c5a7b2018 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6978,6 +6978,10 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control) {
+	struct mem_cgroup *memcg;
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -7025,6 +7029,7 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct dentry));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct linux_binprm));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control));
 
 	return btf_nested_type_is_trusted(&env->log, reg, field_name, btf_id,
 					  "__safe_trusted_or_null");
-- 
2.56.1.911.g883d8bcb20-goog


