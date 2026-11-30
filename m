Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB250606A68E
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1zqrYzR
Received: by kanga.kvack.org (Postfix)
	id 5C0FC6B05B4; Mon, 30 Nov 2026 09:43:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 597DA6B05B5; Mon, 30 Nov 2026 09:43:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AE026B05B6; Mon, 30 Nov 2026 09:43:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1934C6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:43:24 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 920A2140A40
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:43:23 +0000 (UTC)
X-FDA: 85492053486.12.94434BE
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf21.hostedemail.com (Postfix) with ESMTP id C789A1C0004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:43:21 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o1zqrYzR;
	spf=pass (imf21.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796049801;
	b=BVD6MapxjnnCAht+ZK+dcAbFEqekCaJeVQTwQyhCGUk/HcH8Js9aOQ/TtiHkwAy1icjryF
	MzLyfihpL/3ORtI0pA1Bjf2IOrhTL5yeeNYDShgJWYXhIjxcvBQEhGFR7Y+e7bfjPwWB/F
	JxklyvO2vwcEU7QZOf6kli5c4qg/w9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796049801;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
	b=dfuokMuux26ojnexLsmIH0mrCd0B1YunljMBkhc9JLxCgS8iHHqfSEKEMlrgXO5C3GtlnB
	ieicpmL761+sHKooneEms9ocUMV5ljIZI0PpXZUDgiyqYcRCq3inkiIixwU5GrQ3jkKKiw
	RCVz4lDgzahM/afpondRSDsjnH3jMac=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o1zqrYzR;
	spf=pass (imf21.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so5151999b3a.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049800; x=1796654600; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
        b=o1zqrYzR4mmi4LSBKVWYtJ2+49yYGOeehi/ej6CSdj0djNW9FFtXKPXq4Z7am5zUNt
         bZVzhoIbvFoScTKAqZZ0L9ydGM3zDixMiw3p3psRJEXyaFEz4qlCsqkhwrIBPwSFr00I
         G5RrE/dsLzWWaCnICtVh3zRpUdACEtxmhHvJrTPVxZdUn/YCd9M7N+9ca1je90OCYdbC
         wY37s5CkhZXVLm9mFDA9OWpBNz5vteHy5RB35Wxg1cb4LGTb9BavY+fX6BeZ40vrROfX
         i3u9o2s21lD4lVUdaC+rr74bJGYbLjckNj42Ui8BVDZY7zgtOjLihuX/bR2Gbt1YrldB
         01Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049800; x=1796654600;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
        b=DCb/0+jFMMq5xiVquvSz8J9sxDxjDbVNuODk6D5E2pwvqJrdNDP2LcGNzrKzLHCFa8
         YGSqMFVxZWkgfULUiLBtQXkcwvGxttF9O501ZPigL8ruMAIIh3o+TKljEZ6jZmut29EK
         YYqt9IHFQJGVspy5TKNL4jo84Hl/4PrnurRwadhkJ+6DIrWCYISAkueFvy+1IHU04/6V
         /9D+fVupyrEhHBu1ei/lC9F1TEOQSTf1otawogNQLcFCnuXVxnAe1jImUYuYyFbdVZRt
         nyWrVig30UQqVCUaVqIWbsBPt+k84bHOhqT3W2PwHWgMdUul3zeWyPbWLGvwer/Y10RC
         U/xA==
X-Gm-Message-State: APuU4Z9c3FcyZiPBaIjg+iJuUzaF7DGC4/NUQ4sgailxhh3COFMjmGZh
	vNkSRNYsd+Dy3luRjjyqAbTLHnfFQRMrqxjxW9v91dYnVVASBK9HYefE
X-Gm-Gg: AZFdTZfVnAVZ5dfTOM5VwqdJGhXLNZMvhGJXSYPk/l86n8mPeBMUBUB2xIbftgxkrwY
	EWkRU0xYk7m3Y6NUdjp9I8y4iX6WvXPAmm2MQsRN8qU2UWMhD3dR8Twht7P/6hznokx4mwVBq3W
	9nUtihFsmCguTEgvhko3BVoqlAA2PUK+wE7yKH52VOHSN9mf4kNx/XKwYcDdH9/BkUEy4VXpJv1
	x+FBtoMeRHRnq7wR/xrQZtJG4ooZ1doxMvlHsDYfsXT+D7mZz2xQL7Kriq3wMQ+/n9TUfhaYDX9
	h7BLRQ9zjedsYBezud76xwpxfLvYjKp2Z82y31IDiDqpRcr7oaxzE5vpx2xg9UqQN+LtJ5Uc+Mv
	7mTQipXULdaGnuAtZA2uRGSsGGbqIT5IcvCK++Nx1281F5G3cgzX8/9yyAh0ZaysDMfr8LbHV7A
	u0RWysBqxxXq892X887YyPeUU6vL4zU8IyiVBMnKYyx6PN9gn6doiz/Wk7fmL7FjT8QV/NCX+KL
	N9uZcRnHo0zQ+e+UNp9IKUXQai33NlCOtU89lxORc5rzSe7O99YhQQyVc//GZDEdJvX53q8Q1tI
	iHlN3w99JxsuDKgQP5bF+jSqiDIzDXo4uIDECvAsugSKTA==
X-Received: by 2002:a05:6a00:23d6:b0:89e:8242:f35f with SMTP id d2e1a72fcca58-8c87bdb52cemr36411718b3a.13.1796049800278;
        Mon, 30 Nov 2026 06:43:20 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfafsm18222438b3a.50.2026.11.30.06.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:43:19 -0800 (PST)
Date: Mon, 30 Nov 2026 22:42:54 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: C789A1C0004
X-Stat-Signature: xuzse4emqwmyerydiet5mmkp73g1wdbq
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796049801-628438
X-HE-Meta: U2FsdGVkX1/e2NU7SjRwvB+/WxI7Phr1dx3ZMsuWjCYYpFtkUfbNYJxM3MBe9P2jEXyrtmYQNnjFcZOwH1SQWjPxePs91nOfObINcKkCF5EtAQgUOOD2u9fePaTgVDIxJOMVnmkevh678LEgT/56O/Ecvy1Arsp/RN3Jxi5aXXHImOxGVUNHnJ/YEieRvMlDXat4+2kQWkMAyB+Miz6Lo0jrY1FthlRud1YTAbYt2kxrChahnR7GwFjSz4SKWZ9fLdNA+1WPAANizC1W8QerHK7LPm7o9kkVplGBLI26qWwpniUjIRXO20hjmyGV1L9OeAiRQ0hDvi8fvRZsDczyszO4g2LEx563rkaK1LLY+aCxnPGY0zzFd9U2PFYn6NONXrTQWwCC7lpdbCN/cIKIE1jtDd30inrjO32NY8CNWbNu2LiMB6KsANxNiR+Q5iWZD2X7L2P/Tq6xtvM+AE03Y8zgY8a2r8H2bYf/ftDd7h49w4ZHlSvlO1l4wW2+iyxXTzVkahgunJR+wTGwHlPlOl5RsZmS02scJwR2gOwXtPchMKGY53fHb8Y0GCbJB9Wlddkkr4uuozQYjYoX3Hvy3ispzjIB04pHQdfokk1ZmiEL+5bWwNXEdjMUaVSfgrHMQBgzdYCr4iGGJviTtBffTtTVx3qFPCxjS5Xd8yk0/WJ53XVOc/1QFbpNbNi8x44Uv3EtwIi4wVgyYan2wVLz2hA1rQBi6hjvTLOadKwepaouH/9n0QJ9hv/efWNpP+5+IwUwaVLI7XOk17NmUG99RfnbCTvYEqS/nsLN/iT14GtCyhEmMpk4vHaZENSZKRiDjT+f1Ckpv0b/VTSLeQpCvxuBwSHNNtxaShQFHxFtsjkDWqABMMQWGnv/jbPA1567FJUx4p5aIRIfLr5o5ZURKZI2Cxf8yQXk2xaDwl49KYacbuPmKmRBiCcb+WkTFSFOXUkmmU3ZC1kP77qP2i2
 en6hWh6B
 mQm526sVrActe8L4IAuqhoMEM8OQxMnQ1ruzYcJhP8h0Hdd92pUOlgEe9jaeQf4BBWMrHZArokIbk49FilNZ9vwByNDV6YJabOFvrSjNmOx5kygdaDDCvDrvzezzE2eXAwApda32oJ82FCcS2cEtAiZO48wLEzPV0seXcUksI44dx+YwREMStm2BxYdz0zRGU/T0XlNihTRGxYH2hJXr2e21DaQf3voWlEKBjHmvbG8U7Q1l4m+CNVu+5eD1Mu1UBwVT4AZ3iDpA4bxvTwBu6lABi4lesvMCopfrrdfBF3O4MbpXgB0qU/twwOxMbgCttgqqVwWWqtE9+KWSHy7RttqkFDkfsrvVz2HV393xVz5Pq91n0FW7jzp8whM5D8mX/jbyatVCZNDlmLWpVqakBfm3biNwag9XApvo+/JEkPNgSlqvIx75pz0yhduFsPQz/8zqqJRx9XMFcWMFghZkP/8dXJWq4VhbLnXSU03oQWayN6YJXj5+9EWVymROJXmwvIALQUn4xA7Sx6fOycJPcfPmmlMoQZE8u/d+sy+mIdRPMb7uMF0CsOo9jJI3Liy9/EG0eBngM4CLE0YtM2wL4WngJtZQFFmkzOmDitKopdWO8/3+3mwHqjTfl0tgkdCovYzUu/wnE4OIH0soR8ShcQ9nQ199O/7xmDhIB3t9EjVrh7fK1ea6Ukq8iP/e6S6IPdYoHm23LD3f+b13GD68O17lpD+1p1h1oDeb+Cy0o4801M6oCnNSBusvTJsMRqhIAsd0omcovYZfY2F1lRet1R2ki84WIoDllmX38S4qRKlpsoXk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> [...]
>
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 4e85bb520f76..27ba7fa6ddd6 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -453,57 +453,103 @@ enum lruvec_flags {
>  #define MAX_NR_GENS		4U
>
>  /*
> - * Each generation is divided into multiple tiers. A folio accessed N times
> - * through file descriptors is in tier order_base_2(N). A folio in the first
> - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> + * Each generation is divided into multiple tiers. A folio's referenced
> + * count maps to a tier as shown below (with one extra refs bit):
>   *
> - * In contrast to moving across generations which requires the LRU lock, moving
> - * across tiers only involves atomic operations on folio->flags and therefore
> - * has a negligible cost in the buffered access path. In the eviction path,
> - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> - * infer whether folios accessed multiple times through file descriptors are
> - * statistically hot and thus worth protecting.
> + * MGLRU (frequency guidance)
> + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> + *   4      2   |
> + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> + *   6      3   |
> + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> + * -PROMOTION->-/
>   *

Excellent design! Unifying the scattered PG_referenced and PG_workingset
bits. Thank you very much for your hard work.

>
> [...]
>
> +/**
> + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> + * @folio: The folio being accessed.
> + * @flags: The type of ref: FD access, or mapped access optionally with
> + * executable access.
> + *
> + * Used by both cache access (flags == 0) and page table access (flags ==
> + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> + * Context: The caller must keep the folio alive by a reference or the page
> + * table lock of a mapped folio.
> + */
> +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> +{
> +	int max_gen;
> +	int type, refs, old_gen, gen;
> +	unsigned long new_flags, old_flags, max_seq;
> +	struct lru_gen_folio *lrugen;
> +	struct lruvec *lruvec = NULL;
> +
> +	type = folio_is_file_lru(folio);
> +	old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	do {
> +		new_flags = old_flags;
> +		old_gen = lru_get_gen_flags(old_flags);
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		gen = old_gen;
> +		if (old_gen < 0)
> +			goto out;
> +		/*
> +		 * Lock the lruvec if the folio is on-list. We are already
> +		 * doing lazy promotion so in theory we don't need this,
> +		 * but for now, concurrent aging would still corrupt the
> +		 * size counters.  This is a temporary limitation and
> +		 * will be lifted very soon, so the lock here is not a
> +		 * performance concern.
> +		 */
> +		if (!lruvec) {
> +			lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> +			lrugen = &lruvec->lrugen;
>  		}
> +		max_seq = READ_ONCE(lrugen->max_seq);
> +		max_gen = lru_gen_from_seq(max_seq);
> +		if (old_gen == max_gen)
> +			goto out;
>
> -		folio_set_lru_refs(folio, 1);
> -		return false;
> -	}
> +		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> +			/* Promote second page table access or executable */
> +			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> +				gen = max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, type, old_gen))
> +				gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = min(refs, LRU_REFS_PROTECTED);
> +		} else if (refs > LRU_REFS_MAX) {
> +			/* LRU refs counting overflow, bump the gen */
> +			gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = LRU_REFS_PROTECTED;
> +		} else if (lru_gen_is_old(lruvec, type, old_gen) &&
> +			   lru_refs_is_workingset(refs)) {
> +			/* Defer eviction of just accessed workingset */
> +			gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = min(refs, LRU_REFS_PROTECTED);
> +		}
> +out:
> +		refs = min(refs, LRU_REFS_MAX);
> +		lru_set_refs_flags(&new_flags, refs);
> +		if (gen != old_gen)
> +			lru_set_gen_flags(&new_flags, gen);
> +		if (new_flags == old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> -	/* Promote on second access */
> -	if (folio_lru_refs(folio) > 1) {
> -		folio_set_workingset(folio);
> -		folio_set_lru_refs(folio, 0);
> -	} else {
> -		folio_mark_accessed(folio);
> -	}
> -	return true;
> +	if (gen != old_gen)
> +		lru_gen_update_size(lruvec, folio, old_gen, gen);
> +	if (lruvec)
> +		lruvec_unlock_irq(lruvec);
> +}
> +
> +/**
> + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> + * @folio: The folio.
> + * @lruvec: The lruvec the folio belongs to.
> + * @vma_flags: The flags of the VMA being walked.
> + * @new_gen: The gen the folio is moved to; may be unchanged.
> + * @type: Returns the folio's type: file or anon.
> + *
> + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> + * look-around. The LRU size accounting is batched by the caller for
> + * better performance.
> + *
> + * Return: The old generation the folio belongs to if the folio is still
> + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> + * the folio should not be promoted and @new_gen is not set.
> + */
> +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> +				   const vma_flags_t *vma_flags,
> +				   int *new_gen, int *type)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	int refs, gen, max_gen, ret;
> +	unsigned long max_seq;
> +
> +	do {
> +		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> +		max_gen = lru_gen_from_seq(max_seq);
> +		gen = lru_get_gen_flags(old_flags);
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		*type = folio_flags_is_file_lru(&old_flags);
> +		new_flags = old_flags;
> +
> +		if (gen >= 0 && gen != max_gen) {
> +			ret = gen;
> +			/* Promote second page table access or executable */
> +			if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> +				*new_gen = max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, *type, gen))
> +				*new_gen = (gen + 1) % MAX_NR_GENS;
> +			else
> +				*new_gen = gen;
> +			lru_set_gen_flags(&new_flags, *new_gen);

I see that when folio_inc_lru_refs() sets gen, it checks
`if (gen != old_gen)`, a similar check may be needed here as well.

> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));

The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
to check that as well?

But I also looked at the implementation code for
lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
operations, so I'm wondering whether the check is really necessary?

> +		} else {
> +			ret = -1;
> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> +		}
> +		if (new_flags == old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +
> +	return ret;
> +}
> +
> +/**
> + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> + * @folio: The folio.
> + * @vma_flags: The flags of all the VMAs that referenced the folio.
> + *
> + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> + * isolated, folio promotion needs to be done by the caller.
> + *
> + * Return: true if the caller should activate the folio, false to put it
> + * back in an older gen and wait for a second chance.
> + */
> +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	unsigned int refs;
> +
> +	do {
> +		new_flags = old_flags;
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));

When the old refs already be equal to LRU_REFS_PROTECTED, the following
checks may also be needed.

		if (new_flags == old_flags)
			break;

> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +	/* Promote second page table access or executable */
> +	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
>  }

--
Cheers,
Vernon

