Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67C59606A692
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgIB/Vdm
Received: by kanga.kvack.org (Postfix)
	id 6BBFE6B05B2; Tue,  1 Dec 2026 22:19:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 693CA6B0634; Tue,  1 Dec 2026 22:19:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D13E6B05C1; Tue,  1 Dec 2026 22:19:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 20B186B0634
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:19:52 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C3ADA4019C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:19:49 +0000 (UTC)
X-FDA: 85497588498.15.E041E11
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1522510000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:19:47 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GgIB/Vdm";
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796181588;
	b=SvbwvyvyPL5l3hDw2tvRdr2/nbZ9IOnhbgVsiSTKWUgV8WKEmsdrk2vx1ofbdCFH6lMeNz
	3jb6s7XNDma9nsd1dr5DsJAur0SGEsDPCJ0UVS+Od9Iam0Gk/eDWBIVJufhSy7icSLAjfq
	49h5vjs60/kGQ2fhFGthu/Q+EvTBA1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796181588;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zl+fBYSES9sXol/IEOk6s0xHNO2Vk6ZOFheLoRhXxVI=;
	b=GiUaz5CtHMTLxzSxPcrYaFrMAdDJMT/3x1k29OJ1ylWs5r0X0dyhIVIKWV+BincHJhcHcn
	83ncJMOxLtP/aUACXLoo8v2tqz+2vwMHRzlzXmjnIWovz00yjKnJ7fANSxkOeS279pPe+U
	ymvn9gpzCgRvp57Z7TZk1akku2O7z6Y=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GgIB/Vdm";
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50CE143802;
	Wed,  2 Dec 2026 03:19:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD12C1F00893;
	Wed,  2 Dec 2026 03:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181587;
	bh=zl+fBYSES9sXol/IEOk6s0xHNO2Vk6ZOFheLoRhXxVI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GgIB/VdmQ1Ruvasmjy3mGDZusCOIQV1ljhZbywSmp59LOtBGaJ6PdCRM4UrUuaygI
	 OrpBiFOR15f+5I7og0K0VYzHaDhMoykqfY3GjTJO4EFSSS7hJxJzftmTUvZgUpDY79
	 A6lTP85aoc85Cs7/Au5w2yJqTlfiIj8V4JkJeb/LkC6rsSK8CcgQUwuLBH4Jocrmu8
	 5n/QLa4pMe8LRQ3fD1cRK/mu+Hl2P/aNTuBJSdD09XLRYd5fk18Uj0ZmVZg1NE5GPU
	 5vt+G7KH77cx062r60OIXm7V7nmnCt6nOU5g8tx5F50pxEO1RBVPS6eB1RD0NgjlV4
	 obMprbWsqF90A==
Content-Type: multipart/mixed; boundary="===============2987370516826855286=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <512e79b4496e5fce49ead171f27601bf869950e7ae54704276e47ff50a2963e2@mail.kernel.org>
In-Reply-To: <20261202023506.35176-2-kmehltretter@gmail.com>
References: <20261202023506.35176-2-kmehltretter@gmail.com>
Subject: Re: [RFC PATCH v3 1/2] bpf: Move arena allocations and frees outside arena->spinlock
From: bot+bpf-ci@kernel.org
To: kmehltretter@gmail.com,bigeasy@linutronix.de,ast@kernel.org,vbabka@kernel.org
Cc: kmehltretter@gmail.com,harry@kernel.org,akpm@linux-foundation.org,peterz@infradead.org,tglx@linutronix.de,daniel@iogearbox.net,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,ameryhung@gmail.com,david@kernel.org,ljs@kernel.org,liam@infradead.org,rppt@kernel.org,surenb@google.com,mhocko@suse.com,swarajgaikwad1925@gmail.com,clrkwllms@kernel.org,rostedt@goodmis.org,bpf@vger.kernel.org,linux-mm@kvack.org,linux-rt-devel@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 03:19:43 +0000 (UTC)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 1522510000C
X-Stat-Signature: opt6t4a4dij46whj1howaswhwieuweqn
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796181587-629222
X-HE-Meta: U2FsdGVkX1/gx3HaBffhYWx58tue1DtrnSDRKhbBxJKdx2wIDoe+tIaW6vTDyIADuwKWR3vYOcLZ9JtMg5geYUXsYDql/JJM45Lch1h8cBSxyCH2tCgwRRQGrprNpusPSCGC2tYg1frlgYSMJo2qz5S8B7nZUsNpyx2zg3FnhMfXR+UYJmFzDc6n5Wx2Y7LClsUPwjYZrmKU9Vc1RNd88h6H09+FY36Sm7fw8Qzp0Ip/eVSXhRaRmd6Q467HJSbXBeiNvr63iRHVse7jgMffkHdVozZfItzEhwQjHHdJLh7bHx7tar7tg75AFkuWx+iSjl6d+qRCgJTBAZWVBe51rU0r2WMQq8cEtFReX3O2woROOOT8I+XxS1+DOo3UO48lUb4Wp15+pdr8N/c8AXBioBS1aL5AqBuE0VUYKG04C5tg0CpkkQRV4s2Z+Zqlm0RS21mcK3Y1xRwu18bb+bH2dzVBXwJpzB6L1IEuBGa80rj37MM49S789nUj+p6J5FQfMLu7/xlxsfigC3Wi6ae1kNCjZjt+uqqh7mNXqTit1wfwhp7Q26ClGM8Gxtabto7WEAaLXWPsaWeINumpni9NzDUgoDLPN5jvavVkwsbrraizkaL35A8/pyoWDRSBU1wzThNmTqsNcAhyuwntTbS/HLjblwJIL0mfWzU+oq/4Iv0IpVhWv4zdI7KLu7PqKO/yGHSNbTcRXUl0Zz5UH5/q7bSWCBGH2wnOePsIg1VXRzBLcxOenFPU0qCojcYCzrZ5hB/dJUNVcmo1xygLOGKk3S7ntGkHOxzTHVKkZBvcG+aVgkSLPf0IoqNUnpOsOAygoJ8KbnUUh+57F6dhaPsSKVf06mpa4HcvvXHnQT4ciXhrztlqHNUmE8cOGG6efA9mVzoEn16gMeu1JiIVeNvTemzKqsRMCVZTfuogSWigce8zezRMOP3Ho2A6bOS8ywE/Guebi0TyY/TKeUTIpif
 ukK6vcyv
 M9Xux2mUJsgrh5VN37jzkboRxwNnlC1bOJHzxVSpSZXFlLyzqKi+16wIFH+r4j/12CjG2F4WBNUsmEEAm7eUVYhfF/WCk0U2qxvvdmZCFRuH6HymyOki7OVokH9K/2VfPuFiiqtksrh+3j94gLRwCJaah0qPZC2JYkdmu0BWUpvx/Pt14q86SzUhOAs0yO6P6scnjEN/1bD528y2FXzS+uUvv8sGIRwAtgSy68IR3gmge2ryf0IyoPToPZrH5vHGhDU33AV9tIBklSl4su7V4pCCrjudhpwXZJgYS2LfOI9jrQeM7yA44Ur7Hrn/eGcbJtjYgcXwqI+Cj1arzcLX4B8l3GuT4XPAKTp/bTMEiX1ppqEsNQHTsh4FRxyK5tmNygud6I9okg/b2OfFNLf/o3p9ZZ6KlEAZZHIsw50jJ5k4Md/M/pzdEDKLeMyAE3aZnonDOXznraBfT3ukhmSLFyUtlmTlxFu7+iOvjoxyLh4fSnRzfb1+obLpuhOTTSI/IyFi4nVEsmoJBz/mgvVm+bwgQv1CP/11j3udm0F4pQSd5PVJVTqy6WwHW8+2DqTHmCZDoMzGUkkxP9Nq/jJ7/gAokN//ZOKIk2BKxuCUilcIYU0ZINqomQ0EbVutTCjKzD6wzZts6M7XgR0PE9kFyRmuhroVkLEU5hELYC81vYck9WJBAzKm3nViY86pQ8tk50yBO5CiemfvoFJjI6MSAgU1nug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2987370516826855286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Move arena allocations and frees outside arena->spinlock

TL;DR:
- arena_alloc_pages() and arena_reserve_pages() now preallocate a spare node,
  so they may return -ENOMEM or 0 on allocation failure where they previously
  succeeded, including on PREEMPT_RT.
- Possible extra alloc/free per arena allocation.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> @@ -886,6 +895,8 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
>  			return 0;
>  	}
>  	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
> +	if (range_tree_nodes_prepare(&range_nodes))
> +		goto out_memcg;
>
>  	ret = bpf_alloc_pages(node_id, page_cnt, &pages, sleepable);
>  	if (ret)

When uaddr == 0, arena_adjust_tree() takes the range_tree_find() path and
range_tree_clear() starts at the found node's rn_start, so the node is
only trimmed or removed and the spare is never used:

    ret = range_tree_find(&arena->rt, page_cnt);
    ...
    *pgoff = ret;
    return range_tree_clear(&arena->rt, *pgoff, page_cnt, range_nodes);

Before this patch that path allocated no range_node.  Now
arena_alloc_pages() fails and returns 0 if kmalloc_nolock() fails here.

Can this regress a sleepable bpf_arena_alloc_pages(&arena, NULL, 1,
NUMA_NO_NODE, 0) call?  If the map's memcg is at memory.max and the
per-CPU obj stock has no bytes for this objcg, the kmalloc_nolock() charge
goes through __memcg_slab_post_alloc_hook() -> __obj_cgroup_charge() ->
try_charge_memcg(), where !gfpflags_allow_blocking() goes to nomem and the
allocation returns NULL.

Previously the same call reclaimed through bpf_alloc_page() with
GFP_KERNEL | __GFP_ACCOUNT | __GFP_RETRY_MAYFAIL and then cleared the
range without any kmalloc.  kmalloc_nolock() can also return NULL on
trylock contention.

This also adds a kmalloc_nolock()/kfree_nolock() pair to every arena
allocation, including the arena stack allocation done by
bpf_arena_stack_get().  Would it work to prepare the node only when
uaddr != 0, since only the fixed-address path can split an interval?

[ ... ]

> @@ -1262,8 +1285,16 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
>  	if (pgoff + page_cnt > page_cnt_max)
>  		return -EINVAL;
>
> -	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
> -		return -EBUSY;
> +	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
> +	if (range_tree_nodes_prepare(&range_nodes)) {
> +		ret = -ENOMEM;
> +		goto out_memcg;
> +	}
> +
> +	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
> +		ret = -EBUSY;
> +		goto out_free_node;
> +	}
>
>  	/* Cannot guard already allocated pages. */
>  	ret = is_range_tree_set(&arena->rt, pgoff, page_cnt);

Does this make arena_reserve_pages() fail with -ENOMEM for reservations
that need no spare node?

range_tree_clear() only consumes the spare when it splits an interval
(rn->rn_start < start && rn->rn_last > last).  A reservation at either
edge of a free interval only trims it.  For example, reserving the first N
pages of a fresh arena, whose tree holds [0, max-1], takes the right side
branch.  Before this patch such a reservation allocated nothing and could
not fail for lack of memory.

kmalloc_nolock() returns NULL without trying when can_spin_trylock() is
false.  With the next patch in the series, e1c6badba891 ("mm: restrict
can_spin_trylock() to preemptible context on PREEMPT_RT"), that covers
every non-preemptible context on PREEMPT_RT.  bpf_arena_reserve_pages() is
registered KF_SPINLOCK_SAFE, so a program may call it under bpf_spin_lock
(IRQs off), and it can also be called from kprobe or tracepoint programs.
On PREEMPT_RT in those contexts every reservation would then return
-ENOMEM, including the edge-aligned ones, where without this patch only
splitting reservations would fail.  On other configurations the same check
adds a failure when the nolock trylock or the non-reclaiming __GFP_ACCOUNT
charge fails.

arena_free_range() in the same patch handles this differently: it calls
range_tree_nodes_prepare() and ignores the result, so range_tree_set()
fails only when it really needs the node.  Would doing the same here,
dropping the check and letting range_tree_clear() report -ENOMEM, keep the
old behaviour for non-splitting reservations?

The same pattern in arena_alloc_pages() (the issue above) also puts a
non-reclaiming kmalloc_nolock() ahead of the reclaiming bpf_alloc_page()
for sleepable callers.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46798506165
--===============2987370516826855286==--

