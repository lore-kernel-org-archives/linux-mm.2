Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C25D606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZabOXCFf
Received: by kanga.kvack.org (Postfix)
	id 078DF6B05BD; Tue, 22 Dec 2026 11:20:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 029936B05BE; Tue, 22 Dec 2026 11:20:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E82546B05BF; Tue, 22 Dec 2026 11:20:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C8A586B05BD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:20:42 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BEBF841857
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:20:41 +0000 (UTC)
X-FDA: 85572132282.28.68CB28E
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id BDAED2001E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:20:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZabOXCFf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956439;
	b=Oi5VrUd0lHrLDjntqQ7/P4N+/Gn8nwRz5aN/nM2Ufs4uebzyFNFFJe1AueprDwevArvX+/
	K1amGzjLOBvVUWcKkRtBJwpU4OCiO+meYZx2Mu+uHIPibBRus2jn9WS95+r44TBJOaUrO9
	BJdBI9EBnZ3vuoIlq9wLZiyJtzDjwTw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=juaA464ax50aKmJ2nOSC+8o3rq2gAvGvLR3SkVgpRV8=;
	b=e/gGxnrSrsV7sUexvNswtGwGlLdsYgEq3z4ki/kw2kYtn0xMnA9AbHG3EhKC/UAQL/owGQ
	+6EO6VuY2wiQp5IwYUEz/khm3hobkWyc3f4wCmIq9icqxdpADEGl3i+EDTCFJb4cpbMw0h
	Wbh1xkIopw9CjzrgCr4DxwOMDQ6fXKo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZabOXCFf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a86637fso6054525ad.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956438; x=1798561238; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=juaA464ax50aKmJ2nOSC+8o3rq2gAvGvLR3SkVgpRV8=;
        b=ZabOXCFfIIGj/SAb5gUTa2HdbYM/i1nAVR9lUxONbnnBeIyh5L6Ok9RKYJ25vDIufK
         W0GwI0tTvmhyPBfJFtQn3+JkXv0CW9/tQuX9yocOr6l6U7dNkquBRcRa0tK/EqEhAZBV
         1NLX+E1zkKN/AcsAkHDsh9K7542CK2F3BF/PsLEzqGBn1+fiAkC7aNOSjcVrsbVb8knh
         io6N6AM0qd2PKDDWNEZ1kv43WoUztqKYBnVhLb+qbEdEjK290WGPlmwD2LcM75uCt1yH
         eW+4a0HEPcSwwjSZGvz6+bLsDsjh/t09vQkZnYp9sNmh0ne4YhR2RBtKAbNquzRa8HBf
         BJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956438; x=1798561238;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juaA464ax50aKmJ2nOSC+8o3rq2gAvGvLR3SkVgpRV8=;
        b=vZKma7BeBaoLSSBZuecI+57UTZbDz/uc1J5+7JQ+haVL6aXoXCr9kcL72ItbhSRZUy
         rbZ8ZOh5ffSn99LWNErMdXbbobbM3+S738qWdTKIzxCMDTewf1LRk4pWYQfOZELUbQvL
         J7Ycg5xi9itX8EFJkXGklfoec56UuuI32LjRbpqPu48dGwkW42XuDi/QRLhIhTzJO4X0
         XQk4TuM0IvLSzwFM/Av6E9zRhLM9yOS72QHev5mH21OJOAd6Eo8jz4guMrpnbe+e69NA
         PumYmxljTdmnZ2rwJFkDzTigRDXMba0GpEPXWBl1IJjQEN2706gBU5cj3CQd/Pcosvzk
         i7vw==
X-Forwarded-Encrypted: i=1; AL+hErGHErkO66u8hfgCu/Q1SgzxGbBaKoFxaY+dT6UTErfG++5E3ougSzC4vnx7V+ydatU4jOLTihJHFQ==@kvack.org
X-Gm-Message-State: AB4q+uHHL2g/jDRCYCNC5UrRc4bTmXfwnlRKVs4IrbpkxlapbFvoRThl
	jMOgPl5CBqrmLDlfxZCaMnXNMKQX/9m9q/tPi6lQqwbhtCRRcRUI55GC
X-Gm-Gg: AZFdTZe4hmm93eyfMawtSV+/9zc2JtcHrH7TeDadj/eUsj54RWVhFDxRsTWEM2FSQ5H
	39QfdDqVipPXad8ROMkrm/n5Awkh2Nmz7+Gxffx7Tpuw/NMYUPeygQGeBfWz3b0T85fDuKE76T9
	iF/4KExjNQ5Qlnwpcv0sMXbqj26uHT5p+/3hkfgq34OV5M/8idaXzxpEvK8iAKicIXzildA/03j
	3vBgmNQjzQKPqzxZuCHPfUshpvLkrC5jkjdCv2JLED/jqP2FWugSFW2FAwhy1DwpiSzD1cQHayp
	PnUg9k9aG5ZVAcMxymSNw37nbeHS+Yf/jlhXcZwrqtZ67/w88sA3he6RUCXT+JuAEI1EyCtnWm4
	FYgTD75oGWjZbVG3PF8zUX535R9dmrztrdH8muI6losUHaoQO1I1iD8sy8iFY4IMtb13ERkQFbj
	wC3kyjVf0i0yGlN1AJ9/UrWbB1TNLgESG24TjYd47bjuuaOyBcJmw+lKcgv1ajrodKmLbHUerog
	5MISXs8R2ZIYUOyx6B/cNCQD49kliBJ5YBAEKtaGX/xr0UPo/++PW8Xxd95EI5gV+fNpSFfNZhI
	uHBZx8lr5V8Ef1XjJ28Wz26JQNBAAGKc0NuXoJRAdUeGxpgmK2ys6EV0DlRN9oFZ9+VVgsKAEXQ
	u3NPmYMl8ITAvk+E=
X-Received: by 2002:a17:903:189:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f772387321mr22754285ad.53.1797956438255;
        Tue, 22 Dec 2026 08:20:38 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm42180425ad.56.2026.12.22.08.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:20:37 -0800 (PST)
Date: Wed, 23 Dec 2026 00:20:31 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, kasong@tencent.com, 
	hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, 
	hanchuanhua802@gmail.com
Subject: Re: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg
 boundaries
Message-ID: <ayqir7OxbYQfKgR1@KASONG-MC4>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-7-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220060245.11903-7-baohua@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rudj37zryek6zcugsergq4gotx534j43
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BDAED2001E
X-HE-Tag: 1797956439-570655
X-HE-Meta: U2FsdGVkX1+vmvnBPcHTJ0QgVKAOQV2+JWdY1/GPWWM4Nks2WRBCpIEfP1UJ7WXQ7mkP/EElmsunyC6F4DtXLNr8DsyUOidJBEgYwCOkCr2AGWmwu/zLQHGhz7jVomQebo0k5KP98i6QDY4n6b60l92MOB1yqLfnPITSY+uRxvKcVCaYehKH/+Ifsl57ll8T5VUkjh+kDWQvWS/WVn0uu69uajHUJlwEzHfLE26U8xIrv8hnwiN27D30NqusU8ILZXE89feg7cJ+R/ZhE4xAO6fww/sfXoQVb6O6yk1jclFCKkVixxbdT4Ha9+bYyTgxVamO3S4CDyP7tko6xY3aUIg6W4Mjr8t4D/N/snA6qTahCy82X6D6H//IsClqz1Lrf/R8h/FshtfD9hYRc7F71USVPapiQEzPg4Ya1UUxrk938q41ifW4lf2paAeuigDYdhWGMV8Cs2OyHrKVDM5AlefNDhV4nkSg6VwQTtks0imH8RVKrVDd6jncEMNAUrJLbslaEk+pG0xvzuvY76hAFTwrU8SRJUPbDQdFw98mrPBafnYMgQycECCMSR8s9k8bYVakAY+zBTfZkHR92CKHU5Sbse1SVUBHb2xsGszPB1s2/7zwQg2tnPOJlTa9ik0V0QoYQGAo7pZpze1BFvQFudSmYYiDEfZvFdUjMUmxafkf3Z+v8BooXZL4F5iFvGHGAh8WrdWhbunW3XkvGaJUnDCB7sm7nXfZbp9JiUhfrHnXC4GvhQpxIMk2LV5jyHVy6TToNePJncsntbnkiq/mklgGPKgAhc0/smJlFTD5Z6DRuNknrD3WDfn6aW+uDa6lEJfyIG1ezvWFofic1/pg9TOieNCM4DgkvSeWr2U8RtGQccpJKg3Qrw85eT5eJirQOVoIZBuhosd5xjsIvolpqO322XjDI9RNTcLTym+3xI8aCu0ZsYhWcr/U89R5UqhKL71X1PSgMJOcAKFcbHb
 ZuuWDxzg
 5L9c78B+k180nL+/oKUHBMgMoNyTWzmTAD/pIT5HtwmAevYt0tx2p2iyHwISWnhQarnoY9A5wl3Ay16e7HbDG+2xocJie6f3s7/QE6jCt0BqNavdBogbX7OLFmz+AMQk7ft+4jArPNwyv5p4uOaBJhSAQn4xsGQcm+YNZSB6vGaaoYBk1yfQ0sV0fzBgYE7HADUtZuNkh+Ec0D8tQYqXzBtyJ0MLz5WBGWKlYBS/AtqpM+SGwz0uvhY3+yflw3i8Hu+IW2bRx/esfHzAMpEgBLlidCGwE+YvxycLf1A4l0ML4O03mKNEfSl3l3NscqEHUyaYXnfg0uTw7rME5LJ+sC5pxuYnfM4J2uyPxsLIYn0gI73/1Y6BkuQyY3t+Kqh83Dwazr4mChso0paShURLGZDR2k9cvAjVY560Xrp8LNujxN3z0HjemkcjuPx7SSlYqWuizW2HME/jc5ZKGw1ktEPQk8ibm8T2A9UP09S2KH8qT6IPESqAPlYDQUExMuEh5DANRC0uSa0ifb3rEpQMcObsphU3t9mXI4GwhhPHLhz7jUE9t5Z/zxxt1fPzJb7CLifQ9xJsHxttlXykpmx5jOdjt6Lpoj5llhrILify3cCNXB3PZALr9WG+fQfW9eT1wmq/G6SCcpxQ+ElWe9RK8g6nGxFD+RN261tQ2MNpHdavGd+E=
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

I think it looks better if we just drop the check here and reduce the
repeated pattern in below helpers?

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

I think as a start, ignoring the batching is fine, we will either turn
MGLRU's gen counters into more generic percpu friendly variables or
batch them in a proper way later.

