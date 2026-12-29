Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65060606A6AB
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 09:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QgmB9ws4
Received: by kanga.kvack.org (Postfix)
	id 5EC846B05B0; Tue, 29 Dec 2026 04:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59DBC6B05B7; Tue, 29 Dec 2026 04:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B3A26B05B8; Tue, 29 Dec 2026 04:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2954E6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:41:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8AC83120450
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:41:29 +0000 (UTC)
X-FDA: 85596527898.05.7462D6B
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7D0B780002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:41:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=QgmB9ws4;
	spf=pass (imf02.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798537287;
	b=oBxzMBKzaZCRkrbUWbTL7nZKnVws1cE7FwMim1bOvVOlY5FXMOsIX/AZ8ZPQYiHjGfHtHv
	UQA85hPlmNi8U3v56+dbmXe4y8zSDcMgcbfATmvMaIFcVh0MGyM26NxEtWLZ43dF5uYodu
	nUtijWQj5G2NXqONecPjAOfbL+GY/A8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798537287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
	b=4lkbe4Y0QFA1dxLJSz3l5Lt270V/G7HSTtX2pBICfguKrijewqk/OyoKlIhnbQcyszO3hh
	YSSHYq+C0EE2FCOg2s8m2HWmbuFi9dyeQHPPrLnkoHk5lpkPu/29U1a1/23t4QLQEx7ueM
	yfqMLwTeI6P7K2IxNQ7oft3BglYX0EU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=QgmB9ws4;
	spf=pass (imf02.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so826277f8f.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798537286; x=1799142086; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
        b=QgmB9ws46zqgjnMUucRvdMFO7cwkQdWjHbYLbPgAAOiGH0YtSU8yvvnBwPzQaTcAeD
         5Wtem+XOLFaIEMarvotipolfM2zWnMuB0EzgSHLtKog2qYoaODrmhXb2qzHcrxMCxsz5
         uNaSMQfnZL4V6J59gQtvoGolOaBbH2GPsUcxQPsMX4Ua295OcM0n5ecnJM7LcmtJS6G+
         rEYczJ9xFz4jjht3aIZ/Xp7KaYuXrg0GkDS2eATF9t+HvT1XqGhP+D+pJQvtmobCFL+i
         WbLOTNRpQ7pNfh9iMwpiyUP/gwsWuuFiBu/CLlb1x0uhC1KksTbsw8R57u24nC9HeN/I
         zbrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537286; x=1799142086;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
        b=Y2uOX/AUGUXaiWw+pETlbsPQPbmJQ4aeLr5UUwIMbwPJZXGyvWFLHV4zrlLp6JuBNv
         LPwF+kj788lHC+PermqzWh7s8kJ3nWfSoUgbEtaX0j3ukpUDwgxxLiFyeVnKXSioW67/
         OAUGizF/V52Efru5MnoNh6LIcrnv3KxZOlUZ9fUUYRsnXfFhpna56qe5MIBoRBPWN2oS
         RnV5a//rNVuEi2IUMf3gCPYb/urrDDqRB53kBq/Gv0bCHuFaktY/VkfIWraFvB3wyChw
         LHbf/g6wbG0Fmyl8wru7hFV9sv/0cu68mF52gbt/aynwIyi72yx4GIa4hrx9WvcOsS4o
         NUfA==
X-Gm-Message-State: AB4q+uG5zudsSlRTi4auUncKbqe/hiKfffq14GPR0T5TU+E+tFNNStI7
	2vgwbzTywTkTGvvZrntn1y7fVPdWNsbj9SfuDAYHDShFttNyYJqu59Ka5y4MjHm2vws=
X-Gm-Gg: AZFdTZdwtysntbUDg3a4J34buK724WqcLoouz5HCgLGoigIu7AKm5wxK5D9DxxFXNdu
	6UzUeOtrsr+k4qyFJ9poKsER3q6TC9EG4DJ3B7f2WfbZW552D/c8A0wRqxMOdchvjf7byukdT+V
	jMw33Z+4Ly/dzkqoNdREiRq1AisXy2nVgFO49RkX4SyW5iDtnvNaRHAwcGXJSwaIrftBo4Wl234
	78kwXkwE5f43YUWpITrEi4EDUAJs7Joxef6ypoXO3L8xxITkktDV4VmrRst/wSZIhGMK/1/fs4b
	B1uhGfUZBU7Gx6SJk5aWUzNpZTxoxYZTQHYj4tkvMvMk/2ejVcXxTtaFlHlqHzi+plXjHVFQmqc
	XBUxYbc3XbnqvPQcjKpaCvqyR9tBc0qzKjJKcIdd28TlUTk2mf2DsLxvZfiUsRxMdImjwW8iklL
	x+11HGg1mkc4oH6FFrV2JrxVWonfxy6VaVpR8CBDlV26xB16q31ALfPSrFBPQMpXynIoetaH7zx
	9zNQhuoDQq/oUc0vqw+dFcrAzVzZbUJMKH4eqJMQbXGR46oaZ3jKhwMHbTLe0kKfvGLps/d7Zc+
	kQHd/rL/vdNwzOOtNa7cRPsprTYZCykeeknPImYtzQzvMNTkqqbf+yxL2Xyma8y9ztloGLB9oe4
	+Lkk6VFs=
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4effe7bd1edmr33677635f8f.41.1798537286112;
        Tue, 29 Dec 2026 01:41:26 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm43963747f8f.15.2026.12.29.01.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:41:25 -0800 (PST)
Date: Tue, 29 Dec 2026 10:41:24 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azOARAprF9M7BUnp@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7D0B780002
X-Rspam-User:
X-Stat-Signature: x89tz6d7c53q14s31dfxdaug94e9dzqe
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798537287-92391
X-HE-Meta: U2FsdGVkX1/T9iB8OSrZ8jZm9DTv05EXEPfWVvdVYI8ejvHb38HJwdqecsbvXGjTvOQclY9jcK279qAgBjp4W6pEkjAULscbx+UYPXVcO48oP6S08heI5mWH65YD+nfm2HCYIcpHwmkD0mTPlUCyoTGzIksj3DS6q8T6y86gFOenTQFjHZfHChnUiOPexSGCu0OIKwmvzYQi48Nb20EffhZOUHks229s8GBdBddSAslL/XqIttyct7+37BhyJPihocrXr5pf40lzGXTk1I4DTOby3PoGQZycjgkvKqstYrwPtC6FCZd/OotaTjgLkiTv+j3+ttaQ2DRdS2UMyy3D7Tr+4cl1WF33fK4IPa2o5VAAj6DYXaKDznNrEpaURv7o2S9DGkmDUvT0fLcLfs5hRM7763M0WfUQ9jamTeKRZhKjkUfaUJIPVyQDAVVO0druS4HsrIhZL7pgNMQZh6MzVUGkVazv3ULVQnc+WOpYTeMSAoGhOWHIOQgOLR8Z72YIZIY9YmOhYWHS/GRnrcfjawuz8Ta7hajz6Tkb6w80GPpaKFh25SCGLTDHRbe4sgJAvnxczRApcfRAFE2HDI+mcv4BtqCaTADgvHEUaiA6tClh2HWuxy3y1PkG6ALe0/Zb7j7f8Ifxegm3c7DaFd4qIDVcCrkuI8GgQv2V8LfsQ64C6y0ewZv5kpukbznMtwOsj/T5t3QzSxXFBxx+IMA/53BABb2X9DTXP5z7lAkRuueNaPU/2LZECH/7gbYDNRENth8IQ//ygt/zNcdFX80JJQ8yGU7nFTbcxzE+e2TJ7fnZh2nKkIo+iQrcdmx6A4LXZIWSvnU1FASAHCNSg3u9uurE3TjSkofo1vpg2i7x7PD/Wxpp7zc6ApVE2bUjqKF35hXTC2HoXsIfjT7FOEguySaiE4xoOGon8v6U9AvnF9TXetzCYdIFRVCDIdOS8lTQyVbJArDoYfYngayPn5v
 uW35mrlq
 +T4MrGFHSv6DG+2D2I1domef+OjzPCPVsqAMYYp6E5i0NayocLa+bpEiz0IeHmMJQkWlMrTDK3aL5UjrEnu8oYSbwCK/rCBbtVYMcPLjoD1DL7Q9AbPEg5qDPoqrXNetOX59M4w95qgfFo4+32qBTXbsqp1YHtVC47R+i7EBlvM+pVAbVhP554mIP1IV9kgSU2/aSF3acuL0Go6m72fv9Z4kQWtPipqLuV63WmeV2w9Tcd4gOxrXlsEVkbts5BV/oYwn8KdBoGPx9rUj2aaC4UqnPdUJbZm3IPeg5s+jdwIGxGaBIpCxE9opKCPOFy5EgECi18XPOgr6qvPU2LQ5sO/M7qorlk3JQrGKTYqhVzVrdk0zFbfnntwVCf3RN856CxA5mcnkXfkCWDrX0QkgJt2doMNRd9xfDUpKnNGgvg59EhBRiNfa5Ga9BN6f266KYau5x/T1i4/hEhtjrBwqI2iaFKzKX3jXg6joM5VRG0mwZio0NFVrUW3jsozx7Ill5Y57pmbLVsmA1aru4+dxHekRXlcf/TPyVbNsw3x6zp5Mmhi9/2Qwq56LJZVzIPt68akmGxBsZtj7XC2yyPdw816tDf7VJrOj8WT02ULDs3eMzQHc1F/orKUtRB3PfNg7O7EutI/gOvtKs+StWgsi9Aea4ki7lf1C751wH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
> Hi all,
> 
> We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
> 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> multi-memcg percpu charge cache").
> 
> Environment & workload
> ----------------------
> - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> - Standard Kubernetes containers under cgroup v2 with small memory limits
> 
> Before / after observations (6.12 vs. 6.18)
> -------------------------------------------
> 1. Higher memory.current without a matching change in memory.stat:
>    On identical hardware and workloads, system containers reported a mean
>    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>    memory.stat remained unchanged.
> 
> 2. OOM kills on small-limit containers:
>    - In production, a container with memory.max=50M was OOM-killed on ~96% of
>      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
>      container with memory.max=50M was OOM-killed while actual memory usage
>      was ~29 MiB.
> 
> Reproducer
> ----------
> On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
> memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
> lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
> memory.stat stays near actual usage.
> 
> Workaround
> ----------
> Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
> behavior) eliminated the production OOM kills and brought memory.current
> reporting back in line with 6.12. We're currently carrying this change in our
> kernels to avoid this regression.

This is an interesting side effect of the change. Pcp charges live
longer because multiple cgroups can cache at the same time which is
obviously good for performance but more caching also means more
consumption. As Roman said in his reply we do call async drain_all_stock
when we see a memcg over the limit. I believe the right thing to do here
is to wait for those flushes to finish before we are getting too close
to OOM.

Something like the following should help. We need to think deeper when
exactly to wait for those syncs. I have chosen to do that before retry
logic. But we can certainly conclude making it sooner. Or maybe even do
that synchronously for the try_charge path. Waiting for all cpus might
take quite some time so I would prefer to do this in a real slow path.
---

From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
From: Michal Hocko <mhocko@suse.com>
Date: Tue, 29 Dec 2026 10:16:53 +0100
Subject: [PATCH] memcg: wait for stock draining before retrying the reclaim
 loop

Robert has noticed that their workload with many small memcgs (~50MB
limit) on a large CPU machines and 64kB pages has regressed after
f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
way more memcg OOMs.
: Environment & workload
: ----------------------
: - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
: - Standard Kubernetes containers under cgroup v2 with small memory limits
:
: Before / after observations (6.12 vs. 6.18)
: -------------------------------------------
: 1. Higher memory.current without a matching change in memory.stat:
:    On identical hardware and workloads, system containers reported a mean
:    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
:    memory.stat remained unchanged.
:
: 2. OOM kills on small-limit containers:
:    - In production, a container with memory.max=50M was OOM-killed on ~96% of
:      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
:    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
:      container with memory.max=50M was OOM-killed while actual memory usage
:      was ~29 MiB.
:
: Reproducer
: ----------
: On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
: memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
: lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
: memory.stat stays near actual usage.

Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
reason is that we cache more as more independent memcgs are allowed to
cache at the same time. Even though we drain pcp charges, this is an
async operation and it might take some time and the oom might hit much
faster. Together with the page size and the cpu count this is clearly
visible with the above setup.

Fix this by waiting for draining if the reclaim path hasn't made a
sufficient progress.

Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e6406805f3b..2ae0c2508d5e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	mutex_unlock(&percpu_charge_mutex);
 }
 
+static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
+{
+	bool ret = false;
+	int cpu;
+
+	for_each_online_cpu(cpu) {
+		struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
+		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
+
+		if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_work(&memcg_st->work))
+			ret = true;
+		if (obj_stock_flush_required(obj_st, root_memcg) && flush_work(&obj_st->work))
+			ret = true;
+	}
+
+	return ret;
+}
+
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
 {
 	struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
@@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
+	/*
+	 * pcp stock draining is async. We are failing to make a sufficient
+	 * progress through memory reclaim so wait for those workers to
+	 * flush their cached charges and retry.
+	 */
+	if (wait_for_stock_drain(mem_over_limit))
+		goto retry;
+
 	if (nr_retries--)
 		goto retry;
 
-- 
2.98.0

-- 
Michal Hocko
SUSE Labs

