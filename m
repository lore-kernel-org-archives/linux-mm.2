Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24E7E606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b91ahbwV
Received: by kanga.kvack.org (Postfix)
	id 6A1F46B05B3; Wed, 30 Dec 2026 21:06:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 652BE6B05B4; Wed, 30 Dec 2026 21:06:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5692F6B05B5; Wed, 30 Dec 2026 21:06:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DDB3E6B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:06:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 56CA51A0217
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:06:28 +0000 (UTC)
X-FDA: 85602638856.24.011AD54
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id A6A81C0003
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:06:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b91ahbwV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798682786;
	b=QqJqpsrJI+yUUWz5DRrdpKkXER7T8zbloACy4L0l4ycfxT3cW2UxZGGyaFcV6TPaSe8XuL
	XFWYHi/y0TTswmSOTQXyKfDx9mxQYQaGuAfwGm+Dgs8Rw8/k8ai1wn+90WRm7XFG6PReSS
	kdkln5ynDLeQR4bCLmc8VbBoOF4uYbg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798682786;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QLXPr8twRqqoZbHviBmOuGFjNLCbxmOP4pcByEdxzrM=;
	b=70kLFkwOvjJFH2TOGsPnwd9hTqC8yDIwM08HKYCPhabRcice7di2/g/dXRLNO7Aqp58JXJ
	egsgUJLQBYLnp+sK19b+YPt0UHOl5Qu06VM6yFInQRG9Ep24V4tkN2Pm8i184MI9/vJTzD
	QiuBwfBqysSObZZJD5kQPUhg4nbfGFA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b91ahbwV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFFDD42D8D;
	Thu, 31 Dec 2026 02:06:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DBD1F000DA;
	Thu, 31 Dec 2026 02:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682785;
	bh=QLXPr8twRqqoZbHviBmOuGFjNLCbxmOP4pcByEdxzrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b91ahbwV4lgpJ7vc0h3l1LMMi2YKEX5GkfJSuj90mLRnkYe/6ZRm1pYc8kaDbQtgQ
	 eycvFQkQXY1jRT0RRIZ/sLVuX7ULkAqN+F1OnScsyJJ5wi1ySknbEy5a2U0RjrmDv5
	 eju0JA2yvfV+xldmoz0tzNkBC7ojeJFLi+2OFtgJoqO10Vnl+wZmEBQUocryLMqSDd
	 po1VN2Qt02LPqVfhBq+8xMnj7jLoLrcbEaJa1wWiN3GnuTstlZUGNHD0px8OYuJg0i
	 +vsVznlBmnU+G4+vRp/kuZ+bB/0Zh+WC1jWZqO5y9XbzGArd8bvvhobav4vAU998Ua
	 NrtkvsyNuUnUw==
Message-ID: <sashiko-outbox-293480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] memcg: do not skip draining completely on
 contention
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Michal Hocko" <mhocko@suse.com>
Cc: linux-mm@kvack.org, "Robert Kolchmeyer" <rkolchmeyer@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Roman Gushchin" <roman@kernel.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.3@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.3@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 02:06:25 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qdio8z1iz1upiez14hc8idampbh7xy4w
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A6A81C0003
X-HE-Tag: 1798682786-267043
X-HE-Meta: U2FsdGVkX1+6e5Jh67KMCbogAXflMkPg0PsK4RB19JgIBvOcTfSCOoqWfP9eNndlBx0R6bRP7t5sNNwXpQyj3t39TyoVrlq1VvXnnOdngqDoRa22qbYC/5V8aZ1lGDQ8k1FMfywrAsb3EosEk9eCmXeznOXtJhgIMfIMem+1Kv+ofqdXaDdculurV9VeGnmB04sR6wcX6oO8tH2VkWZCY9Oid36EQLp6c/wTPq/Fo6xHShPboplm7K6bu0ZV3OoWFp15HtefI7F9/kBT+gmcR+n2BhZsfjZSDlMlkY9z2KMCmszHyoPxvl9zMuwkdlNtyNrH640n1EizIKIl6Bs0MwEiCnNFZTAsvxj7D+1imS8hCh9JSSBhAQiNnAAYs1w/W+9pfR1yABiSurF5n65Zhw1k8gaJR3PPtJbYUg88D/yojo0cah/RjBqNs3yITW/tUyljbu8Pxf/abj5InadF1iXhbYrF2nRy8sSoFdjm9sngUOOydtgbZj2QMBs88blnGWldNGtcfGFVRm1G6WEbi1/tcL3jnwUz23FrAvQZAOE21G4Z5NI45Fix0diyF0v7Ni/L1qJUhcx95kDaCf5E2hyOgr5AdGQqCcPL6sk5gyafmD2dRoFshFdigxOtDhxnUrDFege/pRUSlAWMQAi7pOw05AQorN271yanUAc04lGLIO4gDM8yDzA+MsxEGE1fwYiUmgrJe8lbGy2r6mZ+LKjLBTlkBowMn/TzaatBUj8Al7PVOoM45U6bYmLErW5oyssLgU9ZfZ640cam3RdWlOG82USJ5PKA5BTsMeYtRRFpp6ha3OcqN7N5pVNwTJiPVaWLGOQflQW8rAB/yAkwlyjlE13UHvYS6/rCt4LlRPl63uM2cLCp7ZzVLZI7V3ma21wPDQT4KnmEvqEgjLZVjl5V+CCYiLGiFu60zVdOhGDR121+ia2gA8rAr8sz7YqMYe2PnYSNaHHdqoAx1+r
 /l6UgDmv
 XCWiPPhHxV4qxq9KR7AcI4enxs51YojowQ21zq1OSFEBscPnqZ+MV5jYCdmVxqKeRna0EIXl5kvfPgbo2bz8k4QEa++IgsIP7aYG+6Im4DiYlqxVxj7eRpEgu3Hzd2g2FzCgauZY3thLwFMR7tRBzBFQIexSAXOgMlWgIpHBJO551seI14CrJXvodU2py77giPZgTPgiy0W/XIS9KoobWFW8SU1DurVVSPMRVsoqQ4R0V8PnFqNAEWseqyhxBrxH++mAePe18qXrZfxnUnetJvYePskj11M/CqO3DceJ/h4wbcoGclRHmmtLOO5lbOQ29hLDmC2vL0IVRZdFly7ba6rlLlCRKwz9Y2CvmlmrJFWfJqHiceTklWMtudSLhxDdg39JwrAimIIq7HoKRggtqyEGPxp+yYgbdAeVZCR4kql1R1Gh5g3jgb9K32a6IEi3BMGfegJ/elz+3JTEslPyEKUDvnMLb+RYr5oi4FyyQ9nSX5nSPtWzC4ROcEf3k2rxBdLJgyixz//JMetqiAJ4xJgQOOJIvFpGEl0swFhQP/XBRObqu6a1FqfxjpQD4VYU3ty3vZBDl7R6UVGFMBRqdz3r8OjnGY0nI7bKT9/FYy/hKqk3WDEoJ0EZKliWz4FuD3TCsLdEjl7bfJ8/O1GXUxjbHMXLib6Grfu7nx4UAaKsWd5BgU6WogrtZFgDdg2c5qCGc4BPjtCctBYT+ZskwA1gpVlDGqwlJN2ymz/5VArot3Lhm+jjL1y9CAGigUMIXD4rwPuFqxFz24ij+XHyzZelcjnXmUjsjB7k2luFnMOaXmKAL1nN6LvYMnOto1Hlczz06AubWDYxNDSurflG1B3Lin6P33OWju4AnIKn4qNgwK87sA52qI29j9An/Uk8oDUSFlublIBRf9OP/GSGts2/ekFc2aJX9/yXnUTymN0iQYbETcta7N+gq4wVnxI8kkz8S3Xezuy0uM1Nmtq+X3S6sU5qI
 0LjvFhVD
 ASHwg1L3At5Lw/Aq60HtotyXH1xKzOBXlfPjhfRPsjCXHDvom0ZkXkIJ3plDkKyelzrt4Pj+mS8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: mem_cgroup_resize_max() fails with -EBUSY on drain
  contention
- [Medium] mm: try_charge_memcg() skips retry for __GFP_NORETRY on drain
  contention
- [Medium] mm: memcg reclaim loops prematurely reclaim or OOM on drain
  contention
- [Medium] mm: drain_all_stock() contention amplifies O(NR_CPUS) scans
  in same cgroup
- [Low] mm: Fixes tag cites refactor 6d3d6aa22af3 instead of
  b70a2a21dc9d
--

commit c85ee8099c2dc39d9fa0a30ee65a8a433c6b5f8b
Author: Michal Hocko <mhocko@suse.com>

> memcg: do not skip draining completely on contention
>
> since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
> code") drain_all_stock bails out if there is other caller trying to do
> the same. try_charge_memcg and other callers will not try to drain more
> than once. If the initial run bailed early while contending caller
> ran under an unrelated hierarchy we end up reclaiming or even OOMing
> while there are pcp cached charges still lingering.
>
> Fix this by returing early returin from drain_all_stock so that callers
> can decide to retry later on.
>
> Link: https://patch.msgid.link/20261230095927.237372-3-mhocko@kernel.org
> Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining c=
ode")
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Roman Gushchin <roman@kernel.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 6d3d6aa22af3
("mm: memcontrol: remove synchronous stock draining code") was a
refactor that folded drain_all_stock_async() into drain_all_stock(); the
mutex_trylock(&percpu_charge_mutex) bailout was already present from
commit 26fe61684449 ("memcg: fix percpu cached charge draining
frequency"), and the one-shot !drained guard in try_charge() was
introduced by commit b70a2a21dc9d ("mm: memcontrol: fix transparent huge
page allocations under pressure").

Should this be:

  Fixes: b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocatio=
ns under pressure")

> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f2868885071..332b3ea6c99f3 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct mem_cgroup =
*memcg,
>  		if (memcg_is_dying(memcg))
>  			break;
> =20
> -		if (!drained) {
> -			drain_all_stock(memcg);
> +		if (!drained && drain_all_stock(memcg)) {
>  			drained =3D true;
>  			continue;
>  		}

[Severity: Medium]
Can mem_cgroup_resize_max() now fail immediately with -EBUSY when
percpu_charge_mutex is contended?

Unlike the other callers, mem_cgroup_resize_max() has no retry counter
and breaks out with -EBUSY as soon as try_to_free_mem_cgroup_pages()
returns 0.  Skipping continue on contention falls straight into reclaim
without re-checking page_counter_set_max(), so if the excess usage sits
in per-CPU stocks or no pages are reclaimable, the resize fails with
-EBUSY without ever retrying drain_all_stock().

[ ... ]

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index e870722173e1a..241638971ac47 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2413,14 +2413,15 @@ static bool schedule_drain_work(int cpu, struct w=
ork_struct *work)
>  /*
>   * Drains all per-CPU charge caches for given root_memcg resp. subtree
>   * of the hierarchy under it.
> + * Returns false if bailed out due to contention.
>   */
> -void drain_all_stock(struct mem_cgroup *root_memcg)
> +bool drain_all_stock(struct mem_cgroup *root_memcg)
>  {
>  	int cpu, curcpu;
> =20
>  	/* If someone's already draining, avoid adding running more workers. */
>  	if (!mutex_trylock(&percpu_charge_mutex))
> -		return;
> +		return false;

[Severity: Medium]
Can returning false on all percpu_charge_mutex contention amplify a
single cgroup drain into N serialized global scans?

drain_all_stock() does not check whether the active drain already covers
the same root_memcg or an ancestor.  When N threads in one cgroup hit
memory.max in try_charge_memcg(), each loser keeps drained false and
retries until it runs its own for_each_online_cpu() scan.

Each redundant scan bounces remote memcg_stock and obj_stock cachelines
across all online CPUs and re-queues memcg_wq workers that flush all
stock slots, including those of unrelated cgroups.

[ ... ]

> @@ -2911,8 +2914,7 @@ static int try_charge_memcg(struct mem_cgroup *memc=
g, gfp_t gfp_mask,
>  	if (mem_cgroup_margin(mem_over_limit) >=3D nr_pages)
>  		goto retry;
> =20
> -	if (!drained) {
> -		drain_all_stock(mem_over_limit);
> +	if (!drained && drain_all_stock(mem_over_limit)) {
>  		drained =3D true;
>  		goto retry;
>  	}

[Severity: Medium]
Does skipping goto retry on contention regress blocking __GFP_NORETRY
charges in try_charge_memcg()?

Right below this block, if (gfp_mask & __GFP_NORETRY) jumps to nomem.
For callers like vma_thp_gfp_mask() using GFP_TRANSHUGE | __GFP_NORETRY,
one percpu_charge_mutex contention now fails the charge (causing THP
fallback) without retrying either drain_all_stock() or the charge.

[ ... ]

> @@ -5061,8 +5063,7 @@ static ssize_t memory_high_write(struct kernfs_open=
_file *of,
>  		if (memcg_is_dying(memcg))
>  			break;
> =20
> -		if (!drained) {
> -			drain_all_stock(memcg);
> +		if (!drained && drain_all_stock(memcg)) {
>  			drained =3D true;
>  			continue;
>  		}

[ ... ]

> @@ -5119,8 +5120,7 @@ static ssize_t memory_max_write(struct kernfs_open_=
file *of,
>  		if (memcg_is_dying(memcg))
>  			break;
> =20
> -		if (!drained) {
> -			drain_all_stock(memcg);
> +		if (!drained && drain_all_stock(memcg)) {
>  			drained =3D true;
>  			continue;
>  		}

[Severity: Medium]
Can these reclaim loops still reclaim prematurely or trigger OOM while
drained is false under percpu_charge_mutex contention?

In memory_high_write() and memory_max_write(), skipping continue on
contention enters try_to_free_mem_cgroup_pages() immediately while
per-CPU cached charges are still lingering, without re-checking nr_pages
against the limit.

Because drain_all_stock() returns false without waiting, a memcg with
empty reclaimable LRUs can burn all MAX_RECLAIM_RETRIES while
percpu_charge_mutex is still held and reach mem_cgroup_out_of_memory()
(or mem_cgroup_oom() in try_charge_memcg()) with drained still false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e0a356c2f0bc4db0848=
3e21f4409601e.0@linux-foundation.org?part=3D3

