Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C4D4606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 07:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRYQD2T1
Received: by kanga.kvack.org (Postfix)
	id 6B2AB6B05B0; Tue, 22 Dec 2026 02:52:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 663E36B05B1; Tue, 22 Dec 2026 02:52:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5524D6B05B2; Tue, 22 Dec 2026 02:52:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2AD5F6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 94A4CA999F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:52:52 +0000 (UTC)
X-FDA: 85570852584.17.935F3F2
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf14.hostedemail.com (Postfix) with ESMTP id A9840100016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:52:50 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nRYQD2T1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797925970;
	b=OtsAGW2YiU4VqdJFABlzE4xb1Ow0rtVS9XkqxfHnbXTRLt9/YZb+2m0aLqil1MUxvYUylK
	CYGpOjXgo1xYVpHWdt/gwAgZdTAkrX/VEy3vCvT6n2Hr4/hItmjLmQowPaiGgRe0rLc19W
	RelBMZTLEIWuowiQIhCebIcm9UrEHmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797925970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kY2EZQt6xrAoKc+HNtAytwWt1LrtBX/6Vff6vuKPvbs=;
	b=eNlfZ9bLm/FlaDB030FX7iVOmvdscL3SHGn0K2A6n+NSZh4K7v222r6ImTkHuuA7WJUw5/
	1WE11Svnxz8FJcVWsz67ZufEHcrYJwgc1ggk/x+mvMthsbvalMzIklIUnU1ePoNuBwkMO4
	H+uW+2/c83FzdiTpPk+tsgcFKF9Pk50=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nRYQD2T1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc751eddf25so339828a12.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925969; x=1798530769; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kY2EZQt6xrAoKc+HNtAytwWt1LrtBX/6Vff6vuKPvbs=;
        b=nRYQD2T1Aa6qqhYSS51rGK8Qfc1IN3L3UEs+iOItIMzPn6Rv97pCl+6hoTP+3MPbRJ
         dt2Tjafjv48Zmw2+/5gUYdFbT0GJ00oLAcP3woQtgF170saGw+W7coEWJ7Idj/55ewED
         mJ6HmOOZEuRqiwAp3LHCzkPjm5Kum6AbqB1qdNsJLvRFY2+WGrzuR3dseiAeX+YVi8Az
         IsN2gx8/STJyliT+tEA5Sy++cXKy/RlmxY9t/KwOPh4SKLcm2lMgdeuDuue5JvNoHkg8
         /IpdFoKfTkATBXhO4rNvPWhGDtxVzdGwCP1IJPm+PPmH5G1R7VEFJIA7u62L2CevSkMf
         CFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925969; x=1798530769;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kY2EZQt6xrAoKc+HNtAytwWt1LrtBX/6Vff6vuKPvbs=;
        b=ZlJLlCJBbwSzm9lVDuGyJiurD5eRpdbkg9TkX8sc77aovqlZRzC2mV3a68FoXLI2od
         Kd/rfEdKg+HkpjO60gMA6iQ9PysPexDQb1bv1GaoUr014JMpn/A5tST+/nsoJJV6MfCb
         als1RkpRff6bHHfhclLIfcv12wkG1tvdeXukt4vQDLiR0Cfu0O3iV/RAjMj5vZKRxqZg
         ZUq138aDtXyNlhpx/98+W9dn3mr5cZfYcIWjm5FzLUm2L9zjVZyJSRuPa9P/BpfiNRUS
         +srXIO3kvN067xpOvRZs497zEL+RHqwCGpQZ06ALK9sx3vhz7npZiIY+trNoUI/UDsBF
         uDWg==
X-Forwarded-Encrypted: i=1; AL+hErGmRAHV9AyNcDu+osW4QZK088ugmWry6lujBi9l78SelA1FTykok58LAlhun471uoLg7cK7nciURA==@kvack.org
X-Gm-Message-State: AB4q+uHnfyn8RPr9undHWSX/reqS4w4Ytk0uUXnFw5EkTnDKFzaRHbWF
	p0nT3c1xtyUR9PY1xLFOPcCS6PMRuUzkdjlXDKg8dJr+9oAWCA4+bxwB
X-Gm-Gg: AZFdTZe9TBauvIyNEyGGLi5tmDxStx2i4kClMXME4Ry9g0oglAgISZPCDwnMjrz5lBB
	XIeBru1Twlh2Jpzmuv9HnHZSXlNY1ptB9Nc678jYjMO/Lcha8Y0gam5v7pg/+8cbe1f/2EYU3YI
	oBBKMcf1WBdKgj8g4nTwMH3qU0xMBaoHc83STy0/we8wp5sv6K9e8klbscwzNMqW69OYgCiNx6j
	+q07mf9+33A8FWw9wvFKdOVqGwPvPE1WjR50c5EaCGTucUDD4hzxFVbU8YVC3b3j5yls9d8Ksgn
	v31fSc88JwGBBwln/7hlOMa3X+dvL1sAxSRPV3fZcYlYBhiJshlkW3PGizdz4ODZEuzdjoMhQjs
	CJA8Nn9HtkmpTNHvYhh6GPlSDYGBQLGeT+RwtDA2wa5NAwd6p+6YF8QDrnnRJCSOZUBLb3Kdt1G
	zcxtf9W1OByPdHSi2m76+e2BPngvKO3FMeQQtV441cg4qq74UMjzXjf5w8SDpvOQfwrivX15nf/
	1Ng/flAFpJfikb25BvYf0G9l7nfoM7XYvglx0ogTMaIMcOEtLF3knKSpC+YhRLVmxKmgHioI57o
	3Op9qAZssAgvkMTScQjIWNfDhk6Q+WzbFW6EJVctBu257VqCwdFOGNhqFV1eVef8ezWJg+eoLSr
	4qL3KYQfxb20=
X-Received: by 2002:a17:90b:4f:b0:3b9:c890:130e with SMTP id 98e67ed59e1d1-3bbbb488edcmr1213170a91.30.1797925969278;
        Mon, 21 Dec 2026 23:52:49 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm15188861a91.2.2026.12.21.23.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:52:48 -0800 (PST)
Date: Tue, 22 Dec 2026 15:52:39 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, kasong@tencent.com, 
	hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, 
	hanchuanhua802@gmail.com
Subject: Re: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg
 boundaries
Message-ID: <cca90c15-05f6-437b-a193-bf3cb48a72cb@gmail.com>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-7-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220060245.11903-7-baohua@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: sfjo8x4i8dnitj8fudjren5a1n6hftwi
X-Rspamd-Queue-Id: A9840100016
X-HE-Tag: 1797925970-338786
X-HE-Meta: U2FsdGVkX1/B9rjz3CBTYZrtrQ5KlCGYFRj/BPLvtbzwnYtntyoRB+BTbXUTr5mdSDKrQBPcFCZpGGxC3Z7Y8veQy/4LJ39ewMAhGUrqVFL02M44/vLOaWbuX0g8e51RGSI+qM4PeVf56nf6u9fnsixOTOMLHq/Gk5b4pfzoR7KRw/TJ3Nd9wFz/CklNXE22sGSF8sZh3A12vCk9VaUscmfIg+7vgwJhuldGCBueVDPaoBv2mCidrnlBCJ7N/xwZttjN5yLCLlt/32KYjlfbcNyQ3jILenrOd4des5oUIqkpOq9IGrNew3L6Ub4lo/CbG07SI47Bf9wZvBcadHLI7jdCXD1Eb+lLWXPpHaOJCwNJaB4H4y7Cc5Z02/0r5O9GV2ERSz9gTvcWKVeFml125fTaJvhkjjFmY06YK3BJctDEa+kNR/DT7B2pfPHWoN24sLoOYuY/3WsdoQfYo0K15yDneluulZQQhI8ZgaX63SUf6OBykEtKarHYFnBcJpThqMWBeyFcYVKd2GZWij+r8S0vR6phyTpedr0lTld/gX/Pac7yIyVDgdvm+QqxsyWYLyLHXuXONNOxq1wvXRE7xaytxjYvjN44mj7/L9fFjhszW3BIXGcWTo0c5JK1BrlycV5jOX4LRrCVay5EZztyUlypK2zJCWdbRsocopY6om4SQAukp52U/MCOQ/gF53j9FA8DVPIOh9evjeHcyhi0UOchjikCS/Uig8YnbWn2Oreqb62RGXiaGFrwITCbQDDEa4VKCdI+YttJAArnxXutIlEtc4HbVHa6VFKGThGmCK7XzBpKOxphBMAGr36O0aKQhLgY+gUPps+/JqjT8SwXG25Xms+JHrwETSsBubcYi4y2RvqKn/iXDF3V+SIDuXWvhdLNH9h+8/C4gIKU/gl2ogtz57fD4dR8zK7IAIUIh2nNUfU0puz3M5Mxd/b9wJQ030wC35WA+zkH9FxCE0L
 gTq4LI+v
 y3yuGfstArcG1VfPJx9Nin2oTxBlV5sOLjBAoNqG7GAyClVScB/mTL/NcMvbxFDIPctn0mEN9QxyOw8+hmcSTYN8c2SyGouV2RLo+dhtPDhlynAi1uaarygibTX6fmJitSqmfm9DJMdG1Ma5LD+ssoHZEpGFFMPmfNU61qgNA3V980vy8ni6dnh/5uG1CJ4l/aEpa/wYE5HuYC82wHNn8gBJ9AJ0f8OMfUqyIdfiGn3F1hsMzJcUNbOw+i0285M20tcwZWxnz/6P9ASobshtOzXQRZmTHS/UzD7o2TK99/JMsKJ5LcGIfTOnccu1FQ/kvOYEYX/w69VrBc8xtsGtMnJzyEcapEBhDfZGEVToFrXCx847YwBnivEC+G9k/Xx9+sWjqCs+HifoBDWZZdrD3lB8lv86AZJGkr0Cm9I2oVmQMxixOoj/ddyUJjlAflISdnFsmmqHbGZ2G+lDOG3izJRDdAN7dyR+/Bh6CYLHNHLOawLbNelGmmZq4LOgIaqZsKzM2J4/IOJuOugqXlAGcLOflCYyQeRK+eKifDs1u3tirDDQXWs8HHzjSzB2ORJ+WhP8YdYNsD7n1hqB2qVMwFntRX7nMtnDrVQxzYrSEcYedAWHwexkNlIeanv1KZz4tPIp5SfS+YndYFvXdbGL76b2vzimYKQPtWLSwBppSo70NwF5Y9OPeh7ipN2yxrFWUOdgzVQt7kmlyKszjjoPTzC7cPkgr+s/gUM7JhF0gcG8IVnyR00/sWk3qD6NSZDo1uMVfLVs/N1rHnbJfiVdn9nD2/XwI58fG8eOQs/Df0jmIycs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 02:02:45PM +0800, Barry Song (Xiaomi) wrote:
> Shared libraries are commonly mapped by hundreds of processes
> belonging to different memcgs, especially on Android. A single
> file-backed folio can therefore have hundreds or even thousands
> of mappings, while being charged to only one memcg.
>
> Currently, MGLRU skips such folios when walking page tables of
> other memcgs, missing opportunities to discover their accesses
> through efficient page table scanning. When these folios later
> become eviction candidates in their owning memcg, MGLRU may have
> to resort to expensive rmap walks to discover their accesses.
> The cost can be substantial for heavily mapped folios.
>
> With the frequency-guided promotion infrastructure, access
> tracking no longer needs to be restricted to the memcg being
> scanned, as long as updates to cross-memcg folios are not batched
> into the current walk's lruvec.
>
> Allow get_pfn_folio() to return cross-memcg folios and pass NULL
> as the walk argument to walk_update_folio() for these folios.
> This falls back to folio_inc_lru_refs(), which handles promotion
> and accounting against the folio's own lruvec.
>
> This allows MGLRU to better exploit the efficiency and spatial
> locality of page table walks across memcg boundaries, potentially
> avoiding expensive rmap walks for widely shared folios.
>
> Retain batched updates for same-memcg folios.
>
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  mm/vmscan.c | 23 ++++++++++++++---------
>  1 file changed, 14 insertions(+), 9 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 9c422f7594de..300d822c407f 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3792,7 +3792,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, struct vm_area_struct *vma, unsigned
>  }
>
>  static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
> -				   struct pglist_data *pgdat)
> +		struct pglist_data *pgdat, bool *cross_memcg)
>  {
>  	struct folio *folio = pfn_folio(pfn);
>
> @@ -3802,8 +3802,7 @@ static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
>  	if (folio_nid(folio) != pgdat->node_id)
>  		return NULL;
>
> -	if (folio_memcg(folio) != memcg)
> -		folio = NULL;
> +	*cross_memcg = folio_memcg(folio) != memcg;
>
>  	return folio;
>  }
> @@ -3872,6 +3871,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
>  	lazy_mmu_mode_enable();
>  restart:
>  	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
> +		bool cross_memcg;
>  		unsigned long pfn;
>  		struct folio *folio;
>  		pte_t *cur_pte = pte + i;
> @@ -3885,7 +3885,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
>  		if (pfn == -1)
>  			continue;
>
> -		folio = get_pfn_folio(pfn, memcg, pgdat);
> +		folio = get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
>  		if (!folio)
>  			continue;
>
> @@ -3901,7 +3901,8 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
>  		if (!test_and_clear_young_ptes_notify(args->vma, addr, cur_pte, nr))
>  			continue;
>
> -		walk_update_folio(walk, args->vma, walk->lruvec, folio, pte_dirty(ptent));
> +		walk_update_folio(cross_memcg ? NULL : walk, args->vma, walk->lruvec,
> +				  folio, pte_dirty(ptent));
>
>  		young += nr;
>  		walk->mm_stats[MM_LEAF_YOUNG] += nr;
> @@ -3951,6 +3952,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
>  	lazy_mmu_mode_enable();
>
>  	do {
> +		bool cross_memcg;
>  		unsigned long pfn;
>  		struct folio *folio;
>
> @@ -3971,14 +3973,15 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
>  		if (pfn == -1)
>  			goto next;
>
> -		folio = get_pfn_folio(pfn, memcg, pgdat);
> +		folio = get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
>  		if (!folio)
>  			goto next;
>
>  		if (!pmdp_test_and_clear_young_notify(vma, addr, pmd + i))
>  			goto next;
>
> -		walk_update_folio(walk, vma, walk->lruvec, folio, pmd_dirty(pmd[i]));
> +		walk_update_folio(cross_memcg ? NULL : walk, vma, walk->lruvec,
> +				  folio, pmd_dirty(pmd[i]));
>
>  		walk->mm_stats[MM_LEAF_YOUNG]++;
>  next:
> @@ -4623,6 +4626,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
>
>  	for (i = 0, addr = start; addr != end;
>  	     i += nr, pte += nr, addr += nr * PAGE_SIZE) {
> +		bool cross_memcg;
>  		unsigned long pfn;
>  		pte_t ptent = ptep_get(pte);
>
> @@ -4631,7 +4635,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
>  		if (pfn == -1)
>  			continue;
>
> -		folio = get_pfn_folio(pfn, memcg, pgdat);
> +		folio = get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
>  		if (!folio)
>  			continue;
>
> @@ -4645,7 +4649,8 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
>  		if (!test_and_clear_young_ptes_notify(vma, addr, pte, nr))
>  			continue;
>
> -		walk_update_folio(walk, vma, lruvec, folio, pte_dirty(ptent));
> +		walk_update_folio(cross_memcg ? NULL : walk, vma, lruvec,
> +				  folio, pte_dirty(ptent));
>
>  		young += nr;
>  	}
> --
> 2.39.3 (Apple Git-146)
>
>

Hi Barry,

Thank you for doing this, I also wrote a similar patch and a micro-benchmark
for testing. You can also directly use my micro-benchmark for testing.
see PATH #1 for details.

After supporting cross-memcg aging and look-around, there is a potential BUG:
lru_gen_look_around() currently updates the Bloom filter of the triggering
folio's memcg. So the Bloom filter needs to be updated according to the memcg
of the vma->vm_mm owner in lru_gen_look_around(), to avoid writing to the
filter of the wrong memcg. See PATCH #2 for details.

If convenient, you can integrate PATH#2 into this series please, Thanks!

If you are busy and feel both of my patches are good, I can also send the
second version.

--
Cheers,
Vernon


From dab58644b61d97d56dae1b6cf35924724109a753 Mon Sep 17 00:00:00 2001
From: Vernon Yang <yanglincheng@kylinos.cn>
Date: Fri, 11 Dec 2026 17:38:16 +0800
Subject: [PATCH 1/2] mm/mglru: support cross-memcg aging and look-around
 promotion

get_pfn_folio() currently filters out folios whose folio_memcg(folio)
does not match the memcg being scanned. For folios shared across many
memcgs (or left behind after task migration), both page table walkers
and lru_gen_look_around() skip cross-memcg young PTEs/PMDs. Once a
shared mapping is spread across more than 8 memcgs, each memcg owns
less than 1/8 of a PMD, causing suitable_to_scan() to fail and dropping
the PMD from every memcg's Bloom filter so hot folios sink to min_seq
and fall back to rmap walks.

Since commit 29d1ecb09844 ("mm/mglru: make folio_inc_lru_refs lruvec
lockless"), folio_inc_lru_refs() promotes folios into their own lruvec
locklessly under RCU. Drop the memcg filter from get_pfn_folio(), use
the batched walk path only when folio_matches_lruvec() holds, and
promote cross-memcg folios via folio_inc_lru_refs(). Also initialize
walk->lruvec in evict_folios() before shrink_folio_list() so
lru_gen_look_around() can keep batching same-lruvec updates.

Benchmark[1]: 128 memcgs sharing 128MB hot file and reading 128MB cold
file, then parent reclaims 32MB.

  Metric                Before  After	Change
  ---------------------------------------------
  real time (s)		0.696	0.082	-88%
  sys time (s)		0.697	0.082	-88%
  pgscan_file		25013	8763	-65%

[1] https://github.com/vernon2gh/app_and_module/tree/main/cross_memcg_promo
---
 Documentation/mm/multigen_lru.rst |  8 ++---
 mm/vmscan.c                       | 50 +++++++++++++++----------------
 2 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/Documentation/mm/multigen_lru.rst b/Documentation/mm/multigen_lru.rst
index b532ce961371..efbf9328bb7f 100644
--- a/Documentation/mm/multigen_lru.rst
+++ b/Documentation/mm/multigen_lru.rst
@@ -169,10 +169,10 @@ PTEs. When multiple page table walkers iterate the same list, each of
 them gets a unique ``mm_struct``, and therefore they can run in
 parallel.

-Page table walkers ignore any misplaced pages, e.g., if an
-``mm_struct`` was migrated, pages left in the previous memcg will be
-ignored when the current memcg is under reclaim. Similarly, page table
-walkers will ignore pages from nodes other than the one under reclaim.
+Page table walkers promote accessed pages across memcgs, e.g., shared
+pages or pages left in a previous memcg after an ``mm_struct`` migrated
+are promoted locklessly in their owning ``lruvec``. However, page table
+walkers still ignore pages from nodes other than the one under reclaim.

 This infrastructure also tracks the usage of ``mm_struct`` between
 context switches so that page table walkers can skip processes that
diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..fd597ef5ac28 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3791,8 +3791,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, struct vm_area_struct *vma, unsigned
 	return pfn;
 }

-static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
-				   struct pglist_data *pgdat)
+static struct folio *get_pfn_folio(unsigned long pfn, struct pglist_data *pgdat)
 {
 	struct folio *folio = pfn_folio(pfn);

@@ -3802,11 +3801,6 @@ static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
 	if (folio_nid(folio) != pgdat->node_id)
 		return NULL;

-	rcu_read_lock();
-	if (folio_memcg(folio) != memcg)
-		folio = NULL;
-	rcu_read_unlock();
-
 	return folio;
 }

@@ -3819,10 +3813,11 @@ static bool suitable_to_scan(int total, int young)
 }

 static void walk_update_folio(struct lru_gen_mm_walk *walk, struct vm_area_struct *vma,
-		struct lruvec *lruvec, struct folio *folio, bool dirty)
+		struct folio *folio, bool dirty)
 {
 	int new_gen, old_gen, old_refs, new_refs, type;
 	unsigned int flags = LRU_REF_MAPPED;
+	bool batched = false;

 	if (!folio)
 		return;
@@ -3833,7 +3828,13 @@ static void walk_update_folio(struct lru_gen_mm_walk *walk, struct vm_area_struc
 		folio_mark_dirty(folio);

 	if (walk) {
-		old_gen = folio_inc_lru_refs_walk(folio, lruvec, &vma->flags,
+		rcu_read_lock();
+		batched = folio_matches_lruvec(folio, walk->lruvec);
+		rcu_read_unlock();
+	}
+
+	if (batched) {
+		old_gen = folio_inc_lru_refs_walk(folio, walk->lruvec, &vma->flags,
 						  &new_gen, &old_refs, &new_refs, &type);
 		if (old_gen >= 0)
 			update_batch_size(walk, folio, old_gen, new_gen,
@@ -3857,7 +3858,6 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	int young = 0;
 	struct folio *last = NULL;
 	struct lru_gen_mm_walk *walk = args->private;
-	struct mem_cgroup *memcg = lruvec_memcg(walk->lruvec);
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
 	unsigned int nr;
 	pmd_t pmdval;
@@ -3892,7 +3892,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		if (pfn == -1)
 			continue;

-		folio = get_pfn_folio(pfn, memcg, pgdat);
+		folio = get_pfn_folio(pfn, pgdat);
 		if (!folio)
 			continue;

@@ -3909,7 +3909,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 			continue;

 		if (last != folio) {
-			walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
+			walk_update_folio(walk, args->vma, last, dirty);

 			last = folio;
 			dirty = false;
@@ -3922,7 +3922,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		walk->mm_stats[MM_LEAF_YOUNG] += nr;
 	}

-	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
+	walk_update_folio(walk, args->vma, last, dirty);
 	last = NULL;

 	if (i < PTRS_PER_PTE && get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
@@ -3943,7 +3943,6 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 	spinlock_t *ptl;
 	struct folio *last = NULL;
 	struct lru_gen_mm_walk *walk = args->private;
-	struct mem_cgroup *memcg = lruvec_memcg(walk->lruvec);
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);

 	VM_WARN_ON_ONCE(pud_leaf(*pud));
@@ -3990,7 +3989,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 		if (pfn == -1)
 			goto next;

-		folio = get_pfn_folio(pfn, memcg, pgdat);
+		folio = get_pfn_folio(pfn, pgdat);
 		if (!folio)
 			goto next;

@@ -3998,7 +3997,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 			goto next;

 		if (last != folio) {
-			walk_update_folio(walk, vma, walk->lruvec, last, dirty);
+			walk_update_folio(walk, vma, last, dirty);

 			last = folio;
 			dirty = false;
@@ -4012,7 +4011,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 		i = i > MIN_LRU_BATCH ? 0 : find_next_bit(bitmap, MIN_LRU_BATCH, i) + 1;
 	} while (i <= MIN_LRU_BATCH);

-	walk_update_folio(walk, vma, walk->lruvec, last, dirty);
+	walk_update_folio(walk, vma, last, dirty);

 	lazy_mmu_mode_disable();
 	spin_unlock(ptl);
@@ -4623,7 +4622,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	if (!vma_is_mm_backed(vma))
 		return true;

-	/* avoid taking the LRU lock under the PTL when possible */
+	/* batch LRU size accounting when possible */
 	walk = current->reclaim_state ? current->reclaim_state->mm_walk : NULL;

 	start = max(addr & PMD_MASK, vma->vm_start);
@@ -4661,7 +4660,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 		if (pfn == -1)
 			continue;

-		folio = get_pfn_folio(pfn, memcg, pgdat);
+		folio = get_pfn_folio(pfn, pgdat);
 		if (!folio)
 			continue;

@@ -4676,7 +4675,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 			continue;

 		if (last != folio) {
-			walk_update_folio(walk, vma, lruvec, last, dirty);
+			walk_update_folio(walk, vma, last, dirty);

 			last = folio;
 			dirty = false;
@@ -4688,7 +4687,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 		young += nr;
 	}

-	walk_update_folio(walk, vma, lruvec, last, dirty);
+	walk_update_folio(walk, vma, last, dirty);

 	lazy_mmu_mode_disable();

@@ -5292,6 +5291,10 @@ static int evict_folios(unsigned long nr_to_scan, struct lruvec *lruvec,

 	if (list_empty(&list))
 		return scanned;
+
+	walk = current->reclaim_state->mm_walk;
+	if (walk)
+		walk->lruvec = lruvec;
 retry:
 	reclaimed = shrink_folio_list(&list, pgdat, sc, &stat, false, memcg);
 	sc->nr_reclaimed += reclaimed;
@@ -5325,11 +5328,8 @@ static int evict_folios(unsigned long nr_to_scan, struct lruvec *lruvec,

 	move_folios_to_lru(&list, scanned_seq, false);

-	walk = current->reclaim_state->mm_walk;
-	if (walk && walk->batched) {
-		walk->lruvec = lruvec;
+	if (walk && walk->batched)
 		reset_batch_size(walk);
-	}

 	mod_lruvec_state(lruvec, PGDEMOTE_KSWAPD + reclaimer_offset(sc),
 					stat.nr_demoted);
--
2.56.0



From 0ca1bba23bb6cbdc4588d636bc9fdd1ad548364c Mon Sep 17 00:00:00 2001
From: Vernon Yang <yanglincheng@kylinos.cn>
Date: Fri, 11 Dec 2026 17:55:50 +0800
Subject: [PATCH 2/2] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around()

lru_gen_look_around() currently updates the Bloom filter of the
triggering folio's memcg. Because pvmw->pmd belongs to vma->vm_mm, only
page table walkers of vma->vm_mm's owning memcg will walk it and query
that filter. For cross-memcg mappings, updating the folio's memcg only
pollutes its Bloom filter while failing to re-enable scanning of the
hot PMD in vma->vm_mm's memcg.

Add update_mm_bloom_filter() to record pvmw->pmd in vma->vm_mm's owning
memcg's Bloom filter under RCU via mm->owner, and drop the now-unused
get_mem_cgroup_from_folio()/mem_cgroup_put() from lru_gen_look_around().
---
 mm/vmscan.c | 44 ++++++++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fd597ef5ac28..db4b32611335 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4584,6 +4584,36 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
  *                          rmap/PT walk feedback
  ******************************************************************************/

+/*
+ * Record the PMD entry in the Bloom filter of the memcg owning @mm, since only
+ * page table walkers of @mm's memcg will walk @mm and query that filter.
+ */
+static void update_mm_bloom_filter(struct mm_struct *mm,
+				   struct pglist_data *pgdat, pmd_t *pmd)
+{
+	struct mem_cgroup *memcg = NULL;
+	struct lru_gen_mm_state *mm_state;
+	struct lruvec *lruvec;
+
+	if (!IS_ENABLED(CONFIG_LRU_GEN_WALKS_MMU))
+		return;
+
+	rcu_read_lock();
+#ifdef CONFIG_MEMCG
+	if (!mem_cgroup_disabled()) {
+		memcg = mem_cgroup_from_task(rcu_dereference(mm->owner));
+		if (unlikely(!memcg))
+			memcg = root_mem_cgroup;
+	}
+#endif
+	lruvec = mem_cgroup_lruvec(memcg, pgdat);
+	mm_state = get_mm_state(lruvec);
+	if (mm_state)
+		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
+				    pmd);
+	rcu_read_unlock();
+}
+
 /*
  * This function exploits spatial locality when shrink_folio_list() walks the
  * rmap. It scans the adjacent PTEs of a young PTE and promotes hot pages. If
@@ -4604,10 +4634,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	unsigned long addr = pvmw->address;
 	struct vm_area_struct *vma = pvmw->vma;
 	struct folio *folio = pfn_folio(pvmw->pfn);
-	struct mem_cgroup *memcg;
 	struct pglist_data *pgdat = folio_pgdat(folio);
-	struct lruvec *lruvec;
-	struct lru_gen_mm_state *mm_state;

 	lockdep_assert_held(pvmw->ptl);
 	VM_WARN_ON_ONCE_FOLIO(folio_test_lru(folio), folio);
@@ -4642,10 +4669,6 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 		}
 	}

-	memcg = get_mem_cgroup_from_folio(folio);
-	lruvec = mem_cgroup_lruvec(memcg, pgdat);
-	mm_state = get_mm_state(lruvec);
-
 	lazy_mmu_mode_enable();

 	pte -= (addr - start) / PAGE_SIZE;
@@ -4692,11 +4715,8 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	lazy_mmu_mode_disable();

 	/* feedback from rmap walkers to page table walkers */
-	if (mm_state && suitable_to_scan(i, young))
-		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
-				    pvmw->pmd);
-
-	mem_cgroup_put(memcg);
+	if (suitable_to_scan(i, young))
+		update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);

 	return true;
 }
--
2.56.0


