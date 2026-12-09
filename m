Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 246FD606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5UZuyn8
Received: by kanga.kvack.org (Postfix)
	id 409596B05B4; Wed,  9 Dec 2026 04:19:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DFD66B05BE; Wed,  9 Dec 2026 04:19:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F6D76B05BF; Wed,  9 Dec 2026 04:19:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0CCAA6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:19:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9301616032F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:19:12 +0000 (UTC)
X-FDA: 85523895744.17.BEA9316
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	by imf09.hostedemail.com (Postfix) with ESMTP id B8DF0140002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:19:10 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D5UZuyn8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.53 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807950;
	b=lxm6B2aAFPKSXegjzARzh+YK4fAxOUQjhnvfrxE9Y5NC1zh/9njQaU1+S4S544W7cHcGp/
	iLdeIMAKtcaIKS9BTdCAoby0rHiahXHWMceOnbtFoXpHBA4qcRBm0OuWmTMHjasVk0a4cf
	yrrjaSH2x2ZYXFEpFmNPMM2cqNaq9Hg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+iFgkYELU0jYxLF8WQjZzKXr9HsBo7/iIVjZfOlvr6M=;
	b=ukh9hXp4+4fdJWCocIfDDDLzBXuqqAVabppNpTyA7F2L7uO83KpnHcBA4PJr7WAFxRT5VB
	6RlYyL3RtgjbK6POFwgrVSDQMx4nmK0u9q1BipW43dKiatUyBENynyaoFVGu9k4XG1wfyt
	Mev4kWqehqcRLntDtOiDsMtlAvPsOzg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D5UZuyn8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.53 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso989962a12.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807949; x=1797412749; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iFgkYELU0jYxLF8WQjZzKXr9HsBo7/iIVjZfOlvr6M=;
        b=D5UZuyn8pOOQQdflpDerXik8I4YcIUINKmJyBfH3Eu8UnNpqg/DyRJnDnIYTYdDzyN
         9TmM3BTz1rsLtJbQiOs5GCsgLVLfBeJyZm/rnliLzfThhl2+1fslC69gLDxZGDX6MMzI
         GKgZQUfzeCDeV6AscQjWmyM17NLUh+dZczFsdroWuqp22Z5jRnzq5D5D7jPA7QKyvoiq
         ddZeqC/UIhK9BCSNV4bT7z7VKZXP+aHohZvBRqYPjjKYQe9Mfl/Njf1IR7btQn59sHuU
         bR5pqjLTCE+M0K+6vRMpBXtmSusH8D2GKAAMLwJdSIOWaUaNN4HcACX0yoof5ET/Zcrq
         0Txw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807949; x=1797412749;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iFgkYELU0jYxLF8WQjZzKXr9HsBo7/iIVjZfOlvr6M=;
        b=lcwJFh3RZr418FnyOdeKbi2w/nePWpzyIseN/H/mYXzt0njdjv/uaawVTJJD91juC7
         co2YkOq5POdNw0rJjm8WZ+fa8Bf90RZGhh2RXAgMJZyhGGmpO4zohn2LvFoQUWGKbPYO
         7yM9ib39igQ5CjSJBJBRVamHBkdqMSxiqgAIH1XMdPE2hcgPdX67nmCyGXgPpX3o2Atb
         klp4ienAT9mLUfVUsBXrxIwa3qiHOHgblh6XObOQtTsj36Z7ilQUAJ6npWM7GZPhfDo1
         X17R9VzgK1H8LGTX+T/gi1sDSZ3U9NmgtF2OYN46DWO7vfsViwGaZRehdnoiRKN6flwE
         ITEQ==
X-Forwarded-Encrypted: i=1; AL+hErFhpIxDLmgOxvhb4G6Nhm5R2Iz4nGO27g0ncXdCANTsjQlmEBlkpza0eS4lYxbTlxlGmiFHELwz4Q==@kvack.org
X-Gm-Message-State: AB4q+uG3CRttw+tCdg4ThWHk5uEnGHp2IyBQnMpAXngFxRwCMyBw5acA
	yLGslkFSa2fOD+kN/vJJccCciAuZU4lQ+/SgG6WrryolgzK1e47HqDhZ
X-Gm-Gg: AZFdTZeITASwkl4duFZ1sN5nWVnjUel3XWFKmkmLbVuVkcH48JMfCRuPwgQ3A1X1hlq
	sUjWfPdQGuGdMChkHlXX6WUif8aNm0YP97a9kMeg+2gh8Gdgltb5YioAxN0drJe5QDztMTodXKh
	3H7it8r09dMoHpFRrFhBUz9s2CEnI1VdnWEgyc+jX0nsqjYyjdOR0AYk9isUkavLR6ADJMN4PUt
	KTVmAoA7D7gQircUBa6Qs4jPnpFW18YgUPdMApzeV1GshGM1ib7wL4NTAo7zIF/ObsLwhOvdGBq
	VtEq7Lj4WX1NxaSko6Hsl3DBbIANWK6+r6j/UrxkQ6ofRwwueAP/gc6AeIaNB/VXuULau/llxwT
	7A6tdJkSxPm4dMOJijEcTjk6PIzwi25a1NDa1x3GWgXhLLOSSMAui7qh/mgDKNsDgB/zEydgn+5
	CE6tvjRn161Y57TAYN4DyIuR/UrQKWYs3VzqL3CNod16YfsXRZSogus3h55YvZeTie0PqMduXGz
	ODze6vwknPbnsfIcstq7SIigkrG9BYaJRYDM36Hqy1y8zrm3eUKlpMNHzNjX3k7LxLq
X-Received: by 2002:a05:6402:c6c3:10b0:6bc:9242:fa82 with SMTP id 4fb4d7f45d1cf-6be65fa06ddmr718160a12.34.1796807948656;
        Wed, 09 Dec 2026 01:19:08 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fa53sm544647a12.12.2026.12.09.01.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:19:08 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 10:19:05 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run
 in atomic context
Message-ID: <axkdCVlPJpsJuCj3@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-2-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203092728.157806-2-hao.ge@linux.dev>
X-Stat-Signature: acx9jjujd5wq9fi8kicbik5jppfmdcbe
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B8DF0140002
X-HE-Tag: 1796807950-825416
X-HE-Meta: U2FsdGVkX18XWxDNp80FCkChik2iKA/rVBuhWS1HC2/fO/mJ9Phm+bzuPB0S2kZaHEyU4DlXx42MGgDsIhzik3+srnOYHKLELZH8zWp6TZ/0C+re5EoQbx+STnzbvUsdJ3ClJMgzWiNGKXMXKl005Ce+nvFQ1zDiEhzGMUB1C5Hwe6JhDNKxyvkQXSLtFmoxHVTO26xjLPL8ZTwe6l9YfIxssR/gNL3ReEFUYNNCK1zz0brswOgkezIWqdWTV4SDDb6BL1MAvydOhuPXF6fJ5CdfPdCVA6ioBCRWmTKtN4f/5DYH/Kww7LyjSvaOgugGluhwUngq0HRsygZtCg8an5RiDds2/IkIvQV2jZcsUJ6IQgi6gXUye7ypwBM+ojq3n0UJu546UdosJ/Rmza0f3RwR4k7SWTixnBpkl3NGWIa6JuE0p2B293IMkmY7A6ZfciZIO7FlTPv2anzMqjCvYJHRuRg7ITeJwTq3SVQWXNyV4JuwRkIFLfdqoDaeFRiBdCtoxw15+XU+/WD5+SxOw8WZNaHJki4T/vEakZdHQtxb6Yv81xoFHMAw70tBusWtflk7sVVR7w/EQdT/+mSRXVkTPYpASWvblXqvMPEcylS2/T+YmhuimfvMeDzyy0ucE9on+FzUJhi0mq4bT0EZJskzt/BNgoQ/0qhDNTp9a9VH6z8q8oA4VqmLVYEkrzAVvlivjiJQwCQzsZWUVxGexBnYMtYsIybC3Yz8XR/7RNtx9C1/Yb1HsrilHQYlesceXVyS8L3T8PtvJGeWAmoJaah/fQEhutY39DCU4Hkmh/0D4Y7k4FCLEFoxmw0N4AhlK/l5vfZMrZpzyQfR5lkJky3YBrJQ7zw2N2dKMmuS0eIMsXzwW1zFtEERZ+0g14WQdvw/dbSo0Atm9/eFHrWsLNC+AwJro91aoOdWuU8BnFSCL76Fr345/x8kFnM8uaw8vkOiV6MmKNjfgl+FIov
 L0lz2pMz
 tH0k5LGvzXHCIkIu5kdGi9w3mvAwFOoAjqgvDjZ2WmjfR8ezq7007fWYcIz2s6yv97fX4bc3yxMivPbdP09feEAHTlaVJZIMs8H71vvoy9pXqY/e1YO278z1ZPYVoVfE1osZkbZYact/J+hcIXUCoa1QSalu4VjYr1pGQt/gV1ouII+nyKvXdBYPqQQ8JGoOFxhU59QWOXOhhpcpDy/r0252Qabu6mAbdUsMc5lOf9O/sIwuFbjGsKUwARFXUixkr7zx6/nkf2smS6JtGU9cHcMULe08guxqPpOO/o+jFhFKL5OHi+j+vu89a8Z8N3wp3lljEuAv30y6P71uVFWy7ZlxEVO66emT3XHfjFgpDp57SnDlgXTLlbEqRjALgpeOBnfgmf4prUk9CYx2iUcPoBdLd0u4+GzBpWKj8tjpaTsrvA/zZ/ANMnoJ1ZCsrAnZchWPyvfTZboHX02AbH5vPDhnsLYBYO6EdlpRxUVl6bU1LtSHnyhKOzEUv42f8YY14I1edOzAvH5zJc81JI0uOOsAuR3SZjyIjfFXrcX2183wXX/WVyc+StJmPylyskzIGlnLs9AV7d2Tbf/B3u78burJeEpv0CgKh+RtCLOG3ANKd/Coum73vtAtObEGYSP2ipTxcOAt49S3lti1L2N1Rx2S7ueItwMh+MhaWDkaAii6JfKpuO45gOt0Z7l/jj2sX/wHkEm/5++ElM0Soy6G93XDU8Bwy1H2ktNE8XJrsyVHfJPRDa3GCWyjn+BK5EddVcxdILIlIXO3H9LFLOnV435cJVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:19PM +0800, Hao Ge wrote:
> The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
> since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
> flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
> GFP in __vmalloc_area_node()"). An undo of a partially installed
> mapping has to run in atomic context there, and the cond_resched()
> in vunmap_pmd_range() cannot schedule.
> 
> Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
> can_resched argument and skip the cond_resched() when it is false.
> The existing callers are on sleepable paths and pass true, so nothing
> changes for them.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  include/linux/kmsan.h |  8 ++++++--
>  mm/kmsan/hooks.c      | 14 +++++++++-----
>  mm/vmalloc.c          | 24 ++++++++++++++----------
>  mm/vmalloc.h          |  3 ++-
>  4 files changed, 31 insertions(+), 18 deletions(-)
> 
> diff --git a/include/linux/kmsan.h b/include/linux/kmsan.h
> index 08fb79566235..e071c33abded 100644
> --- a/include/linux/kmsan.h
> +++ b/include/linux/kmsan.h
> @@ -152,11 +152,14 @@ int __must_check kmsan_vmap_pages_range_noflush(unsigned long start,
>   * kmsan_vunmap_kernel_range_noflush() - Notify KMSAN about a vunmap.
>   * @start: start of vunmapped range.
>   * @end:   end of vunmapped range.
> + * @can_resched: whether the unmap walk may call cond_resched(); pass
> + * false from atomic context.
>   *
>   * KMSAN unmaps the contiguous metadata ranges created by
>   * kmsan_map_kernel_range_noflush().
>   */
> -void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end);
> +void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
> +				bool can_resched);
>  
>  /**
>   * kmsan_ioremap_page_range() - Notify KMSAN about a ioremap_page_range() call.
> @@ -357,7 +360,8 @@ static inline int __must_check kmsan_vmap_pages_range_noflush(
>  }
>  
>  static inline void kmsan_vunmap_range_noflush(unsigned long start,
> -					      unsigned long end)
> +					      unsigned long end,
> +					      bool can_resched)
>  {
>  }
>  
> diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
> index a706666db097..69008b085658 100644
> --- a/mm/kmsan/hooks.c
> +++ b/mm/kmsan/hooks.c
> @@ -136,10 +136,13 @@ static unsigned long vmalloc_origin(unsigned long addr)
>  						 KMSAN_META_ORIGIN);
>  }
>  
> -void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end)
> +void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
> +				bool can_resched)
>  {
> -	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end));
> -	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end));
> +	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
> +			       can_resched);
> +	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
> +			       can_resched);
>  	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
>  	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  }
> @@ -168,8 +171,9 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  		if (origin)
>  			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
>  	}
> -	__vunmap_range_noflush(shadow_start, shadow_end);
> -	__vunmap_range_noflush(origin_start, origin_end);
> +	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
> +	__vunmap_range_noflush(shadow_start, shadow_end, true);
> +	__vunmap_range_noflush(origin_start, origin_end, true);
>  	flush_tlb_kernel_range(shadow_start, shadow_end);
>  	flush_tlb_kernel_range(origin_start, origin_end);
>  }
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index ee722162da7c..1fe81a7e617b 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -429,7 +429,7 @@ static void vunmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
>  }
>  
>  static void vunmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
> -			     pgtbl_mod_mask *mask)
> +			     pgtbl_mod_mask *mask, bool can_resched)
>  {
>  	pmd_t *pmd;
>  	unsigned long next;
> @@ -451,12 +451,14 @@ static void vunmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>  			continue;
>  		vunmap_pte_range(pmd, addr, next, mask);
>  
> -		cond_resched();
> +		/* The undo path may run in atomic context. */
> +		if (can_resched)
> +			cond_resched();
>  	} while (pmd++, addr = next, addr != end);
>  }
>  
>  static void vunmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
> -			     pgtbl_mod_mask *mask)
> +			     pgtbl_mod_mask *mask, bool can_resched)
>  {
>  	pud_t *pud;
>  	unsigned long next;
> @@ -476,12 +478,12 @@ static void vunmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>  		}
>  		if (pud_none_or_clear_bad(pud))
>  			continue;
> -		vunmap_pmd_range(pud, addr, next, mask);
> +		vunmap_pmd_range(pud, addr, next, mask, can_resched);
>  	} while (pud++, addr = next, addr != end);
>  }
>  
>  static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
> -			     pgtbl_mod_mask *mask)
> +			     pgtbl_mod_mask *mask, bool can_resched)
>  {
>  	p4d_t *p4d;
>  	unsigned long next;
> @@ -496,7 +498,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  
>  		if (p4d_none_or_clear_bad(p4d))
>  			continue;
> -		vunmap_pud_range(p4d, addr, next, mask);
> +		vunmap_pud_range(p4d, addr, next, mask, can_resched);
>  	} while (p4d++, addr = next, addr != end);
>  }
>  
> @@ -512,7 +514,8 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>   *
>   * This is an internal function only. Do not use outside mm/.
>   */
> -void __vunmap_range_noflush(unsigned long start, unsigned long end)
> +void __vunmap_range_noflush(unsigned long start, unsigned long end,
> +			    bool can_resched)
>  {
>  	unsigned long next;
>  	pgd_t *pgd;
> @@ -527,7 +530,7 @@ void __vunmap_range_noflush(unsigned long start, unsigned long end)
>  			mask |= PGTBL_PGD_MODIFIED;
>  		if (pgd_none_or_clear_bad(pgd))
>  			continue;
> -		vunmap_p4d_range(pgd, addr, next, &mask);
> +		vunmap_p4d_range(pgd, addr, next, &mask, can_resched);
>  	} while (pgd++, addr = next, addr != end);
>  
>  	if (mask & ARCH_PAGE_TABLE_SYNC_MASK)
> @@ -536,8 +539,9 @@ void __vunmap_range_noflush(unsigned long start, unsigned long end)
>  
>  void vunmap_range_noflush(unsigned long start, unsigned long end)
>  {
> -	kmsan_vunmap_range_noflush(start, end);
> -	__vunmap_range_noflush(start, end);
> +	/* The unmap paths are sleepable, keep the resched point. */
> +	kmsan_vunmap_range_noflush(start, end, true);
> +	__vunmap_range_noflush(start, end, true);
>  }
>  
>  /**
> diff --git a/mm/vmalloc.h b/mm/vmalloc.h
> index d8372a4f65c4..4ec114a75f04 100644
> --- a/mm/vmalloc.h
> +++ b/mm/vmalloc.h
> @@ -44,6 +44,7 @@ int __must_check __vmap_pages_range_noflush(unsigned long addr,
>  
>  void vunmap_range_noflush(unsigned long start, unsigned long end);
>  
> -void __vunmap_range_noflush(unsigned long start, unsigned long end);
> +void __vunmap_range_noflush(unsigned long start, unsigned long end,
> +			    bool can_resched);
>  
>  #endif /* __MM_VMALLOC_H */
> -- 
> 2.25.1
> 
> 
Looks good to me:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

