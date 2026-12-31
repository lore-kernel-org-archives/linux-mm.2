Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D87E606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ygqs8jzm
Received: by kanga.kvack.org (Postfix)
	id 490CC6B05B4; Wed, 30 Dec 2026 21:27:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43A9C6B05B5; Wed, 30 Dec 2026 21:27:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 329B06B05B6; Wed, 30 Dec 2026 21:27:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F3FC66B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:27:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2C72C1A021C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:27:39 +0000 (UTC)
X-FDA: 85602692238.11.DD052BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 58C31140010
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:27:37 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ygqs8jzm;
	spf=pass (imf09.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798684057;
	b=7kjYJ8ev75LQsNeD3WKdHWAcmq82WpKO70h7ElmIko2TazjOSbmOrrUpyED7qek13uceQ/
	DGuJ81bmEvn9bYn0U3p0Vqt8rp7ZibU7CDFnGEWyMlcU3yiEMZR3zjmnaBtUb8aWojcHRP
	AqcFzEOTK7jB6MrmC5wtKaRCuKyxk9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798684057;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=znEZVpbCEgxo+o6ZKqXzt+IPSYqGyW8xxmLzzTMrRWg=;
	b=WZbgjtAQtq43De2Iies8b5uKrb6+TnmocBM5DRyg1WDQ3TG2TPPschgvCipwW692u71Lrv
	ReKBUcLJijSImvMGLIgCFc4jYqchvWqpNYp2enI8UBkaTA7EQwc2oEXfqfdNHFg5HhA7v8
	4OQYTcRwFhEHC4jRQ4Im1azvdJSj+TQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ygqs8jzm;
	spf=pass (imf09.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99769403FE;
	Thu, 31 Dec 2026 02:27:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ACB71F000DA;
	Thu, 31 Dec 2026 02:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798684056;
	bh=znEZVpbCEgxo+o6ZKqXzt+IPSYqGyW8xxmLzzTMrRWg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ygqs8jzmAlR4h0jDgJj5jH0M54NhkW1gTuha6nZSM0mAAAxkbtA9l96e1YkswFp/P
	 9oEkYcIDPusA8b6418TnrGemYgQ5Ykr6EylKAu29VZq3lNymM7Qc0J1k3e6Tp2Irn2
	 xr53fFGp9fT4tMWIx2Ol5+ph4M/5xo+vJsphTO84=
Date: Wed, 30 Dec 2026 18:27:35 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Michal Hocko" <mhocko@suse.com>,
 linux-mm@kvack.org, "Robert Kolchmeyer" <rkolchmeyer@google.com>,
 "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>,
 "Roman Gushchin" <roman@kernel.org>, "Michal Hocko" <mhocko@kernel.org>,
 "Roman Gushchin" <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/4] memcg: do not skip draining completely on
 contention
Message-Id: <20261230182735.0772a508c8b171a42b03e08e@linux-foundation.org>
In-Reply-To: <sashiko-outbox-293480@kernel.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
	<e0a356c2f0bc4db08483e21f4409601e.3@linux-foundation.org>
	<sashiko-outbox-293480@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: qdy51kppwua8xbwq1mu56e4yuwn3f9qb
X-Rspam-User:
X-Rspamd-Queue-Id: 58C31140010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798684057-468713
X-HE-Meta: U2FsdGVkX1/3SHzlt0/Ke7Hq01bFCv55lco5Q66W0xUHqnzphjymJ1jIA2xQMHTZw7l3h4BpzYXHW0p43jpz/9QgH9FrkUbvl8WNUaXlqC+eu+lrRzLMlnUa+26NRWxHl/RqRmvraeUPM9RgESRDc00l9Ovr3+4Tu0PwTNch+VPxVeoqGgPS4n2ES705ZzKsILdJPsHfIgjT8SqS7wobsN1GoGYQvx0GVAQSnQMPZ4/5J1Zr+7K+a2kENrQM9QD/0UcrncczLCK+jmWxrhU/6cNUeUn8tsJFAo7RKRGVGT9ULkzxOAGXrpIFJ7VzsTOAEX1M0PMYcBn199fdUR356MbJDVfgxYJWXIBA9hRJ8itiMQljWUm8448amdTH6f451loE4jNhHUu5gmauRERg2ppvTmBgnPAh2r7c7UEVitCmAIxwhftdDWkqcK9XXNiMKPCrSCAi6UhF0+NIxznnhyN4esFpv05lHyXyBxuKfiDVuTqNFn1AhnY/9VSSVS6oxNyrYWMoXYAKQ8nn1uJHB2AyBKcPsKcfISXsI3c2n/vnikfGyREO2CPr1JbALGaWpE7OVozSF74Jl5lrEDrakilK47PiB/lbo+uz6auzrfEe5txLzvO0vQoCJwyl0rDqeXfbylKrxI1Civ6o1b8s0OQpTJaWB8fWGgXaztZ9lnQzO6sDnKCm18LhRqM/vltHMmQZZFxAWYycG57mlV8476U8pP/8Xq8RGFWA8yPemEX3JULY1PcMoFNkl/y3MNwrzU2h8mjWgvIsYzOlxePin/Hfil4FObIOX44PmtqcMpYru6uxOk06+oqd6ENXhJ+AQK4JiYNcWWAa5/fvELDwd+CnoIGRlR/o/u/wjwGC+X1Brl+4nlC00Q8462/lkw5+4WXP3g7o15ZcJldjCc5d4Ore/lveDuLuOEDOU2hi9CmqB4wlQh0sYm0buH7xVc6w0hHIRvbi9VdExY4gf9Q
 ncs7MNKW
 ksSqefTCZLCNdWk8+JsU6zONXoDFr2sLg6W3A8ZccrQuZK6ZFxfMLHcq4buuqYUBsdAV+RGwvdtWE/ECW9m7tJOmzrYxkDraPMlilm1Cpwwl31q1+SCNdkdOB8D0dT4gwde8xfNVDLzBGoNV7VFjkiYH6id5IQnvRJ6AcfVgs3TAIM93TyzU/Nqnb+VnUQwbb4AfuN9gAG5c9lMsM+jRdo2C+YEFZjjRse3/i9Fcgg+VPuFQioTFeMZ3g0GS3q+IvsVQ10pq1WhW4X3iwTffJdupEMYXnFcblEfmsFQQvzFm0tJ6CwiJIn7CR/dtCqrvymiVsyPw+m9H6P987VVrWr6xlQLMZEJbed0HtJaUUmnUFHy77Y7RJCBERfKT33urrvBGal/fU+ggqSjsmbdnZK38kdcFzA7g8OHpqJS3zZBgPjRhsZ6xtzaW00yO2ELyDoAEahmjII7GriIQBrXKwvl4ZbXxs9zddbp9B0luIJzJoDgBdyNOOx5b8gnulOdZEuNy5SGYyV61ca33JrnmwKJqjtz0+SsOETwFfzmuv/gvqmzVghfeJABmsRNQjrPw1cuQ0bWQHw973A+h93pa5S9oqzNd7PwxFDEcoRkbATdczp4Mh+/S5Kjt4r4ckZZb6rUcmQZSbl5Yuf5Sk7HYSUivzBaBHW/y1/RYkCspi/+jkVyLtwGXWd+tYvH5hdg6nqDFvLpmusbZFrOz0R8dIKTOuqAKtLSh5yIBqe4MBDcPg+NERXrsmAI5As9NLUt5a5KDBOYeuvpIcOMKz5P3mV1yhdBgW85Bv8fnl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 02:06:25 +0000 sashiko-bot@kernel.org wrote:

> 
> > memcg: do not skip draining completely on contention
> >
> > since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
> > code") drain_all_stock bails out if there is other caller trying to do
> > the same. try_charge_memcg and other callers will not try to drain more
> > than once. If the initial run bailed early while contending caller
> > ran under an unrelated hierarchy we end up reclaiming or even OOMing
> > while there are pcp cached charges still lingering.
> >
> > Fix this by returing early returin from drain_all_stock so that callers
> > can decide to retry later on.
> >
> > Link: https://patch.msgid.link/20261230095927.237372-3-mhocko@kernel.org
> > Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> > Reported-by: Andrew Morton <akpm@linux-foundation.org>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
> > Cc: Johannes Weiner <hannes@cmpxchg.org>
> > Cc: Shakeel Butt <shakeel.butt@linux.dev>
> > Cc: Muchun Song <muchun.song@linux.dev>
> > Cc: Roman Gushchin <roman@kernel.org>
> > Cc: Michal Hocko <mhocko@kernel.org>
> > Cc: Roman Gushchin <roman.gushchin@linux.dev>
> 
> [Severity: Low]
> Does the Fixes tag point to the right commit?  Commit 6d3d6aa22af3
> ("mm: memcontrol: remove synchronous stock draining code") was a
> refactor that folded drain_all_stock_async() into drain_all_stock(); the
> mutex_trylock(&percpu_charge_mutex) bailout was already present from
> commit 26fe61684449 ("memcg: fix percpu cached charge draining
> frequency"), and the one-shot !drained guard in try_charge() was
> introduced by commit b70a2a21dc9d ("mm: memcontrol: fix transparent huge
> page allocations under pressure").
> 
> Should this be:
> 
>   Fixes: b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocations under pressure")

yup.

> > diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> > index b7f2868885071..332b3ea6c99f3 100644
> > --- a/mm/memcontrol-v1.c
> > +++ b/mm/memcontrol-v1.c
> > @@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
> >  		if (memcg_is_dying(memcg))
> >  			break;
> >  
> > -		if (!drained) {
> > -			drain_all_stock(memcg);
> > +		if (!drained && drain_all_stock(memcg)) {
> >  			drained = true;
> >  			continue;
> >  		}
> 
> [Severity: Medium]
> Can mem_cgroup_resize_max() now fail immediately with -EBUSY when
> percpu_charge_mutex is contended?
> 
> Unlike the other callers, mem_cgroup_resize_max() has no retry counter
> and breaks out with -EBUSY as soon as try_to_free_mem_cgroup_pages()
> returns 0.  Skipping continue on contention falls straight into reclaim
> without re-checking page_counter_set_max(), so if the excess usage sits
> in per-CPU stocks or no pages are reclaimable, the resize fails with
> -EBUSY without ever retrying drain_all_stock().

Yes.  Previously we'd give page_counter_set_max() another attempt even
if the drain was skipped.  Now we can go straight to reclaim and return
-EBUSY if that frees nothing.

Probably of little consequence.  The extra attempt would only have
succeeded if someone else had reduced the usage sufficiently in the
meantime, and the interval between the two attempts is very short

> [ ... ]
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index e870722173e1a..241638971ac47 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -2413,14 +2413,15 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
> >  /*
> >   * Drains all per-CPU charge caches for given root_memcg resp. subtree
> >   * of the hierarchy under it.
> > + * Returns false if bailed out due to contention.
> >   */
> > -void drain_all_stock(struct mem_cgroup *root_memcg)
> > +bool drain_all_stock(struct mem_cgroup *root_memcg)
> >  {
> >  	int cpu, curcpu;
> >  
> >  	/* If someone's already draining, avoid adding running more workers. */
> >  	if (!mutex_trylock(&percpu_charge_mutex))
> > -		return;
> > +		return false;
> 
> [Severity: Medium]
> Can returning false on all percpu_charge_mutex contention amplify a
> single cgroup drain into N serialized global scans?

Yes, although tasks can exhaust their reclaim retries without ever
acquiring the mutex, and later scans needn't find any work to
queue.

Potentially significant on large machines with many tasks hitting the
same limit simultaneously.  Even if there's nothing left to drain, each
successful acquisition of the mutex can result in a walk of all online
CPUs and examination of both sets of stocks.  OTOH, these tasks are
already performing direct reclaim, which can be considerably more
expensive than the stock scan.

> > @@ -2911,8 +2914,7 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
> >  	if (mem_cgroup_margin(mem_over_limit) >= nr_pages)
> >  		goto retry;
> >  
> > -	if (!drained) {
> > -		drain_all_stock(mem_over_limit);
> > +	if (!drained && drain_all_stock(mem_over_limit)) {
> >  		drained = true;
> >  		goto retry;
> >  	}
> 
> [Severity: Medium]
> Does skipping goto retry on contention regress blocking __GFP_NORETRY
> charges in try_charge_memcg()?

Also yup.  We've lost a retry which these callers previously had.

Probably a small effect for THP allocations.  We've already tried
direct reclaim and found insufficient margin, and a missed THP
allocation will normally result in fallback to smaller pages.  However
the lost retry could matter if another task has already initiated a
drain of this memcg's stocks.

Perhaps we should retain the unconditional retry after the first
attempt to drain the stocks, then permit subsequent unsuccessful
mutex_trylock()s to consume reclaim retries as usual.

> > @@ -5119,8 +5120,7 @@ static ssize_t memory_max_write(struct kernfs_open_file *of,
> >  		if (memcg_is_dying(memcg))
> >  			break;
> >  
> > -		if (!drained) {
> > -			drain_all_stock(memcg);
> > +		if (!drained && drain_all_stock(memcg)) {
> >  			drained = true;
> >  			continue;
> >  		}
> 
> [Severity: Medium]
> Can these reclaim loops still reclaim prematurely or trigger OOM while
> drained is false under percpu_charge_mutex contention?
> 
> In memory_high_write() and memory_max_write(), skipping continue on
> contention enters try_to_free_mem_cgroup_pages() immediately while
> per-CPU cached charges are still lingering, without re-checking nr_pages
> against the limit.
> 
> Because drain_all_stock() returns false without waiting, a memcg with
> empty reclaimable LRUs can burn all MAX_RECLAIM_RETRIES while
> percpu_charge_mutex is still held and reach mem_cgroup_out_of_memory()
> (or mem_cgroup_oom() in try_charge_memcg()) with drained still false.

Yes.  Also, even if we successfully queue the drain workers we can
exhaust the reclaim retries before those workers have run.

This is presently the most concerning Sashiko finding.  Particularly on
large machines with small containers and little reclaimable memory. 
Reclaim can exhaust its retries in a fraction of a millisecond while
enough unused charge to satisfy the allocation remains cached on other
CPUs.  I've reproduced unnecessary OOM kills by artificially delaying
the drain workers.

This problem predates the patch, which should reduce its frequency
by giving us additional opportunities to initiate a drain.

I've been looking at performing an unconditional drain scan immediately
before the last counted reclaim retry in try_charge_memcg(), bypassing
percpu_charge_mutex and waiting for outstanding drains with a timeout
covering all CPUs (below).  It's a good patch but I think far too much
for a -stable thing.

I'll do another round of targeted testing, see which (if any) of
Sashiko's findings are worth addressing here.



From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/memcontrol: avoid OOM kills while stock drains are pending
Date: Wed, 30 Dec 2026 02:23:49 -0800

Robert Kolchmeyer reproduced an OOM kill in a container using only
about 29MB of its 50MB limit [1].  A charging task can exhaust its reclaim
retries while other CPUs still hold enough unused charge to satisfy
the allocation.

Michal Hocko proposed calling flush_work() for each relevant page and
object stock before decrementing the reclaim retry count [2].  If
either kind of work was flushed, his patch retries the charge without
consuming a retry.  This can repeat the scan on each unsuccessful
pass through reclaim.  Completing a work item need not free enough
charge for this task.

Even repeated attempts to acquire percpu_charge_mutex can fail if
other tasks are scanning the CPUs.  And a successful scan can cover
the wrong subtree.  For example, a charge which initially failed at
a child's limit can subsequently fail at the parent's limit.  Unused
charges for siblings may then be enough to satisfy the charge.

Before the last counted reclaim retry, scan for the memcg which is
now over its limit, even if an earlier scan succeeded.  Bypass
percpu_charge_mutex for this scan.  The mutex limits concurrent
scans.  Each stock has its own FLUSHING_CACHED_CHARGE bit which
scanners test and set atomically before requesting a drain.  The
drain itself still runs under the local lock.

Wait on FLUSHING_CACHED_CHARGE for page stocks which hold unused
charges for this memcg or its descendants.  Request object stock
drains as usual but do not wait for them.  Wake waiters when a
worker clears the bit, a drain cannot be queued or a CPU goes
offline.

Check the available margin before each wait.  Share a 100ms timeout
across all CPUs.  An unnecessary OOM kill is expensive enough to
justify giving a delayed worker time to run, but the worker may
itself be waiting for memory.  A fatal signal ends the wait.

Do not repeat the wait scan if OOM handling restarts reclaim for the
same charge.  Skip costly allocations and __GFP_RETRY_MAYFAIL charges
because neither can invoke the memcg OOM killer.

The final scan can overlap other scans.  Remote isolated CPUs are
still skipped.  A different CPU can return enough charge while the
task waits for the selected worker, and another task can consume
returned charge before the retry.

This patch changes only the charge path.  A blocking memory.max
writer can retry a skipped scan, but once it has scanned the CPUs
it does not wait for the workers.  If reclaim fails it can still
call mem_cgroup_out_of_memory() and kill a task while other CPUs
hold unused charge.

Five such writes on an emulated ppc64le kernel with 64K pages caused
no OOM kills.  Those runs used an earlier version with a fixed 1ms
sleep in try_charge_memcg() and no retry of a skipped scan.

Link: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com [1]
Link: https://lore.kernel.org/azOARAprF9M7BUnp@tiehlicka [2]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>


 mm/memcontrol.c | 73 +++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 58 insertions(+), 15 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 2416389..65e8047 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -45,6 +45,7 @@
 #include <linux/export.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
+#include <linux/wait_bit.h>
 #include <linux/rbtree.h>
 #include <linux/slab.h>
 #include <linux/swapops.h>
@@ -2270,7 +2271,7 @@ static void drain_local_memcg_stock(struct work_struct *dummy)
 
 	stock = this_cpu_ptr(&memcg_stock);
 	drain_stock_fully(stock);
-	clear_bit(FLUSHING_CACHED_CHARGE, &stock->flags);
+	clear_and_wake_up_bit(FLUSHING_CACHED_CHARGE, &stock->flags);
 
 	local_unlock(&memcg_stock.lock);
 }
@@ -2410,18 +2411,10 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 	return true;
 }
 
-/*
- * Drains all per-CPU charge caches for given root_memcg resp. subtree
- * of the hierarchy under it.
- * Returns false if bailed out due to contention.
- */
-bool drain_all_stock(struct mem_cgroup *root_memcg)
+static void __drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
-	/* If someone's already draining, avoid adding running more workers. */
-	if (!mutex_trylock(&percpu_charge_mutex))
-		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2441,8 +2434,8 @@ bool drain_all_stock(struct mem_cgroup *root_memcg)
 			if (cpu == curcpu)
 				drain_local_memcg_stock(&memcg_st->work);
 			else if (!schedule_drain_work(cpu, &memcg_st->work))
-				clear_bit(FLUSHING_CACHED_CHARGE,
-					  &memcg_st->flags);
+				clear_and_wake_up_bit(FLUSHING_CACHED_CHARGE,
+						      &memcg_st->flags);
 		}
 
 		if (!test_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags) &&
@@ -2457,11 +2450,53 @@ bool drain_all_stock(struct mem_cgroup *root_memcg)
 		}
 	}
 	migrate_enable();
-	mutex_unlock(&percpu_charge_mutex);
+}
 
+/* Return false if another caller is already scanning the CPUs. */
+bool drain_all_stock(struct mem_cgroup *root_memcg)
+{
+	if (!mutex_trylock(&percpu_charge_mutex))
+		return false;
+
+	__drain_all_stock(root_memcg);
+	mutex_unlock(&percpu_charge_mutex);
 	return true;
 }
 
+static void wait_for_stock_drain(struct mem_cgroup *memcg, unsigned int nr_pages)
+{
+	unsigned long deadline;
+	int cpu;
+
+	/*
+	 * Earlier scans may have lost the trylock or covered only a child
+	 * of the memcg now over its limit.  Scan even if another scan is
+	 * in progress.  Each stock has its own bit to exclude other drainers.
+	 */
+	__drain_all_stock(memcg);
+
+	/* Give all pending page stock drains a single timeout. */
+	deadline = jiffies + msecs_to_jiffies(100);
+	for_each_online_cpu(cpu) {
+		struct memcg_stock_pcp *stock = &per_cpu(memcg_stock, cpu);
+		unsigned long now;
+
+		if (!test_bit(FLUSHING_CACHED_CHARGE, &stock->flags) ||
+		    !is_memcg_drain_needed(stock, memcg))
+			continue;
+
+		if (mem_cgroup_margin(memcg) >= nr_pages)
+			break;
+
+		now = jiffies;
+		if (time_after_eq(now, deadline))
+			break;
+		if (wait_on_bit_timeout(&stock->flags, FLUSHING_CACHED_CHARGE,
+					TASK_KILLABLE, deadline - now))
+			break;
+	}
+}
+
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
 {
 	struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
@@ -2477,7 +2512,7 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	 * clear the flags here to make these stocks drainable again once
 	 * the CPU comes back online.
 	 */
-	clear_bit(FLUSHING_CACHED_CHARGE, &memcg_st->flags);
+	clear_and_wake_up_bit(FLUSHING_CACHED_CHARGE, &memcg_st->flags);
 	clear_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags);
 
 	return 0;
@@ -2933,8 +2968,16 @@ retry:
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
-	if (nr_retries--)
+	if (nr_retries--) {
+		/* Wait only once, and only if this charge can invoke OOM. */
+		if (!nr_retries && !passed_oom &&
+		    nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER) &&
+		    !(gfp_mask & __GFP_RETRY_MAYFAIL)) {
+			wait_for_stock_drain(mem_over_limit, nr_pages);
+			drained = true;
+		}
 		goto retry;
+	}
 
 	if (gfp_mask & __GFP_RETRY_MAYFAIL)
 		goto nomem;



