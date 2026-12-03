Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65120606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv1Hx1bW
Received: by kanga.kvack.org (Postfix)
	id B25FA6B05B2; Thu,  3 Dec 2026 17:39:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAF9C6B05B3; Thu,  3 Dec 2026 17:39:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 977F96B05B4; Thu,  3 Dec 2026 17:39:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6CFCF6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:39:18 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 05B3F1A01D4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:39:18 +0000 (UTC)
X-FDA: 85504139196.07.7872B8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6BA3120007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:39:16 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cv1Hx1bW;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796337556;
	b=gq4OILqwAY4hHsACcxgpWleLGDiZ7fO0vFgNn5W6l8AoENULXzPdMzLk3B2pW0w/EybQgi
	9zXzcx2hHD9GA21Xd2uLCL/NwsIqssTbOpzNtGaP0arauGgiee+xCyk6yFq7GD+poRy+w3
	aMA+wZgvJe8JMJJetaqd0CJBRuvcpVM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796337556;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aQkDhEcCCHBrzfkFPOgwTBX66TQYhJMKweCH7yr+cxs=;
	b=DdVTojFe8vN3ZLRb6NI2XzGxPyM8oJrKh3Vo/Z6TgEfDY/PKPyLqKQkqVMszcgnGkri6N0
	LCERkM1zkkEAeCzOij/BhTpHjuEPHbF/4IG667ZQniAOv74h4z/YwkREoXJuMoH6cWC3OU
	2KGCW9KVhInDJjqElBlKcrBkXSCLgjE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cv1Hx1bW;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D31A660E23;
	Thu,  3 Dec 2026 22:39:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8991F000CE;
	Thu,  3 Dec 2026 22:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337555;
	bh=aQkDhEcCCHBrzfkFPOgwTBX66TQYhJMKweCH7yr+cxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cv1Hx1bWJn88OvCSKPzsFjg77MEd+eaFgA8G/QgeaSfpAxrHNOPEMSwDfOpRCb7n0
	 XbecIk4E255ty9KKvP5GYngyPNGNWoRPT0b/4ue9YaJP+q1fYr1GgHynJ516s//LAA
	 nMwpD2d7SzmKF/CI+Zk+XcwW80bLY0SLDYETWsJltu8pKoNgSoe1WiwvWd/daXhNc8
	 XTMR9q4od8pH5NleGqujHC0kG/xYnmj/wRvpTCAYUXXZypyyJOPW6UF0jTVhQlnv0j
	 CyngSvAtwYDJeYmJZcv3OjL31+bGTaIBXDKRjAMNJ+Wf0gBLOJSC8IC9tn1dmpNo6+
	 2059J2EqBhRRw==
Message-ID: <sashiko-outbox-248752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 19/19] mm/mglru: make folio_inc_lru_refs lruvec
 lockless
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:39:12 +0000
X-Stat-Signature: 1z5aewtwb7xpn7osoqrfh9cw6ejwcm3q
X-Rspam-User:
X-Rspamd-Queue-Id: 6BA3120007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796337556-635321
X-HE-Meta: U2FsdGVkX1+8NYEuFCuEhnEoJdb8aS2+utUJGwloLJhqe2HqChZdHYANxSK8UD9NAqKdH5yKRDwXbwyqMc8HJprqLmLOBKiEkQ5sZxgGcZCkuWh9OBuIR6yKDnO/reB0YvjDmLKixtOJrAq2PD3ctgQsLBG3ur4Pv8M4/YxEOwI+Da7GO0pbtq7fjXV+aQH3BR2UjMVMiAv+C9tQGjmHYLQUrve8LTuHJXYL+9SaEhfGiHCJKMgRndzvSl37t+fWMFKoDTZHoGUf2VAYXbA5VUg5Z2yiE8VY5SQVX/YjtPdMfjyYH9wxIJ/x/GTVCaDeW/u991Yv5MsB2Jx162wiXuP4vy4uxq0Yag6iklh/9hvTx75bqQ22ZI9C7cwLBkmtOEQcU/xkRuc9hAAz/q4OKdicI3XDNKEDjgX4j3X6fXibtCmQXsNLMK7jkdI+YH25UgPRV9SUoEmjlD8YshNFDhj8ePvTJ1AjJC8L2Oazt1fpNssF2NAWcgWUrx/JbJnfMtzNpokwzgP0xBTgpVgK8Da+1iLPLtGwWcmjeuPqRwsMo3HoqfpKRj/j8NPJTtwL0AkPpwpa2cnVfByTixS9KqVljS1oocrQg2JhPWHWcu/lJemMrNiZXOEb28dkGdYnFTIpq2WnsRjuTeiQR/bjr+1rkC/L6iI0YXU/s1JP4iOtLs4bF+AyNuNp8Vtmb4HwiJaQsuUcTNThwHFH67bKwQfQai+bxATetdWxIRCMOxoAwokx7eC/Lzxz0CObjlAhTJVarhUUYP3UDjhMinSftxNMtLstJvXmGyJYRXlynm6vLN28kYOIpesLoepvgfKqSoKPgLHCuFnQDSdylGkTmKx3McTKS66wl//4QQtFndyF/mzgpBrNnbIKjzH059Up/E+5SBvREKBMRQcSaHfPYNQ5mKtxvoIPMih3UIpI7DlHsL2b+ELKkiyBDYBbj2oHRAre7zqcM9al9vW3dKg
 Znt2qata
 qRh2drK4RPLQH08Iyabc6K4zBVZY88klzq7PiBofPXyZW0rFHNJNyeRQpwYE4MxOqODhDdPTQ7D3nku0wH+j6LqvdZ8rroxQiDU3byDjKeRUCvJF1ekKCXGv69vVFg5K01LS1SqPl9+XyhNSRa36a8qjUiWcfxsbzUm5gy/Wy4uDgHmQ4TSiPo/hcEhU2LlQnlWFoIVQO4ppB4IIWj2uVIYyl0P5IVXo+/m4jPag1rqC6hh/keK9fqQ6H9Kv2FvP6AGQKSemWUk7qazK5wQmnmAYE7hXZuHlZUxFagc9nl9nphlAtldRxfQ/HMhCT8eA7+FkoTWCArfSb4bhauGzUmH+wJdB1Ys2LMwcAHLHofwUZP1Lw7MYVEsrtDQfREZUMUXiRb9c9sLA3TFi9MVdIiElugVzNTayvn/K6gNQn4z2CKeDWaFsqrCN4EZUUv5kCzLKLYS0gqWTorVZAMfdu+IN+b/0HL2QgEHNxiE0/MNn9RekxpqaAQXGikbVQQKEYJV6XYTxBUByM/gtOSNZ9mQwrFkgPtvqv4NMAwB7yPhbcdRlLdoT89dWcJ54+7Zpj9um2Sh/un+haY5SyyF0Mnu9KWiCyh5BC3W1GtrjLwtMKCZu8UmdzKOhmBbG9ZocOrVqM6/SWqmTHyu1MNDr6sAh0EhpKZMzLWzgemTkcCaafVVCOFvVJSDMmNyjS+AIGx6nZyX/ec05trLCHdHtbYi+IQnkaHpkQqREv9Khq3K06+74o+DWJoYTgeAKqwQyekgPXOF+MMOCh3VLjk7MB75eov1CyY+B8BC0Pc2MOglrMFZckRCCz0ciLlWcpN32FRBf7Y4Bxr8GY42e10qGJIyj2spTQELuwn7TDiZGkUuPYQrOWIXnNNUw8SOH92qfSXdgry2OuSaNSu/AEt27NVtFvD295hI0bxGoOQyZRfRtWxoNL2e13WI8sJ/SWJRUvfJBbJhThPfPmzxbv3roX+oA3zv/N
 oIp4vR7+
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
- [Medium] mm/mglru: unnecessary lruvec/RCU work on first read in
  folio_inc_lru_refs()
--

commit 7de20732c529ae133ce4e3d556fee78af099121c
Author: Kairui Song <kasong@tencent.com>

mm/mglru: make folio_inc_lru_refs lruvec lockless

This commit drops lruvec->lru_lock from folio_inc_lru_refs(), using RCU
via folio_lruvec_live_get()/folio_lruvec_live_put() and lockless LRU
size updates, and retries with LRU_REF_FORCE if concurrent aging moves
max_seq.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index f30c80c738ca3..8d365f80f43ea 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -876,38 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsign=
ed int flags)
>  	long nr_pages =3D folio_nr_pages(folio);
>  	struct lru_gen_folio *lrugen;
>  	struct lruvec *lruvec =3D NULL;
> +	bool aged =3D false;
> =20
> +retry:
>  	old_flags =3D READ_ONCE(*folio_flags(folio, 0));
>  	do {
>  		new_flags =3D old_flags;
>  		old_gen =3D lru_get_gen_flags(old_flags);
>  		old_refs =3D lru_get_refs_flags(old_flags);
> -		file =3D folio_flags_is_file_lru(&old_flags);
>  		refs =3D old_refs + 1;
>  		gen =3D old_gen;
> +		file =3D folio_flags_is_file_lru(&old_flags);
>  		if (old_gen < 0)
>  			goto out;
> -		/*
> -		 * Lock the lruvec if the folio is on-list. We are already
> -		 * doing lazy promotion so in theory we don't need this,
> -		 * but for now, concurrent aging would still corrupt the
> -		 * size counters.  This is a temporary limitation and
> -		 * will be lifted very soon, so the lock here is not a
> -		 * performance concern.
> -		 */
>  		if (!lruvec) {
>  			lruvec =3D folio_lruvec_live_get(folio);
> -			spin_lock_irq(&lruvec->lru_lock);
>  			lrugen =3D &lruvec->lrugen;
>  		}
> +		/*
> +		 * Read the flags before max_seq, paired with the store of a
> +		 * gen, which samples max_seq first.
> +		 */
> +		smp_rmb();
>  		max_seq =3D READ_ONCE(lrugen->max_seq);

[Severity: Medium]
Can folio_inc_lru_refs() skip the lruvec lookup, smp_rmb(), and max_seq
read when !flags && !old_refs?

On every first-access streaming read, filemap_read() ->
folio_mark_accessed() calls folio_inc_lru_refs(folio, 0) with
old_refs =3D=3D 0.  Since refs becomes 1, neither gen nor active/inactive
accounting can change, regressing the old lru_gen_inc_refs() fast path.

In the else-if branch below, lru_gen_is_old(lruvec, file, old_gen) is
also evaluated before lru_refs_is_workingset(refs), forcing a
READ_ONCE(lruvec->lrugen.min_seq[file]) load even when refs =3D=3D 1.

Jumping to out when old_gen < 0 || (!flags && !old_refs) and checking
lru_refs_is_workingset(refs) before lru_gen_is_old() avoids this
hot-path overhead while remaining safe if try_cmpxchg() retries with a
newer old_refs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D19

