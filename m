Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55A0D606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuoTIYyf
Received: by kanga.kvack.org (Postfix)
	id C7DA86B05B2; Wed,  9 Dec 2026 11:22:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C550E6B05B3; Wed,  9 Dec 2026 11:22:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6A446B05B4; Wed,  9 Dec 2026 11:22:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9A2946B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:22:16 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BA8C6A0425
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:22:15 +0000 (UTC)
X-FDA: 85524961830.27.A7EE286
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2508BA000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:22:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VuoTIYyf;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833334;
	b=4AAWkBjLoenwnLOzjzuSPfZugGyrzzW8tYzwPaETJmHCxHw/GRB44BWOPGfKirpl8AiA+5
	yM0fFoCtBSvTuA5GDFPtn3kCxBnFZ3ZeN0K5n79aCOe1UywnIPSTHjf5r2mN1BmX8jq8Va
	zqMfN5EGlWx2tb++gFtWIrKSCI8GeQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8YWphvHpEOyAb07XicPbYauIh16NkX+PyzfeFU6dDE8=;
	b=2U0/jQpu7bi2mDKe5tO2H/8ZKxinlXAYb7cPXc7c1C/9VnI+pNYmMwnqbtLboPfUErCqFF
	xt5YjUeXdVX4vzyKqJz62KDXYa1KNdAxnCI+snQTVfqDNZo19ecoHTHFFFryrEZzahwRXW
	MNxDHtHZFSXG3R6Zh7rkob36pU1vp1g=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VuoTIYyf;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F9A745050;
	Wed,  9 Dec 2026 16:22:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983871F00A04;
	Wed,  9 Dec 2026 16:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833333;
	bh=8YWphvHpEOyAb07XicPbYauIh16NkX+PyzfeFU6dDE8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VuoTIYyf6yEM8OW69ll1M8mU2TfGNyHWSKZlYOPZea7RM1OFxkw2oeYfwXBKtsHPE
	 pkoHBQAOfgitLs1Z9BgmEkjq1bIkGTRavQCFhKOIwb3k2oChcb88jNgro+pO1Y4KFr
	 okEXAO2yqDJ8DR1f2NAAVAZZNTRQdrVOdTO5Rl3mk7gKU2mjB/vlrpNH44DhhwZLE/
	 M4p+cIrgqmc4KdjS4997S0XdRXOkg1OfAnpGzVZm0IxI8ncqRyC+RuNivPgGlhTbiD
	 vTmJLfDgWTj5Uk/8uY4Lb58580qiNohZlrbxNQ6BoVl2WwrvDsiYr2N2zDR19l4YDV
	 tcdq8cT4YnLnQ==
Date: Wed, 9 Dec 2026 16:22:10 +0000
From: Harry Yoo <harry@kernel.org>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Huang Ying <ying.huang@linux.alibaba.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, nh-open-source@amazon.com, 
	Brendan Jackman <brendan.jackman@linux.dev>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Message-ID: <axl745hd06-tCpwK@thinkstation>
References: <20261209140603.75745-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209140603.75745-1-epetron@amazon.de>
X-Stat-Signature: dnctfojm1z9rzacz1sww4xywcya177z9
X-Rspam-User:
X-Rspamd-Queue-Id: 2508BA000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796833333-686431
X-HE-Meta: U2FsdGVkX195YdKMWTd6rLdK4Fkui+JCUwUn5hn6uxpszOL3Dt48lcNXk5D0qWrWuZQ5WuxRByWunl8gYzzZfje7CjE7grGlzc/tG6iHN/S8JNlzY6YFTCV0x2C9qhabkukFOl4gRHo77vWI9KTA6wohInacraIptOqHH1qxLOeWlg8GtK4VQjY3lJMsDNo2qBYsLRLrjpUnjNPa2GuJocHOpw+eds3YsQmqO7DDhMct3d9dHEjFAePpP6U21ScsWxc0nSfV7fxa6SIGwec/K8Dz9HFCO1jbSZt3Xwaj7Za/jQoCVv2lZUal70HKGMr2f5Ix8+ePxRpG6PRMuh9iHT52zwfE6LLEE6GPQe6zFXqEqZT28Uluq0XFWRoRv1uPuwOPh7LEdrrslayw+3M3IsWEE3Sq26rBD8w2j2IL2Rk1jVPUeSZaxTeNoNCKbNiWT4wfFb2A8yL7T0uktvmrAdu6tL1GHth9Es0JO3O76FsPT+37liSkeciCEXd7er05QlqSE9TzfWdjYMpjgXrhNzJL3tgxOFaaWVL5SRITEiZWTr92aPp6uL7mr69DEb9o+V3DcveDjLlcf9Oj1Zx0+GDgB6WiPWfg6Qt8dI4t1HrLUMFk+wBowWtA0hk+gjSGeiuXeP3hUMJk/ydzm2knsJosarqeCfrTlZIVEdtPcHE9nINgE0R3wqW3VE/Zo1FSlALNmHlxpqeWlYSq8jbvruVyIkCPQZObDJSQJszxN83Vj99VwEoBixeS00L2hOiuQkahYzYDbpBEycYEKL0VZFcFm/1ANmaIgYJsaAEXqasDQkdgIp4Hohrff4uTfulynJsSk/XJ9Y75UtDbRWhqII+yW73gC5JvELL3YfyRKIznM8cLv8NHg9H6LZPENWAL2JI+EHsyZmBwyS95h39oW0Q8ZRMCh1lVgtavNppfeZrQix4fNAMNr6xWcDx6LyWCpaHQd5eAKegSF7duwju
 trhy2yTl
 Jkqs1f5QIGPzHgQhTN6ZwT6ZauLJcFPmf9EsWo7LaGhIU8f4VjlMBrnK8a/4NN6klumR0HOu/K0hP9dyWjvdILTIrQo8zA0XOAAn56yzR0JuktCyGnhI7LcszXbhOvuuiXIo55pnzk8P5mC6t7BedRMeAnle628rwBFHRpTSG7C//ioLcMScuAbTrTARwYDV3k9b6mnXuHC2dvQUsIscc0Zb8ls4l8bMm//jTrRS/1/oamOY2XdnYvC/voghUtRifsf8F8A504E9085tjypwv11KqR9TsU1rK0K+lI35MWwQhwrVZtkPPYPtF8Ks2bILX5RTH3FlurFBwGUuPpuHfcM5jjWyGKUaOOz+veloHC3J/YC6y261JR8e6Z3SaTqDWS+hNhShnRPMRJg3yukYTRJj76lLQX4IiHdLnf+iyn3h0IJBV1N5v6mJa5C7OU9+Fh/ZtpkinMMFyc50lZE5GfS9u9RmCmemzqCrUvMtTjEulF2U9j1SMqmKUhVRNBkZy1z4oEFYKSqjpIZ1tGHJl7iIPEVSVn0L6g5eHpjCR0iWmOXkcIFjv8bPeVXSVQSh9Qkh+5lH8K+Mj5njonyLLXGCywHsYEAU1RoOc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:06:00PM +0000, Evangelos Petrongonas wrote:
> When a CPU comes online, cacheinfo recomputes the data cache slice of
> every CPU sharing its last level cache and calls setup_pcp_cacheinfo()
> for each of them. That takes the pcp lock of every populated zone of
> every sibling, mostly to set PCPF_FREE_HIGH_BATCH to the value it
> already has. With Z populated zones, onlining the W CPUs of one last
> level cache one by one takes these locks Z * W * (W + 1) / 2 times.
> 
> Commit 5cec4eb7fad6 ("mm and cache_info: remove unnecessary CPU cache
> info update") limited the walk to the siblings. To avoid the locks as
> well, compute the flag first and take the lock only when the flag has
> to change.
>
> zone_pcp_update_cacheinfo() is the only writer of the flag after
> pageset setup. Its callers never run concurrently: CPU up and down hold
> the CPU hotplug lock for write, and the state setup holds it for read
> plus cpuhp_state_mutex. The free path changes only
> PCPF_PREV_FREE_HIGH_ORDER, under the pcp lock, so the flag can be
> tested without it. pcp->batch is not written under that lock, so
> reading it first changes nothing.

This might be correct but I'm not a big fan of adding an optimization
that depends on the implementation of the free path.

"pcp->flags must be accessed under the pcp lock, but
 PCPF_FREE_HIGH_BATCH flag is special and can be checked without the
 lock because the free path does not clear it"

is quite counterintuitive.

> Also add a lockdep assertion for the CPU hotplug lock.
> 
> Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
> ---
>  mm/page_alloc.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)

-- 
Cheers,
Harry / Hyeonggon

