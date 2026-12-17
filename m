Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE191606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxAfH6L7
Received: by kanga.kvack.org (Postfix)
	id 920A76B06A4; Thu, 17 Dec 2026 17:49:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F8176B06A5; Thu, 17 Dec 2026 17:49:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8347C6B06A6; Thu, 17 Dec 2026 17:49:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 511EA6B06A4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:49:25 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CA747A8039
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:49:19 +0000 (UTC)
X-FDA: 85554967638.06.A6A5543
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 153EC16000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:49:17 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GxAfH6L7;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797547758;
	b=7RWFMz12rCFboi65qVrzcnRLyIwXpvJEiu7+u9i9i9sKbUyJVEEa8kRfDZoR75i/PaGde0
	Uiz2DYKsJp7QmAVj3HWkDt1ByVnthPy4w3epNgDs90uUEIAfSCd+gRp/q8/3h/ZP8VIlnt
	Jwhw1u+aP59pa3lwRQvHg2yu+RHRAvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797547758;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l6PPklpjxFI0yBYboIUrkYdsHyK7l6IyS3v3be7B/MU=;
	b=aazOSO+iC7ijZGUWut40bnMn2kFXDJl3vkK1LM7JzgiP7T7DlkEMpP2PczP9n28Lrjhqiz
	J0qO5u1/sn/pNvSIbNw31dzm5jsW+N2FyYzRtTrO2VOLRen2k9/hGMkicJSSkdcGhsG/Z8
	wzDXzjhA2cyo5Hqa3YkUjIc0iFQZXJo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GxAfH6L7;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90049433A4;
	Thu, 17 Dec 2026 22:49:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792671F000D9;
	Thu, 17 Dec 2026 22:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547756;
	bh=l6PPklpjxFI0yBYboIUrkYdsHyK7l6IyS3v3be7B/MU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GxAfH6L7fnYXFQcRIXfzXOQ7jGIFjCbP7YHFQ1Qi3Vzm7D0c+aXd/mjZnsnub6B5T
	 1dHPt6OWM9M4Th4wtRtQ0TT7uWhbl5DxDtpw2GBZavyEm1xnpLuDxMcN+jGS1k/0hA
	 CTBF3dD9P7BAmVONc1jmMd9PzzsB0XGI6VjELXw1JRQBDFUiydBCQ99Mi0HXbN6RWD
	 5f7iMiYnNBCy99DKf3ggXcf37QB4IU75Qi0/5VgiuRB2tTFx+Xn/fTWYFOK1JW9OI1
	 WsZdao0um9xgn4PEKi4UDZz2w9+P2Mqgy1RhCBUxl9KnzZNF2N6+bLaws0K6aSJfYy
	 NNwIFuJD6m/hw==
Message-ID: <sashiko-outbox-276353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] mm/page_alloc: always clear kswapd hopeless when
 above wmark
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Stevens" <stevensd@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Michal
 Hocko" <mhocko@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>
In-Reply-To: <20261216-fix-kswapd-v2-4-0e72f8810727@google.com>
References: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
 <20261216-fix-kswapd-v2-4-0e72f8810727@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:49:15 +0000
X-Stat-Signature: q8dupzqgxpriibnffycp5hwchc1pd7m9
X-Rspam-User:
X-Rspamd-Queue-Id: 153EC16000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797547757-765242
X-HE-Meta: U2FsdGVkX1+GhBIlVFj53k1HbqKUrUHdeMSXsUf4PGERABbj0bCou6+EJcl+SKpFknhUj7Wz69Ky6sS/Swlhaxp71HW7y74pCUgZ5RgmQ0e5hZfH2/B8+xx3ZXBFB+6jVOaKBLbFmm1nd51EUdSndztSvPQmMmFBjKuF6kkyLg2r440avxlUpT+3mKZaumWegM3QwcIy72zdB6/ZbLhln+mmGPjztF2lmNLKVXaI69w6LRt+UZg50b6e4iCQTP5EJpfu7P4V7HNO4Nh79UVmjopfsm1qrIHtYx97jctNQA8B1YT7urmoFVVQgCrwSfKRbdw8nYtwePQa8wNcQqYGTgMn/kIOBoRMGEsCMa0dkY4Ig0+vPNFIIceQF/FUFxDtz0eOwrlN1/Zphkq4E7fuRkru0sejXUZmO3XrgSMdAKuk9oomVxhoHIm+vOdhSQCmkuMGihke22jc2IuO3/QcVUihO3PDU/w05s5kEGGNBD9ctEF7Adm5mc95b/jn4pVa3zIbdGPzroPhMNp31MhbK+opjBRDHJeDeJmFor8pl41ZWqjH1YNroJKdg+zmFiTsJJl7jaK6PVtNdx9/GycMP375q6SkDf/k2wOnKDaFj5mjVendOV2n5X9kNfpG0O9CrC9unhpClmKcn33wToBMmy5kLserqNMEwsueG5wlKyZjnWax6bWDWKWOvy0KAuCT9xVLmCLcKHBTFkgGgVpqRPtcfv2l+EX6szTdymiHMU8zToE1AAg4gX991YL4Ewice1ST7M5JkBoOfx0UD7CYkDqdWiDNrtMqGz+d+gRKmbbKlPIJxJZGxP4NvV2ViDpNDUDhnvPas/TLOlZ+nbG8GOBkc4O4wd3eoeb/v/m+yuc+u66a4W4j1xpaNq3fq2C+d89IUjeDlHCARaDATNqpShy8ESVsl7oXGFefzBgGqvbX/srn7rqkL+44DpwobVNkqkouy8ol7OBRSZxVpQF
 BSMqU63h
 sDGk6up+9n5lzG+6k2qxsNgLXal5iKQeOOpqJ6+ZDWAY0woQrcfrMTOYKOpk7qlcIdp89HQdaHD70FF6BDbzJmkUqR5X5ufmkUskYojgVcK9VsA/DZE+cdLzrcpRxntcqC+gDlUDHw9Tw/D2dzObsB9a4Ef4PZQDAC+8y+mNoRBS/Tp3OT96Br+Wo4z45Ah83m5CjgewAjzguL4XsIa23Un0NFNT5ioLC0gWjkL7YSqxTlUc7lEVD8T9cDYHeLNo3Wii2y/URQu1yp1FXY4hI5tvkOhLZHq0D/OL7DLILiKpiTRfwrrl80VemQM/S/W6vSmYx/T5xd4wSNaVu4SwDfMngsuCtMhSkPoEhXYQFJt0j1wiuhAPUJFeIsuzj4x0vVQJYy1FnJzkNakHOWVSiCEroITzcSUVRgyMpANCR+ZQYtawiPisaaSkXnNuiysdr5wLY+VUwwQ4b7Qz24etXhlu3RK6O3w4/3zlgTY9Iba6DY24TAMxSkSwDjei1Tvw/OS3MVSyGV8iw5ekzAKu3hqLZicH7+dJ+aEvxbtApKukfvCOa6u9CZPKIViGYh23CdAVzQc3dDhZJytH077CmF/vwsMq82AEHNpjE6avCohKVqtsZZ/bwulLZxJmRlWpu8SVfES5vfaN6tSjhZxPqWPxoXr6MhKz7GE3ZCNcTMZQWTFBonjg2Y64vwp6jzgdgowf5B+Sc+f52yeSiqLNiHlJOdPgVQqNR6i88B10691aY8WqjjstBrhejpbOs+vrqBajEW8/5BUPkCnnrGIpEvGSmy64g8zUTM2aKdAJBr2JD7ki2hBYAq9rOilS/HSEweo+H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: free_one_page() bypasses hopeless reset, breaking
  CONFIG_SMP=3Dn and non-PCP frees
--

commit d8d96b454067b985306ab9a891b102e9e284321d
Author: David Stevens <stevensd@google.com>

mm/page_alloc: always clear kswapd hopeless when above wmark

This commit removes the num_node_state(N_MEMORY) > 1 guard in
free_frozen_page_commit() so that kswapd hopeless state is also cleared
on single-node systems when freeing pages brings a zone above the high
watermark.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..f4f6658d4e67a 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2938,14 +2938,11 @@ static bool free_frozen_page_commit(struct zone *=
zone,
>  		clear_bit(ZONE_BELOW_HIGH, &zone->flags);
> =20
>  		/*
> -		 * Assume that memory pressure on this node is gone and may be
> -		 * in a reclaimable state. If a memory fallback node exists,
> -		 * direct reclaim may not have been triggered, causing a
> -		 * 'hopeless node' to stay in that state for a while.  Let
> -		 * kswapd work again by resetting kswapd_failures.
> +		 * Assume that memory pressure is gone and this node may be in
> +		 * a reclaimable state. Let kswapd start the next time we fall
> +		 * below the low wmark by resetting kswapd_failures.
>  		 */
> -		if (kswapd_test_hopeless(pgdat) &&
> -		    num_node_state(N_MEMORY) > 1)
> +		if (kswapd_test_hopeless(pgdat))
>  			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
>  	}
>  	return ret;

[Severity: Low]
Can freeing memory above the high watermark still fail to clear kswapd
hopeless state when pages go through free_one_page()?

On CONFIG_SMP=3Dn, pcp_spin_trylock() always returns NULL, so
__free_frozen_pages() and free_unref_folios() fall back to free_one_page()
and never reach free_frozen_page_commit().  On SMP, !pcp_allowed_order()
frees also go directly to free_one_page().

Because free_one_page() never clears ZONE_BELOW_HIGH or calls
kswapd_clear_hopeless(), kswapd remains disabled on CONFIG_SMP=3Dn (and on
SMP until a pcp bulk drain occurs) until free pages fall to the min
watermark and direct reclaim succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fix-kswapd=
-v2-0-0e72f8810727@google.com?part=3D4

