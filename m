Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53A86606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlKfh3ah
Received: by kanga.kvack.org (Postfix)
	id 80E036B05B1; Mon, 21 Dec 2026 01:03:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76FAB6B05B2; Mon, 21 Dec 2026 01:03:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65DBE6B05B3; Mon, 21 Dec 2026 01:03:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 428FE6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:03:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9BB77C1442
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:03:43 +0000 (UTC)
X-FDA: 85566948726.25.5C2BD62
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 06360A0007
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:03:41 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jlKfh3ah;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797833022;
	b=wwqhtVmwuJfVEBXcUezYUdwxpK40rVoBaRw795S4GAXHCHUQQxYVQVk1o2mC6i+1tY3N4E
	OOa1isVec8NnjOnCA2I5cUNUlglbF26IWnZja6U6AMcmik5lpKVh1NiNuEtzhvppgXRa0o
	rwAIFsMC427vpunCXCld8d37Ak9EDuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797833022;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+fvzvwwK4QtqimUZ7IcfxKsAc/ZxO/JEELyFmwf5U3I=;
	b=deRZyzu7gNpp3iYsHBfS4Ghq6I1fW1ZSnEec0AcLCl4+ERYbgeoBNFHLtbToK13i1O4U3N
	THfxmB2aYFaxk0jkqRjkKJoX+2sRIjeoP3NluIg9N7lQodzhOeFW9NdUT7PSewxSZNK/3T
	J8lv7IfspoQLz5C4DQOCKBha4zaHxh0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jlKfh3ah;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06343403B0;
	Mon, 21 Dec 2026 06:03:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49DB91F000D9;
	Mon, 21 Dec 2026 06:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833020;
	bh=+fvzvwwK4QtqimUZ7IcfxKsAc/ZxO/JEELyFmwf5U3I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlKfh3ah5sEAtiwSLYpUr5unOIPLXpIUjF6qUkBjKsxzNxNwRrR9iHpP17UX2iptu
	 zEL3Nwk0PXYVlwUG4Cq0E0Kau4cXmz7dKf/wZ4gdgpcSCVAnRIiW5Z+J53xhaonCO3
	 ik8Bw684VwzXhQA6n8TSnjubdB0shLH+vNvG4cJzUaR9Ko/Jdv0vVcV6RVz/tG7MzN
	 HU/83GKL5jbQWM8LH/YS1Jd1ugAgYlPF9Pd6EA/IlBxDmdvkxfI8TW9PtMHg2JhY6+
	 WjmdbbUrammjpIzCSLFUHaSb3IJnT/dyKt5kYJ86YT5w7QWbu1QCPNyHydYQDJg7GH
	 +K1HhaVtMhs/g==
Message-ID: <sashiko-outbox-280998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/6] mm/mglru: simplify folio updates in
 lru_gen_look_around()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, akpm@linux-foundation.org, linux-mm@kvack.org
Cc: kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, hanchuanhua802@gmail.com
In-Reply-To: <20261220060245.11903-3-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-3-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:03:39 +0000
X-Stat-Signature: toedwzfhkiip7erukqqm34wgo9hau9e3
X-Rspam-User:
X-Rspamd-Queue-Id: 06360A0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797833021-31666
X-HE-Meta: U2FsdGVkX18ycDaM8YXdx+B7BlpvYnibYRwLl+p0Yo9DRdkWwaW/Ve0/Cw9D9WWa7w1xLon2/nzEHeUKUFxeYtq3SP2Hqm3q4Kgb3vfZVqF0/hu4tg/p6Gk5NpQ48EJZyKTE180PEIBFSB9ASO5i+qNoshkV++DTPzeZc4rXTFobmuxrga4iL6Idj06kgW7lldfnUajys9QnKgqrxV7pJR9KiUQ1MBq5kCyeB8/ff/R6mkutAouRS+M26l1WCYrRCYvGauCBMAxV/vFp4/9kL4hdk0IuXDsXWlDwoMvHKgpRRh8Z7Z8QhDZkSeyLDiQDzWbzxPCuzKot4/MKCHPkTjCoxAVmuaOGC835t8D6UOaX0KEh0/61sycQCFLdz8f+8o840tpDnzn+j8uN9n5Gse3Ww0x3hi4Mt06ceysEiaKS075F0tt/G0SHY3kpUwbkHT9lzn2UdH3fy8Hugpmd8JXKzQS6hC+7b6hciADOeE3X9ZKQtDarpRm/6tzLpnSGf2TfkRDBcPQe4OWLBw09+ZhnofiVNqlZFnxHabEtnv3jeyjD3szg+8GsECYhBv9te0RC4/5PhdZIzGMB1w4HSJFZ+VYJrHoWsQmQaWU3yO4tph5h0486pm0uS1vkqeDccFFjtBgTdNIDb5vBXNkf7EVlFOaIdI6URWHTEs4LnAyrl4khsUisz70O0TfaWyBALH5dkL8bdWBgEzYrR+/MpdG4xbMxTmynxeLlYYL2VDKrAPvE6JeTeoaBin5guoZyfBxb5ga9oWIAnjqtgAu5RGW8Hctvxs3o+BnPk2F5v2Rop7GQPcvJFsnSXbE50Uht4yaNW2PQdPptINL9yeX/nWkihvTKLA4wmVNA28yvIKXIaGmt6qq4bPRNeVlbMj7ps3k8mGX9dZs9GRyxKmyJAegcQnJOaBQG4K9wbvjNHOfNIxg88+upRb5Zhi9edh9z2nZWXOPYX+WXWT0c+GV
 nPWUHhfG
 I3JsgLtInMiAIrxtpM97TaoVGMTVhZUn1NGFUNULZn9Tl04/lbeH2vbTBeXc6WJijdNF0rnXahlBN5boTaqQTaofe8pLmMaIejdtwsJczd+s1hP+wFi0yv0oG1XwDVAj1KkIL2JJQsWbru0fRHpRzSHU/+ko/ZKI8tnaJ2foALOL6JFAYjziYE7jHv1yR/0zskvCdFlbLfWXDbJcixpQJ8+GAbk0Ct5c3kvsjqTXO7YwJr6KmwntfkvF7r/Y9l5KLL6wZ60cqejxDR+r/iDYNKSVNpjfh96au6M8b2sp1lycEOA3192zJXFUEOb8eI/5zLdi4Sj11OrdukSKHx9SS5i6IDD2u87hTkqaLFyLNw3l/bI6YRtFVS47YnPtH6IkhemYuhsSqrYXMaPEb8QQh7ei4CTVhmCcOKdhMecFYdXYoQyHea2Sua3CpcrS5fZW+cTxOr4X98AHf/bCmAEUa7zLVsygRAQJXyBqzSkDWArBXgmcF9suR5fr7NW4CgFpWP94tCtpWDb5eFkE6Eh6e0U9/rAV6xqTDGA0L7LbStYMFRIh3Ov+etMNWj5XIt2rQ6wiRZUdJaO5Oy13AIJ1iRnXHQf7gybRXUe9B+dguFRZqDNCxPguAZSTdt63AQ3DWaSOBYOdgfVjzVPwJ6sHeQ2z6M2j24hM6O3XHG/pTjbclPYD4577mKIMW+Tu1Ub4EqIZaFytL09YEzxejW/Xv6sjm+o9wodc7ZP3tK+PO/qjEaB2By+TXzyABC8EpinI6cK/zj3ibW0oVxm5H6vY/J0AqGge3tfdPWIYwZP/hsp7DNxz6zIzhjPokVXN8L7qMkrs3y8cdl7lkZZkYc4jnFhmj4dtohHkMQN+49X4UG6pw+po=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: premature promotion and extra PTL updates in
  lru_gen_look_around()
--

commit 7b8f09e2a41c33ce5bbd489700b7ac31ca0517c4
Author: Barry Song (Xiaomi) <baohua@kernel.org>

mm/mglru: simplify folio updates in lru_gen_look_around()

This commit removes the last-folio tracking and dirty-state aggregation in
lru_gen_look_around(), calling walk_update_folio() directly after each PTE
batch.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 6ca4ce3d79805..2e04d6587df32 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -4662,21 +4660,11 @@ bool lru_gen_look_around(struct page_vma_mapped_w=
alk *pvmw, unsigned int nr)
>  		if (!test_and_clear_young_ptes_notify(vma, addr, pte, nr))
>  			continue;
> =20
> -		if (last !=3D folio) {
> -			walk_update_folio(walk, vma, lruvec, last, dirty);
> -
> -			last =3D folio;
> -			dirty =3D false;
> -		}
> -
> -		if (pte_dirty(ptent))
> -			dirty =3D true;
> +		walk_update_folio(walk, vma, lruvec, folio, pte_dirty(ptent));
> =20
>  		young +=3D nr;
>  	}

[Severity: Medium]
Can removing last-folio coalescing prematurely promote single-use folios
and add redundant updates under pvmw->ptl?

folio_pte_batch_flags() still splits contiguous mappings of a large folio
across arm64 PTE_CONT boundaries (because __pte_batch_clear_ignored() does
not clear PTE_CONT) and does not run for consecutive order-0 KSM PTEs.
Previously, last coalesced those hits into one walk_update_folio() call.

Now each batch calls walk_update_folio() -> folio_inc_lru_refs_walk() (or
folio_inc_lru_refs() when walk is NULL), incrementing refs each time.  Two
split batches promote a single-use folio straight to max_gen.

This reintroduces the overprotection that commit a52dcec56c5b ("mm/mglru:
fix PTE-mapped large folios") fixed, and repeats atomic folio->flags
updates (and lruvec lookups when walk is NULL) under pvmw->ptl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220060245.1190=
3-1-baohua@kernel.org?part=3D2

