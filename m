Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EEFE606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiGX77r3
Received: by kanga.kvack.org (Postfix)
	id C595A6B0618; Thu, 17 Dec 2026 18:45:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C315C6B0619; Thu, 17 Dec 2026 18:45:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6E326B061A; Thu, 17 Dec 2026 18:45:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 982276B0618
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:45:20 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1E88F160488
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:45:20 +0000 (UTC)
X-FDA: 85555108800.07.0A37636
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 59F5814000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:45:18 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FiGX77r3;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551118;
	b=5RtXl0CY0n4F/+Di7aO1ydZHZrrs+NjWOVw8PjjGCBbrSJ0MR0dJ+i3CaPA6Czl+6tPuDy
	GmAXJOlKUljp6T4vgG+aQH9398WFJJpsbm9zjLa/8l0RfML4dqLQHtDnGTy5qBucGbIv4h
	FLtCWvQKT/OYDEZ1q1tQ23wjtdXQ5hI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551118;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vKwidsp4PRZY10AS9gfhJt3x6BScqSB3SVrGQwEIgXA=;
	b=gnsaWwS7pwINhUmD5o6c3WzwH1MZmwgMQ/YD88R9LWgbpojtKPDkPXopsg9Qf+Mf5jRvH4
	4kBm4visJZdBPmtDOcV4cSUhS+JOdJ1hPGXCod/oIVDFARNJHcJxWi4g2n2uDN4V3DjCEK
	N0Gc0u+svXd4r5+Xnmi5BkmY4L9u4hE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FiGX77r3;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E0B444121;
	Thu, 17 Dec 2026 23:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877641F000D9;
	Thu, 17 Dec 2026 23:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551117;
	bh=vKwidsp4PRZY10AS9gfhJt3x6BScqSB3SVrGQwEIgXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FiGX77r3ElqzWO5CpG2+bGlLdrRakKdaG8PbWA/O/fuwKxsc7NSuACCHp8MJlxQht
	 jzcFEVkoMjk7Y8n057G66xdUgv391KDwtI/t5GNrkrrTq4OOMNHkN1iWtMcnQMcvWh
	 rPF68zmYjQIXMR4B3XZWz3s0BqJA+2e/MDS+SK92thg9a7n42Kv6a9l1qOsiW7EHrM
	 2+8fK1bcGkOD/ztd7JZwyhEvs8wjfNjCnsRW+EBnpG5ApeJsq14Ytjtetwv8Y1mj3t
	 6+M2E6LXW7D4eDOY7XZWwRHM4aWwf5Eji6pTFWTqVKX9EuN40mQCKUkfP2PKElxuGb
	 f2w3tS+TXjQEA==
Message-ID: <sashiko-outbox-276405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 16/36] mm, oom: clamp oc->totalpages in
 constrained_alloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:45:15 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 59F5814000F
X-Rspam-User:
X-Stat-Signature: uobpobqqa5japmhbnnzfr14hc5a5tbq1
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797551118-89998
X-HE-Meta: U2FsdGVkX1+TVUlJ8+58tusXNXj/WFeOJxvUNbTxPk+AwQfFB7rw8MWzxCGGsZ75s7WSRRvZx0DflS9JgfGOux1MG+Ez8257CJmxnC1+Rd8ytWI9STyxrDhGOtW4lYArcDrmnOUz4tzHztRtb+b3YgaPCvyarPj5WYIRooX26sva68I/q4y7XYHWmbrvds433+nPh7ABTQw+Li4VkfNZxvUMOVJjYyjcGKHGEtK0BQhLStHqQo7I/+XfBpcj7W1AB5YiAmXOzZ9tjLk9V8F0vqCF8tgoYFY1RwJszK6ETFhQgPBAJ9ZhGqi0DcJkFFkfiefhF4RjZruGzEZBiHS8BuKSJP/zqIcETX0rP6rQ2RtoO8KEGC49L1kKfPiwz67qxg0HjfWbeOe0/fDMLzaiNVjXySjNeBL0vD0g3pNofdzw6S51bXm1+xfJB/RrbxK3/gJIYyf285CcB3dIu3K1SfycJoRlGVkX0KtbIu7fxO97hWmqZygIRP7CqEhXILRFOm5vDRMPV2si5Tz2+AwqhifOxVG5gMxR+f8FY8RLmi9DodvZ9RSt7PLxemeZTobqBkNVDSgKBzgBmw8deC48IEEulx/9bqEKblCcZra9KuZrZvHhn3y1z4bXGpzK3U8/5YO5Fo793LF+dCUUiHhj3nnVJhZVE6AUti+sZh4Zv7qp/S3LmADQAu8KuLNHYL+hea370P9swnyfdLMCj4wdvyIdYTff/aIGhfpAhCaxWZALPpyw2epKRrCuxI1XBmPaEQJ2NjMCj7+x49y3IyVxLmb6N0/ha9SOAS6z/oVWTQoJJBFGU6c+ZRq08xiDcw75MyqJi6UAGU/8J7CINDkN4+55bwCGMd4Beyr77OSVPvp0VmIwEt3/5o7udUj8/kpXN1amA9YrkSFtozDD+JSOMPFjWD8bQQrGAbg2EXy7sRUHLtxpmkSCt3zg3cANepJVcOkySdNDhDMK/pTnKFm
 nLFuhY+Z
 8gi5+4QT/3NEGXVelYgp6ytDf2U6GWVBD8RWLgI9rHwnKMEuAarX+hOn/Vqr7/lIc1ATdr2XBzN+09T3wH/gHP2tN/eC3/oUdyKXInmHitZfk692zq7yV2r1TpOqmXPOX/TBGpJweuQCmpuw2OecXWPgQEjpyY/rFIqJrTZTwconaHQo+Yx9CTNqlTlDe3OohRL3ueOarKfeyk6/uS927JSTZyUBtwJzZ7Z+RgoZvkKDOhXtTO4xHcBRMoROICZ/J66kgoOaof1NjslmTKy5fldOJ7WMsDwZtbfMPv96etx4kn0l9Dkoravhz1A81fiNzjbEfKhKbb2GzXsB/FGisNviaR+O+m661UN8c/xv2yvpX+S25xq6U7fDF5ivNUesKNZXiSUmU5CinI57kTpkGxoWWteWgQv2xHIAWQz3A2G90gr+Bc/KinfTBbQBhXRVDK9S+3hWZcndAb5GWmN6vJEneMrMN5qyAEPZ+HnHhJ6TYPNpe90J2bdVwBP/MzIsrjop5bUG1pNNWEoCTkO6xl92WFipqZbF0p56N9nmp3Z1UAVHsqNzJyC9Pj5lU4kHeybeIfAK0ynxc0gZ3FvPivLuMFdSqA91pZchEOMfASL6RFDZj3ya8LA/Pcd2n4k//iN+ii3mhxh84N+lv1vsXqNlv7ywwQxioNGr4e72W6ptkvKGPiRqyNyEh5arZzvnYmBU2g/5uOY5f9EXIN7d4EZ1pN/diLt+iN9GTEk8MIYxCKb6JtPL0CxvL9WNDDfFd93xs9UQmbbdR6s57OIRSV/HABtgSAAvPr0p9Ytcol2ElcheKhTnYb/7sMVVge3KnxGSuXN1gj46e/drAXlJkc0PmksZbvxFlH2dLDG91538DmRWZoz/MWP7uM//849NLDTOFjEs30aOnuBA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm, oom: constrained_alloc() clamp adds swap when memcg swap
  is disabled
- [Medium] mm, oom: constrained_alloc() ignores tighter ancestor
  memory.max limits
--

commit 1d8e1e0141ef314313158f7f70f73088a5a2beff
Author: Ben Gardon <bgardon@google.com>

mm, oom: clamp oc->totalpages in constrained_alloc()

This commit clamps oc->totalpages in constrained_alloc() to
totalram_pages() + total_swap_pages for memcg OOMs so that unlimited
memcgs do not overflow or distort oom_badness() calculations.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 438e440486be7..a3075412a78b0 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct o=
om_control *oc)
>  	int nid;
> =20
>  	if (is_memcg_oom(oc)) {
> -		oc->totalpages =3D mem_cgroup_get_max(oc->memcg) ?: 1;
> +		unsigned long max =3D mem_cgroup_get_max(oc->memcg);
> +
> +		oc->totalpages =3D min(max, totalram_pages() + total_swap_pages) ?: 1;
>  		return CONSTRAINT_MEMCG;
>  	}

[Severity: Medium]
Does clamping the combined value to totalram_pages() + total_swap_pages
add unavailable swap to oc->totalpages when a memcg disables swap?

mem_cgroup_get_max() already caps its swap addition to total_swap_pages
and omits swap when memory.swap.max is 0, leaving memory.max unclamped.

With unlimited memory.max and memory.swap.max set to 0, this clamp pulls
total_swap_pages into oc->totalpages and inflates the oom_score_adj
scaling in oom_badness().  Clamping memory.max to totalram_pages() in
mem_cgroup_get_max() (after cgroup v1 memsw swap accounting) avoids this.

[Severity: Medium]
Can oc->totalpages still be inflated to host size when a proactive OOM
targets an unlimited descendant cgroup under a smaller ancestor limit?

Unlike reactive memcg OOMs that run on the ancestor whose limit was hit,
a proactive BPF OOM can target a child whose memory.max is unlimited
while an ancestor enforces a much smaller limit.

mem_cgroup_get_max() only reads memcg->memory.max without walking
parent_mem_cgroup(), so clamping solely to host RAM + swap scales
oom_score_adj in oom_badness() by host memory and swamps task RSS inside
the bounded subtree.

Walking parent_mem_cgroup() in mem_cgroup_get_max() to take the minimum
ancestor limit would keep oc->totalpages accurate for nested cgroups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D16

