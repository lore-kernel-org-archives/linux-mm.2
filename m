Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 887C7606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRJlHiiW
Received: by kanga.kvack.org (Postfix)
	id AEFA36B00EF; Thu,  3 Dec 2026 12:19:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9F2D6B05B9; Thu,  3 Dec 2026 12:19:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98EF46B05BB; Thu,  3 Dec 2026 12:19:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 65F0F6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:19:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A7EF4120754
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:19:36 +0000 (UTC)
X-FDA: 85503333552.30.56972EE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id DB3D114000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:19:34 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gRJlHiiW;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318375;
	b=OgqePcZywYZdBOUyWm15vvSL2A1DqKEiqFuKcUHm5P0nAlWeFjQTsgPibSDCIcvvbVNb+A
	CyyBVtbE9iAz2LFNGVMIzlripNViT10plODJlflBlFeI5Csj0SYeNFQKFF6j/Z6Dmvx9NV
	wT2mzNttNZMN9Lx9WtMOfWGNd5IQ5ig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rwDphU6/bJskgJ7skObOh5GGjD+9BMUi3ne3F94kmVY=;
	b=HjzhARS2x+u90xz8bxcWrxpVJCuFlu1neCSLYAUnzZsqL+y9YAMQH+eJvTdBZrpC8uE5kS
	KrNC89wOyswjQSnLb/9Utzhno9lMBqqpifDoE6rZnLasYvpsWOQGdAZcFDXUTIhqOvigL0
	UjpOy/1ZQI8njNTVbTZhJQ5SQ90jhxs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gRJlHiiW;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FA4B612AA;
	Thu,  3 Dec 2026 17:19:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7BD41F00896;
	Thu,  3 Dec 2026 17:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318374;
	bh=rwDphU6/bJskgJ7skObOh5GGjD+9BMUi3ne3F94kmVY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gRJlHiiWHTa0L/pJxnEgSzZuknvckL8S68bCNcSPGOV1tVhiPqBuBAn3/yr2umVhI
	 eNSPuJZdOTWC/t64tE3BYCO/2DH4yfQerIblSPq9+aDLytCZoyEb5+OkEk8s5rFMQs
	 g2KdH85lxRucnL5Kcr8OFyjAktLpCnvl/rtk/G1UKhvL0SbaNE/pX/VhA9zwR6yJgw
	 9bkyrg+NHcqAW68Vea7ovi1oagEUr7QV8EUCNmpGt+mxTIDF7aMsL053OHGr3dvos5
	 M8wh7yaFnqcAL4kgR+eo3k7pElpj1jbZvKAsCrvGMsyxuWTTOlzQJyxEog34IXzByR
	 3trGmyCAs6f0A==
Message-ID: <ea72ff1f-91f0-4e4f-9cd9-b893ce0fa516@kernel.org>
Date: Thu, 3 Dec 2026 18:19:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER
 range_init stubs to inline
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>, linux-mm@kvack.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <20261203154538.1660381-1-alexander.sverdlin@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203154538.1660381-1-alexander.sverdlin@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 9krwjn3qtyw7o7fgyou899d98j6doqic
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: DB3D114000D
X-Rspam-User:
X-HE-Tag: 1796318374-699218
X-HE-Meta: U2FsdGVkX18mMrNAVbc1JRo6HsVkw1FLZMbRlXCobKJmRFG+Y7xAymxxvRxUAUn5/EUep57nGqsK8E/I4GbPZMgsHuy4oRbJ2RC3ErU6s8ug3IP1pVRcw+vNU3AAfgT1m4brwZdiQeMhmLTOMBiDP2cwUyg0vTTM2EUGGzJkDW82EiLsfqPcDfU+KMTmU0s1XdrrbFU1/DYyRxWPR2iCfoBg7lzTl5IoETG/tmFVXkbdN23+2rtpxdRPzgoBHuDkknHiYJMn4cGUemszA3zwJky+cKZ+Qxey+N1vOBeU+nPRHtOnaGIzmA10+vl1w18JomKwFpoUu3dr8pDihVOmUAAH1hqeAom83CwFj4lZ5q4YZSlCSdMT2/+fRwsSAUi5wAJ0CObMeZT1P0YkgxCoIt4yiyFK3zgLq5jyQ4Q1pDTJ8/fp669sEJxCbXp7V3RAb1z6IIt+FhczjnT2L80v4Kq7DcQ54TZZi+pmKxVX47KDvCxOm3Z9hR+vkIP9Uc4MG008KtVjoIyMhfLKIaYMYRJ8ElYevCmCf/KdAf/H5qkSAfWlk2mW03pL8mVbPwn50PRzmZHseATo3vZXJE90SFL/cDgGoSpFyWPje5J8U1+FG+ndmil5YM2bIm8T1QnnHGqy459B1QB9SmaNVHbx4TIRwIvGjgnJWLMPDb8KKIDb2yVkj+/BVP55nCZ3KztgD1W4izX6zQGOLF7XM2Bsqlm7r1jWT0UJHWPeORzjBqjB6jVY1VOvjuRxqa3SZ3aU6PFVmzZb67qwY+/tGCFhhWkXUM+xxd5dkfWGHUa+cz4jABdlLrbPMBav6nNLQ1GVoU/ZiOnaw8PjxyJE/rI3uCySM+pJbIL7Q7HM6HMz0s76226d+S55JuVh58HAWaf74yLKjjb84N554qMIKAEJj8LXvv6Uar3l69B3F4dwF/gAWFMo/3rXbikMTWuXg7HyA6JWeXfR3/N7/RUx5wE
 IwkTG9J8
 hq1oxhohmnOk0zEZ27/7XKaprnSFNunF9Ws3/B/DgZCZJW5FsSvruuISOyb0LvzM0EknsTm48QbNAGH4vek2/jgna87xFMq4IAH3UzmbxnmMcdM1VDvnn/9tPnKd0aa7d5y1K/24I2/MaoGZUOCWGkd5lvcrxymktlonwOs4GJ5SFOlsZ/ksIyQzeFBW7ILndHmv7I9HeW1gEj8anfn2Ht1fELpc/jDN2349JZ5h4gPapxAgLSTS7uwyrPRZrGFFr1LTTZNqy8yhcStrBZLdRggrDhuzxMd95EHsP6V3+rRQFYe4QuYamEbqTeav+bk1YHA5IV6GiQUfjCXnzO7hABYrkqX8+hvrjSwXagPlVH+olhlJnl2ivtcwELAHxMWBtuBgEfdcuAaKOnv4Js2hDO9car/mIRV/My6N7Jl1vaNm2JvJzFaYX7KH2OV/S5YPNHtJnmRfllEDNGw7rpcsKBZR48dh759a8pFmHZtyWBIFPGjHxtZOVWvwHZcuY8XFcT5TIDrl/+qpwGbx8TmgcxpbYwsgp1A/yaYzE30H+xh6tOy0Fmj9zrx1d2aaNisIyXTmALK80P30yIQaMCqXCgaxpbKBhDO0koGiiAKQU9adixHzbBGXo40yAit64F9Wh42+GrO+vOG6ntRKVC4h7Lx6bbAE4/LhIuLIWICyML/eETOk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 16:45, A. Sverdlin wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
> mmu_notifier_range_init_owner() are macros which discard all arguments
> except range, start and end. A local variable which is only passed to
> them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
> builds.

Let's remove most of the 6.1.y details below and instead say something generic like

"This already caused problems in stable kernels (e.g., 6.1.y [1]), so let's just
prevent more problems like that by avoiding marcros here."

[1] https://link.to...

Thoughts?

> 
> On 6.1.y, the backport of commit 92daa8652f88 ("mm/hugetlb: fix mremap
> deadlock when PMD sharing is possible") left such a variable in
> __unmap_hugepage_range(), breaking -Werror builds. Mainline and newer
> stable trees are not affected.
> 
> Callers must not care whether these are macros. Turn them into static
> inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
> case, so that all arguments are consumed and type-checked. No change in
> generated code.
> 
> Build failure on v6.1.193 with CONFIG_MMU_NOTIFIER=n:
> 
> mm/hugetlb.c: In function '__unmap_hugepage_range':
> mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
>        struct mm_struct *mm = vma->vm_mm;
>                          ^~
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> ---
> 
> 6.1.y still has the vma argument removed by commit 7d4a8be0c4b2
> ("mm/mmu_notifier: remove unused mmu_notifier_range_update_to_read_only
> export"), so this will need an adapted backport.
> 
> Changelog:
> v2:
> - extended commit message, dropped Cc: stable
> - re-formatted functions' headers
> v1:
> - https://lore.kernel.org/all/20261202121602.3159289-1-alexander.sverdlin@siemens.com/
> 
>  include/linux/mmu_notifier.h | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
> index 5db78e5761c5c..191cfa95375ce 100644
> --- a/include/linux/mmu_notifier.h
> +++ b/include/linux/mmu_notifier.h
> @@ -570,11 +570,20 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
>  	range->end = end;
>  }
>  
> -#define mmu_notifier_range_init(range,event,flags,mm,start,end)  \
> -	_mmu_notifier_range_init(range, start, end)
> -#define mmu_notifier_range_init_owner(range, event, flags, mm, start, \
> -					end, owner) \
> -	_mmu_notifier_range_init(range, start, end)
> +static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
> +		enum mmu_notifier_event event, unsigned int flags,
> +		struct mm_struct *mm, unsigned long start, unsigned long end)
> +{
> +	_mmu_notifier_range_init(range, start, end);
> +}
> +
> +static inline void mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
> +		enum mmu_notifier_event event, unsigned int flags,
> +		struct mm_struct *mm, unsigned long start, unsigned long end,
> +		void *owner)
> +{
> +	_mmu_notifier_range_init(range, start, end);
> +}
>  
>  static inline bool
>  mmu_notifier_range_blockable(const struct mmu_notifier_range *range)


-- 
Cheers,

David

