Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18DB8606A329
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8I7taye
Received: by kanga.kvack.org (Postfix)
	id E10546B073E; Thu, 17 Dec 2026 19:24:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D98F16B0740; Thu, 17 Dec 2026 19:24:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAE9E6B0741; Thu, 17 Dec 2026 19:24:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9963A6B073E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 35269A80BF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:17 +0000 (UTC)
X-FDA: 85555206954.15.125C99C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9510140006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M8I7taye;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553455;
	b=Nsve8dbx5KXVyhcguo+FOiRGt93GqFLVcG/G8jDsxMnBRZqisCmu4ixgHUsUTWc4blRPG+
	ntVfsHkTKTjRD5FEaTJZ1OmpuFGbhLW7LcSldJXsQuhwgV0I4PMQjZy5U5wVFjzUx+cnxs
	1peonkVB8GB+bTgyYRwDddx4mtbApB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r4YjAG4dLketHFaK+peiar58qwqeNLZ1p+GutD+eMZw=;
	b=QJnWs4CnmmxgI8HEKwtRhuURum9xzNRPb+An/GVE6oxTfvEclcfCAyCmW0kzh+8U+PHE6e
	L3wl8LlDDgqDMgWFvE4/D3/uO+OU9WsOQqcnJzlcHvv7EqbDWPDTd0lvqwAaopQ0tvM6yB
	vkvo3z26Wuocx70CtjdftJqte/HWNXg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M8I7taye;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA6D044D1C;
	Fri, 18 Dec 2026 00:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9101F000DD;
	Fri, 18 Dec 2026 00:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553454;
	bh=r4YjAG4dLketHFaK+peiar58qwqeNLZ1p+GutD+eMZw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=M8I7tayeHDIm2Uz4sDS811P+y4EBBQXfFRFD3q+5qOeYJ9Ws/spw+hzqZz90sMtHk
	 u0Kwlygc7CFAdGmeHywPV2IWCUZE8UZQUIBkihV4WgdNE5JC1RKmohbzUR3gFpBhFL
	 kaU+0RpYur8C7ilmAswhHE+5JEbBPmRebTKWJh+LCqjPvDMsbnJ2KysL+ILNsr30X5
	 mM6CDcR6b7fqAqZ1X1MYKvVH509tmvnlB9NgJ9rLm4MpRYYR4b76nlyQF8PWF6Paj2
	 smW1h803aeRHS3BQcOxtHP6/uyk04zOgXl7d51WAT5QajS/YHbKjWCYm6oAQbfn4Pt
	 su8xz0QcoLJlA==
Content-Type: multipart/mixed; boundary="===============5877738027879781620=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c749f9da71c2a6de6cccd57a0574318ea72a144f3113fc04fa19a32089dab77c@mail.kernel.org>
In-Reply-To: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
References: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 06/36] mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:10 +0000 (UTC)
X-Stat-Signature: dpmi98h5cpwb5a1e6q8nnxhxxhoqgsi1
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9510140006
X-HE-Tag: 1797553455-471002
X-HE-Meta: U2FsdGVkX1+mIWk9YLykGGahCssKDL8+4BQeAOVEJ5IXi9+Opu4B2ZXZz2C3eiXITgDjv/xjeXKXQVMCulAbvdwyOgKcG7oLi5msPsLOZJaeG1z6PniTM9KvxZlA63+NIz4JYIe4nRzp7E+RvIsc1//zWN2J54830lpX0Uaco1Lb2pfLfa6JXosli9UEfAWjOtu2YifzQFH3yq0zdb+0jB8wCpSDEQEHHASgJ1yrpCHY7K1CJ5IS1bPjpqwIRSmUDconWdjnwA0/8rvFE6oO/kl/V6QiYzIMQ7ooWd8cM2X0ZY4ElHWpvoxWiRYgtLfeoBsIPiQeZOmnIR2SPIpAM/3ZsAHZpJtDemvn48BAfeQiQleYHjlQd8/QnweBdcO4zOD2m4ShSQ+Oj75czXE6LGm54KwoIxQhLNuFdrbMkAKtLWVkDagXG2Y3I/cfXP/o1oCYr8HMG7kOoLpDPZ3ye/WTqyiZ65X0W+vn3/rTvqob0rb5/6r1TMTEa1Skh8SRTgAEJ1xj1lOU1MxIJQoV98P8Zb/EkHq/I/U/85fSp1AoKjeMDRpH/DPRXu4Ye36r24UoQ6bKBGlTJGte7W1ksKy1IB93FREY5f2gLn860vu9j8Cu69z972n1eIpcTsn/A9//G8DUc3BR8lQ6ukGSsywQyFzB+dSWIRYIE0lg5rSsuSFyv4eenY6xcLcx1DMQmLgA0vDv3ExhaJ9yLJCquL4ApNuTWBNifhNI6j6LarmbHOlRFk/ZeJBlVL9GYjuGIMWVLWi2HEwA8JI2CazWTeMszMefatZZGulTYEXskchxe3SbkoJQD+/CIMz8I3KXaCt7zJCbMo6hDUx+Bt3MqYWV7rCd1mKbe7nIg5Uazm/PRwJ5cB1sihbAFwROG+dOdRUIYydyNxOgZUT4mMGPYEVbdq7fz/1Xjn8DiepE9q635F253mPogJgnIOlXtmhF/nAxa1DheeUqAH2w+1z
 g+EKpK7b
 pvxiHfFwES3QvH/0Z4pDapp7o3M3wuU1moE35x7cEN3PKy075dvc9FKDev87iiwUft6gsM8ZuAhPN9Z80liBTrabJwCd/9BXxmG7/J7UxgpWEopE9R2PJUar57l6amIpJlvcL1QgcEZ6QWIvYo10qlmoDibXlmTCJ+YaQ9QDnMHZmLOabgDPz+BtX1O8CCsxzhPH3hoHNg/hi3I9RIGmsGvYlebsv976r1INnv5A+QcT4E7HJqziBdhsITNpe/8iFIgMRsvWlQS9R1FdpNMfsbQDx0JwdkwliilocvS2birBAnsWaKRRoo9MhAmg6JTypliO0Nefd9pwwHf5paccht1/2g5AykmGCuHvbg+k5cVCfi5kDnOyJASy6dZ7W7GWzMG8AREDTVCM0KsGU8XxoT+U84VuTGOYnBJYWb1hUE92LWqrP9D6srR8PAfo+zgj7l9M5SkBB8S6RGHvFoEhjXaf1tic3q50fcRsBlZkQC55IV63Ujs9iaxE79TTzY4pAatxfW7SDumtkrrkRwpLEGC6EXE4zdtM/tHKG1W6/SG26VaHn5erGr8TN0RJgstxebzY+OtUAiwVa+jB0ekZMNCXfG5B1jr1FyTqbhlTt17p5+Og0g5YjqU0gENtB4XF6BjybfggQq3F5kpZbRBOGvuoMQbL8S0JXT46ttZ+ZTIJPajRz33lp2p2DHTX0DWNrlPJikdsdwpkfs8B0O6fSuibLZm2VZQOdNH6/9zXDqxf2FFkckRufyMzsE32Y2rC/Uo3NXJ6OhxkTumg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5877738027879781620==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

TL;DR: Nits only: the new mem_cgroup_task_in_hierarchy() duplicates
mm_match_cgroup() and could be shared, and its NULL memcg check appears unable
to trigger.

> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h

[ ... ]

> @@ -892,6 +892,20 @@ static inline bool mem_cgroup_is_descendant(const struct mem_cgroup *memcg,
>  	return cgroup_is_descendant(memcg->css.cgroup, root->css.cgroup);
>  }
>  
> +static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
> +						const struct mem_cgroup *origin)
> +{
> +	struct mem_cgroup *memcg;
> +	bool ret = false;
> +
> +	rcu_read_lock();
> +	memcg = mem_cgroup_from_task(task);
> +	if (memcg)
> +		ret = mem_cgroup_is_descendant(memcg, origin);
> +	rcu_read_unlock();
> +	return ret;
> +}
> +
>  static inline bool mm_match_cgroup(struct mm_struct *mm,
>  				   const struct mem_cgroup *memcg)
>  {

this isn't a bug, but this looks almost the same as mm_match_cgroup() just
below it.  Could mm_match_cgroup() call the new helper with
rcu_dereference(mm->owner), so the two share one body?

Also, the "if (memcg)" check here seems unable to fire, since
mem_cgroup_from_task() returns NULL only for a NULL task, and the only
caller passes the task returned by find_lock_task_mm().


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5877738027879781620==--

