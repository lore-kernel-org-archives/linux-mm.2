Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85A62606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gq2RkEY5
Received: by kanga.kvack.org (Postfix)
	id 82AF86B05BE; Mon, 30 Nov 2026 11:09:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B4016B05BF; Mon, 30 Nov 2026 11:09:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A31E6B05C0; Mon, 30 Nov 2026 11:09:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 275AE6B05BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:09:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8BF92120B1D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:22 +0000 (UTC)
X-FDA: 85492270164.27.1DC09BA
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf13.hostedemail.com (Postfix) with ESMTP id B41AE20010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:20 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Gq2RkEY5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of skinsburskii@gmail.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=skinsburskii@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054960;
	b=dNkbFZ1qDCNMLPKCEuCBq+QEnNYuNrregqiZB3zVgbeWNxJAnKplDbKDBHRDrdBeQZ7uPG
	muP+GONO4zvLIE1jplAXa7w1Ews82MD8Mk211Hfdz4i7Oy3lfuLswWKwcqxW1smWus+qAv
	efru/NVtHrkJVMmhkF5n/cdo6ksSkGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hzKFR+JIjxs8Hh9yNRhNTy8n4K84rCbj3cUQEUmSq4c=;
	b=tgkDndEebbHq/f2RPAzbnnFBBQfI6hQo8WoeEqad8wUPZ0WjHc43c0TxCiqhnxt+lOYKPE
	SHs3KhPW26yeWs3tNm9JwEKDpl6GBiXm2o5pmcL0gDEGArPCFGubk9/iFp3b2m6fe5dvht
	3NeZi/5KEQ/Jj14Ahwm7Sb9x5xyOugs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Gq2RkEY5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of skinsburskii@gmail.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=skinsburskii@gmail.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1775750a91.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054959; x=1796659759; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzKFR+JIjxs8Hh9yNRhNTy8n4K84rCbj3cUQEUmSq4c=;
        b=Gq2RkEY5y6DXv4Dtwz71wXZXiSlV9kphWF8cg/mOsn9f0GIqFVmIZVI0K1jnwUxPBa
         QOI0YYmOIH5Lyvh+7Z5HmsibBxrbi45bFs+gJo7X3VXfpDXoAIZqFsEKCbOi4thMM5uO
         NsgE9myd7YgEZ9MlhHTU716jjy20cZEsbBFWA82irdAel9N/bP5Fc130uHIYrM2TeArm
         4Ok9Tb7Yqy4kAD9TmEjlDWA2lsjobYXxECwAC7Go9WbQ+NAb6c/dKoVEL1KUGnVdAeRI
         Oi1R4J1FWpH7mJpg1ss14HoFoURNGLfxwEDxmDTlNfM9YD+bwxmdChdgS44QGIV+8/wa
         3oYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054959; x=1796659759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzKFR+JIjxs8Hh9yNRhNTy8n4K84rCbj3cUQEUmSq4c=;
        b=WH+9ucS+XUNEny4JnxDVLHJujKLTDJSLvLw27T2sTsFZMjO5W9PJsGuVw4EdKyo9AZ
         tBAsX9dFL+c2CySbxpR7WPKnzZg/H4HoGQuspzYAD6EaHMWHOtJxxvApOGoSh/4bbLYG
         VCL4tDdnX0YWWk8QKhuVzM9PoXHSf4JP4WJFuzFanBsgbqpgEbdToBrOZPZqlltygQOM
         h8u1j0YxKIHDv8zTsgEnwIzJb/7KZZ3qXU8E6U8hdn2lP1+AENXOOy0kplapLumoh4VK
         VXf2/nhaFLLC9MAbWZVp5XMJ1bEHvHjfnpO2z/JfPSYipuU8uQqQWc89eVMJdmK/1RJy
         7DAA==
X-Forwarded-Encrypted: i=1; AL+hErGhyd1a7pFQtzAauExBjp3dS5EWSWBzduc7h+z/X6LGeA0/pdoCayBJMCUAMeIfidhUy4/dDzFUvg==@kvack.org
X-Gm-Message-State: APuU4Z+EKNSNdUh4bjebaFK0Uold1lopSaXdn6VgH8KngW5+66s14ghn
	XeTnSEgnPnAkWB1Qi88LlE1pWO6E+WnjvEhtBbB7UiAvV29zxGU3K7kN
X-Gm-Gg: AZFdTZdf4zKjdaN428IRzItJzK1wZuzR0lczuYdfFSnNMUzTsnbOUZssgpg5I3itpS9
	XqEPJRkc4t5Rx2EqpBK29TrEzNWvzxSWOpbTM8pt+L5SXoRffPKL9C10wW9uLB2rTHcBrXlw8ev
	yeTdV3+wHfWookSbwUhcXIeHbZNZc3VlxyNV/KGOY03NBdsgUBF2HbjlIGEVum10h4dNXLZ+/hU
	Z9N5yyFAU1W85uQMydvVBM2u3PE2HrjRPEyZoaVRRiRsTz/fDV1Zsaj/5IGnR8DgsjBTCKSXy8Z
	wPrby6MxkbruAsW52hDP4L3KlhyaGshD9FRxPKAQPfsdi8mrla8P2LrJ3PHBO4daunK+Qwaw6uz
	0Uqg3cidfYRu5PGXVKDcEAjlk+GMmIN4GE+M8tbh+Ewv+cN3rXBWJUvAA8dLg1fgBy6V6oLrVuR
	G8bhjmetbPkqusxAcA8fobqo5AnUE0E9xYLWB0+yu54tGB3FzkPmMTVX7E+5kdbW26X2s93eCEi
	o6GL3cmvpTQApS95ZWqn/zjjPOXp2rEnSVl+Szwphyz/u94DbeRU8bnNmFUvgQCjZN6smk+E++g
	svwBSIK5+gPyQX1LLTGZw0I8fbZARPJ2
X-Received: by 2002:a17:90b:1802:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b41c95fa0cmr33612945a91.55.1796054959228;
        Mon, 30 Nov 2026 08:09:19 -0800 (PST)
Received: from skinsburskii ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm18686531a12.3.2026.11.30.08.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:09:18 -0800 (PST)
Date: Mon, 30 Nov 2026 08:09:16 -0800
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
To: Nitin Gote <nitin.r.gote@intel.com>
Cc: intel-xe@lists.freedesktop.org, Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas Hellstrom <thomas.hellstrom@linux.intel.com>,
	linux-mm@kvack.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Message-ID: <aw2frJnb8cQe4h3p@skinsburskii>
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130143148.2164561-2-nitin.r.gote@intel.com>
X-Stat-Signature: gr7jja3z7bmtdbfsnjaudpxhhcbmearg
X-Rspamd-Queue-Id: B41AE20010
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796054960-718125
X-HE-Meta: U2FsdGVkX18BbcL06P1WNU0LFKB2oOnRCbjkbQ7GpbKo68QCmJBRWGBW+uE3+LqMUP56vl3EY30XpjFHyrBCOGy/OU8DqaGmJGthCHX5dEb7276Bc34j3SIf3mb5+e7W8XmrJmWF2qVKZR9nl2zv4Qbndi4x1jsI5WRH6XMxL00RFDzHuKPUm8zFMt2NtuOiYDJ67yAiM9hrVT/5fMxZjkAbmFbW7JqG2ZsIxxFHBPA267SaYEDwT4puWgoZZR2qO7gTClo2jvPelBOQYXnRn9/xFchmHxnIbdQT6XtFVg5xHrpHkZvbLAZ1+IBfx3SNFu8+wjsYMLY9oVz1eGpefRYxVKUq1YInqnX943xJkc81GPIVKxIJ0Lme3PUBS5gGkQ2az/jT6/yF7QHINJdGc2ow6mVqx4pJC/MHfS9s9pOiaEHPDFYXQfH1r1PuGZz3wybukwYuSs1rVfz2o4DwK68lrvPwIyNkOX9R2nIATOhjsKjrTRTp3sZYqnJRUZGlAAipcLVLgn08n1j0hQwbceNPKC/+hdjjRX8/6HeO5cDuY1GfWc+RyDsQP1etT+72Wld07IjsJoVE7GWW2bLlgfD0+2U4fAt3VTQmDeJCbSkKNb7UvkEl8ybjvPppoEJtXNisuxgZPJQsI1lzwMd0kQS/uniofR/MIO28uOWd4fEgdn6msg5eWcD7ilEKNjGkD1mWCnxnYUwfsF9n7G6hAjt5iAZ3nusjXyVJqU0Bq+zn+Vr1Q3XSyq5EoB5Ymr3H2xvP8Nr9aq26ZELHrxX76fDzqvlbMTusi98bENJW+v40mm7YyQ4zkpcE93E4T+wtcYJTFXuvY7FMM9jurGmKpW9uXlNH3VYvEQLrpexlnTvqLbByGDS4wIKRIxeW7vdXBbQQud8imuTIx7d+e0JU6OgL5CVGKZ5MimbRSLB/ZbFjMcsxCyO72GnhGidYAPRbW6St6iE4b/ZSV4Hxs5E
 BIPraUuL
 7wgP6XSSZzJskOXPIU8dmFDOdSgzEAqqir/XnuH2ODyIg/+CuL0+cC7hMCG4UY0AdAHaNtp9ZXaFWU3hyzuT4zM85j1TotfGWWRbkPY7AbYq7GaypbGr8kFN+JKMCMJh70Efobwpni52IYGL9xVr/Rv2oHIooJV/odz6xuxD3BhSMBHrzqHsIcPTSrNZk5/JKrx9xxxVBPjFycPGNUF5hG6whc6alinPL8QqjIWpgY3DdC945P4vYkTjWfzOIUluteHwnJNoJASy03LR9g8Ncz/g49KGlqRL1k17kVqRBBsJUKssswgmqo8ZpjjHIpDyHt5JnOdCm6FT2X5y56PFABamnrhNx2ES8TldCkaSVn8PseL+WmJtNlzIZn/fHqmWyIbSaJtACbO6UbPFydjO3M/V6TeieOoyXd+G0oY2jXmRdiypSqaLXa4bmsfojI3ZYfVqlAMD3QMnCbBxrdnhc+JzC+ImCjFPkTjdSKHO7y53bs5vrpmnBj5mfkMfSw86D86AMMSdWLKIs850e6E+y3qQBmaP3U0mZlx1Lh9oa30TOkz/kv1AOGBtAGY4tDDPniF9E77fSJRXZhArOBzaVPAWafa9YqeJdYm5NrXQlJFX+FK5uFCFSF+OARgKRXrd3MVTUT9cL2ncPIqLbHRcE4Nc73XVLf1nmV0S/XWPkrSe6NpF2gpFvp2PmSvfUIA+vYD7z6VDT17HJaIdftbuyPz1dLPsgbLv+JiockVZnY4o7g0TkgqhNYzl6Wruu1PEeqCCD930wJPeYGIhtDVMj/p8SA5XMwOr/L11eWD1PLlexQw2HoM87vIcr9L84jjsOWAORylWBFkuqGMBZYvRMzbyP+mDnvu+h+2SEX4aVZP6PZXhHGFr419fwiPFE+scQq9YSYYvofM32hcQFlIaf1D1qAXPTjQpxK3rGLjkJjIGtpa3XfM43gtqv+CpxvmtrMcet/hYIkWo9uW49QQBpFMCFLgqh
 hWkFHewH
 NcO9FNEOX3JSgsMi5xiP3UZbAWiCJG3GcEg9QLtIPrIb4dsJMfI6TnyFdScKGS9iQlq2q1NO2xaG+iqR9fvrqT0ZrjuGNAquG+l6dipb1AY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:01:49PM +0530, Nitin Gote wrote:
> hmm_range_fault_unlocked_timeout() starts its retry deadline before
> mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
> before calling hmm_range_fault_locked(). Both calls can sleep for a
> long time if another thread is invalidating or holds mmap_lock for
> write. Today, if that sleep is longer than the timeout, we return
> -EBUSY without even trying the fault, although nothing invalidated
> our range.
> 
> The open-coded loops that the helper replaced only checked the
> deadline after hmm_range_fault() had actually returned -EBUSY,
> so lock waits never consumed the retry budget.
> 
> This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
> one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
> notifier waits for a hung job to time out. Another thread repinning
> its own userptr waits behind it for more than
> HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:
> 
>   xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
>   xe/xe_ioctl-CRITICAL: error: -16 != 0
> 
> Keep the retry timeout, but check it only when hmm_range_fault_locked()
> returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
> collision. This restores the behaviour callers had before the
> conversion, and keeps the deadline reset when a fault drops mmap_lock.
> 

Could you clarify in the commit message that time spent waiting for the
notifier or mmap_lock still counts toward the deadline, and that HMM now
checks for expiry only after detecting an invalidation collision?

I'd also scope the claim about restoring the old behavior to
drm_gpusvm_get_pages(), since the old drm_gpusvm_range_evict() loop
could time out before faulting.

LGTM and thank you.

Reviewed-by: Stanislav Kinsburskii <skinsburskii@gmail.com>

> Assisted-by: LLM
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
> Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
> Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> Cc: linux-mm@kvack.org
> Cc: dri-devel@lists.freedesktop.org
> Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> ---
>  mm/hmm.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/hmm.c b/mm/hmm.c
> index 9871d3c3cd07..e520424394af 100644
> --- a/mm/hmm.c
> +++ b/mm/hmm.c
> @@ -815,15 +815,15 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
>  			return -EFAULT;
>  		}
>  
> -		if (timeout && time_after(jiffies, deadline)) {
> -			mmap_read_unlock(mm);
> -			return -EBUSY;
> -		}
> -
>  		locked = true;
>  		ret = hmm_range_fault_locked(range, &locked);
> -		if (locked)
> +		if (locked) {
>  			mmap_read_unlock(mm);
> +			/* Only invalidation collisions count against the timeout */
> +			if (ret == -EBUSY && timeout &&
> +			    time_after(jiffies, deadline))
> +				return -EBUSY;
> +		}
>  	} while (ret == -EBUSY);
>  
>  	return ret;
> -- 
> 2.50.1
> 

