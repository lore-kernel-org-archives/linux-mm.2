Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBC1460A2616
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GYAdkOLH
Received: by kanga.kvack.org (Postfix)
	id A8FD36B05B9; Wed,  9 Dec 2026 13:33:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67546B05BA; Wed,  9 Dec 2026 13:33:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9571C6B05BB; Wed,  9 Dec 2026 13:33:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 716126B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EDE3C1604D9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:05 +0000 (UTC)
X-FDA: 85525291530.23.858CB3A
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf03.hostedemail.com (Postfix) with ESMTP id 187482000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:03 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GYAdkOLH;
	spf=pass (imf03.hostedemail.com: domain of 33p4ZawcKCOEEJDUGRQJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=33p4ZawcKCOEEJDUGRQJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841184;
	b=YSdayM1wbU/30D4kx1zhF/b/2b6kbmuBY+RxzGBJXyO8Phsj7++OAnn2AXknuQhNs3jYb/
	kC9G21me2ui1ZmlW/jA4JMZhhzj2OgpH37WPejJDMeT2G74+ps64krWFwPQ0fRrBaMPzm1
	EV/iChWkH4/v+r+ccFaJzp9KnCqPfiA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
	b=4JKxVXEi3m6NSnQ6mE7J1xlV3O9u97haZfEst/Z+F73tHDG8XV7QqbhwdGYgHsHbNYwOUQ
	+Ms0caMb5BPT0gf/48vFrNm9v/YL+tSTHeTi8EbXGwN/D90MmsjdbvF11l3mvCMqojLO+K
	qkRP8rrm6zY72e1m9Wz6HievelE799Y=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GYAdkOLH;
	spf=pass (imf03.hostedemail.com: domain of 33p4ZawcKCOEEJDUGRQJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=33p4ZawcKCOEEJDUGRQJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4fb73e868aaso1420853b6e.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841183; x=1797445983; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
        b=GYAdkOLHd8wHSDIhh+tJwTPLWyTaEQmC8ywYkP6ZkVKD6Nm8ZW0wFfYrRpVxE7OetF
         E8YZxaOb7Yyi1qq99bxS0kohI7IxXh8BIBBxLb4TIo3LYi3ak+F0qwyb7PNRkcsZsx3W
         hsBt7u+QooBI+Bff8s5NUnzJcQ289OBwuBHzXtw09sF8MtOAx2p/tYyDWw3Ups6ng9x1
         2OnXeVQ6+lURE5JZ4q1YOAp/iVIXbjQTnCPCRbJu4oOsZUrXeEXxMuF855mnRLi/2hWS
         LSppjwCtllNO9QKL0Af2zUekCgNvIjrMFedhyeMbBADFHVqLuG93qI9wn1Yir30xwXfe
         sIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841183; x=1797445983;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
        b=pGQdZBb6gfN93DWROFwgXeywwiB+Qs0Z9CTJ0Wfp6O38ApqAkSd8uqMW1DsY8st5OD
         xOkxYQO/EkxZ7n2Kp8MDMdzGup9I1xF3rzCPeK9Nyrnsq1yo4ZXx40B9y7ZuKmaDMhR2
         5fT1zzhGnFspQ6bic1rUyZ0T/rVk7igtq2N7PJLFHMd/gN1MM/i9qB7N+3BFtKozUZve
         FH2KbABT2sVw4/OTs4Mhn8if8XY8O4tO+nKkrDNlj7AhRoTNfFat4wdJuD5/ePYFJwe/
         5fWv6b/UDJNzPj0fv7PBbK/f2EX+dv0rDYCmo7ExjzzgaS30eyE06cE1Tm1eXimHtQVH
         +DxA==
X-Forwarded-Encrypted: i=1; AL+hErGEXuV61hMkxd21LVHBN+y1q3CBD2SnySDy7wx4xsganCQZyqy/iUOfLOPO0frEKwEO+FeG1/0NwA==@kvack.org
X-Gm-Message-State: AB4q+uH3+lGiMzd8cILMkviJOyNUEUbdU/xyEnjdv+u599NKa9/zBL0c
	GqHpTX4hNzdONldestVAIgPM9YcGFJardH2Je8Hi6i95jLxf0i1bySHXKZA6gNbwnPeNcnMR5qE
	Oo7e5BKL/OQ==
X-Received: from ilbdx13-n2.prod.google.com ([2002:a05:6e02:420d:20b0:522:f1fe:e456])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:191e:b0:572:82c4:55b5
 with SMTP id 5614622812f47-57f93e8ce86mr3021889b6e.33.1796841182875; Wed, 09
 Dec 2026 10:33:02 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:22 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-4-bgardon@google.com>
Subject: [PATCH bpf-next v5 03/13] bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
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
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: zjss6mnpc1i685b9m8qo7acobk3qstyx
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 187482000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796841183-826260
X-HE-Meta: U2FsdGVkX1+omXTKWBD207UbI2wiPdq3lou7iXB7e3D5X1bKABIZwB1t96aJ8OIzs1RQAqgJttV2w9HS/S4jOF7LsUSxUYnXFH+w9trmkBcmBN/+1m3lFwg6VvuiZ983mEyNUSdYUhX/mwwTT131jb7rGHYsC9Q92iyTVf36cbxw2M8LTMuYUlf/TQ7CXczzCsvdZ8UIVyhcXsVKWlfpYRQwwlYzn6PJnl2idcWSiVJcIIrAV2mAvGEGp9de7RWZVpXkUy/GAY9/lGD7I99WYD/K+Yxt7qQroEki8IIKYu0rMshuhZHjxXM+i7mpRPCalWsnVaQtY24duaKlN2KM/C/QYsvJwl3ks9ZJRLE+GcavYEwNRtlfGCxNw1//oG+t0Wd6a8f0yqpu78fpp2HgbkQ1+PWAGDkDyXFVesoR3vUP2vIZMKmQj0ntV96S7kFgSYMUviNjc86XcO3NZkw1QlIfN2e72N1rtEZdbDUkc9wGmzdtFljOzZd+mz5IUpvn5oxV/EukGUN2PS1Xxpx7qxByxgV/r0LWWm41nhQiHKTXo9hyf4/XPqtn1Gh5KsGOuMEEBGbcmnmTdqROm7JSZ1K1UDZyekgRQpEZPGKWQYTOcaG2r2XTii7DS2C4dYm9sqP74g6uo43MalV8+C1+p878buugrf3S5CBdpLdbZMRATACX2Ou5DdfRE2wse0Lfp4A2sPaYVLUC/s08dicH0HjSiP2RZzSDm+vKd3hgkI7kvcbjOrPH0xDFN281EXXlryh7pLsPwGJ1brhSUpV9PutZGUoZicybzi9ygHhj/j0t9m3QOYmPXKeflnHHOZlEm+ILruo8iAyU5mjzTQRs3fN/TxkSSCfb1AcJIum0CIA1pIpsQK64FCa4r+d0h4PklNWBfaCoIeymuDf0zpQKyz6aeAzYANoyqfEQNPcPj6+jYXB4U4D90pRChdp6yL/OFUPfd5E/ugm5j7b3Vo+
 GCR99Pff
 jGhSshZOB9JnVgD7uQlzn1YLLuvAjTlX5Y3vshnRpW4F9Otzr2C6sz1dbKj2nT4BCVF4sCCMnL9RuWOWzRoVYaP1sbqY185I+khE8kWIsIJ4rvOlD99f1HPNAgLUFcqU3EQLqHyygacHm/y74wekIUs1mvmQ9xfVkx8TJnpUDOhupUXLSGb9qYxog/ghxLXqe5lDoAie82/8Z0MNcFrnrb+wGgL92OxpsU+t3MZarY7JNt1qGg9UXt3cbOMBZkTI5U8bowuv31rb0i7iRe3WiIw+Fm4FfylWSGezQAEYOyRQj02BojCz2+xA/TmG7OTnBChb1wKX3Ubei2m/wb9tP5sAkeD6o4ahnS0iVWCPhjqSukj8ddoy69B0U1/EqwlsvYkSTrJAXr7hdfztv2dJlEVlI2pec65eIVDAukPgEsufhlRv1Czd6FZ8V85Frpmfm0YUY32Sj8Ls2djxQ7qmrhGycA2/e2HZw9kWWQ2tuBU4TUz/HhOSHEMAUt2oBgcyntjm/VIQWCOq4ZDgHdfPOzT0uZHNtpcHKEVy7pN6JA1FxlzslBhKLB+mVrvA/hHAoU090hkyk9Vs9V9pL2079+N6d5GXEaopEq/hAhCUFeKhxnOBISvQbqaADzUnfykOZF1XDm8jkJMEtbGGMmer9+BemNJGGsDEsmAsvR+n6oaK5Ih2p941xi8D4dU7uWnRTdT9oGIEcepFFJaPA1jbTNAuwxs1s6K3Sx5r5UxCswtwaZ7n86GaOJoXHa23+NO5JKCfYBISI/wjvoRCDaNhI/nsif4aAdEfmsJAJ9NNO8nZ3nRz/dqvbpP2LJclHJjlOUCN0dZf6Z2OC5ILzIqLs7fiw5gI6sGDpwCFGOFP3rAtDK4EtD6IF5Y0PT0huJkKwQ31HYgVNjQiNPk4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an optional is_kfunc_allowed() callback to struct bpf_verifier_ops
and invoke it from bpf_fetch_kfunc_arg_meta() after standard BTF kfunc
checks pass.

For sleepable programs, mark dual-mode sleepable kfuncs
(bpf_dynptr_from_file, bpf_arena_alloc_pages, bpf_arena_free_pages)
with KF_SLEEPABLE in the flags passed to the callback so verifier ops
implementations restricting sleepable kfuncs cannot be bypassed by
dual-mode kfuncs.

This lets struct_ops program types with restrictive locking contexts
(such as bpf_oom_ops running under oom_lock with page faults disabled)
enforce an explicit sleepable kfunc allowlist.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 include/linux/bpf.h   |  3 +++
 kernel/bpf/verifier.c | 23 +++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index b0efd2d4b3ea..496cdf356c53 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1255,6 +1255,9 @@ struct bpf_verifier_ops {
 	int (*btf_struct_access)(struct bpf_verifier_log *log,
 				 const struct bpf_reg_state *reg,
 				 int off, int size);
+	bool (*is_kfunc_allowed)(const struct bpf_prog *prog,
+				 const struct btf *btf, u32 kfunc_id,
+				 u32 kfunc_flags);
 };
 
 struct bpf_prog_offload_ops {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6e7c5a7b2018..7632f017573f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15929,6 +15929,16 @@ static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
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
 int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 			     s32 func_id,
 			     s16 offset,
@@ -15951,6 +15961,19 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 	if (!kfunc.flags || !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog))
 		return -EACCES;
 
+	if (env->ops->is_kfunc_allowed) {
+		u32 flags = *kfunc.flags;
+
+		if ((env->prog->sleepable ||
+		     (env->cur_state && in_sleepable(env))) &&
+		    is_kfunc_dual_mode_sleepable(kfunc.btf, kfunc.id))
+			flags |= KF_SLEEPABLE;
+
+		if (!env->ops->is_kfunc_allowed(env->prog, kfunc.btf, kfunc.id,
+						flags))
+			return -EACCES;
+	}
+
 	meta->kfunc_flags = *kfunc.flags;
 
 	/* Only support release referenced argument passed by register */
-- 
2.56.1.987.g2ec0ab4260-goog


