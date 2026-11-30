Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A8AE606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obk/lsyK
Received: by kanga.kvack.org (Postfix)
	id C61306B05B8; Mon, 30 Nov 2026 13:54:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C38FE6B05B9; Mon, 30 Nov 2026 13:54:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B75696B05BA; Mon, 30 Nov 2026 13:54:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8F27A6B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:54:34 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 22EF140BB4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:54:34 +0000 (UTC)
X-FDA: 85492686468.06.611F092
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6AC5E40008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:54:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Obk/lsyK";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796064872;
	b=4xXkwdXgBj2UT0+B4qPrt7i/dDWj90nL6SmOZ4zLkAvKKzCciqyfyx9xXwjambSvGTRniM
	Ff0IKsxJ7cLRb2tJ95OzqJt7P2hTg+AIwF3jDu1CbfM5qvwUpumW3Crt4LaOkpZTTzBu5x
	qx4/MOpOQkr4/lOMOjUSjuOvlv2XENk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796064872;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k59q6gRaMz+akniVC33N1qqOVWU9l802w5K/iR5l9F8=;
	b=wlRwcKAefMhCf1w8hYGw0wRmERRQ6ELpBZZzVulXYC9w63xvPdpjM+Ab1uMFTJVokgBUEA
	mjX5n/MfbKhCk/vzzESTT6YBl1mLY5OPWRM/VYPslgNDVokJb8J7AOcQbzB5Ac/WXCptUk
	kie55lU7aPxSNauvsJFzGOsVFLaj5oo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Obk/lsyK";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D84866021D;
	Mon, 30 Nov 2026 18:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38D31F0089B;
	Mon, 30 Nov 2026 18:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064871;
	bh=k59q6gRaMz+akniVC33N1qqOVWU9l802w5K/iR5l9F8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Obk/lsyKFDSm0iEB7cPgmnAK4xZD7sNLQnnitBUCqzlFq4K/ztyEFAlU1QkqG+5Bl
	 +6x4AVUD2Iz756Fef5wBy9f3BkvLLGCPJ8exF8I1kLbG+3DIqKMSYDDn4G5LMusvkW
	 SVIM+qCUHHmmKmq1+TlLDVlSsP2HWSLhYz7tIhNy/GUr1Dj4CNlNdsEXtwmNNPw2Dc
	 UEeawKeEd/3CCLswyvzwgyl3qEwvG0XWQt+sHorEUV7C3jy2VsEJpEnew4zzUnD+Qh
	 oz4RMvgXAjXtstF1xoNH/jQctmZ0t3rNfKXe5nvelGBY9mSxXoKcD3nO4Q0840VO0M
	 hwUjCrmZ9vRdA==
Message-ID: <sashiko-outbox-241883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mm/vmscan: don't give swap to an anon folio that
 nothing maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Michal Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Nhat Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261130182755.666042-5-shakeel.butt@linux.dev>
References: <20261130182755.666042-1-shakeel.butt@linux.dev>
 <20261130182755.666042-5-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 18:54:30 +0000
X-Rspamd-Queue-Id: 6AC5E40008
X-Stat-Signature: 5jdfuc1y8tqdnfmg5x7qkssban9dfmod
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796064872-795167
X-HE-Meta: U2FsdGVkX19ziyWCz38y/1OS6+ak+cwo+AM8lWVdkyvIAcTrN+PXrY6elzdhT7M5BFEXWro5Lbf354ZKg3sFBQRJ9rMoyShiy49kTJvD4G/FuLGQCdc/HGH5kKg5+MKHspmJ89NnFhDTmR4xRh1UQuDWWwUmXmu3Iq7N1LSlkY1gNB8FNctt6zrOQD4uGe+NtxQaLeedmnrWaIan0lZBSJJC3GB1hhPgDg8n8cpHe1UhnHvtCi/YFvjNAPQUcTL1D60oS5rghj4ke8nTK8V6XQFc00tJktiCXyLWJ4g15YUfR3n8/JpXSC0vxH/FBkDLJhQlxVKToVjstRXhwbyV8nx4nQJ+waAWXXyzo0dU8z0L3UAq3N6OsNAVt7nVrlqNyyo4gIdKM1qLFvLcP+U2X/fiiELVLRTTdFQdZonkUNWG4HxMxW5aEQu/vZ67JHKSsmOGugXogRstKj+aOWpMBB8IyL3L8l4tgCD4oiaKBPXTLvDW2TEM9fuR+yOXSaJUQGbxjTk5jkyepdqP4DGElh2VnWpsDzeV7gobG3lGM3UhVLPr2jo2BOyKyhec6YHNQI2YzuRs/cAPVF/+JO8jw20z+XY3q6F/6J8XJn/aEOCvnwRfMjWkqknq7ldUmzhI+J7wqM93SeHLMVURifMYWnlGGcv+j1oAix5b3HURKU4bnKKkEA4WhTwulmLCRgE35Rn1k6h4FsJHRnn9L7W38bfxF9SK3BM8sWb0TeaqTbsWwITPlF6IX2oi+KzqV8PTvwtqWYdIhps10vZccnnZ/frYHyVJnf4pUHgUlgafJ6xzlMjDzEzEKM3oNLJcwT/QUBNk/4UgXah9PsDY7qVm4wFqnMNd5EJypkO334thSZxabCEGnXtg66UbHP/cVfd866wUjqgtwB+llBKcnfHM+pvsMb/9nVhJWxGKXLJ/gfOixGlo7YeI5be3U2hkft9wMk6jg/ydmESC471IfbM
 KVvgvCea
 zZU3afXxEtmpwhAbXM9iv4Y4mFy9hub8xqr//KRN5bHnB8OMsBDMifgU2HHs36G5+NXDy04T+R2AER2ukGhnQcTUBK7Z9HJKZoWPS8baRpcIGFxgXADL9SGofb9Kqmr7buysoi2SKMKQ4dnSgxxffo0CBpLkqe9IBVM2vdQQ3UmBXRrFuvqeOeILE8D6cEAQUV3cHjcQV0YlN+ciNcVgRdPd5EIdrdRfLz2+4WskCPh2Ub8EWjVfrYjdcmCLCBLFmlybR9Exkzfb7hkNlWHV+gQ2lAVXCCDZxVrB6VYrQenLAs/SNWaGVOaPOPc08AFDestyda7NFSmLmGpcTRyXsX7TZp7+0fswdtRSxmz46xsf4HQZRT3Lp/sEQ230OdisEjw9NMUMeXJzPqt4piKJzc+MyFehFjbxaEVTeWwtm0VYl/c9vo613K7fdbaz8Rkoe+3ekufNaOb2ngXK80Au11gyUTsdLvqVz3ngy7nM5lvd/qjICA2DdwDhDhzM41YODXsAHAHSGUSWhVJRZkiPA+Q4p9Aj9tPwzW/NpBdgJsCMlgObHb53EbUfm2lMVTf95AM/GgnduoJQY6OLPnsWEvrrbmlQt+SSyvYVnXFs1wfDp98xeCnJ8n4qHhQXqOgMqWjLwzFKd8Wh8DzeETYJSxMUgmlxCaYMLv2jp1/2UhjiYE/79zQjWPxiDwnZqcf6zkJV3IqDgwe+kOwJHG5xIbHWOo96xMfqZh0kxdPi8PcBOvH/sD6DWznEBC5ONesBJdS2ZxLaV24edk2LV6waYkuhL0o6Iz0mgmxiC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/vmscan: unadjusted sc->nr_scanned in shrink_folio_list()
  after folio split
- [Medium] mm/vmscan: redundant shrink_folio_list() retry in MGLRU
  evict_folios()
--

commit adf73a464f11b1c23175eec0f7510cddfa8d6dc1
Author: Shakeel Butt <shakeel.butt@linux.dev>

mm/vmscan: don't give swap to an anon folio that nothing maps

This commit skips swap allocation in shrink_folio_list() for unmapped
anonymous folios that are not in the swap cache, and frees newly allocated
swap slots if the folio becomes an orphan during the unmap step.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 99cb209797b4b..ddc1584d06eda 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -1331,6 +1332,19 @@ static unsigned int shrink_folio_list(struct list_=
head *folio_list,
>  				    split_folio_to_list(folio, folio_list))
>  					goto activate_locked;
>  			}
> +			/*
> +			 * If nothing maps the folio, its last mapping went
> +			 * away, usually because its process exited, and no page
> +			 * table or shmem entry refers to it. It is freed when
> +			 * the last reference goes away. Giving it swap would
> +			 * only leave it in the swap cache if something else
> +			 * still holds a reference. KSM can map a KSM folio
> +			 * again; a later pass swaps it out then. This comes
> +			 * after the split above, so it also skips an unmapped
> +			 * first page of a partially mapped folio.
> +			 */
> +			if (!folio_mapped(folio))
> +				goto keep_locked;

[Severity: Medium]
When split_folio_to_list() splits a partially mapped large folio and its
first page is unmapped, does jumping to keep_locked overcount
sc->nr_scanned by nr_pages - 1?

shrink_folio_list() initially adds the full large folio's nr_pages to
sc->nr_scanned, and each split tail page added to folio_list is counted
again when the loop pops it.  Jumping to keep_locked skips the post-split
fixup after the swap allocation block:

mm/vmscan.c:shrink_folio_list() {
    ...
		if ((nr_pages > 1) && !folio_test_large(folio)) {
			sc->nr_scanned -=3D (nr_pages - 1);
			nr_pages =3D 1;
		}
    ...
}

Inflating sc->nr_scanned skews vmpressure reporting, reclaim throttling
checks, and kswapd scan targets.

[Severity: Medium]
Under MGLRU, does jumping to keep_locked before folio_mark_dirty() cause
evict_folios() to run a second shrink_folio_list() pass on every unmapped
non-swapcache anonymous folio?

Because unmapping an anonymous folio does not set PG_dirty, returning via
keep_locked leaves the folio inactive, unmapped, clean, and not under
writeback.  evict_folios() treats any such folio as one that finished
writeback while isolated and retries shrink_folio_list() on it before
move_folios_to_lru() can drop reclaim's reference:

mm/vmscan.c:evict_folios() {
    ...
		/* retry folios that may have missed folio_rotate_reclaimable() */
		if (!skip_retry && !folio_test_active(folio) && !folio_mapped(folio) &&
		    !folio_test_dirty(folio) && !folio_test_writeback(folio)) {
			list_move(&folio->lru, &clean);
			continue;
		}
    ...
}

The retry hits goto keep_locked again without reclaiming the folio and
counts nr_pages in sc->nr_scanned a second time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130182755.6660=
42-1-shakeel.butt@linux.dev?part=3D4

