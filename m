Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BC90606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlFAYj+n
Received: by kanga.kvack.org (Postfix)
	id 5E7716B00EF; Mon, 30 Nov 2026 21:05:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BF896B05B1; Mon, 30 Nov 2026 21:05:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B0786B05B2; Mon, 30 Nov 2026 21:05:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0CE3B6B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:05:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6EFDD40CFB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:05:38 +0000 (UTC)
X-FDA: 85493772756.07.79F1DD8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id D3CA62000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:05:36 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VlFAYj+n;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090737;
	b=24paXdLAMbDf0FUEDvbMecAmFT6OSNqdLsCUP0M5PTF0yENKTHpkhdsmNrtQya7QBpOXXX
	LJpEQGVwYmMt7Yw3l69lHnFue2mjRsq+vjvm7che8h54vl5Oec6w4q8K2VwzQTDvYak9fk
	iO+bymiH01aMSuvOvOAgdp76KXg/A/4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T/OZNGnuBrNjghBVWKIIpKJdOtocCGPK6aRSKnYk8qE=;
	b=6XJZWucGF0mg7YBbKgpa61O0pP0gXOjevfcIxQi3Patk7amvCUbn1Tqna9pWZqWqPuz5Dt
	PVshqVJZNpEf0L/DrSM/6w24AVOPhpimFroeP3dd+pUO61cEU0nM+924VhFulBq9UzrjRq
	MicH1WA835DQzMuQbTz4ZGsCv26u2iE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VlFAYj+n;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E534611AB;
	Tue,  1 Dec 2026 02:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47D11F000C1;
	Tue,  1 Dec 2026 02:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796090735;
	bh=T/OZNGnuBrNjghBVWKIIpKJdOtocCGPK6aRSKnYk8qE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VlFAYj+nnr8u3aywbegBJP8oGSjw46jQwXQSfm7AekZi81IUDaIF6a+D5Qo5p1rl9
	 La0bLsuQala9W9i1mFEARDVsq0dCapY2f2AXXQ4ENyssprTIoUoDSG7QI1jscJKSDW
	 rHuYiYa4xLR+P0HZXJDD+lirFOtb2IISFpafKN+Soy9H5ZIewvSnc5QScaOuXp4FVY
	 PtnA3LB5YVSLI23jELrDJKToaBOfcqT3I7GIsbtNj5U+hBtCdEigCq5xj7Emt8uFnt
	 5KnylFzUWYnZKo7spMBE5+BC3Cj5bq/cOvhWO6DxqIOXlrTAQ2XK3YaS94ZBsOYu9C
	 M808trnTQRQRg==
From: SJ Park <sj@kernel.org>
To: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: [PATCH] mm/damon/reclaim: use age_ms filter for min_age
Date: Mon, 30 Nov 2026 18:05:28 -0800
Message-ID: <20261201020528.120881-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: D3CA62000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: y4ii9zg8e6hc3o63fq9hfmbah4g6bdet
X-HE-Tag: 1796090736-449458
X-HE-Meta: U2FsdGVkX19e10/2DvP5kMMBPFX3w/2iQyo1UYWpbaWTikapF7X2hzQ0J5cxpGDBJssHIEK6BXKn/nAXCYGFNN1rVKuenPm4vDjyM3eK7wpB+N8pnDD7z9zxgXrP/1ajL0f/weI9/cAuGq4uUkMDON+sXl6mxvDlKGDV5HztObjYWCP7hq00CRE7hMV6mWt0M26mHsDBa2A1guRZoyZ6x5BUEyMoFYvect5eDv8mp15UIkr7UQrBpPCqvtMG/34Wa9Zi8zhvKl7uEEG4eKdR+0a6SMNWzz+n1l6vv4EavOB1qpRCGcS/BbApOBJe89sr4cLKMENcQhhemhdLvf4zg+7CCQoJAoZC8T13vs8Ti/osmPcGco+PYqsVli1sxuSU2ikBWcX6yokBcrJiw6np5aOf87Gvuxn5ZKCtvimQUTSpeFiRSo6go3qhAOQLXt3QaZGz3puSUeJ+K6UeDLj9gmlOYGvLdDZYtQIUH4UqHgpxjP0/lrZMkhBotzwWUAfv/cTkJzPoMlrtFdQyj44N0F4z8UPmooYtUBfne3FLrf8RNqWzeV9dvPUSpXm66p69wJe5pa3O2ZArCPmzAREn7gTi7mBoip9O9KTRpG/Zt2iLsWpQP4C0azSsDtBF2TR4Uv1L/abaQeBQdypvKWDYvNWIerZsmKQ+2D2feaM92UNIB5PorFqv1qpy5PaK1fz/YFPkrtlX1VaIh+7Yzt4VVeBN5k+KKi/suon75ooctbx0UNXCgSImcfKlsVPDkOPktCgiQbSPFTw/fnBat8mOaaKJnNx6tXZT2xzjEQCKSO3w3ZNHbpQqs2e+VU/VMObJ7tY45fasglJLCNqoP7obrIXiT3Bp4wrElM7czFQ74uNpiY3ZadUSo6Xk8o9mPNnSZ93jNj+NnqKfTA05bEvBsy4DRuszwSWdvXgSNBdDH8jriihrkqU/nOJ8nfenSQmcSbdBFwf6ecp/jvUfyPf
 gZnRIE0g
 Q8Dt9D0IkAbxSLyp/DMoKFWQzzEGpV84K/ZVUYgrwetGTYTtxf/2tYODyWNRna6aP8ZUq1JLxtK3363KIaRuW/XtGT6c9tyIWkbRKkdhYOEL0MQkeLqht6tKM2/rZa8TeJCZ17J6l/B1WHIVfToj/+2Tyc3PYtUb2pDSUe9kKEer+/XiRZpH5kfcxhHtXp1VQmSHc+jlVJ/VAAbW9d2t2/pQe9XypI5NBemzSghRZFgchcq5omYluJvhzsDk2HQkuQ5kas3TPAPJNBhKC6790B3Fz+SwWnPMSJd3TM2heSuvWtrpm9MjsFmEa5Z1ZMlxGf4hpFfxlXG3Aqb4x4jxlWPJq1A3jKrE0+9eE4W6EnumHUWDpePtYC7zdQ99zAiOLUEDBZvRPtsqXrxFNOI+MShmz1FPzGGKWC/JZ/UbSK/vBT0rROuey4uuWdNRCCHHMziOsm6K3z3r3xu7t2FerIPaRDRhlf1z45ZkDuQtlceoW3NxG3iwbbsCe8nxOT/a8RPFCw0J8y5skh9ycrJB/3hAqTfxVbo7GPnAuhQS3jok2ZlzaecHI7yGqGPTlnCeC7fYyjRTXLyI6zXoiSqcLuXD0AcTAT2/vLZ324cDrtuKHCBwR5Sb5GfnbXps61UwzY1sbWO4uUpJby2IOyZmmOf10fCXtcXbU2Y8/Bv8fAD32NM2Rr/WyMd7kyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arijit,

On Mon, 30 Nov 2026 21:53:45 +0000 Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org> wrote:

> From: Arijit Desai <arijit.desai@crusoe.ai>
> 
> DAMON_RECLAIM converts its min_age parameter (in microseconds) into
> DAMOS min_age_region, which is in aggregation intervals, once when the
> parameters are applied.  When autotune_monitoring_intervals is enabled,
> the conversion uses the initial 100 ms aggregation interval, but the
> auto-tuning soon grows the interval.  The region age threshold therefore
> stays at the same number of aggregation intervals while each interval
> becomes much longer.  For the default min_age of 120 seconds, the
> threshold becomes 1,200 aggregation intervals, which is about 2.5 hours
> once the aggregation interval grows to about 7.5 seconds.  As a result,
> DAMON_RECLAIM reclaims almost nothing in that setup.
> 
> Use a DAMOS_FILTER_TYPE_AGE_MS filter that rejects regions younger than
> min_age instead, and set min_age_region to zero.  The filter compares
> the region age converted with the current aggregation interval, so it
> stays correct while the intervals change.  For fixed intervals, the
> behavior is unchanged.  Regions rejected by the filter are not charged
> to the quota and do not count as tried regions.
> 
> Keep accepting any min_age, as before.  If min_age is smaller than a
> millisecond, add no filter, so every region is old enough.
> 
> Tested on a 16 vCPU / 62 GiB VM with a cold anonymous buffer plus 1 GiB
> of hot anonymous memory, autotune_monitoring_intervals=Y, min_age=120 s
> and watermarks forced active:
> 
>   kernel     cold buffer  10 min result
>   unpatched  8 GiB        no region tried, nothing paged out
>   unpatched  48 GiB       no region tried, nothing paged out
>   patched    48 GiB       nothing paged out before 181 s, then
>                           steady pageout (~1 GiB swapped out by
>                           600 s, limited by the time quota)
> 
> The same age_ms filter based min_age was also tested with a DAMOS
> pageout scheme set up via the DAMON sysfs interface, on a vLLM CPU
> inference workload (3B model, 32 concurrent users, intervals
> auto-tuning, min_age 120 s, 4 runs per setup).  Compared to no DAMON,
> it reduced the vLLM worker's resident memory by about 1.8 GiB (of
> 18.4 GiB), at a cost of 0.2% output throughput and 0.3% inter-token
> latency.  With the classic LRU instead of MGLRU, it reduced 1.55 GiB at
> 0.1% throughput and 0.1% latency cost.  The same scheme with min_age
> converted to aggregation intervals once, as DAMON_RECLAIM does now,
> reduced only 0.06 GiB.
> 
> The DAMON kunit tests pass.
> 
> An AI coding assistant (Claude Code) helped write this patch and the
> changelog, and ran the tests above.  I reviewed the change and the
> test results.

I think the above two paragraphs are better to be put in the commentary area.

> 
> Link: https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org

When you add a link, it would be nice to add a context.  I understand this is
the initial issue sharing.  Maybe the commit message can be updated like,

: As a result, DAMON_RECLAIM reclaims almost nothing [1] in that setup.
: [...]
: [1] https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org

> Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
> ---
>  mm/damon/reclaim.c | 25 +++++++++++++++++++++----
>  1 file changed, 21 insertions(+), 4 deletions(-)
> 
> diff --git a/mm/damon/reclaim.c b/mm/damon/reclaim.c
> index a84cea070..f46822656 100644
> --- a/mm/damon/reclaim.c
> +++ b/mm/damon/reclaim.c
> @@ -164,7 +164,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(damon_reclaim_stat,
>  static struct damon_ctx *ctx;
>  static struct damon_target *target;
>  
> -static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
> +static struct damos *damon_reclaim_new_scheme(void)
>  {
>  	struct damos_access_pattern pattern = {
>  		/* Find regions having PAGE_SIZE or larger size */
> @@ -173,8 +173,8 @@ static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
>  		/* and not accessed at all */
>  		.min_nr_accesses = 0,
>  		.max_nr_accesses = 0,
> -		/* for min_age or more micro-seconds */
> -		.min_age_region = min_age / aggr_interval,
> +		/* min_age is applied via a DAMOS_FILTER_TYPE_AGE_MS filter */
> +		.min_age_region = 0,
>  		.max_age_region = UINT_MAX,
>  	};
>  
> @@ -227,7 +227,7 @@ static int damon_reclaim_apply_parameters(void)
>  		goto out;
>  
>  	err = -ENOMEM;
> -	scheme = damon_reclaim_new_scheme(attrs.aggr_interval);
> +	scheme = damon_reclaim_new_scheme();
>  	if (!scheme)
>  		goto out;
>  	damon_set_schemes(param_ctx, &scheme, 1);
> @@ -249,6 +249,23 @@ static int damon_reclaim_apply_parameters(void)
>  		damos_add_quota_goal(&scheme->quota, goal);
>  	}
>  
> +	/*
> +	 * Reject regions younger than min_age.  Use an age_ms filter rather
> +	 * than min_age_region, because the latter is in aggregation intervals
> +	 * and becomes wrong once intervals auto-tuning changes the aggregation
> +	 * interval.  Keep the old behavior of accepting any min_age; values
> +	 * smaller than a millisecond make every region old enough.
> +	 */

I think the above comment is too much detail.  I believe the code is
self-explaining what it does.  I'd suggest removing the comment.

> +	if (min_age >= USEC_PER_MSEC) {
> +		filter = damos_new_filter(DAMOS_FILTER_TYPE_AGE_MS, true,
> +				false);
> +		if (!filter)
> +			goto out;
> +		filter->range_min = 0;
> +		filter->range_max = min_age / USEC_PER_MSEC - 1;
> +		damos_add_filter(scheme, filter);
> +	}
> +

I'd prefer having allow filter always, since it feels simpler to me.  Not a
blocker for this patch, though.

Other than the above trivial nits for commit message and comments,

Reviewed-by: SJ Park <sj@kernel.org>

Assuming you agree to my above comments for commit message and comments, I
modified this patch as I suggested, and applied to damon/next [2] tree.  Please
let me know if you disagree to any of the comments.  I will repost it soon (~1
week) as an mm.git merge request.  So, no action from your side is needed for
now.

[1] https://docs.kernel.org/process/submitting-patches.html#commentary
[2] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]

