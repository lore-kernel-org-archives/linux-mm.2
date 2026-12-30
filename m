Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B690F606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZZCl10qM
Received: by kanga.kvack.org (Postfix)
	id 557F66B05B9; Wed, 30 Dec 2026 05:04:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52ECD6B05BA; Wed, 30 Dec 2026 05:04:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4447F6B05BB; Wed, 30 Dec 2026 05:04:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA5CF6B05B9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:04:41 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 58AA9120B22
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:04:41 +0000 (UTC)
X-FDA: 85600215162.01.4D7F930
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 69EE6180005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:04:39 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ZZCl10qM;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798625079;
	b=Gh2e3u0Q3KRZMW5ZMXcEXPxISmvuR31J3c9Zos02OF0PoU6ISw+tHYVKrPOMR8QR3KdFUL
	ZFCQrc9D5A5pTmgmlG8uWnQR4B9LL7kwfeEGC8AavLW42aFCDBQVptbgQzmRVJLu9fhAsb
	DMIiU123362g7cAwNEfj831BxtXSvrs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798625079;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w4fkR84HpYBBfoJA7+n8XUfhx60LUeHb1k/9puqzU4U=;
	b=dno4FeheAM6UZbSxO1umEjAV7lCnZNLAHwSWKDyCQ2mCSwcrPFy4e1/xR3cUS998CgtFm8
	olZfkbHdbJVRT4eDyN9uOoOHiKD94JHjNo623lILzuRkGB3sctDxuANH5bcA1SrZ5SJnHm
	tjN+gg5ldQP7F7YAEcmQytvrq7a04g4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ZZCl10qM;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90A124040C;
	Wed, 30 Dec 2026 10:04:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317D41F000D9;
	Wed, 30 Dec 2026 10:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798625078;
	bh=w4fkR84HpYBBfoJA7+n8XUfhx60LUeHb1k/9puqzU4U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZZCl10qMuq4ha8PJKw6kdXabMi+m0tTXs9gIt85N1v6A8abRqs05HW3d1FOkhEFHJ
	 dNLmxCedw+EP6rncWKc9j0QZMdI9c5Z91cOWZP8/71uKLdb80KdWF3KhiNU/JfqhNy
	 NGfq8D5fhg+o5IakNa0Zr98JzgsPCWHFLzHbiVdc=
Date: Wed, 30 Dec 2026 02:04:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, Johannes
 Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
Message-Id: <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>
In-Reply-To: <azTK3GA1F9AVwcYs@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
	<azTK3GA1F9AVwcYs@tiehlicka>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 69EE6180005
X-Stat-Signature: 48ug1k5hitu1db5sp5zjus13p3rxzfda
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798625079-593145
X-HE-Meta: U2FsdGVkX1824U0zilWfHMllwCg6NhoUl4wIeU7q+21xmm9mQy8JCQvdqwTanncoCYtFoVLTLo7ghvhu2d3neRSCRDZDPHddIHmnvgJU8qva6nRP0nx5ps+CLSAVVzzwGOnQ9L+4t/bJgELyH7pXFeUljtMe0HOk853EYFAZUv999Hf3tjeM5/VZQPWdLkF708aDoFibOJdDbRjDVDsS2eDerlOaaRxYmxYv4Y0Ljz9W7Kz9lj/DJjoXH4AQe/zm8a4QZ4jSuIlB9BdV7LLsG+VuHFW76kyLyI54KMkdOOslJcH2gBQtyfzUrVWU0NiDo6Jq2cJuyh/VJ2DCGQYEnomA5pu9khwydc7XR4U8CWnXPpCV8QhuxdU0Y6+IsOPh9Rl0jvg5Glfi5OnubEKz1WYP+aHez1ydrpGn3gp1myUW9xv3KZSov+3OCnVmUpFutprLdv2w897+c4IEaIfqRLpeRjV0/TmVcCiikr9MlVR+HHLxTj7/1G2TKT7FoOT2Q6sP9p/oZkKy4WNfyUtMqHX9MATwHZWmJDJhZhbRzPm2izDkQetXlKTMs6cffMzkCQYTc0nltlTyNUj7qTB9nfdXmpduMkQZMBMRZyQnNxPT/iesSBH3aqxlCzeNv3AEn2p6mBi7dSEt51t984ZuFlLHflp00pkLufYmeTMz2UOm25BYOLaHN8aZDuXUOprj+itqpbfBmoeA+h2YEu2jnBIRcEnvdglsaTLmjpl48a3r34X+HtGMMTJSbhDqvbIZLS1oHRp7zJ99T3ZP0BsB0EEe+ghzKxONVhpOoDbL9oYO+i42SEPufy4tRQ/TWVp9F3vXU5ogqGW08iGjNUt8F9cAgrlQ8VFf3/kQELWSLTjNW+pyAPwPns8vBWVIkz4PgVLO98jvIBmfYpD34owFbjjnEWQghSQZ3ywsNMmtMt+zT4/NN3oHSkrdL3uFzDTr73NOE26eRj2dQ+olR7p
 N7t0L1DV
 C6fHr70jXOQ1ail+PZjx+eO9rrtFsV2Yd4gqj0HJ+mQG83IiHbWlV7WqmWHHIPyF1ROlE9sFi8ere//2OzfxZCf4vVcYZ1HBXdl9I8uiSpP92/L9YJpaYOaQcElu20h+wTVnXmpvsG3zosVyW+XYe/saNUH8R+k/yEZ87cIIbCvXMBQAGnmy7x8nxD+/+IZmuVMPoZ8nF0/zBw1kcKYWpE1/gSqk+XTXMKv2ZHGBaDKWgP6dQGUdfrMJ3QbWP0VYrSLH1J/ghu4H9k/EWusyhzPoT8Sg7nYzf8Ta+/8DbUF9lbQ09A/SLKZUczkz0Kwzhn7clZKrN3paoxb4oZ8ENijToQ2pz4PKdbSZxc+OgRR+ebFIJTXHHD0ypqan8rUhSCFuM+9wJOhwx/ioeKYCtIqpIH7xaq4lUQK3mPF7y4pMZUl/Xh1iiaKLsxzT6vc/+4T2PljRim9OBml+F0x/JQwJEn7haXfOezU7nZffjm7Mjjjs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 10:11:56 +0100 Michal Hocko <mhocko@suse.com> wrote:

> On Tue 29-12-26 12:35:32, Andrew Morton wrote:
> > On Tue, 29 Dec 2026 10:41:24 +0100 Michal Hocko <mhocko@suse.com> wrote:
> > 
> > > This is an interesting side effect of the change. Pcp charges live
> > > longer because multiple cgroups can cache at the same time which is
> > > obviously good for performance but more caching also means more
> > > consumption. As Roman said in his reply we do call async drain_all_stock
> > > when we see a memcg over the limit. I believe the right thing to do here
> > > is to wait for those flushes to finish before we are getting too close
> > > to OOM.
> > > 
> > > Something like the following should help. We need to think deeper when
> > > exactly to wait for those syncs. I have chosen to do that before retry
> > > logic. But we can certainly conclude making it sooner. Or maybe even do
> > > that synchronously for the try_charge path. Waiting for all cpus might
> > > take quite some time so I would prefer to do this in a real slow path.
> > 
> > $LLM got upset at this change:
> > 
> > : I'm concerned that drain_all_stock() can simply return if its
> > : mutex_trylock(&percpu_charge_mutex) fails because some unrelated
> > : memcg is being drained.  The caller sets drained=true anyway, so
> > : wait_for_stock_drain() can end up waiting for work which was never
> > : queued.  Particularly relevant with lots of small memcgs running
> > : into their limits simultaneously.
> 
> Is this really possible? We check for eligible memcgs in the cache and
> flush_work should just bail out if there is nothing queued IIRC. So this
> is not really going to wait if nothing is queued or executing.

yup, sorry, poor wording on my part.  The concern was that we can get
all the way to the OOM killer without having attempted to drain the
relevant stocks.

> @@ -2903,8 +2905,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  		goto retry;
>  
>  	if (!drained) {
> -		drain_all_stock(mem_over_limit);
> -		drained = true;
> +		if (drain_all_stock(mem_over_limit))
> +			drained = true;
>  		goto retry;
>  	}

This might permit an unbounded number of trips through direct reclaim
if mutex_trylock() keeps failing.  We don't even get as far as the
__GFP_NORETRY check.

I've been looking at remembering the failed trylock and, immediately
before the last counted reclaim retry, performing another scan without
taking percpu_charge_mutex.  We already have per-stock exclusion
against concurrent drainers.

I'm also looking at waiting for outstanding stock drains at that point,
with a timeout covering the entire wait across all CPUs.

> 
> > : 
> > : Similarly, schedule_drain_work() skips isolated CPUs.
> 
> Correct and deliberate. We just have to live with those caches stuck.
> Ideally a sensible workload is not mixing isolated and non-isolated CPUs
> in a single memcg.

OK.

> > I reproduced Robert's oom-killage and when looking for a minimal
> > backportable fix I came up with the below patch.
> 
> Minimum backportable fix would be
> MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
> sugested by Robert.

The reason I didn't do this is that it's too global -
MEMCG_CHARGE_BATCH has acquired a bunch of different uses.

On a 64k-page kernel this would also reduce the thresholds for
flushing memcg statistics by a factor of 16, reduce the amount of
reclaim attempted by high_work_func() by a factor of 16 and alter
both the frequency and the calculation of memory.high throttling.

In particular, calculate_high_delay() does

        return penalty_jiffies * nr_pages / MEMCG_CHARGE_BATCH;

Some of these accidental changes might be desirable, but for a quickfix
we should separate those out - changing only the charge caching is the
more conservative backportable thing.

> Now making caching more dynamic is certainly a noble goal. It certainly
> makes more sense to cache aggressively when we are far from the limit
> and the limit is large. I would much rather wait for Joshua pcp move to
> page_counter first though. If merged that will change things
> considerably.

Agree.  I wasn't planning on getting into dynamic sizing.

I have a 3-patch series (2 are cc:stable, one kinda gratuitous), doing
final (lol) testing at present.  I'll get these out rsn, promise.

Geeze there are a lot of issues in there :( Every time I fix one, 2-3
more pop up, many quite serious.  I have another 10-patch series which
fixes ~8 of the ~16 issues I've found.  Again, rsn,


