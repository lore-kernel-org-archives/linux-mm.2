Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F1B0606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 00:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CAIxt+t7
Received: by kanga.kvack.org (Postfix)
	id 3D3AD6B00EF; Fri, 11 Dec 2026 19:51:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A9926B05B1; Fri, 11 Dec 2026 19:51:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BFB26B05B2; Fri, 11 Dec 2026 19:51:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EFEDA6B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:51:45 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BAD0E40C0C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:51:44 +0000 (UTC)
X-FDA: 85533503328.11.1281138
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	by imf20.hostedemail.com (Postfix) with ESMTP id 84CD71C0002
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:51:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CAIxt+t7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.174 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797036703;
	b=fgJzdP1RuACjC7s6nJxlUeKps7W/vGyczFXJvW621g6TBLpMdqBGcr9h0brOOlPTr9yN2V
	0rxlEfP2OfvNJTPnYoh8M5vS7iyQf+Z2GHtkGiVUnc+/z7XVkykDUh5nl1ttHQUGOl2Axh
	5PFRuF16O80l5iMYxWG3FjKvlZ94HJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797036703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dqcODDIapt7FmMR4G8PZ+NgyPZ1vqFqbeAaMEbIudS4=;
	b=V9QDx71EuBmPVhdy4JMnxHftaTqG6ssnOqPXbh5ups8TCrBbtzvjMMIN86eeJj6L9gpS3J
	YbR18n811FPn1sogAqLcx/B12z3LhsIXB06hkwc+3tqykq0NS3ltv7FHCW+8kYljMJ2Zor
	3+L+XJ4kUya7YoRGlJVpEdN82dtXKgs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CAIxt+t7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.174 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Vw5DOTr4+bhZRYj9n0NAisc2NOYnJcyHptxj/C4NXMk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797036700; v=1; x=1797641500;
 b=CAIxt+t7rF/7g+iR+9b4kc4fHPtRGyBE2x4Yk558T6wnpN/7qPS4oSUlSRg1N0sx5qFhygwi
 CB/p3mGTumGDOFt/RsX+b0XmLhwlSpA5nGolYSDXIeYNN66pnjNp248yxV6v7x7RU/iXq8EId4m
 p50/LrEvwQyJSFf1o3m7DAaM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f2b74b14ff86f66c;
	Sat, 12 Dec 2026 00:51:40 +0000
X-Mizu-Trace-ID: f2b74b14ff86f66c
X-Migadu-Flow: FLOW_OUT
Message-ID: <d9015072-7975-4ea7-bfd3-43e7213b1842@linux.dev>
Date: Sat, 12 Dec 2026 08:51:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Brian Geffon <bgeffon@google.com>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Oleksandr Natalenko <oleksandr@natalenko.name>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Xueyuan Chen <xueyuan.chen21@gmail.com>,
 Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, Ridong Chen <chenridong@xiaomi.com>, david@kernel.org,
 rppt@kernel.org, vbabka@kernel.org
References: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 84CD71C0002
X-Stat-Signature: ep57xhmeioc5yzyabtxmgz5qpt7m63r8
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797036702-446380
X-HE-Meta: U2FsdGVkX18BXILWthGQEd4M1AwBITdHxUknm1goZi1cAmPJIk9H667piUGnbyEYbDTFjG+8zg/wv15zvwSHTPWhb4KJ1FiFyg1NWDPqJ5NE2BBGSawAw97ZeXvDsqi/b3RFbixp9WmspMhtK66Dwq7dI71zeIb8LX5hbQb6esZqscAZmmnIBAU9iE/Pk4rEe2/dMpTz3Zm4NnVcRWq0Buz4F3vPytLLH08T6L5DEUsotZ3ailWOhmvP6LTc7gnrQbWy8llxOoeqjide2ZAmmSchjeyEQORkQKKKkFDiVBcE2QKzU6yTi8Ko497jChy1JY1FLb0OejW9whmqykVY/suSGAnnl+BcgHLQgBr5uQ4welhHjqUcqdxkD/SA4TcK5n3iFOUWqPSTIxI2L8LRYm25HR2HDYQmAITVhsNrhS3cTDwStlTsoPKpIwQse6cUyCVVW4+A7dSCXKaEN483DqSlDBfoClNRTRuE0HiCeV6UN809oPq+tp5GOHNILqc3oCVjWmz+rR9YJAiZC2j+6+Mcdmh8Wtb60AiDmvfrM66d257P4tCuk811PcCEutokBxrLjml5u3kA09biYpLFWVRROaQQGpSHl27tIJeuEzblHGbYaf0urQpVfA4VpAwa9t3OpdluX6Nb8Ppyjc9F5NIK8SSZBTv7SBtSCfwQvcIS321TYgn8r4186SKy5uNk0Rvwo2lYQTB8RIAZmrRYp+JzEu2ib2w91Ieei1LIgGtqj6ml7BzGpCHvM8z1OOogNFaIPV3ZibEOuifZBs8LX8EQO5nY4oFqAIzqingjCk2DIdDxy6DHjvLu/PZZ3iv094HYWSUC7s/EttJQi491nlC3k7778u/n//vlhgPDLQx6wenwlefTtxLMnpuq+Kw4pEZAOm/BVZs+k8nZyevdUCwXyBxPu6Nz6wRHqsPi1AWZlFkb5diFNebJkCuj/X1A1HU8XKXOooti1N4ZZSQ
 q54k5oLR
 IZOLmQ3Tr33sm8MSblcK/wTU84Gbu8NQ5NpREx3j+5b90fX5IbDq50fy1teSMqwzmyLOGRxLhLRDrOqIrMR8wdfbyj3feJPnIwgCSNzH17mGySdhvRQT4lr1HAmEm0dqMePGDXMQ9D8UYXJol80VidyitL/le/m2EN25GUmQdoyRv9z1Ns8cIsOU65xfccndkj9LPKO+QyZuIPtvVguEpztVLJE5T8/hm2iECbg21DhWC2TSJYzGXmkzUq2+Bjiuv9lFQM5zJ8jJHXd25yH4ddCJzO4IlYKXcsxap/gdktOn1udsT2d5npRlHxsENozLwnXP/dAaHlblc4bGafVsn8GDqISW1Ygc5gQzAr6OT1buUy/4A1OIwV2u639pJpxdfYl8i7vFAPKmHqx8OhTSbf3JHqETmdHN5OYqfDXXpSwaGH70l6VwBnhjndwH6m3Ay7WjI3KpWJa576OGCuEMwznmL4OmjTkbkfTaTIQCaVUl9+35r9dnaWAkUcZ1kOSvR+xY3NKXgwsPvIYWJb0DMEDwA6l20huVaGSDSM1VwuAE5pa6AS3gEXOcVvXvW/iMfrSzkPtJyRSqnwoHQOuv7ahQ2scGDHu4bSohTqic6i57k6KI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 9:49 PM, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
> 
> Walk the whole taskset and migrate each mm on finding its owner.  As
> Xueyuan suggested, cache the thread group of the last owner found so
> that later tasks in that group can skip task_lock().  Compile the walk
> only when MGLRU supports page table walks, since lru_gen_migrate_mm()
> is empty otherwise.
> 
> Remove cgroup_taskset_for_each_leader(), which now has no callers.
> 
> In an x86_64 QEMU/KVM microbenchmark, moving a 256-thread process via
> cgroup.procs took 27.36 us, up from 25.41 us on the unpatched kernel
> (7.7%).  For a single thread the increase was about 52 ns (2.8%).
> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Suggested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> Suggested-by: Ridong Chen <ridong.chen@linux.dev>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Tests passed on x86_64 QEMU/KVM.
> 
> Changes in v2:
> - Cache the thread group after finding the mm owner, as suggested by
>    Xueyuan Chen. This reduced the 256-thread cgroup.procs write latency
>    from 32.44 us in v1 to 27.36 us in the same run (15.7%).
> - Drop the unused cgroup_taskset_for_each_leader() macro and its
>    .clang-format entry, as suggested by Ridong Chen.
> 
> v1:
> https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/
> ---
>   .clang-format          |  1 -
>   include/linux/cgroup.h | 17 -----------------
>   mm/memcontrol.c        | 25 +++++++++++++------------
>   3 files changed, 13 insertions(+), 30 deletions(-)
> 
> diff --git a/.clang-format b/.clang-format
> index 395292ab2ac6..f468d47affe5 100644
> --- a/.clang-format
> +++ b/.clang-format
> @@ -123,7 +123,6 @@ ForEachMacros:
>     - 'btree_for_each_safel'
>     - 'card_for_each_dev'
>     - 'cgroup_taskset_for_each'
> -  - 'cgroup_taskset_for_each_leader'
>     - 'cpu_aggr_map__for_each_idx'
>     - 'cpufreq_for_each_efficient_entry_idx'
>     - 'cpufreq_for_each_entry'
> diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
> index 2afb4cb2bb4f..a847ccf49422 100644
> --- a/include/linux/cgroup.h
> +++ b/include/linux/cgroup.h
> @@ -364,23 +364,6 @@ void css_task_iter_end(struct css_task_iter *it);
>   	     (task);							\
>   	     (task) = cgroup_taskset_next((tset), &(dst_css)))
>   
> -/**
> - * cgroup_taskset_for_each_leader - iterate group leaders in a cgroup_taskset
> - * @leader: the loop cursor
> - * @dst_css: the destination css
> - * @tset: taskset to iterate
> - *
> - * Iterate threadgroup leaders of @tset.  For single-task migrations, @tset
> - * may not contain any.
> - */
> -#define cgroup_taskset_for_each_leader(leader, dst_css, tset)		\
> -	for ((leader) = cgroup_taskset_first((tset), &(dst_css));	\
> -	     (leader);							\
> -	     (leader) = cgroup_taskset_next((tset), &(dst_css)))	\
> -		if ((leader) != (leader)->group_leader)			\
> -			;						\
> -		else
> -
>   /*
>    * Inline functions.
>    */
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..6879dffa783a 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4762,27 +4762,28 @@ static void mem_cgroup_exit(struct task_struct *task)
>   	task->objcg = NULL;
>   }
>   
> -#ifdef CONFIG_LRU_GEN
> +#ifdef CONFIG_LRU_GEN_WALKS_MMU
>   static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
>   {
>   	struct task_struct *task;
>   	struct cgroup_subsys_state *css;
> +	struct signal_struct *last_signal = NULL;
>   
> -	/* find the first leader if there is any */
> -	cgroup_taskset_for_each_leader(task, css, tset)
> -		break;
> -
> -	if (!task)
> -		return;
> +	cgroup_taskset_for_each(task, css, tset) {
> +		if (task->signal == last_signal)
> +			continue;
>   
> -	task_lock(task);
> -	if (task->mm && READ_ONCE(task->mm->owner) == task)
> -		lru_gen_migrate_mm(task->mm);
> -	task_unlock(task);
> +		task_lock(task);
> +		if (task->mm && READ_ONCE(task->mm->owner) == task) {
> +			lru_gen_migrate_mm(task->mm);
> +			last_signal = task->signal;
> +		}
> +		task_unlock(task);
> +	}
>   }
>   #else
>   static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
> -#endif /* CONFIG_LRU_GEN */
> +#endif /* CONFIG_LRU_GEN_WALKS_MMU */
>   
>   static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
>   {
> 
> ---
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
> 
> Best regards,
> --
> Aveline Noir <jm5905938@gmail.com>

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong


