Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2719606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccfVEDSR
Received: by kanga.kvack.org (Postfix)
	id 0D1646B00EF; Sun,  6 Dec 2026 03:35:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A9756B05B1; Sun,  6 Dec 2026 03:35:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F28ED6B05B2; Sun,  6 Dec 2026 03:35:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D02F86B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:35:30 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 68CF11203B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:35:30 +0000 (UTC)
X-FDA: 85512899220.04.4AE2BF2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id BCB7EC0005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:35:28 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ccfVEDSR;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546128;
	b=RrsitV05Cc3BPRNNCAh+5PrqeOg5QPBsWDGagt2mQfAH+fYqhcfp3125Dzqa4PFaHPPr9n
	CBx+M6pRTC4q3/oM0R0RWb1XpDjv1iCFyK2uSaWIVP5wE5BGkxXY3m6Ye0iV3LA5nZqJkw
	at70zdYvY3qCQEsTPR5tC7lXPOG/p1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546128;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pgFjNAsEQMhb1pYpq2pTzP+sw6d8JECIQPmrafswy2Y=;
	b=IaTYojvlNdnQAB8t55NEOm/UaQYGb2tgaezHkzK+GPVqQYWc2CmnWeB2r7UrV4s8PmIvZd
	F6W1Zoe7sr3A8s/xViXMEMM+W++jJFF/LC+ruhilqDg+DrGfWkQkRyYq0CoVAuJf6wHRbA
	F+fppeu+3TOV07V0wGH+FFri+2qHeak=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ccfVEDSR;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2AB5561153;
	Sun,  6 Dec 2026 08:35:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A4F1F0092B;
	Sun,  6 Dec 2026 08:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796546127;
	bh=pgFjNAsEQMhb1pYpq2pTzP+sw6d8JECIQPmrafswy2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ccfVEDSR3HO+zKTzMxH4y+xcUvtFj9Tx4T933GpUah5rOfyfZHe5hKCk3+xbTqxe+
	 Pyv5wt5vdwlte6COPcMARJQ9vXH+EOaEZ9JYN5ooi7EANOiCim1wXLb6paywwCt3UZ
	 /BtwvPYNLf/l6bdaLWpZ6iMYS47t0PLB9bYXZO6sUKZOi9n2tGWqv49xr7H6gFgzLw
	 OX5ZqoDLA1wOZtAtU/K8uuwgkW1E8C1L29pEDr10+Z+i7pjIN9Cu+AEzyeWTHViVVz
	 aRSPjW+PNxLMG4vdgw/26OtsNK/gK1cDKorw07I7TtM2zNiSVH/Ptgb6SulG4fYXdh
	 02wiaM/QzeuHQ==
Message-ID: <sashiko-outbox-252286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org, "Huacai Chen" <chenhuacai@kernel.org>
In-Reply-To: <20261206081324.8274-2-songmuchun@bytedance.com>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
 <20261206081324.8274-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:35:26 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BCB7EC0005
X-Rspam-User:
X-Stat-Signature: z5yb4b8ki4rkgwnuk5jcgkzizg14ywni
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796546128-127104
X-HE-Meta: U2FsdGVkX1+YYUmnkKlPAvN3myrC2+02yJjaJgluGaeri1/Bbi+AaAV5MxiYn3afTDLgn6c4bB0aIwNkUyJQfh3XzPHTATqPSzI6H/n0zbsyhh9KE6c17A8bofEmSNc3zYKbzV7EPhKP5aqtzs2l0AGEl+BgJ3fj0DMd2wj9occLHudI2v/kRNdOyTWhy6hNiSbqoOCCa8wgJabFPmOe7lecu1aZnROlfFoQ9KNvFUAwPLUZyO0jPmifXNiEaygpnipXbylqVDS1/L1c9prvK86DthxauGxN9b6PyUu0O/rFQi5YZLP7/2nm3XqGVr2XkwB5d1ECdr1QXKwVj/a5NNNrkn5y2JzEa3SnzyLiAYRYKBYMLizP0Yzg0CEClQEE/jJDMR5p3v7UcCkBUKUmSkGJg37qokznCnsadQ57KHLsFqkOUMdsEcIQUx+Xe3n6rsUcij2+Kw7gCc2yOh8CkJwhAB8RY+9oBKfuGlByXX1YzaD90Ba40zJpNDcuQMASbB+2KQJw8XdytPXZsMvOoIvBGOzLIypRcMbRvS/i74QAlQ915HukJGaQRnNPseHIrEy5GaMNxbyUfy3NldWxPHDvWOGgNYhmCIAAzjOyBO72XMGZoJSrCPQcCm6Uk+H30nJCYua9SCzU345CVnXiPZL8XPz/E82UQal5r/glYIdyGX8KNrudD0tLY23m/T2t83QV34/FM2nUqWvnvNCC70B0Vr4r2pHFIkLec1W1Z9DXdcXGEF9wO5bNy+82A8v2N79ejLA0/DmmaiXhXToMIapclzROMZ2wQHur3ieohXD+5mvsr4SZSgOo3wIhDXPrk7hgeFZbRhjS2Nq+7agWL/dbaxZvEedEQleTGfMz6d1/anZfltDTJDRXRxKTrjD6xVtjz68ZBoH2Irly71mei9vnSY0fDstXQnNxeEd25rQelmmnUHFvS0fUTA4O09MhAia0AhvYZhP+e6fDuts
 yDQM3RG6
 DjqWS1bVF3VgRLqSAiQKVVh28RFLd2+LyTW538f3vm6Xx7rgjYILvFNweX4NvJ6A7bMbRPh3PoOKO0isg/+U5RqUSXysxi4aqFIrbKYFBQm3zWeTV6JlmqjrfXafGwc3dmjzIBPgJYnTe1eL92rQ8qoVLsFHGVtffdnfyFc5H4B1lx3eubqcsKCaLfyRJhLXjxINaiYaQX75MEuRP67mL3iiXLe7pt1a4rvQAjdwZIjv9XdcsnsArEGyXOWWqDkJvgBGRbu0iRkZuRRrythFXvhTh7FCW74EO7D1RjeSBNaftlhgaMqUtYOO8FZh4a+qurXz1fMsf6+yKpG4IHbbKjtMtNJ6kgDeoLZGZFuNHgeS0w2oCFI8SV6m4/yG7Rjk6zpIULbqBI4VzDglFwjZPKq+9HZnZygitpWoJn5VOhlm4exJmztzXqCV9tc3skv1LJltZaDCNhLsfoSkKR4JziHRcGG2pL57uuHBsrTzyBd0BclOYIDOBmOqtHiC0C6c87ZcjhxqB22Khg8g65+r9jrx8BFIjExE9U+VDPwfGkow1pDwY8jjDo9xJdFS7N7LKl0QQUVb8gOjrD5dYfdyLPH5teRDJy7MfR9WVRyL/WVHo7ZVeVCbV3GxDHg/npwC+JVm5y4G+hhyzPMU/4CivCN9aU0y6CDEK1lk+w5Yy51iKimW8JZlmW4bQA1K76keYW2Crb23EcwkYyFIxtA/RpZw2Zrf/ol/ZHZYiHvcojikpOGf3o8hPyjClfdf0T5iKn1zALj0uKZ+lkWivlIWTcMVcP4U51omlboBxgVDE2fwZGafoANnr/ySLA6nNTJCB2Jvf8z9DoQmaDN+g/Hd6OZOuox8/lq4fSmlSKHg4kb6IbysjVdi4HiYZ4YeMrVr3iyB5P8AyRqj39T30z7WM1SM3THHf6ZAGfH8yS/eIfoBOCq6EuHvGSDGZJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: unused vmemmap-optimization.h include remains in
  arch/riscv/mm/init.c
--

commit 777766be15729c82e8bc1a4cd01cf53ddb061517
Author: Muchun Song <muchun.song@linux.dev>

mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h

This commit moves MAX_FOLIO_VMEMMAP_ALIGN from vmemmap-optimization.h to
mmzone.h, gates it on compound_info_has_mask(), and drops the
vmemmap-optimization.h include from arch/loongarch/include/asm/pgtable.h.

> diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/includ=
e/asm/pgtable.h
> index f876031351319..cf29a4c8ac593 100644
> --- a/arch/loongarch/include/asm/pgtable.h
> +++ b/arch/loongarch/include/asm/pgtable.h
> @@ -72,7 +72,6 @@
> =20
>  #include <linux/mm_types.h>
>  #include <linux/mmzone.h>
> -#include <linux/vmemmap-optimization.h>
>  #include <asm/fixmap.h>
>  #include <asm/sparsemem.h>

[Severity: Low]
Should #include <linux/vmemmap-optimization.h> also be dropped from
arch/riscv/mm/init.c?

Commit d3a699634c2a ("mm/sparse-vmemmap: move vmemmap optimization helpers
to a public header") added it solely for MAX_FOLIO_VMEMMAP_ALIGN in
VMEMMAP_ADDR_ALIGN.  No other symbol from vmemmap-optimization.h is used
there, and linux/mmzone.h is already included via linux/mm.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206081324.8274=
-1-songmuchun@bytedance.com?part=3D1

