Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D07F2606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzx4PoX7
Received: by kanga.kvack.org (Postfix)
	id 84BC16B05B9; Thu, 17 Dec 2026 07:49:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 822646B05BA; Thu, 17 Dec 2026 07:49:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 738286B05BB; Thu, 17 Dec 2026 07:49:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F34DA6B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:49:12 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 850B51A020C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:49:12 +0000 (UTC)
X-FDA: 85553455344.23.E95A88C
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf16.hostedemail.com (Postfix) with ESMTP id B049A180003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:49:10 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hzx4PoX7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511750;
	b=Xu8o6OK+4YpjSY5O7/3p+HatvuG9vzpXc5s34uQrNxLcugWYe4v3q73P/ZzPrE56USszwh
	l9P90lfBQymBAEqeQrr1ZmUJfgFHo0imRh9Fp0Y6DksrfyKbgwMLzVZwyd8AZco2CXrBM2
	z60boCoBkVr8KshiFVZ2BxlziF0gmbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511750;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+NMm/1/b0Dr+vp7CNpz5DpZGJJa3MLextEWcpFX72cE=;
	b=4j1ElFBWhCirtnBaqQrGeDeA7guy2v3qdunL4zbD5i1V7TQOXjTFjC6+7dKs8bZLTkGzOK
	4VT3aSl3cWYu9q+VVPx7VNfQo91z4WvEAguc5PRJ3YPUbvO1exzC+W0q73KnKUrHi6Yjge
	ByyvgEibiJys7A10R9YojzSaSU8uMmQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hzx4PoX7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921e7e4b493so8751776d6.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511750; x=1798116550; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+NMm/1/b0Dr+vp7CNpz5DpZGJJa3MLextEWcpFX72cE=;
        b=hzx4PoX7fMNhaiq/t3ebdorQXuwYLiAhIXyNPMLeou081YLzcXygzKUtznnrlczV5L
         CJ6c3H9Mci3m+4PuAHZ4nXHkql+Gk6vPdJSKFlaMPxcJ/s+I6LfnZhh7HDDVUllTuED9
         6P8dfcT5Y1KFhxfzGeQfTQrC7uwWFIGHKF1Iw/84dWW0nG/7N0QelOpFCkU3UFBFDYwg
         dEASq+cxjvRygMzdqC7JObdl9z6ck4AwV49jLK5WUeSsIMCS9egoj5h0cnviGzVxBpsO
         CQxXmrYjM1hCODYOFrB4HtAOvQSELPvaVWnoY1kzxzmXTYQSd3DsFEte0lxqlPyvTzJm
         mlyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511750; x=1798116550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMm/1/b0Dr+vp7CNpz5DpZGJJa3MLextEWcpFX72cE=;
        b=y3uetQgrVkc2co0B0WxbYiZhT/eNo1NFeGM5DujhdcFInniz1tvTnqf939bZHz5b8N
         vBeWktWiLTn0TbIdoCoVJWdRPkIi/BJpX/EnZZMX7dneNfuP3bVdfUhJYQ7hB0rtGK6c
         E/MCW7yaHbqPMZse+pR0WAwxO/mhYciehEsGku+oTDdiDmhGJTeW7KBDKH6AjmbCccKp
         znpRc59ePzTtxV7ocQDlStjNMfegQp1yEOjqkcR+GC1GM5u4BGBTSM0c6VaCy/2+GkT9
         48iZAFaw/k+M9BJuvH5uePQgFT3LXx5VmTJqPiyyja4idm8wy8st03Qt8ELWKPkI7Ied
         Hiww==
X-Forwarded-Encrypted: i=1; AL+hErH9AhjHd2wtBw7VAsj0RUQwoIExOnoytNHhFj18wzXSLeOzNnCI9KDiJ0reU7cOGo0U2+f5nGSuPA==@kvack.org
X-Gm-Message-State: AB4q+uHxlpHiEa841G+2JUhwZKRGgnDCR3RFLCzDT5ud2qj9CISd9//5
	FI1Hu36+s/w1rCZz0iadwFI8c87bzSCjVrg+RHfRdVWPjOQV+kQcMe9FX5mTGwHNZeXCBg==
X-Gm-Gg: AZFdTZcUuYjXp7WRmSNzfZaMLrZ/UMTnvY86BLjo1tl622oeb6JJqDVpPykAi4a/Vwr
	sSuc1XWjiRiO7GvxLIhSX64ApsJWEGN7c9E1I2P0pF8CSXOj8NOx7AOvXo2MbF6kU63SbkG11NM
	lHUMebjGvfDwfrnpSy+AdAYJjsNjstP2CcQeekRWOyGJFUUviandVzGzC1FdKserZtFCgq4gBa6
	tDLesYmrChpknxMKdX48cM1HpqOUm74wUBrhJnN12PRdTqQ4XP2LXjxBtcoB9J0gP0vfBa2zB0t
	lpn7ORB0x1CPSAEMjU6cAzjeQyhuMAxPJah2mp8bBQzB6TBTTXbUukQbNG2wfOu6ICj50sQrUoF
	TcmwHEbp/kQcNTvss9mSNoAhS6Myt3F35q3xgyOKGHFSNS4QXCwhfA5Pwt5hNT54Yj1cZ3t3cwa
	qfATZ4WzR9wXazCPbbNWYTrZuZs8YnSLmeV6X3+ecGvMZpFuWTbwMmGfMBYb5xI1zfpMiLzGfmh
	emX1DMwCgVgCREjyN+Li3nfzhs0OyXPPQY0zMAgEk9lYz44PJGQ8ozNpVNmxHTdWoeAXKoY/3p5
	Nbb33QXIckT2F+E4j+VS5HzcG7zZISiUV8LghD7EN7RoF1C9QfSI3Zuj+ygKYJNJJG1peMrPirZ
	yJM+xig==
X-Received: by 2002:a05:6214:448f:b0:923:e74f:65 with SMTP id 6a1803df08f44-9245338e5a0mr32781136d6.44.1797511749686;
        Thu, 17 Dec 2026 04:49:09 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm43307996d6.14.2026.12.17.04.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:49:09 -0800 (PST)
Date: Thu, 17 Dec 2026 04:49:08 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
Message-ID: <20261217124627.500509-13-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B049A180003
X-Stat-Signature: e18kr9by6nukeewwsyt5gy8dz34uaw9t
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797511750-717956
X-HE-Meta: U2FsdGVkX19yNr7zsvl95DDJgNxPjkfVNQv63EWEXc3ASmBD4wjvvUCEBRjo6Dyko7oSHBeQr5LErxS7s3+J22WkC2vbkPN5CUEFtu7c1Z3NW32jjB+IemY4ajcP+MU7cbuUzTHRgni2g1DE68mTBkv2WzR2fVFV48nfpawWVdvci3BE8ArV28AEadDnFwk2HQXhM7CzjaducpTEau97iq26ylJA+TnkbhaHQzv2ffe3RBhn6zes1Fs/ATPRGQfKTjJO6t8+Vf2mmzurT9F2eahfxO1BQTLimKi+XCVcxfg0+U0XdxYy42nWge5OGg8FkXsD870q5wWL5yEmhYuZYyAhYZhA4zIhzQ2qAPLQydIPS0jh83YVLCW2SfHeQB0bY0evs/8clKwuhw2kSKnFKlfE98k4gT1st3rF3PApgvOkySJa/RRKGfYjeVhTIYuTWOyvwBzcvFSKvyJQ5PyGolcqxSz7MtcRHSfVOZdqSwDqjiacvT06auuACfATwrmpgbKtZgsMlI64d3uiwm5HXz/1yI2JLcanDEuoyVxC29XSMkowmemKcQcVoZY4emLhXSwJvH3uxv5LohJqMYAIBbHIKFctvcxb1DvNwfMNcEK4yBUNc/kXoRKTyAY6iciJ1yVjgvFut5BFH6ao7eG+pPQ6QkeMO4WKe1vm3IPoX9HrUxh1iW7In5kUxiKMHe2PHSo4dx4hF7lF8+UOVn7b0eZKWfMixAf4e7tntDdQNpqkdsN5ld8j5b/9aeu0XL5QBe0p6gpEQSdFXadja/muDbqrXUShyhDDXIdqFv5MZTJ0OSUacTIxR+EJuO8ByIZGZigXH/83BRWulpQN6iQYur+eq4mK8FluoyjyTetJPV0g+VvgFhhJ3W2Bd54ER3agGvYKSalNH/n7OVjJHXWs3kDQ/jGorWzvtyrbDNVEKyOelb5VXtGJszXenlcHFvn27d2s2WbAy98sm4qd7+O
 SkXy0J8v
 Ned1M0Ox1zr6jFiyU1Qo58bKSvYiazq9kt2vfulaz4dTe95i/GzkUNvkCr5SmPoKnYA+YPQqwkR34sXVpoGWrjZMFKb6XpsUbG2vi8H5AnKBtT2KE88PFFlLHNiKMudlYiuMyqOAiOeGb6d7mE+wXVSIMY5jkafyOpiLBw3sYkcZCbft8NF8Y2FXGuth1ByZKilLdW4hGGB7nskFqfbhSkOVLANha5GKosdykGoZZEXRmd4NPckU8fxoO3BjRYISOkkRJoPXfq9RhwUFKeIwXhYNWcR6UZ6cDmFD3B3DGfzc4SIKHtjzkQl2b6BhD8K70QsDENHXSknSpnibo71t5oGv6l5o6pd8OTVZb3vbGdiXsIXjmj6kd43iyKp9pahfnbaiGaCaWq1Wk1BS/dqjiJCmH0SWGhXsWlh3EFOHhYQaY8OHut76m1y7kC7JOs1r23XVBOohYB1OBbvRKCXgVBwBacw/Edr6rUhyt8mJbChaojF8YHKLxHvzshp2iLf1yQz/daXPQmv9fEPT37bYV/4XK/FJEDw0XRLk0Xn/aVPLfW0S+/HovAR1kJqIiihNCkuAoxidpCP4+S3mC15P1Rgd++CMFZsnIYyXrmdl+0D+V6ADwZ+BJoYD2Cwy2vKpY7NXQ74/mlZlAZsHjsaFn1cDJx6iTb+Sp9Eue1NFdiRJQQMz0nPRyocMXQn1d7kOn+AiZb4Dj34baS9Bw6doqxo90L1beI/FiHQraz5bK8Oe/F1p60ClBuLk20AuELMx9jNFo+6MqFLpeA+sNKuULP+2F78NxRfT71WNQpMQ3vuZ68VFpathga47VKHngwYnJPJj65nBYXXnR3IsDjSLvSBBQfWWEen1r+E9CHLI89MNS1qsPEy3hsRtegKZ8x01updu4kMCYOvo1U2XO8lQNC/t7qoMZQyr3sVS3SU7mpoP1XBkgomsWhXiu8MbwgFUMyvtG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:38:40AM -0500, Gregory Price (Meta) wrote:
> On a native 64-bit kernel, get_mempolicy() with a non-NULL nodemask and
> maxnode == ULONG_MAX returns success but leaves the mask untouched.
> Rounding maxnode - 1 overflows before the output-size check.
> 
> Check the bit count before rounding to reject oversized masks with
> EINVAL and keep the copy within the existing one-page limit.

An easy to reproduce issue, although I guess it's not likely users
will actually run into this issue in the wild (unless people are passing
maxnode=ULONG_MAX just to be safe?!!)

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-ac5645f6-43c8-4fdf-9a38-f894e69f9574
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Reproduced in a VM, get_mempolicy() with a nodemask and maxnode anywhere
from ULNG_MAX - 61 to ULONG_MAX returned 0 and left the passed mask
untouched. With this patch those calls return EINVAL.

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index a126c3292727..bc05562ddbbb 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1721,16 +1721,18 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
>  static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
>  			      nodemask_t *nodes)
>  {
> -	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
> +	unsigned long copy;
>  	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
>  	bool compat = in_compat_syscall();
>  
> +	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
> +		return -EINVAL;
> +	copy = ALIGN(maxnode - 1, 64) / 8;

Nit: Not sure this move was necessary but I guess we can skip some
unnecessary calculations? (But maybe same for nbytes?)

> +
>  	if (compat)
>  		nbytes = BITS_TO_COMPAT_LONGS(nr_node_ids) * sizeof(compat_long_t);
>  
>  	if (copy > nbytes) {
> -		if (copy > PAGE_SIZE)
> -			return -EINVAL;
>  		if (clear_user((char __user *)mask + nbytes, copy - nbytes))
>  			return -EFAULT;
>  		copy = nbytes;
> 
> -- 
> 2.56.1
> 

