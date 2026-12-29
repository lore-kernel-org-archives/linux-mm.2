Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4ECD606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IztK6HsD
Received: by kanga.kvack.org (Postfix)
	id 95F8A6B05B3; Tue, 29 Dec 2026 15:53:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 936D36B05B5; Tue, 29 Dec 2026 15:53:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 872766B05B6; Tue, 29 Dec 2026 15:53:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0993B6B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:53:44 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6689A40A4C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:53:43 +0000 (UTC)
X-FDA: 85598221926.27.BE8B0C1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9AFA5140005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:53:41 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IztK6HsD;
	spf=pass (imf09.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798577621;
	b=buTLQVSpFIZ5i/dftn7oSw2m1oQKwF5bcdR7IMCWZZkCFPROdJ8RDSskLZvuKjzF2j2LAV
	n9fi2My3L9+q0aBQm6bK775h2nC2a+R8ypr7Pt0C8EtvmTJSKQWgdP6KO4nDhD6JXc1Lnj
	Ty0LnrYr2Fz+xDFheLI4NrHjqErHVL8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798577621;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CB8xg8CcDFxPGCXEZNRfVlPdEubq5kTlFXq5txmyL68=;
	b=IYqJxOtxcOdXmEMqjTlg52w57ihdUXZk62yFxgfp00dk3aIrDhnDLVzyqdJitf03RoIPor
	Bf9fIFePivOhIPsAuSaLOORvYJwk9ZiK6Iu4pzoIhLXNSbq2z2JDSD/sOxMsFl8xdou6RV
	BhzeLl6ypCTKHMR40QhS6Njrk7yGiMk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IztK6HsD;
	spf=pass (imf09.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2C6340E5A;
	Tue, 29 Dec 2026 20:53:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874FE1F000D9;
	Tue, 29 Dec 2026 20:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577620;
	bh=CB8xg8CcDFxPGCXEZNRfVlPdEubq5kTlFXq5txmyL68=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=IztK6HsDXnkqQjykc2gRJSGnGH17lXLGZsJwgHBcpCkQtVKuM0O+Xb7qcPFxgS4hc
	 jElEd1vovPSMPWZqEBg6hb9HTzUBfEFCQ4pXsEFfbQR2n5Ncn9e1iZlVM5JzP7Ne7S
	 n2/o8MSLgoUJ5siPIgHRPQra74EQRCp64BBjP8TQoR4bGQHB2UBJMeGujrYyWzoe2s
	 pWDn14CATi/IbDEKxcA66SwhTsEqeSjal0b6Hws/Hh4DpWpiv40cVG5ZZZjZRYCbp0
	 SBd6UM+IeQircPe3OkcfY7BlT5yZXkCPmbl3WAOx+RdSTaBpxc/1RtmCpVssatA96O
	 HrSfJ7Cyy+hkw==
From: Roman Gushchin <roman@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@suse.com>,  Robert Kolchmeyer
 <rkolchmeyer@google.com>,  linux-mm@kvack.org,  cgroups@vger.kernel.org,
  Shakeel Butt <shakeel.butt@linux.dev>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Muchun
 Song <muchun.song@linux.dev>,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
In-Reply-To: <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
	(Andrew Morton's message of "Tue, 29 Dec 2026 12:35:32 -0800")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Tue, 29 Dec 2026 20:53:40 +0000
Message-ID: <7ia4zetnrep7.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9AFA5140005
X-Rspam-User:
X-Stat-Signature: x3w34m9rdxzu6dj416rdpmtjjr7q5e79
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798577621-605228
X-HE-Meta: U2FsdGVkX193JVPZZmW15/OeKKdGTc/yXNugcEyaxi1hNe8hsf9ab35ApM9DCATzjAtAZIlO94ezUMeXvRNolJZbkn3LTc2/5MrRyuEcwxIk68033Rpj11SFnRMxOH5nUEu5eiaWMqckV0Zqy8t+2BeXge91ib8HYbMy38R5iqF1jaQ/2/do3OWOCSEd/8NTzoIGF8mNlzRkOwwyCDRynMWXbdLxlmTVzFX5hNTqChHQtTmilikbuvPxSyfvlo8ZBT5Cu2L59S6gjndEixjQYLkIzwcPQqXflBtqJbcDjydamSA6zydAQPYREm6CdU2Y/mko2e6QWA9V4X7nLLQg2iHg9mTOxxOIohDp0pPOs881mW+H0QQmnihXNmYeN5hwRbez0gzR1+7vMUHXPxT3YTpgOpOZVQ9Nym/3bwxThHWryQwzoGu1EcIlLArsiqRvmfKYS3QqhJgTbNXwCrbN2ERIB7crMrp7xWjLWra3yGK7rTIvUEC1Kpk8u7OVHY/RLScGvHHEh/TG8CCMq43XNqJblwZM2t6Vcfkm/jAitg2QL0v+2kVZp9dS9ObktjmNqHnqnMEIzEhtvRrYqQEvb7o2IrESIBy63vbpan/Reh7a57Alpw06ETpWLaqlUBeibSKXNDionmyxwF/KQpRe5sanKSUSmcMmpHucUF0imUfOTB8K/doxwbDCXTektUJBnjfDTVABNRJwU2HpmysBhwdKLGmcpLnuuOmKpZtuVAcwgZUIG+BS9iWnNdjkrg0KdpGGXUEi0QKbIEM8HpUkatKTqOn6xNRFndV7riuocX2I8OGQNbR5z5y+ojrHajxC1dn0T7f4TUMFIkkJYlWONdQ8zIMLGp7ar1HyxPr49z71Eu2tn2PnFWdlcYKFeA4dkzeA38fj872DTnNY5npnUTiGxAROS9g1J1ziGfii/8N/OZsHmkMnBbYAb8Rl+xWAxjOoB+wDfX2CUUloxMq
 yoK3OlTD
 5zWOc1qUbRwbPkS/PYfpNgQTwff8MuhcyBbSs9bOCpw5i0aeu4NeBpROina/aMhnk8qIxAKsxiUZC5n2VJAEE1hcXUTHLnIHFd+lHXsSGd/UBF0BlJ26c6xKSFG6sEllu7YI1C/cV07/RAwvzhYfVXiJssYY9adNvXUIvR0UEmDth33aAJ9Cc+J8J4lcy9HeJ/q+efdwtsBm7THW+wnIfXgu8ufBq/ILanZIbEX057mOov4aBdoZ86TwckZCw1qG5DmS/7Y7uzDP3roc1Ue8Cs5RQZ/LlYIH+tSqfjHFDznTA6HYk3l8KwgYFs6jRaaVrmEjZPnzL6wbX3g16w/r5SugG1Ck5LUQJjO2KAOsO8B2wJT1cgVAtsrHOOFQtJTF2vx9lmAQnagi2C2jNTvYtR81yeL821SJ5VbYA1VEXoyarbjALEUjzJHG9cGEzPCdNzsezYVtp1LoAH1LVl1CAoVC11peyTNGUjv/kHvglco3hdtvgvtwwqfTo3Z8gpgMR+igM7Z3nlI8Y7mPqON4DPX2+r4yBm5KD8ACEWtTqp1pTo6EsAJXbOAH/w/ajsFeP2jgg7AsZf4kfxtHarr9pwAXOI3PTmrN3MvPiL5/uNgY1+JNFAiL8Ez+ay0dBI4ix2ngDaZ6gYN1VV70k6Eo7RdPfI5L26ivPYNvS7zRDmG/rgcSTyKl6Ja846doOd1TJmSSxCi6CiuCVv36MnQjD44Uo0xUew8FMOstL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Andrew Morton <akpm@linux-foundation.org> writes:

> On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:
>
>> This is an interesting side effect of the change. Pcp charges live
>> longer because multiple cgroups can cache at the same time which is
>> obviously good for performance but more caching also means more
>> consumption. As Roman said in his reply we do call async drain_all_stock
>> when we see a memcg over the limit. I believe the right thing to do here
>> is to wait for those flushes to finish before we are getting too close
>> to OOM.
>> 
>> Something like the following should help. We need to think deeper when
>> exactly to wait for those syncs. I have chosen to do that before retry
>> logic. But we can certainly conclude making it sooner. Or maybe even do
>> that synchronously for the try_charge path. Waiting for all cpus might
>> take quite some time so I would prefer to do this in a real slow path.
>
> $LLM got upset at this change:
>
> : I'm concerned that drain_all_stock() can simply return if its
> : mutex_trylock(&percpu_charge_mutex) fails because some unrelated
> : memcg is being drained.  The caller sets drained=true anyway, so
> : wait_for_stock_drain() can end up waiting for work which was never
> : queued.  Particularly relevant with lots of small memcgs running
> : into their limits simultaneously.
> : 
> : Similarly, schedule_drain_work() skips isolated CPUs.
> : 
> : Also, wait_for_stock_drain() can perform 17 additional scans of all
> : online CPUs and both sets of stocks per unsuccessful charge, even
> : when there's no outstanding drain work.  And a successful flush_work()
> : doesn't necessarily mean that any useful progress was made, yet we
> : retry without consuming a retry.
> : 
> : memcg_wq doesn't have WQ_MEM_RECLAIM.  Are we OK introducing a
> : synchronous dependency on that workqueue from the charging path,
> : particularly when charging from a WQ_MEM_RECLAIM worker?
> : 
> : More generally, this leaves us with inflated memory.current, potentially
> : premature memory.high throttling and unnecessary reclaim, as well as
> : the separate OOM path in memory_max_write().
> : 
> : I wonder whether we should be looking at the amount of caching itself.
> : With 64k pages we're permitting up to 4MB of unused charges per CPU
> : for a container with a 50MB limit.  That's rather a lot.
>
> One problem is that try_charge_memcg doesn't handle 64k pages well,
> mainly because MEMCG_CHARGE_BATCH assumes 4k pages.  A batch is 256 KiB
> with 4K pages but 4 MiB with 64K pages.  This affects charge caching,
> memory accounting accuracy and premature reclaim and OOM kills.
>
> I reproduced Robert's oom-killage and when looking for a minimal
> backportable fix I came up with the below patch.
>
> Problem is, it has "reduce oom-killings", not "fix".
>
> There are two interacting problems:
>
> 1. Excessive charge caching.  Unused per-CPU charges consume too much
>    of the memcg's memory allowance.  The below patch reduces the
>    maximum cached charge sixteenfold on 64K-page kernels.
>
> 2. Asynchronous stock draining.  The charging task can exhaust its
>    reclaim retries and invoke the OOM killer before the remote CPUs
>    return their unused charges.  Your patch seeks to address this.
>
>
> And that's as far as I've got.  I'll have a poke at 2: today.
>
>
> There's also this:
>
> : Potential performance degradation on large machines.
> : 
> : On 64K-page kernels, the frequency of page counter updates during
> : sustained charging could increase sixteenfold.
> : 
> : The concern is cacheline contention on the shared page counters,
> : particularly with many CPUs charging into the same memcg or its
> : descendants.  Emulated guest testing cannot adequately establish the
> : magnitude of this cost.
>
> Which I've yet to get my head around.
>
>
>
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/memcontrol: reduce premature OOM kills on 64K-page kernels with many CPUs
> Date: Mon, 28 Dec 2026 13:25:00 -0800
>
> Small containers on 64K-page machines with many CPUs are OOM-killed while
> using little more than half of their memory.max.  Robert Kolchmeyer
> reports that after moving 72 to 352 CPU arm64 nodes from 6.12 to 6.18, a
> container with memory.max=50M was killed on 96% of the nodes within 24
> hours while using about 29MB.  memory.current averaged 282MB where 6.12
> showed 78MB, with memory.stat unchanged.  Anton Kuchin reports the same
> for small Kubernetes containers [1].
>
> try_charge_memcg() charges MEMCG_CHARGE_BATCH (64) pages and
> refill_stock() leaves the unused ones in that CPU's struct
> memcg_stock_pcp.  They are counted in memory.current but nothing uses
> them.  With 64K pages that is up to 4MB per CPU for one memcg, or 288MB
> on 72 CPUs.  Before f735eebe55f8 a CPU cached charge for one memcg, and
> the next memcg to charge on that CPU took it over.  Now each CPU has seven
> slots, so the charge left behind by a task which moved to another CPU
> stays much longer.
>
> Size a slot in bytes.  MEMCG_STOCK_HIGH becomes 256KB, which is what
> 4K-page kernels have always had: 16 pages with 16K pages, 4 pages with 64K
> pages.  try_charge_memcg() charges that many pages and refill_stock()
> caches no more than that.  72 CPUs can then hold 18MB for one memcg.
> Nothing changes with 4K pages.
>
> A 64K-page kernel now updates the page counters once for each 256KB
> charged instead of once for each 4MB, the same as a 4K-page kernel.  Page
> fault, file and TCP tests showed no measurable slowdown, but they ran in an
> emulated guest, which would only show a large one.
>
> In a 32-CPU powerpc64 guest with 64K pages, the unused charge for one memcg
> dropped from 126MB to 6MB.
>
> The test also hit a different problem, with and without this patch: since
> 1aa43598c03b ("mm: remove unnecessary calls to lru_add_drain"), pages freed
> by MADV_DONTNEED can stay charged in the per-CPU lru_add batches, which led
> to OOM kills.  With MADV_COLD added to drain those, OOM kills only
> reproduced when the drain_all_stock() work was delayed.  This is the number
> of runs with an OOM kill, out of six, with memory.max=50M, 40MB in use and
> 32 threads faulting in and freeing one page each:
>
> 	delay		before	after
> 	none		0	0
> 	1ms		1	0
> 	10ms		4	1
> 	30ms		6	3
> 	100ms		6	3
>
> MEMCG_CHARGE_BATCH is left alone, unlike in Waiman Long's patch [2].  It
> also sets how often memcg_rstat_updated() and memcg_vmstats_needs_flush()
> flush the stats and how calculate_high_delay() scales the memory.high
> penalty, and those should not change here.
>
> Not fixed: try_charge_memcg() calls drain_all_stock() once, which only
> queues work on the other CPUs, and it can reach mem_cgroup_oom() before
> that work has run.  The kills in the "after" column are from this.  352
> CPUs can still hold 88MB for one memcg.
>
> Link: https://lore.kernel.org/427fc2b7-34d0-487e-b72c-d5182c6ac6c8@nebius.com [1]
> Link: https://lore.kernel.org/20260320204241.1613861-3-longman@redhat.com [2]
> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Closes: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Waiman Long <longman@redhat.com>
> Cc: Anton Kuchin <antonkuchin@nebius.com>
> Cc: Joshua Hahn <joshua.hahnjy@gmail.com>

This looks good to me!

Acked-by: Roman Gushchin <roman@kernel.org>

The only thing, after applying this MEMCG_CHARGE_BATCH is not charge
batch anymore, yet it's used in several places. Probably deserves a
follow-up renaming and cleanup.

Thanks!

