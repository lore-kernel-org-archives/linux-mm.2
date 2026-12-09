Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C39AA60A5BFE
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B2ohXYQc
Received: by kanga.kvack.org (Postfix)
	id 8BB2E6B05B7; Wed,  9 Dec 2026 13:33:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 892566B05B8; Wed,  9 Dec 2026 13:33:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75A916B05B9; Wed,  9 Dec 2026 13:33:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 485A96B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9C9E4404BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:03 +0000 (UTC)
X-FDA: 85525291446.10.3EC0B71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by imf05.hostedemail.com (Postfix) with ESMTP id D3957100014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:01 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=B2ohXYQc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 33J4ZawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=33J4ZawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841181;
	b=B17A69jdAv+eBc/ZAH6K361lWX1tQd8HD1mPE6gJJhHAQJmQlbqcLuxHOw3GuS61VydaOm
	AfP8y7QhB28kvK8r++KF9PYgDY56ovBjmoH4ztPI27IlBSbNmIe92agYtrvb7OGJ1aSjUc
	5b5Bsl8aOfUkv9G/Dh0cvgAUH7quN5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
	b=0rCEn3eWNLYjEBXT8u/oTWeay+NmNhG6YolUQcLSkbfRL/7qcu+su9/lJVYVnJGVN5Xc6B
	mnWIsqdHnUOEbC7E71+Humoy9/uPvZT0ksk1dpmua43ZNCOA1i0A7peswiJK7BNH1TK8ir
	JqyaBvkq6YoxNY7RANn4gRV0ZFlP8cI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=B2ohXYQc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 33J4ZawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=33J4ZawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47cfa971c9eso170021fac.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841181; x=1797445981; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
        b=B2ohXYQc+RUUus1416MS6Y/fKPAB5254lCf+T/La9nvyResiJHNWKdQZ4YmRu6qVZ5
         L6oJtqblpmMSaCRq+ZSD3tpqSbpg6RPpyRfYAYYUWLlFG8KYYfqGdp04MHjiOGSdeFYx
         pwY4JWfAzJFwgAj4ZeYzvDOX+LelXRiJ8X/Tzphidsb8WmLRMiTRrvSWf1DuHl3r1iK9
         fVH20y1uIRhfbTApBIrqFVOJkf+MKweA/YGHhuFhy6qcVz2X1/ait5laAPGzxVPZA2+8
         n869a0wyaNBPQpoinxCyeD/Br19L6T2tpmw80Sdqj/phTqWrquekob+bmF0VSXcugQb9
         7gjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841181; x=1797445981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
        b=EsEOulFURGvFVYnQTSabPhPvstrQmxBtjLkmQkkFP0yzlfkOcurnhCLQ6AhFtkVs1U
         k7Hnh0BCuvw0+pqZ9tQtmFdZhvwnwZGBL1i8Yf/3B17DN/wZxp5TPmUutuae88KoApfi
         qdmt8B9gt9lJDO1frZaBb5zHwFrhAYHEaDeHqQ63wjIEsYj354FAAWUllB0+JjySYl+1
         mxIN9RNeVLfsE2HJXr5SBikoj7sumpps4p/gkrF84rWfZ1ozDbJAZ3jkfwe5GFMX6x/m
         6mkpOT6TG7wx1EI703pUCuIcbdNEpuA+3opKgqpd8OWesCcSGIDM4oWKii8FQXW0sPTH
         VJrg==
X-Forwarded-Encrypted: i=1; AL+hErHArRVHR/3DxbehvSwRKNHd1UmWDkRTEFHWNmYLT/zbU6NBEtzt25x4xRrV6DZqKSBbY8YsJd1CZw==@kvack.org
X-Gm-Message-State: AB4q+uFs2mlVOXpOfP3JzO1en/wIFlQJ3KLrkTfwnyuXYcHVeV7E9eIh
	+XrucFeIpHR6DUGI1GF6NrG5g1gT+XKLmLosq/4/GJr70eb96QfQMPi38FQzOQ74bixaP6MK9WS
	BnF6lMWpjlw==
X-Received: from ioi21-n1.prod.google.com ([2002:a05:6602:c655:10b0:9cb:41b6:2064])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e88:b0:4b8:4703:db97
 with SMTP id 5614622812f47-57faafde764mr229168b6e.32.1796841180527; Wed, 09
 Dec 2026 10:33:00 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:20 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-2-bgardon@google.com>
Subject: [PATCH bpf-next v5 01/13] bpf: mark struct oom_control's memcg field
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
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Matt Bobrowski <mattbobrowski@google.com>, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: D3957100014
X-Stat-Signature: n94ed7ccoo9bqchrjx4zugyepzr6ggeu
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796841181-92495
X-HE-Meta: U2FsdGVkX19mZJeY/Um1PCqZsUsI3rcyBDsjSCVX79axvLtfBbYwWkVU/5M01W7241de2RkZYTzespIRtWrF+TuoTV6mbkeYw1sWS3eEybiZWalC7rl/RJ7cMA/Vxo8nu4g8gqJiwKpGOg9irBBPbSSbRYLzSO1Gj/QXz/6RTZvjULmsKQTauEM5Dna9/QzCp0k7qW8Ss/lb2xklGPC62ASOiWLy5YFky80NwEM8tsGeiYZa4pt4ZreU9jIoSLW8LmGU6+tPZXOQurHIbUTfIO1rMgtwUPY1nfo5GNnpEWNxgEXH+OztK1BZQPy3KhnMiTWcetgMe7R6s8IZ0wkPDkYwh70MgLgHuNRU4PHaSgB2xlRvN84sRQ9ngMSKVVL0SJgXKFlB1VcJYixlU4dhUFy+VjTTp/QweGwKBFrVbXqyYtXmyszHO6cjeSGBiNcP0Ly5DzV8x1udYOEVC0CeHdJGor6y7kIu+OX5QdIqcHL2Tx7u/5gnqeOrAUIHPhiH8GAtjQxlpSCUOsYABERt8AWjxVD2z+NryEH5SC5TMv+41SzUkDGv3VBRXtAiH2hxYNKSCWtqZoDkU+c38c55146W8UMFyexaOMEhziwX5xOQb2kNnZG2qut0P8gqW0NicSUzXMe6Z51vj0rYX9mYMkDdjKNxMbWBa4+194JwOhKD9U8h60KKp9bOyZFD0lmYFQB5m5nArvol4/nRTQ5bUNRjkrSJroiWvV/V9AkN/rN11Q/8QTJb0rqQsdkb8E5d5JHxoVnXr7hkLE/TbdwgEtXUJOM0s5zvL+oimu3N47JDLXVwkHHMLaAtsbRJeFRlD1WpTcLyRBI8TG35PRLU4ajt9sT3gEkSKMnnDY6V3zjVArR1ULCNLjYFsITv1I6WJJlMvDqbfx9Ce7mLa9FhsQSjmbKHGIcznnXs7kLdhJhxjCU4pH+XW7a0hXjLFK8YZUsViGSE8Zy1issw9jd
 IL6p1HIp
 WVgXgYo3MqwUj75G97VF+UpzRXkr/Rzr8vY9OAX6TBVpxPSOH4GN+7yhAcdo3aSau1Fz7iS2FPalwnR9eBpmiN00mPGBRkCGXWnVE7zltQR322DESpeeiv0W+N4wXvmLxLV3qZeXpf6mSl4CUnyiSi1CzZBTVPoA4H/6nHvc14hPRmTIsEWnix1u7xcTYT+SvoKsJ2LXVu5Hr/esWlu3SX+8AftkgfCorGGLJgW5gkbFe/wNk/41REGP2L7/vA3ngFvgRTmbMGxAa/WbPMFIXpSdz90iyIpOIj+aE8mPGIk82skrVTN8JViMoNrRXSvFS4o/P0fULnI/meBMTg1YDyScuvtUCQQ3XxWt6Yz/MzRB/0Z1BrPDtt4ZVEtGaW+XGze8om0uCoMlJbdWmEoF1IAKTQSJ8hx2fva641KGXX+nSldvrTCmaB44+3HbJ/kQSjwnkl5cwn0XNKyA87U78jc0yxgk2J/KBngX9Qtmcq7xqTo3Bmjz1jGNTfROek9O9tJ32IX5Dfc76AdznLYOqi949LcMRhBKXCGbCYTRzDWTWvnH6YH1z6ruDFl44iWIdsoh3PCtyILjtYHXsccnGK4TcE2f+0e77iSxwz/QUmwZVwlRep8T7BrRwqmtNGNO/JFNWd00LjyTV1gOmRn9M8q2syDXJPB4NzaSsXaEzTZPHq3spJFYi5dye0czFT3F0UTNenKqs42bI1JYQPiQ520UwlKr4PmXMYBLHh6b+wKEsPK43AGD3kXuCHxwOsKKO5KtC5+bIFcIQDaT8PHxdezTIQ/CBkA7B79aUySKE8H0TL6JQBNjLM5PQs+iSjYUzpZ9ZQosit9/5PD8q7IFTRwznumv9kbf4lmOlMSJFE+jks2zlLn3aA8tiqegsNFfE12Dzo1GSHHke7KuZvirwhoh8s3QkBnfHpX1ALQE1StS8TvP3YbPxCJjVKg==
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
2.56.1.987.g2ec0ab4260-goog


