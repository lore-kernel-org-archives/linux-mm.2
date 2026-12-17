Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83B3B60A2602
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhWTv6eJ
Received: by kanga.kvack.org (Postfix)
	id A6FA26B05FB; Thu, 17 Dec 2026 18:32:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A197A6B06A9; Thu, 17 Dec 2026 18:32:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 908D06B06AA; Thu, 17 Dec 2026 18:32:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A3376B05FB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:28 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C443C16047B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:27 +0000 (UTC)
X-FDA: 85555076334.29.6CCE6B2
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf15.hostedemail.com (Postfix) with ESMTP id 15D83A0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:25 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AhWTv6eJ;
	spf=pass (imf15.hostedemail.com: domain of 3CHEkawcKCNs8D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3CHEkawcKCNs8D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550346;
	b=gfUV4d4xzIKkfhGIrSgmqm+lVpt4rPhgUfoSCXsMY4GoXMkW4PEEQH6SDkhBl9dRGeX3or
	61wu2Ly8/Aml9+G0m0fJSzYN8TjuONde2jo15Aq4DXFUlBS2hvrJoi2+dJC4GifmCmkxn/
	sRcb1fxRufY0yBk7K5n6imWL6iw4Z8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oHabnrsZ2Prv84jcTjyEQ3I//g7/r0rLu3q4SJa31Hs=;
	b=rgPm8BlD9w4KHfwcntFKPEyRG040hV3UEMnU5rHDI6FR24EFvYhymWAShNJHhKntiHCTrx
	WgOuizKREAfRKSdziUHVMWE4uW9HQhjA1+S8yZudJXE8n/rntxh/6pIsqqwB1ivPws+lp9
	HDPKrnJKoDYm2YcsmXfN5iG3OGl/LjA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AhWTv6eJ;
	spf=pass (imf15.hostedemail.com: domain of 3CHEkawcKCNs8D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3CHEkawcKCNs8D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so1138111b6e.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550345; x=1798155145; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHabnrsZ2Prv84jcTjyEQ3I//g7/r0rLu3q4SJa31Hs=;
        b=AhWTv6eJFffjUbH6dKgzlTRbx8THl5X2eutEwvlbnGMj5qO83O7JvvuWHqRemieUyf
         9h9lGamfsRmTnny/VfnzEzie6VqJSM8vG/PbBrCTLY7iHz2IrDNw76NGU4BM/obUCTKY
         i7NZqfIFKOlQnEEmKg6KiOoxHKy+1aMq+cz3QQEShhk+raWq9HrGg6FJQSA1XDt15ep1
         XFqTd0G5l+yCP84vaeC2MGh1WcbUBsb5gCgYHvJ28HrgIQEwQ2vs5AZssLCcx0Pqcs/r
         gh8fG5Qb82K+l23+e9mHhmY8wAo64Z917t1b/vVgO6DmmD8QKRYPKSoiUKw0uZMuVn59
         VvIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550345; x=1798155145;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHabnrsZ2Prv84jcTjyEQ3I//g7/r0rLu3q4SJa31Hs=;
        b=XDtMLYqfslAbXpe46yuJllRQP6Uz1R0X5e/SXsuK3j8lxbYSigj6kEPQMlh/g1R36r
         NBHPeUNazxTCdbg7CCdm1oNax7Cv5QCZf2DIoBlobIkKkrCyebWvA5lqSumCilKuLL0z
         RKSmo8/QQnUS4ko4KwX9/GISLKj4HKRcZMLl8tVIYAttVldxZT4qtaYjh+SrwF1hk8hA
         is+NnP6lXmuVFs2fB61uYR6e0E3K+TBoy/M4Wifc1m8neIHPn3CG7vD71gePSKG7D5af
         3ygaUVZwfqdr5Sm7QaSkdI6pHTllWc9v20daYtBhvzxj7TQmvd+gzYvXSbVDni19jvbS
         fQ+w==
X-Forwarded-Encrypted: i=1; AL+hErGFGDUv7SslTQ2Dn3QrWo/5XwlPCIX8ej1gcBUvCb6LqxTUNicjtnQzqrC4tCgjwTidxBUceWMutQ==@kvack.org
X-Gm-Message-State: AB4q+uFzwYDi4rBmM+hmUZsPk+NF0X4Mr3HNcLwdhEcZQcLQV/ZU7w9h
	ywdiMXeE3GgSLDUfFHEuEH5Gu1+LM3Fs3qzlIxSt8hsxE59lSHkoLF6CG5jg+2PTShJ3ntYTYRL
	n6kl/RAsCzQ==
X-Received: from ilbek16-n1.prod.google.com ([2002:a05:6e02:4f10:10b0:54e:9371:e0d7])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c2b9:b0:582:11e6:f72a
 with SMTP id 5614622812f47-58271b1ec8emr3018601b6e.33.1797550344867; Thu, 17
 Dec 2026 15:32:24 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:32 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <237811ec7c4d4f119919a522e4485725987a93c9.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 03/36] bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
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
X-Stat-Signature: 66pqjnisachwucuoa6d48x6tjykka5rq
X-Rspam-User:
X-Rspamd-Queue-Id: 15D83A0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550345-117589
X-HE-Meta: U2FsdGVkX18SnI06lvtZM3oftl79h+8IuCPBn8PKKG9TXkaRfyfXzgCJ2/v33+juKkQrs31A8Z9gHvDR9jXzqgI9U6ZQDY9Xy4t6h9qNmAkcZi71f+7jaVvZKoiz6/TiCjjKRvwMu6FwJSpoC+NPfl7UiwVgmX5auGv+Fb8SSLTqF4lthzDV1fLoHkR28iNT/olMbexpwQhVvnYqmMLsgMNRBoiFrUNh/XVouaf6SVvETeJNY34eHlwVqYrv+GbHtifHEa85n2b8sgEbrWZhkl3SV1THxt/MJKdhUMr2IgJPNfMsrsHcl3aZyO2EVYU9Zo17vIGkQhN+4Wss66lTOYg0a5JjKe4oQgEd3phX0VUWXvYD/c/N3mmvsD5M4jWNG1jaMoc9Krl1qtcphLGclFUotL1P0Q89rypgQYXhrx8/Qtq3xNnUtnwawvzMclc8SMXaGop8kwC16D4yltasZVDCve4lIIzMZE/fxzXnkbWkVGbPK8TEvPQxB9gLjo0gwHGjpH1NiNLLvIMZ25BArt3DnO4ehPrPoebPpRiQVmtQDscjbHUB29pqHknEb78kfhpiK8RMYaw/3ftjUhN1s2+kGf7xO2ErNRyKTBJB5jfOCwUK/oc5I/JgWYHr2bkEwlE3BZCLpWnhMKDdBELNkrbCIUaDc27fXM21uvKdgU/xl11OV0himHVQ2zVyTWVJutc7DKttmCJjQ2+E1jg/vTeIaRYfK8GowfeztvsjE8e5QIih61aaY8P/+wnWIghx9NhMyz/5dbBCj3D7Qg8vHZVvHkYXxF+ZigbScHJOr5U2tFLmGKAolNioT50/DPS2cqJXUrfQPYTgqIpNG7lmInUwlrKPfUHMlT3EjomEoyMzP456F4bnHbSmeTaQ14B7dXpeOZpw3l+BtDr8aJ2idrJlRUgGwGKv8GsdOV99lnfR1rZ/LZ/D4vNIWKcRMTlvvW4WDYLFCt6LzdHAOQt
 Hyt3eNVu
 /ye/oRSCXAbr8LFETQOZrju8gqYZNcW/naOynV8Wj16pnvaw2i1E8u3tns6Vpx0zhtBWx2APIYtgTIbrkMok3I0pcQBtA9zP1gmvd26pwq4ApgR9lHnHpexPfKOAijeezwlb3aI23l52/cOeQJ5FWXmw5I+YJmhoIsku5Cz4fsmnWjitEqbDf/IMmaCWpyeDZN7nOvomFDMBkjPzsXWEQ11/sRnYgDzHxt+50Za/shueyCLhiROEvEwzBYf+0Q5pr6hnaM2+jLL/0O4hlqSwboqxWZ8NYKv9EEhZup9fvLyR88+47/DgCzbItiI5SDTqNOVJFw5jo426rtYsTdvf+BPLo8racK7bM1CizXNaaKuVhKn/gcr5offnvJDbZAnreBLsVCiAw1j2dtthvAN3Ln/jd78ZPRlA5Mi2wJtA4Yxa/l3e+tGmiP+ny1Af+yiI+VW2xZPOmdzQXMSDpY6Xw6oICFav7xkXBQUfjupUZGqiCPZAQGxC3D5K5530N8TbspyOnTJSEdDp2Y0Xol0UXTj2XEx5jYG3O7hmfnf7Ys7h57A0E73z5f4kDJ/QhD6W5lQshYCTA4Blvh8e0odrtXUVxRtOcOf7//QigPlJRwO8+gRn941p77Q40xLlSdIUwZMARZzn7RLPG2Nz1qhZAO+9rjM9lMk88RjyeJY/prp16WxJu+cutYpR6cg0fgkJfLuURSyCdnQGkNMaMlpnsnVJUsebYUyFHCXMTmGly3StNgTRk2ItMAkiPuIfCIxAzQ6qys56TB5N63OlX9Q5KKWqblOBvY8ghE4bG1bYULchcEVptU5ouxcgDSIi7Hmh+h7CyXUGptoQj+9lg5a62aSu7A1VIa6LU6KR16Tvek1O6TpwNFTdgTO632UV7mr2Hpd9lk9ITcD3Go98=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add is_kfunc_allowed() to bpf_verifier_ops. This lets struct_ops
programs with restrictive locking contexts enforce an explicit kfunc
allowlist. This is needed for bpf_oom_ops running under oom_lock with
page faults disabled.

For sleepable programs, mark dual-mode sleepable kfuncs
(bpf_dynptr_from_file, bpf_arena_alloc_pages, bpf_arena_free_pages)
as KF_SLEEPABLE so they do not slip past verifier ops.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Enforce is_kfunc_allowed() per main entry for multi-entry BPF
  programs (gating bpf_fetch_kfunc_arg_meta() on env->main_cnt == 1,
  checking in check_kfunc_call() for env->main_cnt > 1, and checking
  in valid_for_main() for shared global subprograms).
- Tighten commit message and comment wording.

v4 -> v5:
- Split is_kfunc_allowed() out of "mm, bpf: introduce BPF OOM struct
  ops" and tag dual-mode sleepable kfuncs with KF_SLEEPABLE.
---
 include/linux/bpf.h   |  3 +++
 kernel/bpf/verifier.c | 60 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 58 insertions(+), 5 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 5778967a8758..903f7bbbc9b7 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1256,6 +1256,9 @@ struct bpf_verifier_ops {
 	int (*btf_struct_access)(struct bpf_verifier_log *log,
 				 const struct bpf_reg_state *reg,
 				 int off, int size);
+	bool (*is_kfunc_allowed)(const struct bpf_prog *prog,
+				 const struct btf *btf, u32 kfunc_id,
+				 u32 kfunc_flags);
 };
 
 struct bpf_prog_offload_ops {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 81ad79307b77..76a2328469b5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -16079,6 +16079,35 @@ static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
 	}
 }
 
+static bool is_kfunc_dual_mode_sleepable(const struct btf *btf, u32 kfunc_id)
+{
+	if (btf_is_module(btf))
+		return false;
+
+	return kfunc_id == special_kfunc_list[KF_bpf_dynptr_from_file] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_alloc_pages] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_free_pages];
+}
+
+static bool ops_kfunc_is_allowed(struct bpf_verifier_env *env,
+				 struct btf *btf, u32 kfunc_id, u32 flags)
+{
+	if (!env->ops->is_kfunc_allowed)
+		return true;
+
+	/*
+	 * Dual-mode kfuncs omit KF_SLEEPABLE because they may run in
+	 * non-sleepable programs, but can sleep in sleepable context;
+	 * tag them here so kfunc allowlists are not bypassed.
+	 */
+	if ((env->prog->sleepable ||
+	     (env->cur_state && in_sleepable(env))) &&
+	    is_kfunc_dual_mode_sleepable(btf, kfunc_id))
+		flags |= KF_SLEEPABLE;
+
+	return env->ops->is_kfunc_allowed(env->prog, btf, kfunc_id, flags);
+}
+
 int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 			     s32 func_id,
 			     s16 offset,
@@ -16100,7 +16129,9 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 
 	/* The analyses of the code are for all main progs. check_kfunc_call() asks for each. */
 	if (!kfunc.flags ||
-	    (env->main_cnt == 1 && !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog)))
+	    (env->main_cnt == 1 &&
+	     (!btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog) ||
+	      !ops_kfunc_is_allowed(env, kfunc.btf, kfunc.id, *kfunc.flags))))
 		return -EACCES;
 
 	meta->kfunc_flags = *kfunc.flags;
@@ -16649,7 +16680,9 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	}
 
 	err = bpf_fetch_kfunc_arg_meta(env, insn->imm, insn->off, &meta);
-	if (!err && env->main_cnt > 1 && !btf_kfunc_is_allowed(meta.btf, meta.func_id, env->prog))
+	if (!err && env->main_cnt > 1 &&
+	    (!btf_kfunc_is_allowed(meta.btf, meta.func_id, env->prog) ||
+	     !ops_kfunc_is_allowed(env, meta.btf, meta.func_id, meta.kfunc_flags)))
 		err = -EACCES;
 	if (err == -EACCES && meta.func_name) {
 		verbose(env, "calling kernel function %s is not allowed\n", meta.func_name);
@@ -25657,9 +25690,26 @@ static bool valid_for_main(struct bpf_verifier_env *env, int idx)
 	/* the value is the result of the main prog */
 	if (env->has_throw && (bpf_is_throw_kfunc(insn) || bpf_is_unwind_exit(insn)))
 		return false;
-	if (bpf_pseudo_kfunc_call(insn))
-		return btf_kfunc_is_allowed(find_kfunc_desc_btf_cached(env, insn->off), insn->imm,
-					    env->prog);
+	if (bpf_pseudo_kfunc_call(insn)) {
+		struct btf *btf = find_kfunc_desc_btf_cached(env, insn->off);
+
+		if (IS_ERR_OR_NULL(btf) ||
+		    !btf_kfunc_is_allowed(btf, insn->imm, env->prog))
+			return false;
+		if (env->ops->is_kfunc_allowed) {
+			u32 *flags;
+
+			/* Re-check dual-mode kfuncs with full sleepable state. */
+			if (is_kfunc_dual_mode_sleepable(btf, insn->imm))
+				return false;
+			flags = btf_kfunc_flags(btf, insn->imm, env->prog);
+			if (!flags ||
+			    !env->ops->is_kfunc_allowed(env->prog, btf,
+							insn->imm, *flags))
+				return false;
+		}
+		return true;
+	}
 	if (bpf_helper_call(insn))
 		return !bpf_get_helper_proto(env, insn->imm, &fn) &&
 		       fn == env->ops->get_func_proto(insn->imm, env->prog) &&
-- 
2.98.0.rc1.299.g237ac43ce3-goog


