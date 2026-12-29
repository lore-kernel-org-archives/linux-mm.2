Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 386FB606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Za0FYblu
Received: by kanga.kvack.org (Postfix)
	id 871936B05B0; Tue, 29 Dec 2026 15:35:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 849156B05B2; Tue, 29 Dec 2026 15:35:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75EA46B05B3; Tue, 29 Dec 2026 15:35:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4595B6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:35:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 259F7A06DF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:35:37 +0000 (UTC)
X-FDA: 85598176314.28.AA7DFD4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 3F094C0007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:35:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Za0FYblu;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798576535;
	b=zDsd2MFAgVbcZRBXdagpqrPwoiTHaGBGmPTF/zydWX89qifBQe+pK5sZrm4wWbe4IKqo5R
	XZFr3VkQP8uhSyNCe8Mz/uTY/jP5X1OLml4cOE5/jh2UupSx/+/od9Jwc7YG4jH2PClUvg
	f3uY3lIP1eu5gOUd0gbOyxh+DfHOZuA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798576535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gH1/peVXnwBp8ooMHcE00HJoFVguNHh5PfHBqn6LZsY=;
	b=VgM8EXIxr6gPqui/dyxMfezzgYEyE2wPTZkbfdplE9iP6X/E4Ex6HHrU/V7P5BLAaCwCyQ
	Pgg/v/2FIvTqtv9pT/zjMzgWlCFrWITP9OG4y9T5jlmRkMWPPB0PmeZjorsTkjLae8yl0P
	/YagompifhCwehTKsGbYS6Ibjs/VEok=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Za0FYblu;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C0E54082C;
	Tue, 29 Dec 2026 20:35:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED041F000D9;
	Tue, 29 Dec 2026 20:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798576533;
	bh=gH1/peVXnwBp8ooMHcE00HJoFVguNHh5PfHBqn6LZsY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Za0FYblujgKkKAbMIqB6Tn+rIjwmSdaYIO37Y5fowqoRcd+G1JL/zzkB4HhlbWW5M
	 9s7TY/4yKRueE/TkFD97t/hKG5hpOenGTZngOBTDjfHnnegl8oRIyTL9/Mn/TkVPDd
	 X4klCQeXhZlT/mOvEM6n9rZI1K6qzgGZ0Gvf/QmI=
Date: Tue, 29 Dec 2026 12:35:32 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, Johannes
 Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
Message-Id: <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
In-Reply-To: <azOARAprF9M7BUnp@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3F094C0007
X-Rspam-User:
X-Stat-Signature: 7mr1c6oth6ugn4mewjbwrq6xfw6hfod9
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798576535-119024
X-HE-Meta: U2FsdGVkX1/2Ay9MJ+vQEtpaRbyHCBQouvZHv9ImX4bH87/2VADufSczlcOdvKXbl8jyc4jINeefGS49f+5UUvORNNS3unZ1DFpImTXED2VEqUcL3913MseUYW84PKB9y2oePdqz0ReZJqsZh/MOgYEW/1IXKms+2cBiauKwtNWXdZgVkB/bFlEUK+kHe/gTg/oDg8sKr34m7vvRfHnzjGzTSSd/ILUouES/YgSBatqw8ql22v4JbwjrckB+vFgjWYr2CZyuiP95rZ9OwsWKv5f+syKg1WD+Fip0/QlZHYH+WKaw9PoPkx1Atrj+HjdRbSs+WAAA1aj8B6BCEXBXbeLXJxNmgY0z7rVX0tTn8XtmHuEoc2uhnnx3S5jrM3+YMzVk6FrKmhm5sX4TsuoXtt7TiMPXwF5D497vMDINoz2iLs0Fp+9fSvisIA7qdTh5wJF2tsymM9HhbX88hF1fupWa/8rQgMDSXL9YgNt3rGworQLMTMePkDmAHjCjUb1WVHLGm/B5G0mmagBvEUAGZAMCSrYitO1vrb7iPLA70gi4fLWDSwshuy6yrf1fkCpOio8MUXxiOCpa7t0PN3uD5FnBiLvCA6rDC/mcidHMcWv3w6nB/ELGS6eYiQ83DlmdZpsOJ7ytuta4R+ago/2dvIoB5Kq+7TuWmhshf0XiK2fkCnZxCoFjMoM/qqTsfzIJ4WcJA94RuDFEDK75phSuxqQZS6fvwyRW/8IWukujpksYHHbcVafFi2eLP4+WqEEg/zkVC89tMCN0uiGCWE4nVH/nuLJ06oVWHHugo/CVSqT5usbDpLLnGIHutmPDUGftky0MicifYEdJwzrZ7iyPpGqeWXbOlYeIcShSEgt4ecN+SFpdhvoBSWaC6Z4IRDM72wmGZq6PhZ6utZj1nn+TqrTssoOG7zRivdFyfNjqYgcXAg42hB4o47fwwK5diqaK/Ool8ZtIj0yhr94eULk
 rjfX9sUL
 OxG5pfgBxgOES99/FyAcWyEM5WPfUaIf0CbSOcSuJQQ0UX81zEl1bOnIjNYUBAMpVZ/yi9+xK45kTw3MY19OyygWZOhRfbf32IN0wbALa1MYjYtFBVBSGWPxXl383NWdnN7lkvfVpgSyXTqp1Xh55XvYL3xvyBrjeavPoMA0F1OrDpV36897dBLhHU8w+OXiA/PxOBJoZCP5FPeNQB+kCbEhovNTsrMLe2z9TvTNevAQNrcPRdYcyOtUCfWHiaFyYB6lzJRiyuN5cuINi2FqQUhY2BfGkAnK24cXZMXUUBujIJtfM//Rx8bTIirZB8O/P1RpmiQ7k5uac6meQ3nenF0ApCuV4UR8x9ljS7LiAW1ntte+ucSyMNJnX8hJ5pCrROGusXIFI2N4gkDjRBWw2gnN+aMxN17lO0nCFYsZ4PwWHzGwJH6jwETmfpBqZt4GsPMzh01n74dnELe35kuZV55f43FtH6KbR/AokU+H64CUWdsi448kXn9lE+uG2aFEikAuwQSJkqp5I6C8X0S8iW25gQwZ/bLojvpCukd6BqUpp2yAef9HlkKDswsszBbAQqzNOp9BCmzf4+tRfrabOaR+9P7lti2/m4QcPWtc8es9Z7p33g95tMbVPg2qnNV1ZWr+ouMjJWOc6yThW5YUYBS1KW37mQO7wCmgrxl8qOTLorTYQeG7qDwZug74AdgtbPcaK14tT3K9/t1SzK1vDSyDb78xSvP6FX2SxlAJ8abvNQIF12PSHQX+8SKHWiFqlY7g7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:

> This is an interesting side effect of the change. Pcp charges live
> longer because multiple cgroups can cache at the same time which is
> obviously good for performance but more caching also means more
> consumption. As Roman said in his reply we do call async drain_all_stock
> when we see a memcg over the limit. I believe the right thing to do here
> is to wait for those flushes to finish before we are getting too close
> to OOM.
> 
> Something like the following should help. We need to think deeper when
> exactly to wait for those syncs. I have chosen to do that before retry
> logic. But we can certainly conclude making it sooner. Or maybe even do
> that synchronously for the try_charge path. Waiting for all cpus might
> take quite some time so I would prefer to do this in a real slow path.

$LLM got upset at this change:

: I'm concerned that drain_all_stock() can simply return if its
: mutex_trylock(&percpu_charge_mutex) fails because some unrelated
: memcg is being drained.  The caller sets drained=true anyway, so
: wait_for_stock_drain() can end up waiting for work which was never
: queued.  Particularly relevant with lots of small memcgs running
: into their limits simultaneously.
: 
: Similarly, schedule_drain_work() skips isolated CPUs.
: 
: Also, wait_for_stock_drain() can perform 17 additional scans of all
: online CPUs and both sets of stocks per unsuccessful charge, even
: when there's no outstanding drain work.  And a successful flush_work()
: doesn't necessarily mean that any useful progress was made, yet we
: retry without consuming a retry.
: 
: memcg_wq doesn't have WQ_MEM_RECLAIM.  Are we OK introducing a
: synchronous dependency on that workqueue from the charging path,
: particularly when charging from a WQ_MEM_RECLAIM worker?
: 
: More generally, this leaves us with inflated memory.current, potentially
: premature memory.high throttling and unnecessary reclaim, as well as
: the separate OOM path in memory_max_write().
: 
: I wonder whether we should be looking at the amount of caching itself.
: With 64k pages we're permitting up to 4MB of unused charges per CPU
: for a container with a 50MB limit.  That's rather a lot.

One problem is that try_charge_memcg doesn't handle 64k pages well,
mainly because MEMCG_CHARGE_BATCH assumes 4k pages.  A batch is 256 KiB
with 4K pages but 4 MiB with 64K pages.  This affects charge caching,
memory accounting accuracy and premature reclaim and OOM kills.

I reproduced Robert's oom-killage and when looking for a minimal
backportable fix I came up with the below patch.

Problem is, it has "reduce oom-killings", not "fix".

There are two interacting problems:

1. Excessive charge caching.  Unused per-CPU charges consume too much
   of the memcg's memory allowance.  The below patch reduces the
   maximum cached charge sixteenfold on 64K-page kernels.

2. Asynchronous stock draining.  The charging task can exhaust its
   reclaim retries and invoke the OOM killer before the remote CPUs
   return their unused charges.  Your patch seeks to address this.


And that's as far as I've got.  I'll have a poke at 2: today.


There's also this:

: Potential performance degradation on large machines.
: 
: On 64K-page kernels, the frequency of page counter updates during
: sustained charging could increase sixteenfold.
: 
: The concern is cacheline contention on the shared page counters,
: particularly with many CPUs charging into the same memcg or its
: descendants.  Emulated guest testing cannot adequately establish the
: magnitude of this cost.

Which I've yet to get my head around.



From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/memcontrol: reduce premature OOM kills on 64K-page kernels with many CPUs
Date: Mon, 28 Dec 2026 13:25:00 -0800

Small containers on 64K-page machines with many CPUs are OOM-killed while
using little more than half of their memory.max.  Robert Kolchmeyer
reports that after moving 72 to 352 CPU arm64 nodes from 6.12 to 6.18, a
container with memory.max=50M was killed on 96% of the nodes within 24
hours while using about 29MB.  memory.current averaged 282MB where 6.12
showed 78MB, with memory.stat unchanged.  Anton Kuchin reports the same
for small Kubernetes containers [1].

try_charge_memcg() charges MEMCG_CHARGE_BATCH (64) pages and
refill_stock() leaves the unused ones in that CPU's struct
memcg_stock_pcp.  They are counted in memory.current but nothing uses
them.  With 64K pages that is up to 4MB per CPU for one memcg, or 288MB
on 72 CPUs.  Before f735eebe55f8 a CPU cached charge for one memcg, and
the next memcg to charge on that CPU took it over.  Now each CPU has seven
slots, so the charge left behind by a task which moved to another CPU
stays much longer.

Size a slot in bytes.  MEMCG_STOCK_HIGH becomes 256KB, which is what
4K-page kernels have always had: 16 pages with 16K pages, 4 pages with 64K
pages.  try_charge_memcg() charges that many pages and refill_stock()
caches no more than that.  72 CPUs can then hold 18MB for one memcg.
Nothing changes with 4K pages.

A 64K-page kernel now updates the page counters once for each 256KB
charged instead of once for each 4MB, the same as a 4K-page kernel.  Page
fault, file and TCP tests showed no measurable slowdown, but they ran in an
emulated guest, which would only show a large one.

In a 32-CPU powerpc64 guest with 64K pages, the unused charge for one memcg
dropped from 126MB to 6MB.

The test also hit a different problem, with and without this patch: since
1aa43598c03b ("mm: remove unnecessary calls to lru_add_drain"), pages freed
by MADV_DONTNEED can stay charged in the per-CPU lru_add batches, which led
to OOM kills.  With MADV_COLD added to drain those, OOM kills only
reproduced when the drain_all_stock() work was delayed.  This is the number
of runs with an OOM kill, out of six, with memory.max=50M, 40MB in use and
32 threads faulting in and freeing one page each:

	delay		before	after
	none		0	0
	1ms		1	0
	10ms		4	1
	30ms		6	3
	100ms		6	3

MEMCG_CHARGE_BATCH is left alone, unlike in Waiman Long's patch [2].  It
also sets how often memcg_rstat_updated() and memcg_vmstats_needs_flush()
flush the stats and how calculate_high_delay() scales the memory.high
penalty, and those should not change here.

Not fixed: try_charge_memcg() calls drain_all_stock() once, which only
queues work on the other CPUs, and it can reach mem_cgroup_oom() before
that work has run.  The kills in the "after" column are from this.  352
CPUs can still hold 88MB for one memcg.

Link: https://lore.kernel.org/427fc2b7-34d0-487e-b72c-d5182c6ac6c8@nebius.com [1]
Link: https://lore.kernel.org/20260320204241.1613861-3-longman@redhat.com [2]
Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Closes: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Harry Yoo <harry@kernel.org>
Cc: Waiman Long <longman@redhat.com>
Cc: Anton Kuchin <antonkuchin@nebius.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
---
Testing details
The tests used an emulated 32-CPU powerpc64 guest with 64KB base pages.
The unused charge for one memcg was 126MB before the patch and 6MB
afterwards (a reduction of about 95%).  The theoretical per-memcg
maximum on this guest is 128MB before and 8MB after.
The OOM test used memory.max=50M, with 40MB in use and 32 threads
repeatedly faulting in and freeing one page each.  MADV_COLD was added
to drain the LRU addition batches, to separate the charge stock problem
from the delayed freeing of pages after MADV_DONTNEED.
Six runs were made for each drain delay on each kernel.  The number
of runs with at least one OOM kill was:
        Drain delay     Unpatched       Patched
        none            0/6             0/6
        1ms             1/6             0/6
        10ms            4/6             1/6
        30ms            6/6             3/6
        100ms           6/6             3/6
Page fault, file and TCP performance tests showed no measurable
slowdown in the emulated guest.  These results do not establish the
cost of increased page counter updates on large physical machines.

 mm/memcontrol.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/memcontrol.c~mm-memcontrol-reduce-premature-oom-kills-on-64k-page-kernels-with-many-cpus
+++ a/mm/memcontrol.c
@@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
  * Watermarks for a charge stock slot, in the spirit of pcp->high and
  * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
  * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
+ *
+ * A slot's charge is in memory.current but is not in use, and every CPU can
+ * hold one for the same memcg. So size the slot in bytes: 256KB, which is
+ * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
+ * zero.
  */
-#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
-#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
+#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
+#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
 
 #define FLUSHING_CACHED_CHARGE	0
 struct memcg_stock_pcp {
@@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
 
 	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
 
-	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
+	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
 		     !local_trylock(&memcg_stock.lock))) {
 		/*
 		 * In case of larger than batch refill or unlikely failure to
@@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
 static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 			    unsigned int nr_pages)
 {
-	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
+	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
 	int nr_retries = MAX_RECLAIM_RETRIES;
 	struct mem_cgroup *mem_over_limit;
 	struct page_counter *counter;
_


