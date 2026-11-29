Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43310606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 09:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFyYa/zp
Received: by kanga.kvack.org (Postfix)
	id 014A06B05B0; Sun, 29 Nov 2026 04:59:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F07666B05B1; Sun, 29 Nov 2026 04:59:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF7256B05B2; Sun, 29 Nov 2026 04:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B025C6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:59:02 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 44E8D1A0533
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:59:02 +0000 (UTC)
X-FDA: 85487708124.19.F3EE67B
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf10.hostedemail.com (Postfix) with ESMTP id 74E85C0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:59:00 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CFyYa/zp";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946340;
	b=gOwMBBV5vJ0oNjdsQu2tyshVj5zE07D286UQ36+zCLrf7ut1NUYPWh92g3iuhUVX6MuOlg
	XWoSBUcbbx53/pC0QDpFnkwV9B8pD7O9mQ1kobA31goiV3GnYZY7gkf++fYX1OaOIkj/U1
	vqNjJqle7waO680Futlitu/bBmYQ85g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/xgiixp0awIJ6VbHxkXEcFjjCTTybC2VEKH+82F7lFg=;
	b=c59hbAqrEj74PoSg9mcs5CH7FkIRbGFmTAHAjdkCwBiAUcNhDX4up4sXFwwJ7/LrAMZ+u9
	UAcG5pPG666x25gh9ch3HcuciQUiE9Jmsxu+YmyUFSYoa0yN1CcxMsU8dbkoalDPyYDfHy
	jGruoySV8jC0KrQaMnrh2XSq6qQexvE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CFyYa/zp";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04e3bf46dso70576685ad.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946339; x=1796551139; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xgiixp0awIJ6VbHxkXEcFjjCTTybC2VEKH+82F7lFg=;
        b=CFyYa/zp6aS2u1YZU86rih9ms57MW22tg4nj7/R+taPrmJs4OWc2vDy6Kx+inOw6ck
         eswjfHt/LZpqAxoCMQ0jDaywtxPDjwctl0KcipovSeITZhqr8BDPDugLK4IENigjAeyK
         ugER5cE9QA4DO6ZRqdgfFAtn0kMecp+tWJNFLhoeqm0O53S/um2SGEHJZzPmaheqcL24
         oLQbRFZsqRcoobyhSKahjcXvI4snrGfE09VyZRUWJ4MWy6YALQL7rBQ5XnW/VYLYThlX
         Y4nBqQGqB2m6jD4eNtc66pd3Met4eiiPlJnl+fEVU+cBc+9b9wy762KBgTcDgnh7Kzcl
         cO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946339; x=1796551139;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xgiixp0awIJ6VbHxkXEcFjjCTTybC2VEKH+82F7lFg=;
        b=mAcoGqRdoiNQxsFvWAg1APl1jod9NA73DXzIGwUmaDvu39nvosxaaCRaRkx3NBdyuH
         FFpiL3QDuPz3aSl18Bosjx5RIJ8xAp9FP1KaaQcVFXseZoBlVbIsZDOJPTRvyUAHJmrv
         jfDd4hBfvmd9xkH0vNyZP+Yzr8HhsE3NPfu+itRBaDLV4nhHe4lsnWzaGqCIdXM9lN9N
         CM9kMMyDx6WDPOdOEyA/0ZzDC540PXXos2Uu5nsIqI++Yrbk7lImO8mh067ByO8n/xv2
         EtgnYjonDiTeTglbUiUZSwEC5aDQKdF1WqJf1gLs01Y5dMciNJDUY3J3rN2bZnKf2ss9
         KHRQ==
X-Forwarded-Encrypted: i=1; AL+hErHg2xPiOAJNz7e8EzxiBLhzCc37wbtDeDWzpBWn/fnc5L65arjOoXG+CJwwfB/oO4dvFGD47i7ppw==@kvack.org
X-Gm-Message-State: APuU4Z/j4K65JUjyvcy+/tokHpihMxa9o9ngGdbrU4blXVR2QZyUKIIU
	FglYNAEfqkVglNrA0W/kNGp+wvUpTJdMxFDFVLt8T6ZCdsDatB4CKuGS
X-Gm-Gg: AZFdTZdn0LOF79fYualQfosDViqiFITIXVWgaV55gOrIVG5XL9BFSimxBZn1SAMFIu+
	QFrUIH8n0Cr3IVhORoxkx7/WqXx41qX9dYGTm5H3GXjvKR0oESD52OSTMaBHiOjj0V+S8C5z1aq
	B5RsNf5it6cWcZhHBBa88GmzkVvL0tWk17mAENYQPAOaGtUeDffh9TPcfps/MYb81TUH8+PBXHB
	hPINoo9j8DcbdZXqKe+NPvI6HmBU5tEtGCplZHTHzWZp1c+/7wmGPM8B+L8hn0/oJkSntV7gn1f
	YzMFNSPdRsbepa9lQinc+ohQTt8FEPL3G3Zi0ei9vGI3dy8Rtq6nuzlDdkBjMIZPcfpxDhCGR89
	iWK66+3xHrPROMe7y2aHjPcfDVpHvDgoNSK3A0hwENmfH3MQF4Xf4ptDgljm0sC9ncrXYUWboNc
	UZMblBShyDPIsIX4sZ1apZIj61IFmCykak8zoIOhFV9vc2wzT4B9KgnQiTnjk7OhyMbEA+yqa2S
	YefzlRKIUhl0SX5+jySLliOoA/HC/zv/1gEpvBavDLIQF4tVEclBOEISemnAzVFA6hZtOLgqh6X
	sds8toFmWRYj4by8s1Kk9trWO3thCl9TNGfxPjEiqFNwry4n588Ah8/XRRO4XeFGhdRx9Io=
X-Received: by 2002:a17:903:b4f:b0:2ef:f0cc:17ce with SMTP id d9443c01a7336-2f03f1ceec3mr343481455ad.11.1795946339128;
        Sun, 29 Nov 2026 01:58:59 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm136322095ad.39.2026.11.29.01.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:58:58 -0800 (PST)
Date: Sun, 29 Nov 2026 17:58:50 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org, 
	Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH v4 1/2] mm/mglru: pass a seq range to lru_gen_add_folio()
Message-ID: <awvzzknTO0QvN624@KASONG-MC4>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-2-ridong.chen@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127031110.1034854-2-ridong.chen@linux.dev>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 74E85C0008
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: dpcmy5cuoyrjx699ux939f8qhicjr4fn
X-HE-Tag: 1795946340-676083
X-HE-Meta: U2FsdGVkX19/bownsngL8tnAQ4AvGYNzQt4BqIDiUPtuqkhzYxAOsaEEsNzfrJ/i+mCGiX2XyS4QyuinbyTa4vlEyS5boyjP54+UWWlHgkjWYO1zFQCrCGUFPqOVX9wauK/K94DlSkrO6rwRSJ5KC0UrpAOWRe2NQWwBTMooUlMRY5cQ6y6iBtrNS3kU520IPbbySRDxnGJAbKQy8CU+3njzLvWVxX9WufvGTI3j7W8EjdUO3sJd2YbBXr+6raujywBVe5i29R3ctHQz2+POpjljvhEjhyLMq7IgdlwG5SMARMgSFMwWtFSQ3RMHAR7R7nOA2CbckQTYHmGrS2vttmaOLSrV9lhJwYn+bTBALKZum64Eyd+1DCeYsGXoE+y4Y0Gz04t8mLzukvrEWa/OS5vRoprlQ2mRJdb/9Xsunh6NMS1t4lSlWGq00NPZ8v6Ad45yLbFur5krcRMBMjeWbIxlsJEE/usZNidlboJaVEIy0DhWrsDUMkPEHQHr+Jk5jc7sseao8KdZFeCWCUVywdd9k3UB6/QIBiqP8RIodt478PrqW1OLoBcDkBcC5zW6YVEpC+fpylqZlAQz9xeDn8LSB1VxJBn5GVGtGwE/HKfzvYQp8fYM81/wA15QDL4dEc2xrotMawhesG0hXEivL0kisclrBaJhTvCmlMyMZ8uLS9w4sYzbvZisaEDCJJ/+ayoAdsAphvQsY7Phor8sqPmE/fW3ZU9QhiCXNzvBvWFcnD9PZaceKO6P8xu+LB1rDbdGxH0gAX6TqqZsdJEc0U7jrJkZptO6xEZnQ3tyt+0DR5Yk73L8YJBcujD4uEzzxlaFOmYCY2NcQ0LRqYtIxaed8yY768sJqV1fYZxe8uApyD9iEnC/3+VZ4G7sNUJ4mbcUvrktg2ar3MdnPTjaALrEFz/r0/B6Z7ZOql2VolIsoRNul3VH4e681rwHNRpfLG1ClSLYoJ6yjF+vFpp
 K+YbZaJ9
 q9rmtUQ0Pvhp70lO0acOoT4jUnVqauYFcbm6BCEHDHl0XHymbbCAq//BI1fPdDHuuPXaYMhohUSfK/Qd7ujIVZKpXuyD+vj/EvCR+2OwUcguKnQdYftY/uxDLrVMWwzWgHSjd6QPXPY8kcjfabq3VtbMa1WvgUKKw97SyohPd9LZSkKQg4E9fDH8Bxfn9ncSIBjRTjtORNFLMfMhobCeTcMBZ8KwyTAHDg5YkZkbECd1SfafCkbW9bXLXcUWPfF8MKPUiHVvJjM8OWNmQaKcFass+PwOUh1fNJlaFeoAODctHTD28H8AoWJHoneJwzohAZSI6ZBuZKfXrzomOfj0nu+o9qW0hWBK7LWNWXX4lc+M2GHd1VDIOQmLQmUZeNEDMg9wGmR104LCt8g4qaC9bEpRUOU81H9x6Mv0DXs5lKFrVqEErVZv6Z2YPPKQ4Hqtw8W67uTXg6OQoXnDQpVM69kderKbpTzgVLtwccKNdixO9iZ1Mk2SCHzVZCToADGai6+aTuKc6vPOgUmemi1wbhg/2FGxn1CDRQ0P/fEOBhivzishmBmq5x0bOPq6oe8n5/g/d7XnPjCr4Fg/PnJpoi8+5xoyFRkoe5bwhfNPBs6oqIJeEN4eysRw9lemEud/BB3ZdhP4wbQ7KCIGughDV7GH0rx22eSq5xR9NkODtZER8r5ARxMf4lkOM8VI2sp9dsNkqD2XTllgFL6IBY+Y3asMy5HMKmkKlWEiX1MR5QsHwytlzWx5uOJAlFVsTRaEojiquiy5F040pdsE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 11:11:09AM +0800, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> lru_gen_add_folio() and lru_gen_add_rejected_folio() are wrappers around
> __lru_gen_add_folio(), which can only raise the generation picked by
> lru_gen_folio_seq(), through scanned_seq. There is no way for a caller
> to lower it, e.g. to put a folio into the oldest generation without
> also adding it to the tail.
> 
> Let lru_gen_add_folio() take a range [min_seq, max_seq] that the target
> generation is capped to, and drop the two wrappers. MIN_SEQ_UNBOUNDED (0)
> and MAX_SEQ_UNBOUNDED (ULONG_MAX) mean no limit on that side. They leave
> the seq unchanged when capped to, so no special case is needed for them.
> move_folios_to_lru() passes scanned_seq + 1 as min_seq for rejected
> folios, as before.
> 
> Also rename "reclaiming" to "tail", and make it only pick which end of
> the list the folio is added to. The generation is now only decided by
> lru_gen_folio_seq() and the range, so lru_gen_folio_seq() no longer
> needs the argument. The two callers that add to the tail of the oldest
> generation, lruvec_add_folio_tail() and fill_evictable() for inactive
> folios, pass min_seq[type] as max_seq instead.
> 
> This does not change behavior. lru_gen_folio_seq() never returns a seq
> below min_seq[type], so capping it to min_seq[type] gives min_seq[type],
> which is what the old reclaiming branch resulted in. That branch was
> only skipped for active folios, and none of the callers that pass true
> add an active folio.
> 
> No functional change intended.
> 
> Suggested-by: Kairui Song <kasong@tencent.com>
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  include/linux/mm_inline.h | 57 +++++++++++++++++++--------------------
>  mm/vmscan.c               | 16 ++++++-----
>  2 files changed, 36 insertions(+), 37 deletions(-)
> 
> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 0a055a3fe210..27c7bba542bc 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -106,6 +106,10 @@ static __always_inline enum lru_list folio_lru_list(const struct folio *folio)
>  	return lru;
>  }
>  
> +/* no limit on that side of the seq range for lru_gen_add_folio() */
> +#define MIN_SEQ_UNBOUNDED	0UL
> +#define MAX_SEQ_UNBOUNDED	ULONG_MAX
> +

I think this should stay together with MIN_NR_GENS and MAX_NR_GENS
and named MIN_SEQ_NUM and MAX_SEQ_NUM, they literally means that.
But this is also fine, let's move them when we split the headers,
right now MIN_NR_GENS and MAX_NR_GENS are in mmzone.h, which also
seems a wrong place for MGLRU.

>  #ifdef CONFIG_LRU_GEN
>  
>  static inline bool lru_gen_switching(void)
> @@ -299,8 +303,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
>  }
>  
>  static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
> -					      const struct folio *folio,
> -					      bool reclaiming)
> +					      const struct folio *folio)
>  {
>  	int gen;
>  	int type = folio_is_file_lru(folio);
> @@ -320,8 +323,6 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>  	 */
>  	if (folio_test_active(folio))
>  		gen = MIN_NR_GENS - folio_test_workingset(folio);
> -	else if (reclaiming)
> -		gen = MAX_NR_GENS;
>  	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
>  		 (folio_test_reclaim(folio) &&
>  		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
> @@ -332,8 +333,14 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>  	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
>  }
>  
> -static inline bool __lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
> -		unsigned long scanned_seq, bool reclaiming)
> +/*
> + * Cap the seq to [min_seq, max_seq], see MIN_SEQ_UNBOUNDED and
> + * MAX_SEQ_UNBOUNDED for no limit. tail only picks which end of the list
> + * the folio is added to.
> + */

Will be better if we add a proper kdoc here later.

> +static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
> +				     unsigned long min_seq, unsigned long max_seq,
> +				     bool tail)
>  {
>  	unsigned long seq;
>  	unsigned long flags;
> @@ -347,9 +354,9 @@ static inline bool __lru_gen_add_folio(struct lruvec *lruvec, struct folio *foli
>  	if (folio_test_unevictable(folio) || !lrugen->enabled)
>  		return false;
>  
> -	seq = lru_gen_folio_seq(lruvec, folio, reclaiming);
> -	if (scanned_seq != -1UL)
> -		seq = max(seq, min(scanned_seq + 1, lrugen->max_seq));
> +	seq = lru_gen_folio_seq(lruvec, folio);
> +	seq = max(seq, min(min_seq, lrugen->max_seq));
> +	seq = min(seq, max_seq);
>  	gen = lru_gen_from_seq(seq);
>  	flags = (gen + 1UL) << LRU_GEN_PGOFF;
>  	/* see the comment on MIN_NR_GENS about PG_active */
> @@ -357,7 +364,7 @@ static inline bool __lru_gen_add_folio(struct lruvec *lruvec, struct folio *foli
>  
>  	lru_gen_update_size(lruvec, folio, -1, gen);
>  	/* for folio_rotate_reclaimable() */
> -	if (reclaiming)
> +	if (tail)
>  		list_add_tail(&folio->lru, &lrugen->folios[gen][type][zone]);
>  	else
>  		list_add(&folio->lru, &lrugen->folios[gen][type][zone]);
> @@ -365,17 +372,6 @@ static inline bool __lru_gen_add_folio(struct lruvec *lruvec, struct folio *foli
>  	return true;
>  }
>  
> -static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio, bool reclaiming)
> -{
> -	return __lru_gen_add_folio(lruvec, folio, -1UL, reclaiming);
> -}
> -
> -static inline bool lru_gen_add_rejected_folio(struct lruvec *lruvec, struct folio *folio,
> -		unsigned long scanned_seq)
> -{
> -	return __lru_gen_add_folio(lruvec, folio, scanned_seq, false);
> -}
> -
>  static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio, bool reclaiming)
>  {
>  	unsigned long flags;
> @@ -429,13 +425,9 @@ static inline bool lru_gen_in_fault(void)
>  	return false;
>  }
>  
> -static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio, bool reclaiming)
> -{
> -	return false;
> -}
> -
> -static inline bool lru_gen_add_rejected_folio(struct lruvec *lruvec, struct folio *folio,
> -		unsigned long scanned_seq)
> +static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
> +				     unsigned long min_seq, unsigned long max_seq,
> +				     bool tail)
>  {
>  	return false;
>  }
> @@ -459,7 +451,7 @@ void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
>  
>  	VM_WARN_ON_ONCE_FOLIO(!folio_matches_lruvec(folio, lruvec), folio);
>  
> -	if (lru_gen_add_folio(lruvec, folio, false))
> +	if (lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED, MAX_SEQ_UNBOUNDED, false))
>  		return;
>  
>  	update_lru_size(lruvec, lru, folio_zonenum(folio),
> @@ -475,8 +467,13 @@ void lruvec_add_folio_tail(struct lruvec *lruvec, struct folio *folio)
>  
>  	VM_WARN_ON_ONCE_FOLIO(!folio_matches_lruvec(folio, lruvec), folio);
>  
> -	if (lru_gen_add_folio(lruvec, folio, true))
> +#ifdef CONFIG_LRU_GEN
> +	/* the tail of the LRU is the tail of the oldest gen */
> +	if (lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED,
> +			      READ_ONCE(lruvec->lrugen.min_seq[folio_is_file_lru(folio)]),

Hmm, the new ifdef block and long opencoded READ_ONCE line doesn't look so nice.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 621214442f14..3f1c9e79bbcc 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -1916,7 +1916,8 @@ static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq
>  		    !folio_test_referenced(folio) &&
>  		    folio_ref_count(folio) == folio_expected_ref_count(folio))
>  			lruvec_add_folio_tail(lruvec, folio);
> -		else if (seq == -1UL || !lru_gen_add_rejected_folio(lruvec, folio, seq))
> +		else if (seq == -1UL ||
> +			 !lru_gen_add_folio(lruvec, folio, seq + 1, MAX_SEQ_UNBOUNDED, false))
>  			lruvec_add_folio(lruvec, folio);
>  
>  		nr_pages = folio_nr_pages(folio);
> @@ -5515,10 +5516,11 @@ static bool fill_evictable(struct lruvec *lruvec)
>  		while (!list_empty(head)) {
>  			bool success;
>  			struct folio *folio;
> +			unsigned long max_seq;
>  
>  			/*
>  			 * lru_gen_add_folio() uses list_add_tail() rather
> -			 * than list_add() when reclaiming is true.  Match
> +			 * than list_add() when tail is true.  Match
>  			 * its ordering to avoid cold/hot inversion.
>  			 */
>  			if (active)
> @@ -5532,11 +5534,11 @@ static bool fill_evictable(struct lruvec *lruvec)
>  			VM_WARN_ON_ONCE_FOLIO(folio_lru_gen(folio) != -1, folio);
>  
>  			lruvec_del_folio(lruvec, folio);
> -			/*
> -			 * Borrow reclaiming=true to place inactive folios in
> -			 * the older gens.
> -			 */
> -			success = lru_gen_add_folio(lruvec, folio, !active);
> +			/* inactive folios go to the tail of the oldest gen */
> +			max_seq = active ? MAX_SEQ_UNBOUNDED :
> +				  READ_ONCE(lruvec->lrugen.min_seq[type]);
> +			success = lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED,
> +						    max_seq, !active);

I don't think we really care about the hotness with switching, this part
may get simpler and finally dropped later.

>  			VM_WARN_ON_ONCE(!success);

It still looks good though.

Reviewed-by: Kairui Song <kasong@tencent.com>

