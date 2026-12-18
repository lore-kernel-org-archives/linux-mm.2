Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2AF6606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2Z5066C
Received: by kanga.kvack.org (Postfix)
	id 813AA6B0604; Fri, 18 Dec 2026 07:10:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C4C06B0605; Fri, 18 Dec 2026 07:10:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DAA16B0606; Fri, 18 Dec 2026 07:10:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4AC2A6B0604
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:10:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CA2D6A838D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:10:23 +0000 (UTC)
X-FDA: 85556986326.03.05C75AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2210B2000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:10:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2Z5066C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595822;
	b=TR07/iDLqrcLKqne6cjI+Gb6c3Y9Iro/IZCxJqdCjETYrxHqFI7wluT0p4FgErfYfCxoWL
	+buOAHwAHNYwr0cjBX7eBNqXZ86Oo39S58MGQpVgSEwX5gy/dKEBVnhAOjTOLtn8pQXr+K
	PSk4kzBfoMA97QlWgLLg8NUJ10w2Uyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595822;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=arktn8jpL65H57e2+RIiFcEEA36dHvdquqyWReFx32U=;
	b=SxvcbnWfynKqmApuoOf1Ypev2+iBiynqTCUklwCLT/Vdguv6Ld9eM8rf5TQETBhawCCyaV
	r2Qv0muz2mK8pj9VMzzFMGAWTdo5/3NtdWnuNema9iClPErdXNViO+l15IyesPgxwkpyiX
	i87WSgKs7MZS4N4KFnrIFm7GEr9mo50=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2Z5066C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AC8A42E8E;
	Fri, 18 Dec 2026 12:10:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D0F1F000D9;
	Fri, 18 Dec 2026 12:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595821;
	bh=arktn8jpL65H57e2+RIiFcEEA36dHvdquqyWReFx32U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D2Z5066Ciyfgo0m+aEKNhzI1ChkbOf3f8ql79vFP6nutSm53yPw+exSJcglVKlZ+l
	 gifYxATk25mbdw5MeEZdpTO/SRWibKxorgdELlwQQ3vhB8+TtnxroIogoF1fgdYWCT
	 YEv+Vd9tCZe2c+KqsmxdIbpMcp30xFf7NwggkuPWkVr9snl29nYBIlQPtwGV2x9nm7
	 bZEvjuddUQ2BM4YZvBCNqXStTq+qAgpz8gAIJ+WntA4f6lmGGVvwW7GDi/B2l7xrq4
	 qQJyx/N/71EvjXHKqZS+q6jizymdWSuOtLu/cJqnPfjRBvfRSJtBJKbwsX3DZMVoKu
	 KZhMI7nn5f7AA==
Date: Fri, 18 Dec 2026 12:10:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
Message-ID: <ayUidccXbUxWFLHs@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
X-Rspamd-Queue-Id: 2210B2000E
X-Stat-Signature: ys1o46yeismznpgyj6bkayu668bdqxzg
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797595822-167995
X-HE-Meta: U2FsdGVkX188VFnl2MwAWLHWabSCi56xSzXhIgyc/W9s5pts3objKjPiiDG3S1RKrW1npCs7C7Hk9T+zgW3NGXAyptlccMxzaFWBAhEw5k4itUTKe6K6OViR40C9F7YoclwgheodgKpJ1bq37TNKeROq7ZWeLGKJXOfx2vPJoflTETDfG3PQcop3czlZcEIcUo1RMM3GVu4Fi8sN1to1NITG6OHpURIAWH5YhobUZ2kYF92oZ3hShWT45G+ievTxoEU0GduZAl5xwHRoXutnULU57ar7QEoq04G6NLCmpJx6NFPPsEpztnJrYMUw5HZ2jBEeJ44QaCnhihR65P3Ia9OfOpVYwsRxbmCweseZSu9ohjinwfh1KE6T0QV5m8MphWVW+HrxuK/AwI9ADdlyJBb1IZQD3zKC7LaEHDTfSDI1VC1PgnJ7HMhy2ZeNBUDz0M4eCnzffW5+Q0z5PGtQu5GVJrwIWN4uhm4LOftDISecA/QZNTU2KUMn98KeHs8c8HD0eKub+dsZsfyDWqbhvaBq8TCob0Y7Qbc2TDTS/yihR9/RouSQC9uzzeM9JN1IyaqRm96+TLERU9QWNG5ecCk4aA8wXtRlhti+yK/0U6fwEw+vGcKVf38wJ9BA9NIX4sRE/ahSEW0MFwiQ3ujXpbqNp9fFz2QZENP77C5ziZK4Qjx7DOX2SjdG7n/1nOBgQnEH9lXADpvacuUOz3F8J/H0XwsNo0SMukL3Gh4nyq60EQnOPwzW2nFoC5y451VeNC0qUjnT1cEv/XP0hSteutggdlqTx53NIwGWUM/LbSLe5VEkybqGFAks2eF5T1v6N9EeRNvoj51IfmRQrY16iTtCwCReDhrmfYnCmIEUFMzpx1CYHKn3GNVv66T34SkrV/1VEJGQQ5KKP9t21yY0ohCzjFO8N5sLsuzYWaOsxqE/MYKsHN1riYDLwp6Ggz/nJFuwucWRfomwRecwMNR
 duL2crt7
 Dk57yPl/hYavkuuvXPfreYPGFKZ/B3u6QbZREyHWdwkam4psZ6Y34aWWsa8pVWwJKl4tXHc+nkxHNlCA1W03D6gfsuQvRXi7DFGuDu2SLg9e83Ub+Ih+iyk6vknCk8+8amkL6z3QSDWcS2nyzS8yOCMXsZpnSewpEmQf9xtX7c91g18E0QVeQZRYsN1xbbQ2qdqiQsls1U4gu2EpyIpAI423L9CG2ejJHqhRrEkS6rMlsmCAD58UuILF/VMxxhTiA0+gz/Lg7igscj0gajrSF2AZjIyls/u+VQ98I9eLmUG+QlAnTaYg/VV2ZM2MhvfSXGYWIIyYH+Lyqv/TzVB5kOezaeGDTUgmBIWEQPO3ccZ6wLioEQGqLHVwTQk96V6NHtS8+q4iHavP68UyPcZOhxgILAxiefauzk7RV+FfHWB8ekLQgkf2ssF0BFsqXE1cl6k+xCK1xfC8X9f77eKXkwWsPnA0VTixgGfKgzKaVwOWzHz+1BIKr+fzvvLWxU+QrlKfVojtF9Er0hh0E8CUNqLbLsF3sgmx/rsEDIhmyNLBXNwHv7kIY9PSO9aioSNP1B9zhW6m24kZqvKZRph/D8CPo5abGn9IgtzmgjD2gUf1a+gHpda3zU9pDww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:06PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> The page allocator clears the page flags when freeing a page.
> For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
> lowest flag bits when a driver reuses a page.
>
> Consequently, some flags can survive. Even though ZONE_DEVICE folios
> don't participate in LRU, we can still inherit some flags, for example,
> during migration.
>
> For example, migration only ever sets PG_swapbacked on the destination
> folio. So if a device folio that was previously an ordinary anonymous folio
> (PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
> swapbacked when migrating it back, and reclaim swaps it out instead
> of dropping it.
>
> While setting some of these flags on ZONE_DEVICE folios is nonsensical
> and should be cleaned up, let's fix it by just clearing the same flags as
> the page allocator when reusing a page. Note that we have to keep
> PG_reserved set.
>
> Reproduced with test_hmm by migrating an anonymous page to device
> memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
> device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
> page is swapbacked afterwards.
>
> This has low urgency, as it only affects device memory. No need to CC
> stable.
>
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memremap.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
>
> diff --git a/mm/memremap.c b/mm/memremap.c
> index a1e99a4c55c56..96e61b93469fb 100644
> --- a/mm/memremap.c
> +++ b/mm/memremap.c
> @@ -491,6 +491,9 @@ void free_zone_device_folio(struct folio *folio)
>  	}
>  }
>
> +#define ZONE_DEVICE_FLAGS_CLEAR_AT_INIT \
> +	(PAGE_FLAGS_CHECK_AT_PREP & ~BIT(PG_reserved))
> +
>  void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
>  			   unsigned int order)
>  {
> @@ -503,12 +506,12 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
>  		struct folio *new_folio = (struct folio *)new_page;
>
>  		/*
> -		 * new_page could have been part of previous higher order folio
> -		 * which encodes the order, in page + 1, in the flags bits. We
> -		 * blindly clear bits which could have set my order field here,
> -		 * including page head.
> +		 * free_zone_device_folio() leaves most flags of the last use
> +		 * set, so clear what the page allocator clears. new_page could
> +		 * also have been part of previous higher order folio which
> +		 * encodes the order, in page + 1, in the flags bits.
>  		 */
> -		new_page->flags.f &= ~0xffUL;	/* Clear possible order, page head */
> +		new_page->flags.f &= ~ZONE_DEVICE_FLAGS_CLEAR_AT_INIT;
>
>  #ifdef NR_PAGES_IN_LARGE_FOLIO
>  		/*
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

