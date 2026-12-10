Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B480606A68D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5AfCQk6
Received: by kanga.kvack.org (Postfix)
	id 546496B08CB; Thu, 10 Dec 2026 11:52:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D04E6B08CD; Thu, 10 Dec 2026 11:52:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BDDF6B08CE; Thu, 10 Dec 2026 11:52:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 138026B08CB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:52:48 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9B5A01607B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:52:47 +0000 (UTC)
X-FDA: 85528667574.29.B0F19BC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id E0B76100016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:52:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E5AfCQk6;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921566;
	b=N5lvzEJt9Hz1+daSiwtKnvOmxUmNiGqhEaUqdpbjLNSknzIzikQHWHZCzYu9I6dCagfZKT
	YcdXm9RfcbW4Id5c/1k3hZPFRqK2N64IyZnwWLpk9bysw7ThTWQVdSyXpiI4+H5ggArUuC
	dEJbPmsk24ms+I5gRITskhPvOnwl+6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921566;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ej5yoTko6lTxrfL83rX/iOV5fMPb0hR4VbwAtgBvlek=;
	b=ePfxyaE0HGdNuhf5L66X+kHUTm565mYRR54R9BM4kmbazMAnANVpLxz+OcfNUSeVZg/Lqw
	oHNdJe+nChpBuREWjCM1Oa9vRvdDiiSd80F4Uxep5jKv41+FMmRMCYC1JbDj/MyjRDZCZ+
	sTkM4P5LuOq/in+qDoeN6hediyjHVmE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E5AfCQk6;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19C8D45C0D;
	Thu, 10 Dec 2026 16:52:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877A01F00A04;
	Thu, 10 Dec 2026 16:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921565;
	bh=Ej5yoTko6lTxrfL83rX/iOV5fMPb0hR4VbwAtgBvlek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E5AfCQk6LZB0F1+pZkDcjGp+TSk9R7XspdbesUMFDwjNkYnopTCetsgy+VzZgLvRD
	 eveFdHUp9S/zkryYXG6UEL9ybidxZShN1UmPO05fNmPlw6oN9z4ctCs9VWuHpFXovV
	 Z1SYAZp83I6xNZnm1/hbKrJCAK1G86Gd1t7eWfwthUPlp3pD8reWqWE76LfQGtcy4q
	 5ZI4o8wptoNj7jpkVM4ox2/wwt//nHLU/V8v+km7i4w6vYOmCakCHQId1wGY1C73cb
	 AV/nJeRDMNUVi7Y4lsPENdaJG4X4qeMV7CXZAOaI/ZslgN7urXG3dUOTv82vGTH/ih
	 pw/sngSeqcP2w==
Date: Thu, 10 Dec 2026 16:52:42 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, david@kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Message-ID: <axrYqZkF05HrOKM0@minisforum>
References: <20261209050705.18210-1-mason@kernel.org>
 <axrS0AMVFvnqse3B@minisforum>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrS0AMVFvnqse3B@minisforum>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E0B76100016
X-Stat-Signature: ujky3sny993k6ypwi91eim5uhcsom7pm
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796921565-624206
X-HE-Meta: U2FsdGVkX1+SYYHDtYmyas/4F3LpD/MBc2M81WhO23jDewWvozHzQ7wA8YB8R/VFDLo6+G2t7DuKRuthnsQg/5A4Ba3921UTLfVTIoFU3hJ2/0MsGkQiR+Rn5bcSiIUqUcnsxH1PFJrcHLFpYDO9kMsyn1ln+PoQZKqq55zVw6vyO+n4sH3GZNtnN4gGZGfZ8IQWdURdUoILZuMBtWw4bTUVR+aPTUd2PnG0W27tAIUGX3/aUAvlGGe+MYzb8HcPLNvz55607EQQta53nnpFbYYNApAG71BpqRi7tXFL1MLYiW2a1ihsfluXcmMkynoH6qQVTyjQlVZ7cKY5UoGN/sGNLyVYNMz7EYSDddiIp6EjmOuClJGbpNpUbw1gdBm7V7aSCugYPfGThxGn75MgCwEdhDCRKO6GiETgQ4AuJFKFH/58uOflM5RHwUiPcCaOAQGiTUv7T5fkTGxXl2reeOoHwJMFOXsXZCXtIPCK1ZUn8a1bSFzqIcGpC9BYkO8SAoWDVoZUSxahu1hfCDe+CsT9Xk3WL4/dyXDO0xynR2fAdLSheY3EVRHKiBRa9H9tE37Q/jvLXds/jDd5SPUtOz1J0HLq4PvDMDCxytzWoTMOTwU6md321kEMTEAdpcT7iPrRmgYoiPypIwHOpTS0es4bHrUfFnd0ZGyLnn2zLw7H1lAE4STy+iiQKo3UsR8gH0o6bpUpn3KDvFjGB2dEF9I6SGg38xUNPotR736/xkWzA74gGAGqrgIGnENOsABhXFrBI8O4CgtO0b60ohvsuUcf4aAF6kJNIW4rDSK6t3y071ok2hXnHANnN8bskrxyfMqAYJP+JRzpkPAMlwJmPoh4mms3vEx29KP8pFQ51Qjc9z67DDtEqhZRgqkyBBZXzmSvD2f5pHSoBoPW9GxgfV1DYvhWp04CC/eZlTU8ihZeefQ+5vRiGT+I/kKXBUjWUrJ8wETDz+Zl4r51DeL
 KBu1i8kT
 m57o/S8OpfhnBs9nUvNyaoaLk3puGjOlctq/QHYvB9iWsf9Hl9gdDdnx7/qWTfuZ0jcLKNtNT7skPyV9pagHIcQiSWpC1JQ3cvMz95SQGFEMs6QivVSh4fXpCyyc9Tns58vhVkEPiIdP/dszfLujZYoYGu8o/bqMoCynA1Wc3DInNFeHW/E1OPlL8vGlHENhN7GrcmY/4MvoipbnjBw68/04zVk83GXWaeo0KQDxcm92GtSZ7uMP2jNmj8wxsxnIsgbluX3gz9VzYrIKzhKpSeZzdkszPVLLqkrSSfeoGcTHr31V54qVe9WPwVJqEdO7M6ldOqGeOYrz0oWlB0KxRSRisfQe2m74G8yIC4gVmIqjaBbe8FuKyZMgRaib1otBSUF7D++plBOqXEECQrjmEhL04T+WUg7txu3muBzUYoe4Gwb07Gr5iHV/FJTgxenIyHGassdTSz0uv1o8Px50Gis6xLkEcjy+DOEiYBnOKWDorSD7O3td50E8O9pDyP+Tz783rxg+BJXJizc4itqeJAc2g2dNuFgFnCUx8Vy7AearouYyAEYbkHimtCzs0UaDZj4Jy3WWOL37IwA6/PKHhgoWTyANUelUvXWlXaHipWl9lbKrkkkiypcS+S3fccpnxIN8OOG2A1da88/9GwnpL925yJF76aqwgzX9iTsDocLtxuPjnjHga9rvhLixmgAQ3N1h6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:49:10PM +0000, Harry Yoo wrote:
> On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
> > If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> > another task frees memory, instead of using the reserves.
> > 
> > A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> > short. Then the fallback can use the reserves. But the page allocator
> > keeps retrying small allocations even without __GFP_NOFAIL. So the
> > refill doesn't fail, and the fallback isn't reached.
> > 
> > alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> > For an OOM victim, it can even fail, because the page allocator stops
> > retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> > NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> > that, and frees VMAs that are still in the maple tree.
> > 
> > The fix used here is to let the refill fail early with __GFP_NORETRY,
> > and to keep __GFP_NOFAIL where there is no fallback.
> > 
> > Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> > Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> > Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > ---
> > This is an AI generated fix, on top of slab/for-next.
> > 
> >  mm/slub.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> > 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index c0068a7e47398..e68057b6a9d8a 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -2911,7 +2911,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
> >  	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
> >  		return NULL;
> >  
> > -	gfp &= ~OBJCGS_CLEAR_MASK;
> > +	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
> > +	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
> >  
> >  	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
> >  }
> 
> I split this part into a standalone patch as it fixes a bug in 6.19.
> I'll queue it to slab/for-7.5/misc and include it in the pull request
> for the next merge window.

Ouch I pasted the old revision (not that diffrent though)

From 4eee01b1742414277e0b4ff1049f2402bdddfd54 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 14:44:52 -0500
Subject: [PATCH] mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()

Since commit 4c0a17e28340 ("slab: prevent recursive kmalloc() in
alloc_empty_sheaf()"), alloc_empty_sheaf() drops __GFP_NOFAIL along with
the other OBJCGS_CLEAR_MASK flags.

For an OOM victim, the page allocator stops retrying, so the sheaf
allocation can fail. But kmem_cache_prefill_sheaf() has no fallback, and
returns NULL despite __GFP_NOFAIL. The error path of mmap() doesn't
expect that, and frees VMAs that are still in the maple tree.

Keep __GFP_NOFAIL in alloc_empty_sheaf().

Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Link: https://patch.msgid.link/20261209050705.18210-1-mason@kernel.org
[ harry: split out of the original patch and adjust changelog ]
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 52b24a15f051..d4a5985e8356 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2883,7 +2883,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
 	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
 		return NULL;
 
-	gfp &= ~OBJCGS_CLEAR_MASK;
+	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
+	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
 
 	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
 }
-- 
2.54.0

-- 
Cheers,
Harry / Hyeonggon

