Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2360B606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4gfTnQ3
Received: by kanga.kvack.org (Postfix)
	id DE6246B05B6; Wed,  9 Dec 2026 13:12:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBDCE6B05B7; Wed,  9 Dec 2026 13:12:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFB346B05B8; Wed,  9 Dec 2026 13:12:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5F5806B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:12:54 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B48F14039F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:12:50 +0000 (UTC)
X-FDA: 85525240500.13.1D339AC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id F0FFD100011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:12:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y4gfTnQ3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796839969;
	b=aL2SqxW7Zjng+qj0Agv3SmeFzeDgArv0mOnTD5LH3u3IaB9yeR8mj2eBYh0POKmSaq49x1
	Vqhf1MroHYyhcbUkt3EG1mtbYYbdHznTaGa5G3TyWjGAOjfnGUUvvo2Ml9qmtNyQPwAY6M
	YSi8U22FKyVuJ7i3HLCJeEUJBLt+VWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796839969;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZkhRqEICpF/O7luPc9hFfbud1G7m4R2uLkx6an1Yi8Q=;
	b=35bpSIvfS5kixI60d1dNAtOY1hQksNpQrvKyoejF6ELrmr6pwY9X+RcSiA4MNDqDOrO76/
	LhvOIozWwGKn7XywfB1poT23XKw2R/1z1wD17QHhSmZkTMv8cOe+/AbXgBIS95C7ZMiC2j
	nSNKRggwIbga+JsplSgpZ57BiW4MYLU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y4gfTnQ3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE89B431DC;
	Wed,  9 Dec 2026 18:12:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183721F0092B;
	Wed,  9 Dec 2026 18:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839967;
	bh=ZkhRqEICpF/O7luPc9hFfbud1G7m4R2uLkx6an1Yi8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4gfTnQ38reHUpahhnWrrEVgeJpWRC9mH+vkX+y0Ih1na3/8ChHNRm9ro4iZ0IN2y
	 RnoXkLfSGZAZAfGWJgGaukpUGReSZQZCpgL/6qoyI35a44YklSjI+VJ1Md+2e9rw+5
	 OOAo1fbtJSulJ5jbPFqnFkF8cCa7t01kV0XwFaYWgVcG3kzMQm0bK5nG9cuhLU+fRR
	 rT3PqF2WR9CFBZTD5eFoWlJdeqf8R5CijIgCY9wRWUGbOxBkHQOnGx1aOv7Lp808/q
	 XwVu2oq1swzXUlSyWaB+bejVOIiaOrK+uYksNc7jQdpdDDcDdWG/a1SAldyb2HwMON
	 M9AL0ANklodXw==
Message-ID: <sashiko-outbox-259336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Alexander
 Lobakin" <alobakin@pm.me>, "Mel Gorman" <mgorman@techsingularity.net>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKFJlZCBIYXQp?= <david@kernel.org>, "David
 Rientjes" <rientjes@google.com>, "Gregory Price" <gourry@gourry.net>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Usama
 Arif" <usamaarif642@gmail.com>
Cc: =?utf-8?b?SGFycnkgWW9vIChNZXRhKQ==?= <harry@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Zi
 Yan" <ziy@nvidia.com>, linux-mm@kvack.org
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:12:46 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tsxhu9oce75hckksbbuxot5g97hqmd9o
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F0FFD100011
X-HE-Tag: 1796839968-883102
X-HE-Meta: U2FsdGVkX19cd02GNvJJWRHHtdXJ/q4Hj0Svna+qaIqMGx/shzUB+R8zV9Kbez2QrRUT9Pmr2UBAQY/2Zzs+5UQ9QRm+fUYGKVvNqafPYEXwK+AAdf760sXA33OClVXN4Dir4mIWAtOLGDzuAI6PVb/7gUiTuJrzuh54PGZzKAix/guByehFhtNs7KG4w8kdijenuG+jHVGfAX8/fb2vpn+ItkN9xqKh3v1jr5C2ldyki6PHpIKmKsgr8MDrb7mrbmsHUQEMZhBbwPy2ENsfW1nI69Y0D+YBHSVMMo9Jtm9QsIs7MLXwJQGYjX1GNR4OMRHodcvFlbyXVLAqsEGN9td1dLZHlcKnccFEzNY7RULpRid1YmNyQ5urnq91UwkfXlIu95KKAnbU6us9UIiH8iR4P4K3VNpF+aXm0My5eiQ5/bLtrEvgJPDRM/gCHJ35liDJRmnR7RS4Tx8KOdPxFl3hWu9QujmZis4sYyEVQoMGFeI/0ZTF/Y22xwg2fHgGFNZdI2KogTIHrHUjQKT1sQQ/IRBXxQA5HeLjyuoHLrsySc3JamsBQZYchd9CBHeYedZkHToN9JoKKxlRzvAHQDCzIJVw7k4fz0AtYhLrpibksEe7Toleqb/LpfWOQ3Qz11HTvXrZxdpir/dftt0Y5JSamnDltHh3FWunB4rlG/NUmZ2DvdUgKNn7D81BfdjOcq+V89nxteJa8V1ZkD8DkBGABD277AIWowUNoT8HzAdslfDgi7fmf5EmLZwxxWOQDTJ9/JSxNrSR453y48K40LOrOIwwQpJi5ZcXKDjlL9XN425jpx6NkwWWr03/gLLKtWJx+isbh+mCXWFtlTxtwkj3BWqj8r3VqM42OyfrBG/swuxUUFClysHifGGmN0SrshyQs2yTjNiWcSmSEFMjIie9Mjkkh4Pd/GoGdb41WZYN0bNZ2ODM15TPVuisfAK3wTkFHyghfQ0j4fDD73D
 ORbpAo1R
 J8BigQI27XHmxLvMAG18O6+oocKvuW/0Mo/JED2/BP5uBz1TppPt4TWHLam0r/hLxkaLU9S/r/iwSACX/VahR4CMNa+IQJwLfksSvXQPbQqjLAv1a7zg9yRbnRgRuZvuPW+sDr79iyY7wfTbiR8hQGoHzmJeAIeC5Dyy1RvjZoIfPzEtdWakwD9LC8EgbtkqzTDO/3IMxxsc9hLElKV65ctTTx3FSmzKPAklPDIV4mHw6Q37Erpoodcq03FEORf0naeyZLAHsfHsyB5zUIk91wAdS5YpAXoO/p8O916jH2r8yppf/2/V25wPwz+5qEH5fFkSjjjyQC5Ly8G70H6vBwn2qOllVjv88I0Z1nwfpGgvLhcXmAyOyreRuaWvICQ5i9RRE7vaXkpQ04O6PNrOfrSdTH00o8f3ycMbokQc886EiqRNCh5KT1VP5fH5sdmfGhElJ9SH4JFfQZ4/xwkV7QIQOmeatCaoH7otR0brTIBPLB4Pd70YytmuAl80J9+cikHFzS8AiiL7j4QcdUPcPL/+Tcpmg8wkdhUzfgJWJ+soLn9gEtpUm1em3TARYXizabralPFCpbrQ3iiZlArTgnseEcLaq4xNRFAchW1feDJgAZEvWYVDqCvhDhdq1uiUSuFzsnnVycoQ/6HcgJRNjzy+j0rJwzZb0lP6KIyjtE6+zV40Jq52yvWOJrJy7rpb5H9LUCmBXcZhAau9pBlHzUqHrsKIWTVZPbJqfQBQgAGDuiS/sKUh6Ddsh7Xc/8FgRVDHLqE/2zzC78da82eUGkuG9oMqx4SLZPf55TcZkfCNkTPjoPnxYS0HMzuAlGvLd5lWp+ecLiOc18lJNElkCCN5lNUVawNxWQCjRejQNwmgac6kgAyHYgBRySqjOSjFZPhpTOiNNHZkIu2I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: alloc_pages_bulk_noprof() skips ZONE_DMA32 under
  ALLOC_NOFRAGMENT
--

commit bcb9e5780c28040c22e28d1a031b5556d5af6d0a
Author: Vlastimil Babka (SUSE) <vbabka@kernel.org>

mm, page_alloc: honour defrag_mode in the bulk allocation

This commit adds a call to alloc_flags_nofragment() in
alloc_pages_bulk_noprof() so that bulk allocations set ALLOC_NOFRAGMENT
and ALLOC_KSWAPD the same way single-page allocations do.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa905f8e48894..79c236636ca74 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, =
int preferred_nid,
>  		goto failed;
>  #endif
> =20
> -	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>  	gfp &=3D gfp_allowed_mask;
>  	gfp =3D current_gfp_context(gfp);
>  	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &a=
lloc_flags))
>  		goto out;
> =20
> +	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
> +	alloc_flags |=3D alloc_flags_nofragment(zonelist_zone(ac.preferred_zone=
ref), gfp);
> +
>  	/* Find an allowed local zone that meets the low watermark. */
>  	z =3D ac.preferred_zoneref;
>  	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemas=
k) {

[Severity: Medium]
Can setting ALLOC_NOFRAGMENT here cause alloc_pages_bulk_noprof() to
repeatedly fall back to single-page allocations even when ZONE_DMA32 has
plenty of free pages?

On CONFIG_ZONE_DMA32 systems with defrag_mode=3D0, alloc_flags_nofragment()
sets ALLOC_NOFRAGMENT when ZONE_NORMAL is preferred and ZONE_DMA32 is
populated.  The zone loop breaks on ZONE_NORMAL because
zone_watermark_fast() checks aggregate order-0 free pages.

If ZONE_NORMAL has no free pages for ac.migratetype and no free pageblock
to claim, __rmqueue_pcplist() fails with !nr_account and jumps to failed:
instead of trying ZONE_DMA32.  The fallback __alloc_pages_noprof() fails
rmqueue_pcplist() and rmqueue_buddy() on ZONE_NORMAL before using ZONE_DMA3=
2.

Because ZONE_NORMAL stays untouched, each subsequent bulk call repeats this
1-page return and three failed ZONE_NORMAL->lock acquisitions until
ZONE_DMA32 is drained.  Hot callers like __page_pool_alloc_netmems_slow()
then degrade to one 4KB page per call with lock contention on every packet.

Continuing the local zone loop to ZONE_DMA32 when __rmqueue_pcplist() fails
with !nr_account would preserve ZONE_NORMAL fragmentation protection while
still allowing bulk allocation from ZONE_DMA32.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-page_alloc=
-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org?part=3D2

