Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F237C606A688
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JZ/Q6m7b
Received: by kanga.kvack.org (Postfix)
	id 341246B05B6; Thu, 10 Dec 2026 22:01:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A2FE6B05B7; Thu, 10 Dec 2026 22:01:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CEE16B05B8; Thu, 10 Dec 2026 22:01:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 901096B05B6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:01:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ED269A85E8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:59 +0000 (UTC)
X-FDA: 85530200238.30.6B034F5
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	by imf27.hostedemail.com (Postfix) with ESMTP id D354640006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="JZ/Q6m7b";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.39 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958058;
	b=xqn8uX4jl7lBDDRorFxJqUQPkSTtJ9kZOSoOCvNfMt6Kp5KjWDbWi3Y7cif6wHL2Ln21t/
	yYe2FAsaGB2jHDr3YaM50asPaJyJWGsGWW20b2t9WTy8rJuIgxdE29dfU+qrvcF7UTzpzw
	LqPm5sHPs4aGa1cWXiMu7bi1+qktaJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fnRo8C8rmh7zH+DvlNo/ITLFI1q4m0E3mQqc92UDyyM=;
	b=nIWeaKS8+Hz8x+cAh2LCfet5BjKhl9hwP7W0ROYAay8a++jDVgheh51tKQ/LFDV4fNONmK
	EqaRezok4Roht+tYuy+zt4h0p256GDSnxuiaDDxWIAW4MuwnMKvLQ8fUYC9wfGoL9wI5N0
	bvIQWd9gmS/w0NOGLcdUXzj9o3J/Kxw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="JZ/Q6m7b";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.39 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=olm7biWfi2B27MBSUpWoDgP298Wnu4FGiwDDhgwQjGA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796958056; v=1; x=1797562856;
 b=JZ/Q6m7bUTSY5bj2D8iUxDRcfdJtjR8SDM5jmJ/gH4HUVqUSw+VYGTaeD65eGfgtsU/AW8cF
 84JFotRpBbUxJ0V7DH0AIJyqF0FxFuuZHv08JzC0TmyUAFJCMKtvBglpNZdPQ0ij99uXdh+Ku81
 dw3p5bmwyzl8qkOx8Jy2bWeo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 25ab16d4415e116d;
	Fri, 11 Dec 2026 03:00:56 +0000
X-Mizu-Trace-ID: 25ab16d4415e116d
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 03:00:50 +0000
From: Hao Li <hao.li@linux.dev>
To: Harry Yoo <harry@kernel.org>
Cc: vbabka@kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT
 for kmalloc cache copies
Message-ID: <axtmVTzvQG4uXJjr@fedora>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-2-hao.li@linux.dev>
 <axrfGQTyFVpxAcvB@minisforum>
 <axrmaVXka3x2zKDO@minisforum>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrmaVXka3x2zKDO@minisforum>
X-Stat-Signature: wrijdopmoouusbpg559oyzgrzb3xz9gf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D354640006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796958057-526506
X-HE-Meta: U2FsdGVkX19CTFtXIo8S8YJVP75C3yWINeXNCSJmWlUvcYO7PDNAzl8SIvfyHHhjKnrw+I6KfVrhseHLs9j1SYju+kH3NgdxRSEFhzpEpt10/g5kDBZRxkEeGxVbfkDpWVvOdHPyXeComub/sEKo5i8Sh9TRKkx872MQsaydMJg1K9PyNUGQRG/dL5ucOr77UgjSnudoxieiDaE4U1eRZclfKcdOPNVyjw7iHHBi9s3T9bgjhyyY+tUTe+3crWNldinN+BKuThA2IFP3vs7WcPPttANAjKUWvOdNoMEbJkBl57/74/ywSofIGCo2fyOh2/le4MF6eO0Ie5wxbQKpYzVEE4DfcnZAPaEnGfyuMmp3kMu2fy09bquHpwe1IuxsurZ8k14wcg1njWmB/B2clCT6keSKefLJ0b9p94UwmYgjoowWJ9QDypcdq6MmR0cVqXMxRmiVLvCHHPIzDAFGyx+cFr1cJggE1BQVxopzYi8lhRxmzT9kOG9SjWRd8AKfTU1Q0f7U26ZYslW7JQfdXmeebRFK9H5Rm4Pa/W+ennOpgku290Z+u4w/YpEjD6sEhSjh60I5g1rBf+hRGvuF2ozXblOswORUocqPi27/hfmv3bdzzjl6bIN3KLjEOongG8VCmnKmulZvaVeYAf6u2gBiPs/QJO5iPqCzl7TXhbPsKDwxeDdGn0hmmdRnEpSKn+mEb2BQG8fpYs7ctm20uEBQdgAI5UcU+whZFEX3k/BoxF7cv/1wWNKBZPPBlgChAdhi2XBulvkWax4C++dSsZzXfIAjvy4C17Miw1oLhY7qw6mXvqkmwaARM1dxXVFHigi4y4AbF9/Zzh+K72On0NIjbo5bPNmYNWlGkE5rjmGy6bFqIrAFtHXZces4T+jFaLbCOmr5Elxso+dpZhmUEZQwjRR/ZYPgn2yF88yo9Xbw03sqWfg64+yOGes0RdRWNEUBR+F/YQPJWtx2tO7
 2O9o204V
 wT0MAYHteb00gXwhTDgb1g49xCgYNk2yeG9L/ypr8swsvuyCJs52yfwetQ45XEYEHkysJs/G3jUu+Ynv+651jb6jJAc9BR27YBDMS9IEm0hArIWh0uDjQNvFb/T7YWQyiV2sx54FmMfNklKZTpiHZZyuF/taP9KhR6APQbPrHGB/O5GViejh4wOlGSGJmkwX5XjOUEtg97eqaC+EkBggzMjbP4LV0JOx5/h/MTq5+cKXs/1qdVZ/aCSt46A5tsodkuVac7AuMVouV8y5ff6eEET49HN6MbRSWVKUZHRqz9YITRIngPv9eNQJWCEepDV/jNvCm7p92QfzsdMup/457Q7slX0iWFiGpNSX3esLrSL/oFg9qW3Sfq6/O/bW0ABpxJWbcrn7tTLTjg1UvrAVeNnU/Ni9wRZJ589UJ3y3QwKkuh2vyVjzxcQjOCDF/JBD2MuwJwt0dDcOBnZQyUZ7Hgi5uZxGWrQMa4pbWqhi16a6a2lf4nkI7/YgfUc/jiHUNyQZWPALLc/9T0W0tzmIeuiwvfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:52:08PM +0000, Harry Yoo wrote:
> On Thu, Dec 10, 2026 at 05:23:10PM +0000, Harry Yoo wrote:
> > On Thu, Dec 10, 2026 at 12:47:05PM +0000, Hao Li wrote:
> > > When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
> > > KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.
> > > 
> > > However, the current code also sets SLAB_MAY_ACCOUNT for
> > > KMALLOC_PARTITION_START+1..15. This is unnecessary because no
> > > __GFP_ACCOUNT allocations can reach them, so we should exclude this
> > > case.
> > > 
> > > Signed-off-by: Hao Li <hao.li@linux.dev>
> > > ---
> > > The Fixes: tag is omitted because, although the initial logic came
> > > from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
> > > 08c78a6d33af have changed the code structure, and these two commits
> > > are not in mainline yet. Mainline is not affected either, since
> > > slab_tiny can't be enabled together with partition caches there.
> > > Therefore, a Fixes: tag does not seem necessary here.
> > > ---
> > >  mm/slab_common.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > 
> > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > index 464695504248..2c36aa74787f 100644
> > > --- a/mm/slab_common.c
> > > +++ b/mm/slab_common.c
> > > @@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
> > >  	if (!mem_cgroup_kmem_disabled()) {
> > >  		if (type >= KMALLOC_PARTITION_START &&
> > >  		    type <= KMALLOC_PARTITION_END &&
> > > -		    !slab_tiny_enabled)
> > > +		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
> > 
> > my brain paused for a while reading it :)
> > I'll change it to !(slab_tiny_enabled && type == KMALLOC_NORMAL)
> > 
> > and squash it into
> > "mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY".
> 
> Oh wait, no.
> 
> This should be fixed in the merge commit as slab/for-7.5/slab_tiny
> doesn't have the type >= KMALLOC_PARTITION_START && type <=
> KMALLOC_PARTITION_END part.

Make sense to me. Handling it in merge commit is clean since the problem only
emerge when two different changes merged :P

And `!(slab_tiny_enabled && type == KMALLOC_NORMAL)` is also clear to me!

-- 
Thanks,
Hao

