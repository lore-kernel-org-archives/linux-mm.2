Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90658606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpohpy22
Received: by kanga.kvack.org (Postfix)
	id 948766B05B0; Wed,  9 Dec 2026 03:00:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 920926B05B1; Wed,  9 Dec 2026 03:00:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 836496B05B5; Wed,  9 Dec 2026 03:00:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 507746B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:00:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D0950A7C7E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:00:28 +0000 (UTC)
X-FDA: 85523697336.11.AB411A0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 336CB100012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:00:27 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mpohpy22;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803227;
	b=OBIDebkkdqhRIjHfy388+z29/QMOjpEicqr+xKqOt99AUsxWJub5Ni5oRyaFPOT6xNLoC0
	3v+AX7tl+GMC0Xvo9vTxkkG4vK+DU1OxderLCAmu3zp0oQbLbcFZzUmn9PMtrur4PDp+K4
	cbelUmlL92h7W3PnooZufWGi4G4TF5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RKbrp8YCezOK3l9OVhC7IhMd8AtEyhIpsGN3p7KOMQg=;
	b=3iiL47P6146Sif52dmqBZlNUmj3JXzJoUo9EGnFrwLUq9mKfukn/gffpl3QqauZFa9mN2n
	zAFGV9WZNI6qLz3nYUZ4bSYLPN4KFgXaxGjMhHQxvpOzIGpy2RWCKKLI58UAZixH37Mj7W
	yxGRyPb5Zj/n/s2oL2Xou9OvoFjtq/A=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mpohpy22;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B227961F8B;
	Wed,  9 Dec 2026 08:00:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008F81F00936;
	Wed,  9 Dec 2026 08:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803225;
	bh=RKbrp8YCezOK3l9OVhC7IhMd8AtEyhIpsGN3p7KOMQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mpohpy22vlD9dwKeNA1EED8nwZG5GfpSPd2iQ5EtfDRsP6ae9QOeGVyUYJv6rSrsV
	 A4uJC+SNPzGIe90e73g4NeUOY9NIiyY2VorQmlZmiausqd3/Wp7uypjd8iphYDD0y2
	 Vinb1hEYrLiCJe6bF3PGv/B1bnkEeu/Yr6I2KbqD/9zvrTEDASnF63Pf31cCy0ZQl4
	 QppIZe5a62x2B2Vu4yVH25qbF0wn1t5IZi/K9glM0qgIkkM8ciT9MrC6fL5dJry++k
	 cd+CRadWEWJ2Pdy+6/GtCMllIgnqImURuBSoPSozQDuLa/JRhcsxXTYIJzQ5M958AD
	 KDgRji2r7TrBw==
Date: Wed, 9 Dec 2026 08:00:23 +0000
From: Harry Yoo <harry@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Alexander Lobakin <alobakin@pm.me>, Mel Gorman <mgorman@techsingularity.net>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, David Rientjes <rientjes@google.com>, 
	Gregory Price <gourry@gourry.net>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma
 folio when pinning
Message-ID: <axkJoOux5Xbh1cA_@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
 <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
X-Stat-Signature: 7c3d4xbun5rapzmcpzk835py781i5n8a
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 336CB100012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796803226-70840
X-HE-Meta: U2FsdGVkX19LlXtDDizabPvxGzGP7wWZzM38XHyIppjpJaBaY4m5XfixT6xtw91+SUTXIzcoX4+3EkTma9wS4ddJ1h8iS8WMvBrzISPsvdCLJOQDAt/zeNgaVMZLir4c5FImXeevE+Hlktdln1JOkSGD2bczMW4lZJcZ4P4JakjJlydqZwmUh1VbRaCuwnSdPjzv8a37bLFbylOc8bGPsy/3Y8Ea8jJmLYWAoUhIsZUpYCkGKi8MMMMiqoxnxs/T5GS1BQBT4SbO+GlJgx5c2GxJOYy0+0OEP4QIXaGVW5lamHa9745OEPjNmM4t3LvVuaj66S8fm2lO+35qgVhxpUEJR+vS3xa3Q8+lu6qWdnbeTjO5mdPVdOoDYYJuYEQ4WzzX2hPpTU0+6DJBDROCRqwg7AqM4Lcj6O1hgu2WFSP/JsWHIN/PDpSHYguny+ITEcU1mWxaLB1WRAc4gji+6q3JpnZZU2orRq4+6gYAXzSJNbf3Qnf+mOZ4Wcd29UJ1VwFoeJk0q/yoLUHal2DPECC04gSpzah7oVH6+jwqY4RUY7axJ5WcJOkOjtVu1WjpAKQVkNvHcA/k0dUhCSt0r1lfz1myJd8G6Xqec1BW/2QBJiwnC1+nMtAA/aECpxN5hPuav+/BVqpTE6kVkW482UPhAKgFyXQyFa4h8CDjfHYfV89JhSHfWYhdoFdoRVG3v6XFscPNySjd0kwKdqkdbLJlhT/qi1x1yDv5Rn8RkIERBhntcUUIvH1H1LxciZTyg4foOj0l8cFv2ejFR7jp64POB6vzfPZgYDnHsKoUfvUhPcoEJqG3rdWvsQLWK4AS/6kDlvbNE2tDaRjOpME+KpOtBISex9hh2+Z2ZES0lRxF5gVNhxKo0mlYIQniQmydcT9WpITijz5t7ltq/qERvIgrmfeIN07I2l2SpVML63UbjsLxat89LXMaoUH2Uc30yW0gPmRGNw+AE7Hd8nS
 iq5jMMF5
 cPAP8enx7VqShRgwI9rqFVJqQYzUxhhjZsWebJZg8qky81fbF516+lS2tlXQOhA1XvTjP9vrs5QiRFQbNZmM3ukFsyg7/qOnqksesAYjm+b2mzRdiCJM2QmEp7wG3JkcFjJEMckdk7LNFEfXAG3UtItDNfBKt+oUqJGoxapik0YtOF2dxginLHPq8OmFZBALB08nJKJZ5rgP8P6txjywsaT1c0dZKDxtJWqmsdP8OUYt6BMscJL6SrrrdoK8UYdWOFzEl7Aeyg2W8TC4be5VXdFmD9iz//w7CCzolTBaH8Jkq2Q+a8312ifC3UVLbPdUn3LkqiU0Ct6UAAZjAYTybO9oZHjy1qlHe0xyRroPsj/+pO7e9aGWh5RohuH2NJsdLVghaEvLf0tc8gkzhC1CzrCyCPhD39pmMGrs0xXqxqPWLHkNrkFjnGKzN82dYfYJfwXUmX20ntw7fNTHXlccW+x6dlCEsrdzgn4IEeqnGCPXvJtcE3vkiWfxtkmsJjgGaoncyfBM1GfMhSaghXIq9zVGwa7UXVlZvvst1f0fTnLg4IKFXph+Ym0kQp2kv4dZIoedfEkTJNz+OhnAAfXFdL6grYWnv5Kt0jKr91Z2CbD1h2j4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:40:00PM +0800, Muchun Song wrote:
> 
> 
> > On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> wrote:
> > 
> > A local LLM review of the fix for [1] flagged that with hugetlb_cma we
> > can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
> > pinning, but these folios are not pinnable.
> 
> Hi Vlastimil,
> 
> Actually, folios allocated from hugetlb_cma are pinnable, while those
> allocated from other cma regions (or MOVABLE zones) are not pinnable.

TIL :)

> > Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
> > succeeds, the pin also succeeds instead of a previous -ENOMEM.
> > 
> > This however doesn't address the case when the folio was already mapped,
> > so the pin will still fail in these cases.
> > 
> > There is also a user visible effect where pins can now fail with
> > -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
> > hugetlb_cma_only is set.
> > 
> > Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
> > fails to allocate for COW, it calls unmap_ref_private() to unmap the
> > folio from child processes and then retries. The comment there notes
> > that a child may be killed if it later faults.
> > 
> > Before the patch, a pin-triggered COW in the owner allocated a CMA
> > folio, so that path was not taken. With the patch, when the allocation
> > fails, the children lose their mapping and the owner reuses the
> > original folio. The pin then succeeds only if that folio is itself
> > pinnable.
> > 
> > [1] https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
> > 
> > Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic hugepages")
> > Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> > ---
> > mm/hugetlb.c | 9 ++++++---
> > 1 file changed, 6 insertions(+), 3 deletions(-)
> > 
> > diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> > index da5d04edf7c1..664bacc41d59 100644
> > --- a/mm/hugetlb.c
> > +++ b/mm/hugetlb.c
> > @@ -1364,9 +1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
> > {
> > 	struct folio *folio;
> > 
> > -	folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
> 
> So the problem is in alloc_contig_frozen_pages_noprof not hugetlb_cma_alloc_frozen_folio.
> We should fix alloc_contig_frozen_pages_noprof. Something like:
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..589ec20791a7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -7614,6 +7614,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
>         bool skip_hugetlb = true;
>         bool skipped_hugetlb = false;
> 
> +       gfp_mask = current_gfp_context(gfp_mask);
> +
>  retry:
>         zonelist = node_zonelist(nid, gfp_mask);
>         zonelist_cookie = zonelist_iter_begin();

That's what patch 3 does!

> Muchun,
> Thanks.
> 
> > -	if (folio)
> > -		return folio;
> > +	/* CMA folios are not longterm pinnable */
> > +	if (!(current->flags & PF_MEMALLOC_PIN)) {
> > +		folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
> > +		if (folio)
> > +			return folio;
> > +	}
> > 
> > 	if (hugetlb_cma_exclusive_alloc())
> > 		return NULL;

-- 
Cheers,
Harry / Hyeonggon

