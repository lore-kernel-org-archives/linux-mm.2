Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21410606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pWZGrRrC
Received: by kanga.kvack.org (Postfix)
	id 251986B05B7; Mon, 30 Nov 2026 14:13:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 202616B05B8; Mon, 30 Nov 2026 14:13:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F19B6B05BA; Mon, 30 Nov 2026 14:13:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 966136B05B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:13:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0F831120C21
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:13:40 +0000 (UTC)
X-FDA: 85492734600.26.0A474EA
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	by imf09.hostedemail.com (Postfix) with ESMTP id C36C514000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:13:37 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pWZGrRrC;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.230 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796066018;
	b=4KcSi90+JEFXgtMUfdnfgKNege0eOZOhVrEb5zh1OAcP1zJI4ldNE7a4kFwdxjy5snCzrR
	tb8Q2TOS+WytLmuhEGY6G4B9228yCSUPLJy1b0TCU5rjxDNZdhllC/7YduHaaCPTISGQDT
	uc+EDaruBjbHVis2D3NzUW2Q5OerHWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796066018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=349LDUJ+MK3bB+4UZnV0/eCc3RXxK7qXU2vem1XHtSc=;
	b=8fMZO2Ps/0LBsx4viCrW8DkIPyjdzuIWJEKaPJsveXQb9rWKFTnuMt9VEz9bX4e8BgZo0A
	m77+w+A+6M4+GQVbxa2JgiUM/Vqf2NhRombMOYC8sM/0QQ39FEypW1xJ1p05ltNCVZ49KS
	E1d1Wqe8yX1/ulkEmDmuz+Hw8XG5K+w=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pWZGrRrC;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.230 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qLRj+g9Dbw7pyRD35chMvg7WQJUk4uXEgG6Ou6y1wBY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796066013; v=1; x=1796670813;
 b=pWZGrRrC0HocDl58Dd6Wd01ToMwdlWxMlGUPhQXDsbU2LmPU4elizstKpPBE1VbZjm3ZDqm+
 KTp9FfB8FnDtsaGG//Q5qlatqm0aEnOtiSkufNZxOwMHoh51aIq1oQ6HYJhvwFn2ALqnW5Bs7UN
 Ws8NVHALToZ70uCLa9p0NAMI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 528e3bb1c82a66f6;
	Mon, 30 Nov 2026 19:13:33 +0000
X-Mizu-Trace-ID: 528e3bb1c82a66f6
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 11:13:28 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org
Subject: Re: [PATCH 4/4] mm/vmscan: don't give swap to an anon folio that
 nothing maps
Message-ID: <aw3KE5dDAz1lkMcx@linux.dev>
References: <20261130182755.666042-1-shakeel.butt@linux.dev>
 <20261130182755.666042-5-shakeel.butt@linux.dev>
 <sashiko-outbox-241883@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-241883@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: C36C514000D
X-Stat-Signature: f13o6mdwyeqgh45pqjpdsb4uy6sf1z48
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796066017-436935
X-HE-Meta: U2FsdGVkX19TObKMCLn6HhNgJG1u9Ifo0KgDXkoZHXkIJLycjACjhEw4MmcDcyjRItXHNVKdaMTvzWMY7kb7N3jSW7Mcy7VQILtDyBhGsSlSd9SxPufoq6kqrKuluZ/IZFRJKhs9FIw4bb2SviRBvz5tFaujdqvgGZcjxcE2W9VLucWUvBKgn5zkjv1T/FJSnaQuH/H9IqZ9dieDGRLvp03FvORxeedKNaEBAtqqKWqd5+xkL1Pd/jdIjhZxWFzpx9/3BnC1Pca2RAoe0PRvsdyjIurC2zbQ5y9cKpxcdY2O81GOkNVIW2PoX31StRTs/6euMDKwziYUbmsh1CBWzuiYBIlRexAwykzOIDIyUcrwsfk7VaIsGbtGlTB/0lwzrPOo14FVnO7XJHI2RYMHpcKpEG4Zz2YJuhWwlDEqRmwdmcqRBUpyBBfwMN/ZladgX0U2aNgSeDmEV5Rntn/gJyC34H/YvH2cbN+ujQKiBk5v1SP9BgTabXKerSBDkbzQiz/3Xoa5BKWxLhizTgknYhc/ljTUBdcJRGC6buP1ZH+qxlecn7HF3qr/UOHr3bNgyRmSZnWt8+OFuq09lr5dedis4LlfYRqADyN3qurGrezoYKwtq3q0dRny8RFbLU8H49adPEw1gS5RaRC7CyKqbB/OwP8PAnojGxy7XO6HqWwQ2xcvE35EwgKCiPKMbAUn69pgnggFsSBdo0KR8HOT2m3MnBxtExQIcwQZKWowl4s7CL6EaGp/LKIV/u1vKxxvTprmR2M+PyoyIzY5rx+XzLMOn5v4sx12pFwNhXyf8cKowOgyDhQq2PWv+4a7ufaNHktev6j/1QZozDEVSxMUZwBa3J5fV5bKziVqq6mXl0Q2ejuitwDJulcS835N2qyNN3WTx06FHF2T5PP0eSpGlQQZKGQxpu7B3uyq0bcJdfRhrQdlip+jXp//OKG3MLzbv5o4/NTJm+s72z1Jxgs
 4qcXu9F7
 aamNU/pYlamNI2IJFrbXKl8pc8Crc7zKdDrWyi6c/f/cqsPrEEt/tlq30lHdzIbeNT4WXQW8tmx1EaVRMpSdpFPKlwK/yme2zuGjaWHgnRNXaE9GiesF5Q/Gmlfuj+9DIeDT0RXWWstKK7isKdQHOt7DtW+mU5+bTiTnNdaId1B7t9YG/UL1eqP7Wbx/t9Ig77Wf3UIodYsB+/EbfE3FOnVaDa/p/TbV9AABuF1v2rK1ofrpV3cbeP8Rf1unAvGrzAI65LsDjAX2tDv+5Nh6Dv5b+HKVxAD5iyF620+dfA+xVaSnAlcpQiqrfIQBXIDyPjetYJAAtU3K8JgK9JFq25A1x8pItNWfj0LQt/0Jwss/kBgnI4xjldGJUZOOHA4CpxdWJASz1BggB8sBxbeyAVHrAW4uhoGGFUK76iSZw32SBLfnZazWWsSExJyATuXP/y2Jy7Yo3hvkBkYCLDgPoj0fjAnNK8GWQGfPQrInENXgHeuyPIGSKMmsJT5tfE116+wKC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 06:54:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/vmscan: unadjusted sc->nr_scanned in shrink_folio_list()
>   after folio split
> - [Medium] mm/vmscan: redundant shrink_folio_list() retry in MGLRU
>   evict_folios()
> --
> 
> commit adf73a464f11b1c23175eec0f7510cddfa8d6dc1
> Author: Shakeel Butt <shakeel.butt@linux.dev>
> 
> mm/vmscan: don't give swap to an anon folio that nothing maps
> 
> This commit skips swap allocation in shrink_folio_list() for unmapped
> anonymous folios that are not in the swap cache, and frees newly allocated
> swap slots if the folio becomes an orphan during the unmap step.
> 
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index 99cb209797b4b..ddc1584d06eda 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> 
> [ ... ]
> 
> > @@ -1331,6 +1332,19 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
> >  				    split_folio_to_list(folio, folio_list))
> >  					goto activate_locked;
> >  			}
> > +			/*
> > +			 * If nothing maps the folio, its last mapping went
> > +			 * away, usually because its process exited, and no page
> > +			 * table or shmem entry refers to it. It is freed when
> > +			 * the last reference goes away. Giving it swap would
> > +			 * only leave it in the swap cache if something else
> > +			 * still holds a reference. KSM can map a KSM folio
> > +			 * again; a later pass swaps it out then. This comes
> > +			 * after the split above, so it also skips an unmapped
> > +			 * first page of a partially mapped folio.
> > +			 */
> > +			if (!folio_mapped(folio))
> > +				goto keep_locked;
> 
> [Severity: Medium]
> When split_folio_to_list() splits a partially mapped large folio and its
> first page is unmapped, does jumping to keep_locked overcount
> sc->nr_scanned by nr_pages - 1?

Yes, thanks. The new check runs after the partial-map split, but it
jumps over the fixup that every other exit after a split goes through,
so the tail pages get counted twice. Will fix in v2 (after additional reviews
are in).

[...]

> 
> [Severity: Medium]
> Under MGLRU, does jumping to keep_locked before folio_mark_dirty() cause
> evict_folios() to run a second shrink_folio_list() pass on every unmapped
> non-swapcache anonymous folio?

Yeah this need to be handled better. Will do something about in v2.

