Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89D3E606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 18:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQ0gCarJ
Received: by kanga.kvack.org (Postfix)
	id B36AA6B00EF; Sun, 13 Dec 2026 13:55:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE7706B05B1; Sun, 13 Dec 2026 13:55:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FDF76B05B2; Sun, 13 Dec 2026 13:55:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7D81D6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:55:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE038160151
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:55:27 +0000 (UTC)
X-FDA: 85539863094.20.454AEF6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5706D40006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:55:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JQ0gCarJ;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797188126;
	b=D9jSrxnxr1asDrbcnKtyU4SCdzgwZhqwKV1XCaeYbchwuLey7xg5wLDnQCD1FWg0JL8Cx3
	VxEkdOtuWAqssELAT0rtUJEs6oGywnbeI6Xr8J9gWmNUSG1SBKRg3ElkT0wNM8RbItj/Is
	sxbWEFEq50U/ZXZSUQMazkIT8fUMgqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797188126;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c3HpoFy/AglQ/zkU0fRDwA9vWToNbbRKxTvSTKp6oqg=;
	b=oW8iDk2PKGMrlakHLJc9w9J1gYY/EDPDNoqjDhfv4WZ7DXVUsJg/T4UrYVRJS8FTrapfHp
	i4AW4tfbK3ggGF3lqnnt9yB/XBEZp1T054NbH9bQDe06+S1Z712enkL4JTtKzWIh0lzOI5
	WgZDCBzi2E0HcJ6GVq432dyU28vBjnA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JQ0gCarJ;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BC9144693;
	Sun, 13 Dec 2026 18:55:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2D11F01562;
	Sun, 13 Dec 2026 18:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188125;
	bh=c3HpoFy/AglQ/zkU0fRDwA9vWToNbbRKxTvSTKp6oqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQ0gCarJGJ3Z9i9y3pOhplPY9Mr0yU6hDcgd6f1XBT5dFtBgEu6xeieS/hIL1kbsL
	 cGgF3ltsYGIGHaVps1IgfOuw8K/ud1gDTa7Dxy5CgAa2NhMChkaSu9LbOewk1QH80m
	 AAs5gV0sTvXxL7b2scnPyHJFZ54lwLz84bXWZ3HkQKnzn2V/BcWo01gn6V9pj0mG+V
	 Q0Y6tjJn1NeCm5fp0EhGPcqYk7tf0byGx897HFSLcTOEYeqVjzYJOi5gRw4zKH+Vjk
	 3zLlqX7NF22mXJDhaYANjppbnB9z+/6HvZ80lOj97O3sGSVJvNLqtgcLTMCfVnVNeF
	 yxLN/mdMj4DsA==
Message-ID: <sashiko-outbox-267152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VWxhZHppc2xhdSBSZXpraSAoU29ueSk=?= <urezki@gmail.com>, linux-mm@kvack.org, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Baoquan He" <baoquan.he@linux.dev>, "David Hildenbrand" <david@kernel.org>
In-Reply-To: <20261213181635.2596444-1-urezki@gmail.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 18:55:24 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 5706D40006
X-Rspamd-Server: rspam03
X-Stat-Signature: 1m43e7pmpyohzg75hewp5xxezi64rizf
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797188126-506736
X-HE-Meta: U2FsdGVkX1/WsOUGXPBVDt7jI49WvtffooCFUKfloZmUqaQlFIBk6vkN4ht3TDVYBEuIVDVMkYhReRJqb+5d+EsGiv7xANiEbJtmOp6t6vzAAdxXQqP255lv24sRCU8x5BxASxr+e9pboGqtao9eji2LllNMSDba8McR6XT6yK3rqaLpbQ9y85zqupqTDkDok2S+mt2JLig5OLJTlJ6IDu91/fXrHibAeJwHCRzPlFqChVMhPIDUoeKVlBIXmCEGRJIVxy+8joI7S3ySzpt+s+ley0VD1MgOJzisT4287BwPhbcfkGIpvvWjmPv+2VZ7Fn9trHwuBRtF/okq7BQzJiMZG1bS5zE/ysbwwHCZRHOil6M3aQL2vPcocxy+2CwzcG3Jo0sf2hFx3Rqnss5qbNCEGOQr47aIJ/wnvvkH1Eiy0I6U4grl4x0N7nfkY06CTa5B0e4K0HMyl30bHoy9fGu6DlXdUR1nadluG/5OlyqmkYxXY6rBEFZIS/k8NPwdB2BNYVY2pA8+x8DBv4cVsrzdlHUxd9y3z6PrhhVr7GD5xu6PfR+RenRV3v4d8D3ovM4WsyMjAMdAa2hpx5J7+VekSHiJ0X4VtVJFgR6ygfc6ZZTeYo7PV/5sbbhTQ/1VN2NHlTKbeZXJdSDvBb9mf/EMUPsAQpn+4VcHntbBCqpO15Nak9HcIaY01nWRYgNj//3pzx/nD3NDoeZX3DA7Az167SwFLrG+Lh8a5ou+/FOt88W1vQA+hGAtEMRywyIYcitESCoHIjLHlJyerln3hFlZAVxSrfYPEH4565d/usRTy5MesjC7RxTKz8DunW5HxhAUS/FArPv8Eo+HFpeC/GZboZYdDd+2cZvYesNqlHyTC5ZMLTXAO2hlDj07h7XLsociASbum/saimwesrMp6WYaFmu70abHM2Jw6WbxwjrlHWNL8tWKEblvKZi2xew5L1qDC+rmP/+CNWXDKRI
 YJEsVeAt
 Ltmwck8A+/9D1GI+45Jpm2AVbO/Tm8Gz/gmEvipKrOXUyqy094MC6pt+/5BEXnNtJvmhq2pWjv1/TU11QzmjoBMA4uTSN0w1qMTy8mfzw9A30FdF+3hefpV6hzIvOHPiZ/CjCBAOS1ywJIvuGVx75f4QLzUjCw/wxstVFruSOVtXTSIj9q1RO/7+DEipBAz6ZZIWDKWp8T+QkzOKx5o3FauhMRn1JL/kl7uq1iGd8mY/fVbxTG3FVvPLseeONWLCTy1dABuhykXGP/JdSVsOEwUhNtcy3tB/octJmTPUifN7gHE3mUqQ/edWJPRUsZ0QfreHgiRUa83N6qJx9f4spPKN+CiMxMZpRhJngjgOIdvUrYCRZ+49xv2yRod1wbze5uRIL0vzJeXFru1+uODWPGt6rQOay9+1ENPznJQAgTqB/E4HTxOKPY2mDCjxbxguZZpFIrXo2uxFaYA2eC3NtmqfDB+Mm3z0uETDfTw7ZHcBXd+UCvr30JXhyxK6qk+/DWZVoHi7btyz2kAGrISViwQGDNM8BiogRQTnE4n69ClMfDE/pkn+ZuVoCMubfF8hvUsr5LwLGQv4+qQwv/rGwQCZAXp9DS7vu05OdoGKYpHR1ZL3btfr1Sav+A4AlfETcNK908ZLw10/K4bke1TYHhuNHO0zCgy085ygWu0yf5VJn+rDq5k1aMGxyat4aDgQp/yZg/DmiplyBoC6PJSBObg6I9GgWrnbgUeLUKzqJCnEAVhnGozRp5TJI7DgpWkaAIoCYJynqqCBidSJyqg2cj7BM6AOsCDx9HiBJMGhVlBEwbv37a5PxhY6kMxrsok+zvqUSQBbTVbf7g7naQv+FwMOtRLPQpsVbqfYa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: unconditional vunmap_range() on __GFP_NOFAIL retry causes
  TLB IPI storms
--

commit b9d1603083b337bbcc7556648ddc86e8b6a6847c
Author: Uladzislau Rezki (Sony) <urezki@gmail.com>

mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure

This commit adds a vunmap_range() call in __vmalloc_area_node() before
retrying __vmap_pages_range() on __GFP_NOFAIL allocations so partially
installed PTEs are cleared before the next attempt.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index ad519419664b4..03ebac479ce77 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct =
*area, gfp_t gfp_mask,
>  	do {
>  		ret =3D __vmap_pages_range(addr, addr + size, prot, area->pages,
>  				page_shift, nested_gfp);
> -		if (nofail && (ret < 0))
> +		if (nofail && (ret < 0)) {
> +			/* Remove PTEs before next repeat. */
> +			vunmap_range(addr, addr + size);
>  			schedule_timeout_uninterruptible(1);
> +		}
>  	} while (nofail && (ret < 0));

[Severity: Medium]
Can this unconditional vunmap_range() on every 1-jiffy retry cause TLB
shootdown IPI storms under memory pressure?

For GFP_NOFS | __GFP_NOFAIL or GFP_NOIO | __GFP_NOFAIL callers, page-table
allocations in __vmap_pages_range() can repeatedly return -ENOMEM while
reclaim is in progress, even before any PTE is installed.  vunmap_range()
still walks the full range and calls flush_tlb_kernel_range().

On x86 without INVLPGB, flush_tlb_kernel_range() sends a synchronous IPI to
all CPUs (escalating to kernel_tlb_flush_all() above 132 KiB) up to HZ times
per second per retrying task.  When mapping fails partway through a large
allocation, clearing all installed PTEs also forces every retry to redo the=
m.

Tracking mapping progress to resume from the failed address, or skipping
vunmap_range() when nothing was mapped and unmapping only the mapped prefix,
would avoid these TLB shootdowns and repeated rework.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213181635.2596=
444-1-urezki@gmail.com?part=3D1

