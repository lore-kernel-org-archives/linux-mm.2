Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF0E5606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5d9wnWB
Received: by kanga.kvack.org (Postfix)
	id 85B0D6B05B4; Fri,  4 Dec 2026 09:48:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 832EB6B05B5; Fri,  4 Dec 2026 09:48:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 748C86B05B6; Fri,  4 Dec 2026 09:48:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4EA7E6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:48:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BE734140427
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:47:59 +0000 (UTC)
X-FDA: 85506580278.30.0DCB7BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 13BE91C000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:47:57 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k5d9wnWB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796395678;
	b=bcoK20H/D2EH+r6lsYXO09nvQDiuWYBF9Z+QdmyXjDQF08XLzaqA37cGJKDwNAGRblt08S
	FzOqBrQRVG+9u85aTpaTAil9JZ3VTFTdoQbk+MlUXAkANL5INlGAkbqsN4laN4pzC5n09I
	CsIxlt5UFaUaKlCPeAr7zsYAH8riaNM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AdsuF3wZMRM8JYh4Cz8lx4t4fCglgyVzAISoDiYWPfU=;
	b=BasbZ3Ru33LZeDj1k19IXKLGg14WyIEjgiVYipUQer9d/mHEg7JOoM40pmbyGHy4KERl4z
	87RhKNah2Xq9Qs39+GuJ59G7Q59CyZcrJ/Sy2R5ee8qgKZOAAkCkvTPWkLXoIqcV18Aw4c
	Zm/pvCvdo9LV89pMZEadYlgDA8lsI2E=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k5d9wnWB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E57A43D4D;
	Fri,  4 Dec 2026 14:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1FE1F000CE;
	Fri,  4 Dec 2026 14:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395677;
	bh=AdsuF3wZMRM8JYh4Cz8lx4t4fCglgyVzAISoDiYWPfU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5d9wnWBvDg6agdDq1t9CF0bL7OOTWjewB8rV5x2Lp1w95V3vKB+z1wUBsvZHweta
	 hDpEtRourffrfAIPB6297eOsYe9oZH6k3pj2t6b3jjzQiITOZJIf3X9E9csc9jNUbt
	 VIhuExfaeJEwSTce1DmGkLJ9jM5qaH3FtUDSa1SEfoYJE+hkrEI715k5abt3dcClY2
	 wiocU3H8+gqHej3f113IxMJ6xV1+cGhwaooPw+9ozT3R/32oG4vCmE9HzJ6Hkpaa8z
	 ZjhRpeUQeTvZDHo/RIJg85zULa4H5BLQ9jj3xlwNmef0yg5dQv4gEwUGPSTWAsRUYk
	 GL+G+S9mDRqZg==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Fri,  4 Dec 2026 06:47:49 -0800
Message-ID: <20261204144750.581395-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179636379461.1106205.2801729183986757789@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 13BE91C000B
X-Stat-Signature: eswsinp81znj79kxup8fggr8cmntf7gh
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796395677-812704
X-HE-Meta: U2FsdGVkX18+8T3sxtGkZv0JPlz7OwjKF57TqRZqJvazl6quJwJgXCBcFERksIgl9of7fUr8cG929mtVy0GYNmUJa4IwmQ1G8HWK7gVgOiI+houE6JWzq4wCjR7xZ4Q5O78a4LpHkXGwG+uIAbOvFf7LlijLgAXGYQ8aDHJ7caHMzWbjsrmJ0uqjVVP2SJkVx7I+owRRFdAnAvw0ATnsPP4kir4g5tzQImo/COTso9tDHF01VmsN2hDwcLXmuv4u6L3OrzoWu7QSOOf9aLIzF/367IgecUZ6fX27/Sd0AeuwT6+GM2JDBu0pSW+T2zuzusgTRj2Ed3Lp60mxw5JEUebfQsP8hIx77YL+urK+ht8GbXRNzlcdUYWE6hOwHud/uNXYw4FSXAvKaZZsWdG4C0TVlUAoYPpyN/ayo5x3oZsnFCWkV4251YQVRx7K2MSeEUmUtzn7d0EvR/pfX6bK6rM17W3p0C53DKtMzm218DNNEWkupkdKeEd1hnUQt/XqniCE6i7ykHVPoqX34P5RiQusoy5EGccK/IeYUJ6qa/AYipT0B+fzTwS735k/VASnY2xJ8HzVT/gjiii3H4kTOmy631Z2hzEtZNZ68YNopPKyyJxS1IEr+u31mCmEbw/9hTO1QS9dvfImbZ461+CHE7UuqsGlTLEFfzV54Mq671Kti3yQ70sJCa77PLoZn+QH+/0TfOtGKKEVn6i+N8eKN+smIP6JGC0+epGukZ/xssWFbJgps2NDgTWrRDElAlptWlTReuewLvMJzy5+hbj7EyOnqQ4fYzN7Vwu+D8COJTOBfIA5dkhFE6mlkd8izNSPqkVX/9+Ks4FY4YjzelYwFnjXqmzN0b/eDXElZov/M/8FEnCujhCKeus/ifhx7o7/0Egz3gSybP40/j2rg74oZjGtdz/bj6NyxsWBHNA3XDprxAsvWTDEibWBVRCcGqT6nbO4ZAot0oxuryTxrTS
 L08twX+y
 iqSZ3hVSFVSG3gYhBepBv0i3l82JCH2DoEZJT7Hv/Rv11F9VhPD/sUP/X9G5YdR1wot+UI22ExFyDIDfjFXYdLmXUKmwnANd3DnKKuJ6h6/nMeuKZVVqiMPdZ6F498Sg8cAEVC1eMg3vbAP1Ntmqi/3JW3ORvMpiHHEL2mpiYasQ2SFgm7eb5fVnYlvjbdUSYXJu66ybNvwjZ2k6DkKWF0AkiRS+IBOUF/8QTLR3682VMrVUiMqFs3tR50EFeOEzEJcgm0+GrPnhskPB0Q3HdXcmeu7hx5R+HLepCIHK4E/CYLbIQlzqrsmiX3wcplLNUwPl1mGJDv/RMS5JHuBsMTMlQB2IvK0o93HEQZfg2XPVvsIZLznKIPHCG8riOGCn5ZodtNSHT/IfMm3MKVlnkBPY6Oz7Q2BDFLFardpc4ZJxjZeXZeE5QZNXrGHpT0nZTDqMrEfPpUcdfR4ZwR+oQfeUUTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 15:36:56 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
> size. If the physical end of a region is near PHYS_ADDR_MAX, either
> addition can wrap the cursor to zero and make the action walk almost the
> entire physical address space.

The v1 of this was describing the resulting user impact quite well.  But
somehow it is dropped in v2.  Please add a user impact description.  Also,
walking the almost the entire physical address space is already bad.  But I
think the worst scenario is that this could be even an infinite loop.  Am I
correct?  If so, maybe something like below could be added.

"""
Depending on to where the wrap makes the loop start from again, and the folio
status and sizes in the address range, the walk can be repeated multiple times.
In the worst case, it could be infinite.

As a result, kdamond pages out unexpectedly many memory and consume system
resource.  Users cannot stop that since kdamond is busy and therefore don't
respond to DAMON sysfs user inputs.

The near-PHYS_ADDR_MAX end address region would be rare in real.  But the
consequence is quite bad.
"""

> 
> Saturate each advance at the converted region end. Calculate the end in
> the loop for now so this stable fix does not depend on the separate change
> that hoists the conversion out of the loop.

Now I think the 'end' calculation should be done out of the loop, if we will
use 'end' anyway.  Read below for more details.  So the last sentence could be
dropped.

> 
> Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
> Cc: stable@vger.kernel.org
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
>  mm/damon/paddr.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index d7e01f3fdcdb..a0a310e7bd80 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -319,7 +319,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
>  		unsigned long addr_unit, struct damos *s,
>  		unsigned long *sz_filter_passed)
>  {
> -	phys_addr_t addr, applied;
> +	phys_addr_t addr, end, applied;
> +	unsigned long size;
>  	LIST_HEAD(folio_list);
>  	bool install_young_filter = true;
>  	struct damos_filter *filter;
> @@ -342,11 +343,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
>  
>  	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
>  	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
> +		end = damon_pa_phys_addr(r->ar.end, addr_unit);
>  		folio = damon_get_monitor_folio(PHYS_PFN(addr));
>  		if (folio && !folio_test_lru(folio))
>  			goto put_folio;
>  		if (damon_pa_invalid_damos_folio(folio, s)) {
> -			addr += PAGE_SIZE;
> +			size = PAGE_SIZE;
> +			addr = size < end - addr ? addr + size : end;

In the v1 of this, I objected calculating 'end' before the loop because it
looked unrelated optimization.

Now I understand 'end' is used here, to make the above line shorter and easy to
read.  I agree it is a good decision.  In this case, calculatiing 'end' before
the loop and reusing makes more sense.  Let's do that as a part of this patch.

>  			continue;
>  		}
>  
> @@ -364,7 +367,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
>  		else
>  			list_add(&folio->lru, &folio_list);
>  put_folio:
> -		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
> +		addr = PFN_PHYS(folio_pfn(folio));
> +		size = folio_size(folio);
> +		addr = size < end - addr ? addr + size : end;
>  		folio_put(folio);
>  	}
>  	if (install_young_filter)
> -- 
> 2.43.0
> 
> 


Thanks,
SJ

