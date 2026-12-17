Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D7B5606A690
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=orLLuZBT
Received: by kanga.kvack.org (Postfix)
	id 69A5F6B0606; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6226B6B0607; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C31B6B0609; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0FC5E6B0605
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 94A3C16047E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:35 +0000 (UTC)
X-FDA: 85555076670.19.E0C2EF1
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf06.hostedemail.com (Postfix) with ESMTP id C8C0F180005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=orLLuZBT;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3EHEkawcKCOMGLFWITSLTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3EHEkawcKCOMGLFWITSLTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550353;
	b=ah/LedHgO/k9RsBwE0FUffNR3TWSfynSDXZ27is4lJdMgFko5Nfq6tU0NVEJ/OfgHCdbiF
	iRaj5JTteiMBtYzS4XY2mwGYt1SixAiA+aMntOiIdEN1anzyJKHWl9K0RDFY604KJAjpTG
	mhY4gHRN/3pONtISxXzj1+63KnxD8BA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550353;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
	b=FD211N22i/CSqxQ/PsYMMWGP8sGaHMPrXaaU3rwzR8/5cYazUDdyzK2Kb5B+tppHqIDv/9
	0pceel1JvQv+qSy5YKweRilJARvSOAZPyVvXnEvleCXartWSWGFw8w3ivuU0qE+Hmlp/Ho
	kVcr392sNuXUnWypbFj7I6SlyPZXGOU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=orLLuZBT;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3EHEkawcKCOMGLFWITSLTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3EHEkawcKCOMGLFWITSLTTLQJ.HTRQNSZc-RRPaFHP.TWL@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804db92640so1973933b6e.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550353; x=1798155153; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
        b=orLLuZBTBXAS1T01xo9hocubsicMNzC5JkEUnu7DLG8L/C2HuM4qkll0NFNnCjgdBm
         4EHW6k+TmR4hC9FgcUMTnn8N8Xq+RUAkt/117EhLx87o3EqOd66vgxEYsYCh1BkNlgA0
         2UfWCxGYAlD6SQWH6m8Zl0b+4bILQsxRgdJLvLKzzJPzQHHyKwDrEVinSw2O501l8Jqb
         S+5e2+9uljZSGZo53+pvkos3+Fpm6yDwR71WWMlEbw9GGk3E9jxxKOltePwZOySx+c2C
         cqEtH6XuO2S1t57IH/PtAAMnurYKjvojhYAGu4CAyNR3c6iS6FYl5RQpwc0Wi7c4xDpF
         QnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550353; x=1798155153;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
        b=IfvwB+0fo/lTVVH67qZmTOG6u22R55NQqagKGuTnBZPZ/rS9Oxv32zz+Sm99luc2IP
         hCTgXCPD3kwKa4nHw9s6Agvbtq1eaICa3ukZ4mQcd8ZLOxArkWGLKOdR3CzvdXSNe/Pd
         GM3V9ZctLyv4LFAZnEbYyBegEItcAbLXfoNrIEd2CdhITNYO0kqpefVMO06OF0R6NHWq
         KvLMwW5gEEQqbiHOvNEMaNqaMcdq++K9l1lWg2J/Djnwod0Y9flhmwkT2RbD0zHk+baq
         e4p91eR6tgV5Jl9VDFi3Z89b5G/+pKBTR3RLVVmelluNr1JJvG3KkqoEJPAQRfk4qGhs
         N9MA==
X-Forwarded-Encrypted: i=1; AL+hErH8uHiht90iQeZ80icqz2dKoCYZaJYzuQXvcJpLPgnPRhfE8kwX4rq89vSIgy/isV+0vvXobwmh+g==@kvack.org
X-Gm-Message-State: AB4q+uGkmoooeHDe13pV2tAD9KH8gdokUBpFRAKomndA9fx26AQvFGhJ
	4EviwR4cV2HoyrjbvElexWbrSEMQLttXsZGDNb80ZxL7zAfjpaEC4EgCjhHEQYvO3evgZp3PNvN
	zr+2XzrXt0Q==
X-Received: from iobep22.prod.google.com ([2002:a05:6602:41d6:b0:9ea:3f2b:7a16])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a9:b0:57e:581f:f2df
 with SMTP id 5614622812f47-583bcc421famr414245b6e.3.1797550352545; Thu, 17
 Dec 2026 15:32:32 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:38 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to caller
 cgroup ns root for struct_ops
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
X-Stat-Signature: rmxqpcdmsfccnfa7t34w8ycnrq1ckck9
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C8C0F180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797550353-636867
X-HE-Meta: U2FsdGVkX1+6B3gfZljDK0V0KERzGwxsQFKvdgEwLX0QPRJcaL8tKfxwyXproA0LmSRr9TUNYBTUYu7sdNbXtKMjTwW8Uf9GFlwcFaod4MmNm90x6SHBNJMfFl28XPJQwagiksIXrMwqIxqz6EbxXj/I7VL3KSV2YthAJiWLJj0jNNcRJPICqJfhdE8fusvzrOLOLUP9qsLSrUo9VKwvpjetfMx+8s10YFWiagN+c6l2q9JxEzzSM+q0r1VckwbSDACULBeTaTPDDNvcqzUvvdBbXMnZQyZZq3cnahBvxZQZc4Zt2vkZLoegTd9hkYD30/WUGidxNUMR1lpFbI/la9UtOCsV+AcwT5CFA12/2pfRqJZEDVnfevdahhl2c9wY48t49dHf3Kq8SBO4YCIbr/UbkabvbXlIbXwjVMNCtjMMriwNsqu8Obju89l186f4di0VTTYR4xkEKlFWzDlLfXvDth66vgAK/puHSljnNQi1kMlOt9AluVpCtR59m/c1XyM3qnL9pIDbWJPyyv3N/5oQdcMcy6/irIjizZJQ8t+Fi67ZulOu7RF0tDF1HgPGC8tGDymjQSCLJuNh8s5qPlWugyuZLeoT0LypM92TxHrMlIP2OXyCJu9xWCvEhzchIee0yIskg8wJ8TaCVHo8FrnpiIX4eqt5UFHtA+gMuihen8V5uThXm0uEmHqteY3NN/8BBJfWKWFr0cIla7/4069jeG/wLSA/fAetKegi5jYekK/cDgTOQmozL+OEOk6mPvFvxlLhd2nsxiijeSvPzaOTwpHuultrCVou94UHtb+2xuUda1/K9jK3Gbbjq3UvKP1nPE/wCdBaK0ZeVyVwcNhwvKt0DuvcnmIS4Ey2RwW+EF4v5YlcJq9NNOkaKwFHJrKgb6P2tqyHtBth/kM5dDNKrDNGmHzXZZhYzL8ElytVR13kS4lWgRK6DWUpBwNbjswmiSNVRGTq3fuj9ZR
 tZf2oPAX
 aMe8C0wt8BgVFAOlxPu6zDOfwWIxzslzcyhtOfDZMS5FghTGf5UsTqcPKZ2BpFj3B83VfVUag0Kfr+UxF+glwFSUMz2vff4cDWoLsZVhMH8pSdC2lT9FxFsLyFdJxCap1J2iUj75boFJ6KuAP9/qRQKp7qa+kh53Mf2Tq8zQFjofHv3XIYuLM1SYV/zbTAVYl/tjj5cpML0ajXLgPGgv8ebrqIueBuuOdH/i0DXHv6kjIqWe1GBeOY+9FO7xfmdvJ+IWrnw3nhpfDFPxuIZY44OlVg9WHfeVYVY0uBeXyH6g20aUnN5H0dUic9QBUnayKlJ+MJ8RWgtpbXYs9ZwIWMUsJbq8UV5IYePtI7pEzo5LHA1MKy7ItK3Xrsm3SgMIqRa0lyr6Kt7AG/tGYFQWXA8ql/QJHd5H1yv/ex5GC6MNtTQqakYuqkBCGyKCxpi+AoMaIKTz0CKhImK5GEG5DJxH6J7h2vB/IZjKQRieLeZcXnZkRB3/LdPyoZGLlG0aElge2udnoOfcKPPvJmNv9s/zekxGKQPYkPOPbHfn7cvkr+OkFS9wloRZv518pQ4nJmT6+pxP9OewwfdTXewtWm5n+w075DuI796sBYZx7zekj5kVCAFFenEVKxvKeWoqEupJlNMYFrSMCbtiNTiJlz0JKXRYdLifrjfnf52RFZYSX4AyV4azYOvX0n+nqnn63oNW4zhxGIRYeJ966O4mFJbuMBhP4XVqNzyGYZTUfZ9Kf3w9G5t2Nl3TaDmW3zNd+MD+tYSGD/QOQUM5ez5XFcrsEx7663UVDDXI//kY8prbPGbYQIyq5Ne1ZLCUK3JVGKmU2N30hXs76ApjqIkBm9ws/eZdfIRvk+KaP1hXrYl0EOYVCptZf1HR3QGu40cfZd8huBPwNZyrupph/OzWfXjlsHiCj/vxeA9tX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a target fd is not provided (0) in cgroup_bpf_struct_ops_attach(),
use the root of the caller's cgroup namespace instead of interpreting
the 0 as an fd.

This lets bpftool's generated light-skeleton attach helper attach
preloaded cgroup struct_ops policies through the standard
BPF_LINK_CREATE path without needing to look up the fd of the root
cgroup.

Based on a prototype patch from Alexei Starovoitov.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Replaced kernel-internal cgroup_bpf_struct_ops_attach_cgroup() helper
  with target_fd == 0 defaulting to cgroup_get_from_path("/").
---
 kernel/bpf/cgroup.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index dba22e99197d..7e0cb8390bdb 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}
 
-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* If no target_fd is given, use the root of the caller's cgroup namespace */
+	if (attr->link_create.target_fd) {
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	} else if (!capable(CAP_SYS_ADMIN)) {
+		err = -EPERM;
+		goto cleanup;
+	} else {
+		cgrp = cgroup_get_from_path("/");
+	}
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


