Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7298606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I3FvLiHu
Received: by kanga.kvack.org (Postfix)
	id 5A2986B05B0; Wed, 30 Dec 2026 04:12:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 553BB6B05B3; Wed, 30 Dec 2026 04:12:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 443DC6B05B4; Wed, 30 Dec 2026 04:12:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C7A686B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:12:02 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F3071120B5D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:12:01 +0000 (UTC)
X-FDA: 85600082442.19.98B5FE4
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf02.hostedemail.com (Postfix) with ESMTP id B0AA380002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:11:59 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=I3FvLiHu;
	spf=pass (imf02.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798621920;
	b=GYjNEfkkt0RdRIkxZDWzMPEwPRy4oaIfmW69fqtYh+QJoysrMLHPFCGgfhS1Lz2+qnqm5/
	i4QdsHitUsefSCKIFMlwzwz3bxxHocGwkN6DBRT2T7l+R/cV3oNqIKcqxMSTyWw/Vcs5WA
	SLqDOh3Es1WQDBJlRzhRW+TSTkxHl+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798621920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JWklCyrGTPEPNEnFG3fTyRvfrarHBSTaxH74hjKcrjU=;
	b=yPj4Guz2pCK4euy+JISeFfYY2c/icbRDE+QinxHQDGx78gHrEK9Grg62W+iV0a8y1fwuT9
	8lj8HY3/g1GI9Pfd06V6kPOFahh18BjU6A8jTyfjMF/zv6/kjTs6fVIVz1RIbiFRmkazry
	bcKijXzS5HG/vZxVsbKN3tCMALlfe74=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=I3FvLiHu;
	spf=pass (imf02.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f16b711e33so1800052f8f.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798621918; x=1799226718; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JWklCyrGTPEPNEnFG3fTyRvfrarHBSTaxH74hjKcrjU=;
        b=I3FvLiHuXvsQdmJla6EkGLxSme1MdA12JLPAdADJGQFNdBgcDwlHdOiGGrCAwTdwNT
         pztsL7dAPL783roQaii7WTaQP1xrzS9lYitEkj4PdpnSTN59Lh5RdTwmgHdv1vLgvbpM
         t+DU4EHxfMPdYBIMYbYULy3VT/uHPV8jsi8pvkapq55TFQb5atU3pzE6aLALq2EhNuDu
         oYgakDyhcBrBArT81IJDly+1IwWtEx3QCxeU6Xa1USYTEWxeD1Zxxu6u5xFZiHyG9dcg
         3wbRjE4lm+kTjrNyjFqiseMGL4a8OMgufzECSbfp5bmjXSwrcm0vybTix2R0GMYURhEi
         wAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621918; x=1799226718;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWklCyrGTPEPNEnFG3fTyRvfrarHBSTaxH74hjKcrjU=;
        b=Rc09B488Biy+3nx2/daevPBR6mVfxisYaiTXBT+DKMDIUb9GnzDXKz4AtedqUYNsWt
         KHtCmgOxDtcnIwwFYFWNmoFwBBnS3mgB6zXuJ9xe5iP71j0C+/SbDukzAqTsm3VE053y
         +FRh5872FYjeXVZ2GMNYXe97FlOmbkQ4Bu1tVdr21ZMtLLghWtFTuVPvUfOmw0NxmcMt
         WWqCI9m1UKqnygiQdYp45TxqXRXBsCHsHXtagrRvoM8n0GQaNpB6Q7g7+3CDwiRtHRjw
         HpXe0/Q76X4CTI+ZCz55YCTuiufAt27AemfCW8Mp7Okj2sBuZa5J0mqo9j17Mj+ZSwPg
         x+kA==
X-Forwarded-Encrypted: i=1; AL+hErFEefwvcWioH9su3EdtS+mQdLP8RxcXop6nE5rtWPGqqspeTD68TWVQx19yPlfq/3tI6wygTxmlRg==@kvack.org
X-Gm-Message-State: AB4q+uFPAq1U5pBWYHpDVIYh4ZO2LRoxWwfIJ4haruhSMs9nkun1MdRL
	9gdc4wGBbAi40hkIixls/BgoXkM8aYfaJOrNyTD89KIz68HIIc61pDK5p/6kEqAScYY=
X-Gm-Gg: AZFdTZdAR/7iqW9cX6bKxWX+aAx/amlrzr/2Caq9A6WfDP+Y5FEQwFrVtLeIDq4VfJQ
	hg+WHmVytIhsCWKkBR4fDO7G3nvTfOK5YzmsqeHEoZYf3ppN1kpz2ZRn5awyoiTA/cZ77wOKgYN
	weezeyYsTM7Ld58bg8GkC0GqdMMIuRHKHLLlHLJDxxzYFBVFINKuG5I+zlhYarZy16NJW/XoxjN
	fMdtH7uupPUvYdxa15GDjkNkUrq5isG4pY7p6uJ1ZUBwEER1DOYqnuX5Q6WzazcvPIecQABobhe
	jW82ATpqGIJYxsqy85MOsfzQNByYEu3xrZldHzDbeUMy7A+4rp0C1OzC3vHrRBM0Y6B/a/Ib9Bt
	pCquXHroFyzOjIzbYTKGKsZw7dP0TYfb76kIs5MlDD+YpyxTYQd6pUSb/9+43j1qH2u2ta9yNSS
	4FIuZZVJ7X1cPVsJKLaoUFRxf5l/qQe0y+gAL7Vf3G36XxXUxtlQMacBU5oq1Szj5HSPHdy4cmV
	XFLmugRhjgWnzs7/i62sUQlGZC0XaL1/iQPPcg8T9j0fj0O62crYn1UFVr3bcUb+d+zVUClpFO6
	W568qowy9PpCg+r2RoqWzIGvaz3/L1ikBmPBuYKiChAfpUrt3lU7aCdhlfrCmQ==
X-Received: by 2002:adf:fc47:0:b0:4ef:b417:8a91 with SMTP id ffacd0b85a97d-4effbcc94b9mr30339290f8f.38.1798621918212;
        Wed, 30 Dec 2026 01:11:58 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm49594170f8f.15.2026.12.30.01.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:11:57 -0800 (PST)
Date: Wed, 30 Dec 2026 10:11:56 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTK3GA1F9AVwcYs@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
X-Stat-Signature: 8w69mdm3f14iq51jei6yhjebd8nmyahg
X-Rspam-User:
X-Rspamd-Queue-Id: B0AA380002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798621919-817164
X-HE-Meta: U2FsdGVkX1+IADMIC5Ox9AbY+sO2Y98522gCyCSU4DO4wA/WvgU6k8FgcfZsVp52mRaw5+TlKO3BgsYjBtyjUR0InM4zOHLakQHzqHQzpJskrf/C+oExbB+N2yZBXYjKZmstuROgzZyQEwfXVan5wGUKaQ8t/bI4dlL4LH4hsa8G5fhIPdGixbz0J6HICks/j66gEQo1e65vb41402YqUiKaEW5IWG16rQHok/zRu1T6W9VW5DljgeA1QXMjAOQvier99NhwC/VXX2xeymCe/UnXzVmXurdvFrqWCgjTLk7f1h/WlbEYuvttCJJQXoFRQ+8b5vxxn82Hs05yvAJSpyH33WxRjSRsaPb7hUq0FruXAnRdhuLnKw4Qdp3UywdxYpsiyWkr7uTJrU/C1J8MK1Sw1Hsj9FGccweC52bn8I8PbOZ2svSR7Grc8irV3yD9YC4iL9K3AMyFzsdo3iPWLUeNyo07zM32U398qaB3ytR1T/8IrlOKnS7hb6WhGn6Gz/6IPpX9F7szC69obvSTkGsGzWDCAihwsHPXJu4330l3RcFD8dJGMMt2IRFKnn++iNeo5K872jt2YjITZEFLjS/wqFLe4VzkANfQaerEsoTKI0rl3Zy13Z3cGENVloKCsXUjibgaA820YZ9Dlxw820y6ypTq23uX8y9/l2TZuDawQFIVVP1ObKxNdr1yfvCWNqrA2x0ujhDDB+FIzZxjMmOL4YY3Nh/80NDcT59NSeIUaKA9VGxJnyv+bRU5iO+HbdrSDoa2tdW8oOqy7kcHnydnim1GFkGc9CirzZaTSjvN30pcLN03MA22Bb/Biv/v7v0L4qN5WX2IH/Fe8ZBmyedZrljWQBlgGxsMmGoPwfcw6/i0XXNo4UIUuRleeezfjQPzBaWRySliLLgNp5yaFUiR1lXcFvd2zQV64YClyV99Z3Yboxhk8elnaPxl8nVtgWhJfjlU6OVCZkrqrRf
 x+TMEP8B
 YlqYVrPvyVY0trAGYKItAjITPl+oxKoLoCAL7Rc/A2VZObDv8qQXtv5RlCcpMiEeHDtudZZFLBxfNlDf++e9Q4rMejQNo4LxHe1LzbTaMil0xcpNVmvScUgG8C9U0YSCI3Z9VV9Vt9X8P9EeYaBkk9YX4ExNDro8qJ2gr9pTu+nklrIG7uNZBtU5s6ne43Nj93cBsLL+hkWO7nVXeoyOPE+791jqaz3RKN8ruGN9ls9NC+mkjsOqawckebEFCNDhp7y3SjHnysSNnJRFoWyUA8IkdZFXZKdVjA+MgTFVEjnqqeWsml9v43d2qnqX2Z5xPq0fIy8By3zJPv+00Lre6TqllVoauIoPgd8eu920zxgIlbLxvR1lsOrT6ndN6lJOEcaJFbtD2XKLOy58ERfeaaeMax9dG0ahcJbCgmr+k6mNpNNouw7I+woo2zjJRMTDzNSsS4hMiZBZ6YagRyrx/CspAWe71/XlqDN7OGTdW2A82cq//5Sz3XhIB14s5ZyFSL/Xi/bKZW/mql1cxKnXGyV7FELLtS3vg7VMJJql/KsNiSa93VoXgHtMT22PVdwRhx39mpkC05+RdfYiUP/GmNPI4z+Mh14oScRfvXrJze85IbOAJYmQ2RU3tY1N9C3VJPYmQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 29-12-26 12:35:32, Andrew Morton wrote:
> On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:
> 
> > This is an interesting side effect of the change. Pcp charges live
> > longer because multiple cgroups can cache at the same time which is
> > obviously good for performance but more caching also means more
> > consumption. As Roman said in his reply we do call async drain_all_stock
> > when we see a memcg over the limit. I believe the right thing to do here
> > is to wait for those flushes to finish before we are getting too close
> > to OOM.
> > 
> > Something like the following should help. We need to think deeper when
> > exactly to wait for those syncs. I have chosen to do that before retry
> > logic. But we can certainly conclude making it sooner. Or maybe even do
> > that synchronously for the try_charge path. Waiting for all cpus might
> > take quite some time so I would prefer to do this in a real slow path.
> 
> $LLM got upset at this change:
> 
> : I'm concerned that drain_all_stock() can simply return if its
> : mutex_trylock(&percpu_charge_mutex) fails because some unrelated
> : memcg is being drained.  The caller sets drained=true anyway, so
> : wait_for_stock_drain() can end up waiting for work which was never
> : queued.  Particularly relevant with lots of small memcgs running
> : into their limits simultaneously.

Is this really possible? We check for eligible memcgs in the cache and
flush_work should just bail out if there is nothing queued IIRC. So this
is not really going to wait if nothing is queued or executing.

Now trylock might really skip to flush and that is a real thing and
something worth addressing. Something that could be fixed by
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 8ebfa5386cde..d50dd4304960 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2405,13 +2405,13 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2448,6 +2448,8 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2903,8 +2905,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		goto retry;
 
 	if (!drained) {
-		drain_all_stock(mem_over_limit);
-		drained = true;
+		if (drain_all_stock(mem_over_limit))
+			drained = true;
 		goto retry;
 	}
 

> : 
> : Similarly, schedule_drain_work() skips isolated CPUs.

Correct and deliberate. We just have to live with those caches stuck.
Ideally a sensible workload is not mixing isolated and non-isolated CPUs
in a single memcg.

> : Also, wait_for_stock_drain() can perform 17 additional scans of all
> : online CPUs and both sets of stocks per unsuccessful charge, even
> : when there's no outstanding drain work.  And a successful flush_work()
> : doesn't necessarily mean that any useful progress was made, yet we
> : retry without consuming a retry.

Yes, this is why I want to execute this in a slow path. How much we need
to optimize this remains to be open.

> : memcg_wq doesn't have WQ_MEM_RECLAIM.  Are we OK introducing a
> : synchronous dependency on that workqueue from the charging path,
> : particularly when charging from a WQ_MEM_RECLAIM worker?

It should have WQ_MEM_RECLAIM, not sure why it doesn't. Will ask
Frederic about that. Worth a separate patch.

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

Minimum backportable fix would be
MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
sugested by Robert.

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

I would rather go with Robert's trivial change to the batch size and
deal with the async/timing nature of the problem first.

Quite honestly small containers have many more problems to deal with,
caching is all over the place not just at the accounting/charging side.
We've had some reports in the past before people understood they will
keep struggling with those low limits.

Now making caching more dynamic is certainly a noble goal. It certainly
makes more sense to cache aggressively when we are far from the limit
and the limit is large. I would much rather wait for Joshua pcp move to
page_counter first though. If merged that will change things
considerably.

Thanks!

-- 
Michal Hocko
SUSE Labs

