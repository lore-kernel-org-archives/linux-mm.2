Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 683B9606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oRvXxEO3
Received: by kanga.kvack.org (Postfix)
	id 3234D6B05B3; Wed, 30 Dec 2026 21:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FB066B05B4; Wed, 30 Dec 2026 21:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 210FA6B05B5; Wed, 30 Dec 2026 21:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BB1376B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:25:01 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4E9DF1A0C0F
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:25:01 +0000 (UTC)
X-FDA: 85602685602.06.0CAD023
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7FB13180002
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:24:59 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=oRvXxEO3;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798683899;
	b=JK3ZDyyPlsayb2n3/W4R/wySED2D9gh0lmihMC17oohmEH7K5xucQl5TeBdW7XjfQ47OLK
	Jf++ucfKco3ixW3okfSqtYfFr5hZXqEEriWl8Vf5whZPJCKkUe+eDjTf/5xQEGs15Ja03o
	BrTShUvjH7tHF/Gvw3WE2EDspte1Umg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798683899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q7jt7AJJLn3YtDY8TCR2LjuFWp7knIu9EN2Kr8YEQR0=;
	b=5RCE9KXO0jCCVHF3IiHupQcQKUDwoUY48jdY0omEXjUV9VfpPfHU/edkgcrcjovh2cr+P7
	OyOKUZX3P4vVGHekkAo5Q/XmZuxz9d5snSAp0wfbJqb4S9rZo/RX6Vl6+J05KZDFARJmXm
	kLDrjkmsUuUxJLOSzq6PZvZuPCwacDo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=oRvXxEO3;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96A4B6060E;
	Thu, 31 Dec 2026 02:24:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06A91F000DA;
	Thu, 31 Dec 2026 02:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798683898;
	bh=Q7jt7AJJLn3YtDY8TCR2LjuFWp7knIu9EN2Kr8YEQR0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oRvXxEO3cNGOXKSM+5kUoowM7aZz2VmPZgV13SZZqYfvZJe9ZXIOlgBj5Y+8hOHrI
	 Z1XTxGD30g8Z6vp9gA0BffpCJG1PsJ/ssJneTz2pX4W3sObidHsPlXgfMe90p9u7Nl
	 WhTKVRs2JHNePCbYtx8RCh/wQXlWxy8RMEuxEl/Y=
Date: Wed, 30 Dec 2026 18:24:57 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Michal Hocko" <mhocko@suse.com>,
 linux-mm@kvack.org, "Robert Kolchmeyer" <rkolchmeyer@google.com>,
 "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>,
 "Roman Gushchin" <roman.gushchin@linux.dev>, "Michal Hocko"
 <mhocko@kernel.org>, "Roman Gushchin" <roman@kernel.org>
Subject: Re: [PATCH 1/4] memcg: make the per-CPU charge stock page size
 aware
Message-Id: <20261230182457.ecb09bb1ca31d65c6816ac8c@linux-foundation.org>
In-Reply-To: <sashiko-outbox-293478@kernel.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
	<e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
	<sashiko-outbox-293478@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7FB13180002
X-Rspamd-Server: rspam03
X-Stat-Signature: hmsgnfmmzow88f1td63km8eat3iuqro9
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798683899-538748
X-HE-Meta: U2FsdGVkX1/OIlsQGVW2YD0y3n0jGo54JK9yjHjZRzdHW//YlExn4C2U4VBJbam1D4+1pkDiv2/y+BrCS5qWHJFG65V10qtOtInwAIB8Ai53X9BcJylCl/cL+OjyZZKsG76gBCRDtqiNE9JTEGHiDIMesUZ/D42rwm7GFJr7Hd3bICNMQeudnY/DBWNrDdFbUBVid+xPX8uVx6KwjO4H4PN6XcAd0ebXjK4vrU3fGsKQJRMC1OCf6Ae7MYSqO2EgYJ4/1cc3n4jHQncol0XFcOxg9KPR4NWb909zPqx7I5EOyOJH8UG6N7yrPmR+0YCitIuauNNlIaMaiva7O3np/HyYywRlghG6l2VYz/41hzzwRNLIlslEwGUCu6r3TNl6m4uKJopzDia9b91XQvSXuksG/TceP1yrhveCBBMpSrCCllSi806p0Vrv2gXkeDjhd8cZk3jVVGXk6GU1m3sgoD5AIVzt106QmpS9pzadNr5+IYeJAJSJd3vIZnpip8ba+G9n387EHZNBeBFgi2jV+fU0ym+Tp8CYIdx+9buhB2P+BkgZkGMb8jvJ66e+gwVmNY5ZbO9F1u0lFlCrjfTpcyKdNHXdDh+FC+ahmYwXDiiBzXIo+YzCJ5ER6Ch0GfW1JRhCy7TPw/wFbJOLjkMAGi5rtUeZ/Zrp8EN9w/r7QCvv3Fl3hOMButpy8R8Eo951oRLpHJAI5+8VnMET2ZhWr3jizq7aae5zdRla0RLtPc8RpxwjBupkSKQOfP9yy0A7E1IwsHj2/mFN8DEWjaKNMq9GUWFT5YBhJGVmGpLIfNBCg2JEJZvnIKRzJlz8qfDgmSLZI6rP9QuTeZ/t6ScqYHgYHTxdQkdCE37OrHkOo53a6lsaBjuM5WWIfaaBj17pwNqk9SKCzXmSH+U/H0KsqECgPglMgbZ7+A5gfk8gjUdCSWI6M8Kc5ETlV/LZ0tt/NEdqphHTiN5GperWFMx
 Hz7byiNg
 /EI1JL/iiPJ4ZbgAIEXFU9KD3bQ0N2fErARuJukdu1GYi6nj/7ZQnBGwbQ7N/PnplZU0ARiP7U5T/ZR8NpBxtSlHQ7UiKr3KqJQU6P0Pw2NLs0auDz4I8BhwG5IYG3EhyI+wCTePxKcnJIPTXsR50Zzl2RZRn9y2Y3gO1mlhloBflOpDS5gM3rA1SBylPrenv/XUKtSDno9vKiz7Y/25rqAjZT132rGFWQk7/kXAeHLZShBhzKQuJr5fCesq0dI6RrPMnWuYNSSJvC4KEN3VckmMAaNaq1r3byDcLrGSQFHIFhNqIqJ5hwyQHM8JhPHAOFQou/scJ3vTjxqjEcNuP58HAsexFEhtn3g3uzBUlEMjvc6eKk1GrefBptQe9uv8a4xTlk16rR1+Bk4BZb5PfThhxSdPfPNOiWp7H2OubS9n8HerCAb9XJevmfFjoNtnpSUpDoXkAi1R8dFY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 02:06:24 +0000 sashiko-bot@kernel.org wrote:

> > index d2f747b0c5614..19241dac727c3 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct mem_cgroup *memcg, unsigned int nr_pages,
> >  static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
> >  			    unsigned int nr_pages)
> >  {
> > -	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
> > +	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
> >  	int nr_retries = MAX_RECLAIM_RETRIES;
> >  	struct mem_cgroup *mem_over_limit;
> >  	struct page_counter *counter;
> 
> [Severity: Medium]
> Can reducing batch here cause moderate memory.high overages on >4 KiB page
> kernels to skip both reclaim retries and throttling?
> 
> try_charge_memcg() passes batch to memcg_enforce_high(), which adds it to
> current->memcg_nr_pages_over_high.  On return to userspace,
> __mem_cgroup_handle_over_high() resets that counter to zero and calls
> calculate_high_delay().
> 
> calculate_high_delay() scales penalty_jiffies by nr_pages /
> MEMCG_CHARGE_BATCH (4 / 64 on 64K-page kernels), and each refill is then
> checked against the unscaled penalty_jiffies <= HZ / 100 cutoff before the
> MAX_RECLAIM_RETRIES loop and schedule_timeout_killable().
> 
> For single-page faults on 64K-page kernels, charges cannot accumulate
> across userspace returns, widening the unthrottled, no-retry band from
> ~1.3-1.8% overage to ~5.2-7.1% (and up to ~10% on 256K-page kernels).

Yep, this is one of the minor issues which I chose to leave
unaddressed.

Testing on a 64K-page kernel with memory.high=512M found that the first
throttling sleep occurred at 5.37% above the limit, up from 1.56%. 
This agrees nicely with Sashiko's calculations.

Patch 4 addresses the excessive throttling at large overages but leaves
this issue unresolved.

> [Severity: Medium]
> Does calling memcg_enforce_high() with the smaller batch amplify
> memory.high reclaim work on >4 KiB page kernels?
> 
> On 64K-page kernels, try_charge_memcg() now calls memcg_enforce_high()
> every 4 pages instead of 64, but try_to_free_mem_cgroup_pages() clamps
> nr_to_reclaim to SWAP_CLUSTER_MAX (32 pages, 2 MiB) and
> do_try_to_free_pages() loops until that floor is met.
> 
> Under sustained allocation above memory.high, faulting 64 pages can enter
> direct reclaim up to 16 times instead of once, amplifying the reclaim
> target up to 8x (32 MiB instead of 4 MiB on 64K-page kernels, and 16x on
> 256K-page kernels) and multiplying LRU scans and PSI memstalls.
> 
> When memcg_enforce_high() takes the use_high_work path (such as softirq
> socket charges), it also queues high_work 16x more frequently while
> high_work_func() still reclaims a full MEMCG_CHARGE_BATCH (64 pages).

Damn, missed that.  I'd overlooked the SWAP_CLUSTER_MAX minimum reclaim
target.

Successful reclaim can bring usage below memory.high, suppressing
subsequent reclaim attempts, so an eightfold increase in aggregate
reclaim targets needn't translate into an eightfold increase in actual
reclaim.  Also, multiple schedule_work() calls can coalesce.

I think this is minor but there's potential for additional reclaim
overhead here.  Let me do some more testing.

