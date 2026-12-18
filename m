Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6360606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjEnKi+S
Received: by kanga.kvack.org (Postfix)
	id 6E2EF6B0645; Thu, 17 Dec 2026 19:24:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 693776B0647; Thu, 17 Dec 2026 19:24:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 582136B0649; Thu, 17 Dec 2026 19:24:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0A7196B0645
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 740AD804E6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:05 +0000 (UTC)
X-FDA: 85555206450.03.1F9E9EE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id CC13F1C0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:03 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BjEnKi+S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553444;
	b=yEDUZZJYymHnFSsYtRMkDDHVfbQxlmiPJn4ovVRV/9SKxNUx9F8A+/1cswBc4PXvDHC1i0
	u5dVV356nSW6SfZRidNI6U21NeSfs2WyYP+c+Sl07vh/5loDaa1o63074CL4TdHm+R/yw5
	/Bg4hTM2RVyEc6ApQhNaJpyxzAHNVE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gj5zYsFEpp1BIo0RnlRiraFZfxWbXDaw/F0Vre6kRSo=;
	b=ygHMOaPat3KhkU7UhdswbgSIsrikpqXcRXQHUPLeq5OG78nHgMi1KL+aPKGfepLhr0ULPh
	ixD+4gaoaUXsvkTatp4AYRPqk7JL3o7AJ8ZKA/nGAz4FUDzWPua6Pe0bHrjPnop5QPC7Rw
	lNprvVsPfS88OJt3ILjmK0eJSt9dilg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BjEnKi+S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D89342E78;
	Fri, 18 Dec 2026 00:24:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22521F000DD;
	Fri, 18 Dec 2026 00:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553442;
	bh=Gj5zYsFEpp1BIo0RnlRiraFZfxWbXDaw/F0Vre6kRSo=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=BjEnKi+S8NTEgVDlMh/Vw8uX3lBaD0DUgXnDrIIYpfSW9KEmUJIbzaA08ZnN6aOu8
	 XY+pvPlLXdHzBXVWBbTE2MtwxjvzYrR3vaSWMWC34PSoPJOs6y+198LRXtiCeJiAzZ
	 Umr1qjYmsnQFgfUblBOAMt23qnUWf4vGe6VFs+EnQLBvAgdQv9MzBGGweOD62b6+Zb
	 oqd59+i8OaKEQufHvHabfZG+rW/eRKjLmak9KFsmF4mWCDhvVTYrX6jCQWZmNSw3sp
	 716h7VHak6K9aU5RPqDJXNjors48hhaL1LKTu9ZKMlaMKEfXPfRjk627PeKxw75iG2
	 JTQBZjL1BpfXw==
Content-Type: multipart/mixed; boundary="===============7777662702578038351=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <6178b0a365f552f93ce695796818b1a3f4a34cc4c8d54ae93e6714f2f9bb1aef@mail.kernel.org>
In-Reply-To: <9ff7c40599e09f72accac9c797120bb53ea5d54b.1797549893.git.bgardon@google.com>
References: <9ff7c40599e09f72accac9c797120bb53ea5d54b.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 34/36] mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:58 +0000 (UTC)
X-Stat-Signature: zyxcssj4ucym93dm8upbmwe6hf1qfzjm
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CC13F1C0013
X-HE-Tag: 1797553443-480817
X-HE-Meta: U2FsdGVkX18qGO1b817vSsi71jf9Ds6kE7cgRdTcKPsTB0ion/JbigCMOQGEoT8Qz+KLJoDKJ2L2FoD9S3PyhxvLvd69ARFsEpf69CkpgDbxxAKkU24iVu9PGCmmUZxz5HvMH8sdCdcU5XtoWxT4feue7wIGDpWy8SZYuYeOR9rN76SqotVUMUdIvO42ccfs6xnQFBOaz3pNgaoDwC/Zm1zD+NrIlM8IfeOgOuajtx/eDKw1a3s/icbdS9XRz0mPTxLzJsypwV55lBGizGpjogyvG5lNzTyWpZto4uQPNQfVy9sjXrDHJmfCaG0Va1jXtVX5k7zO/cXSyma9RTWlZJWBdj23dByz8GWVhMWBlN9Zi1fiaNAupRW45S+0WEjfiQ52PSb9Ln1pzShqgPLDv/SjZ721FDEm0rMx6k4RE4zAGqVqEoJC8URUCx0zx/m85hL3UsxaYBUOALPnkkQ2ZhwPKElmTvmAvoZZD/mUtdNO+a93nuDOhGaJQ+fYu5j8aHSJZad+fMU0xEefUBUIMfPWnK2hnc80uiEH0x9btHKopSzCy/UE7reAhC8B7xluLdmtzE0qD+jcFhBPal8u2GQAMzz4ctm9/KFvf4zXXKiWUmEbf6PUjQDW9GvnL9z2jh37Q6eLpo3IFoX88SwVEFt4JMSVquWlhpTzH4ug58FBoC58hPz1HcUzTwqDnQbeVHEX/lLX03Ab8/2niGy9Cm2bA2z1XRd2MJb2vRp0OZq/MJ3Nlny6DZ45SRnMyNRkWS4p77t642BKkQ+7ibSqUfWD3Dn33VbJbuGZGt3UvdmOiWc/My4YMkMeG6ZWT4Wwgb18VlZGoP6adXnUuUH/nFUlUmxfBgVzyeqBFcg2otp/aFLINHJ1WdvdHXDHG4oUKOVOXc8LEIRuS8ECWSujNGULGN5huG3GPkQDkgiAwLsQ0/ZqkPyPYcVL0BWqGVRAXXgKqA65iWUQW91kC7K
 h7IArZw1
 1srU2tNgVBxvnrwhXqnQZKwD3lvlrcXURtJ/m7qG05qSqqHvJ0DHj/JPmVsMw6de31Q8sfKH0ab1LL9j5BLzpYXsE4cW40LsB5JzyFiYTS+zO6czUHBPgg4b6ovDHa853XARMRoOJDfzq20m/gAkiBngRL77eTez/Xpjx9HnfN3FE0RLlkGHKHQwnNtUAVLXpTejB+zJAIXQLDOgcr/mCAaStOKYuV+QUoO5TTaiOtf7cdTUwPP3GtFZfz+Wvb86VXI/UvLTHf0XsGgV0qXXh0wwX7aSJEEzXvdn0ld8kblbtZMkvpDi5vr4WUuw5ZB+K4MHsgAikoYGzGVzDHsQTZxdEXjhre7cl/u/P47/qjDKfXRnzn3Jlkgi2ngYez7hgil7Acp6kcMz3v7poE5dIQShCmmhIdjmylf0Nrxaw6pHHnsHeONSn+s6d/kyh4BRah+p9wZy/CyTs+k734aoUrQpVGC8AZxfyHBmy3bUf52FIL1/lwLGjLLe1wEZJA+ntLG2Y5Ki6smkKJL/INk07dB1sX27RuodMCm94qR1siMcPg5/8GEnY1yYwsIg74Gfv6OK/vbBLEY+tNbjvuh+zps3BWZICLmm5bSyud/OSeDnC7aGMdxpolcgtHuWHXegTYh2U3iOcTNkns9Ac8Hp1SXrtYkNdfU/3EV1wKteEjii+Zl611S8zBH3J8XqOlU5XouQUDwbDaOua7S/BP04Em7Nof19XvxQSvmv5ChscXz/gQzAV2sTfTiA2UmUH0mv79FKQvBEEvLKGKXc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7777662702578038351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc

TL;DR: The kernel-doc Return: line for mem_cgroup_raise_max() may be
incomplete: on cgroup v1 it can return -EBUSY (or -EOPNOTSUPP without
MEMCG_V1), so callers may not retry. Documentation issue only.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> +/**
> + * mem_cgroup_raise_max() - Increase a memory cgroup's hard limit
> + * @memcg: target non-root memory cgroup
> + * @max_pages: new limit in pages (must exceed current memory.max)
> + *
> + * Return: 0 on success, or -EINVAL if @memcg is root/dying or @max_pages
> + * does not satisfy limit bounds.
> + */
> +int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
> +{

[ ... ]

> +	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
> +		int ret = memcg1_raise_max(memcg, max_pages);
> +
> +		if (ret)
> +			return ret;

Is the Return: description complete?  On cgroup v1 this passes through the
result of memcg1_raise_max(), which does:

	if (!mutex_trylock(&memcg_max_mutex))
		return -EBUSY;

so a caller can see -EBUSY whenever mem_cgroup_resize_max() or
memcg_update_tcp_max() holds memcg_max_mutex.  With CONFIG_MEMCG_V1=n the
stub memcg1_raise_max() returns -EOPNOTSUPP.

A caller relying on the kernel-doc would treat any non-zero result as a
permanent -EINVAL and would not retry after a transient -EBUSY.  Should the
Return: line also list -EBUSY for the cgroup v1 contention case?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============7777662702578038351==--

