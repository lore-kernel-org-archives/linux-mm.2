Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A70FF606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEVXaAtn
Received: by kanga.kvack.org (Postfix)
	id 601946B05B0; Mon, 21 Dec 2026 21:17:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58B9C6B05B1; Mon, 21 Dec 2026 21:17:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4529F6B05B2; Mon, 21 Dec 2026 21:17:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BCD616B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:17:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 008214012A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:17:12 +0000 (UTC)
X-FDA: 85570006704.17.5DA706D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3D23820005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:17:11 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dEVXaAtn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797905831;
	b=77OaGxppW7igvU7QwwEGlldBxkPcqhQaIRovW73DAYY4PFPqjPm43vWhDMF/AhlLoSS+1v
	yuO7bAKVrlEA0QLtW7zl3uxhMBqjfR+uZgm6NUeTo4G3UGTlqg23vmAty2HNNWixY78vXC
	Y22JMETEr9LIsxEnGjMW2lm9iIpThp0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797905831;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zUjw/R3eRJrA32fgQzJ7rAj9d/H9uHrUfbsSh/0iQxg=;
	b=Oaq19J1hPf7c3ZJuzTqTE6ohuEwnGonhtkTaFGe9E1NEBdJg7+OHKjh1My4bKI33yDx4NM
	6mSg2OQyK2YbHPRNu99HMHbKzchbnxY+8t5adK/bdrcODOvfYKrJ42kKkTMgqKyEQ8EhJR
	biwWCjEHhKLQ//nhN2WdAbHbiEW9kA8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dEVXaAtn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 35CBE403AE;
	Tue, 22 Dec 2026 02:17:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37FD81F000DA;
	Tue, 22 Dec 2026 02:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905830;
	bh=zUjw/R3eRJrA32fgQzJ7rAj9d/H9uHrUfbsSh/0iQxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dEVXaAtntx44ZDkmIfzb8KTTz+y26jXCnmVg056uNY6IwHiL9Mdx48tFYDH3IhnRC
	 UkmBaSNMrg1DD+rC4fiydthte6mjHj/OCfm0PylSY3j8sn+oHXiDXjGLE5Ii64OaLr
	 mKHaDOK8Er+InHA6Lo4qV8sdIC6g8L23fH+gHwnnnVi6ihb2sq/nfhNBQjY7eBRCSG
	 iQntrE1g1EuLb5GF81lzhj+PqEFYgj29f/htpWxqkXU5Yxy5MnMAEm2kU+rEn2L1r9
	 h0+TZVZSHs1+W+kZ2Kc1UiNY4m5crryITqbsPKlGjTDHCROLtbglEDwHhPPI+IVltf
	 0taWggr/f2NRA==
Message-ID: <sashiko-outbox-283621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mm: remove folio_set_referenced() and
 __folio_set_referenced()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zicheng Wang" <wangzicheng@honor.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Hugh
 Dickins" <hughd@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Ji
 Zhang" <zhangji1@honor.com>, "Tao Wang" <tao.wangtao@honor.com>, "Kunli Lin" <linkunli@honor.com>, linux-mm@kvack.org
In-Reply-To: <20261221021644.2890982-3-wangzicheng@honor.com>
References: <20261221021644.2890982-1-wangzicheng@honor.com>
 <20261221021644.2890982-3-wangzicheng@honor.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 02:17:08 +0000
X-Rspamd-Queue-Id: 3D23820005
X-Stat-Signature: 9pgz34tznbsq9fcn1mix3yngj4k94oox
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797905831-824059
X-HE-Meta: U2FsdGVkX1/OyzwKHBD1YMRU9/cZD3BnviNKGTgjboFINaonYcF/Z35j8OShdJiWfyCfu3zgc98cxfTusEToAwl0JrnY8HXbrAf7oN6qeb2evG+R1eBkYdz2bKzt62G/w9XqmL3rkGukimpdjMdEpPW4A/0qpXbjomb07tVoqDnEVA2/n7mXQPRa0LE7PQpsgs/nMGrfLghlav7K+kSiSisdJziFkZ6gHUDEVXjFU1GfFNGGylftEJHoc/07LUhEF47B+9X7mMOsEZy08hOs+hcGG79C2dcvO4ohWJc8OFiU0TYTd7F1mG3LO9plLnxRFUZ2K9Lq6HpXNJusItoeN+uFuZWI2Zs0Ab1LugJ8yBDOJbK5ZJorbLeBz2D6JwI/fLoOuiHQaPerOJaXrCqF+2qXtPHrW73Spuj0WWg9WLt3aTFQwY73JD3qwuRt0NzFRfj5r4r7N/HyZyD+l5h0/AAgz0lH+GF3o3ipW9S1qfefy+rmxpMLt1YA0LnSyQ7BpLxGXpQGiITDS2qUb5kKogohVcNi/i2OZQ7ffbCnm7Lkj9YLBhaxQyRpY7LfpjcEBZOnNAyc+DMXPoOoNb00h3S5wj00W8fqRO/ePywmKIERuzD3x1SuR/DgWMVLk3FNHKG1o5D07yFZVZSiPLht2sYnDfvGq8bYKaPYfyr5mC/XEx1lTjHn5FyGgtHwRCgiRh1mUEaEhWzgJgX2rplbilRHzDcuIf0bYsVHtrToYQO+lKdx7zbThv6lMPon6ZC5oB2rSXuwNIFtYUYXQqlALRZYQ9jrioqltQNzLTlx9wtpOiw3tLaAejXFuCjq7qXrzCq+mYve/8e5H0TDt8EUVmHKrJDK9NSCQxRmkKTATHJwzE2Umv2x84EvoVByfTO8b7jcNfVlzqNa/X2azd7SiygluVzZiwUpTVzxSySdFpy+IWHq9WkSSSqh0aIZLmUgnw/1b+T8fbu/iYo3QNh
 h09oi9DB
 7wd+dfeizX1EALCNbx+s5uTiKFX8W5sNXwynhE0zMGu/7CvGgNYUDSQOkQU51lMWiw4vcZ31mlZUybtQVWmToiF2P1jpxpslH8q8LeIHso7SA2z3w+vv6dIhe6O++LyK/+y7XLshmzsVseB7PsoQb5Mnzen66/l183X//kovXIxpSxuIAepqrVIltK8Jaj7kU1UozqtLb2//ipJjZxl25Qh0uzMI4vSbmRZzFIo+wy/TpwbKlQeKspRfIkVEN2nJxOu2LauMsvRvcgBcXYBJcyJJDjFcU0BaMUivMwqUXZgdN3tDS41wAc0l3qrQpw3PrXMFZp6ESUlXO5oftTYNYdGe4ylix1sa7n21P0kT+JurexZlm+QHfuKwmy5/zhRvXKCrpD/bM4av3Nm/HTktnPKdkv88tXbjLTsXtJXCgRBqlOVe9QNM997VXLs6+Sm7wuSZJLrDlshn1RXV7DQQt1pJcBR0HujpEjU44omXfJDPrLTDvGBaZUkro8exGmkf4s2JRSgTezFEZ2uOuTlV0EJR7uRsthWLt5TeC92fa4j0IsDV5DpnvUS63XTdDA4ZWxmjegj8letlMad2aSmy0rhZqJ5j9+tLzggiNNIx3Zw7I/BMHp4Roc6n0bH3tx7cx5rNy4kjH8gE8XOQrhAT4Nc5x+2q6dHuP4NIMGJW0l5oPw79YlMmjIoDwG1TMMM6aQwsW65Av11ClqbyWtnajsrAKdTfPUPpMExeZuEqbNWuV5IatYkEA/IHhjbcytz/zc1aR5YHTVPmkJnlkOmOTRlGg2JDbFkmmf0qDztiDU3Y0gJjmL78Lrueg6TN+Fl5TTci0/BFagClY9lJsewgOICopxqNz1i6Bkx2A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: unnecessary atomic cmpxchg on new folios in
  __filemap_get_folio_mpol()
--

commit 90968fcc1cc33fc7ac54cb44a34f40f8e9466731
Author: Zicheng Wang <wangzicheng@honor.com>

mm: remove folio_set_referenced() and __folio_set_referenced()

This commit removes folio_set_referenced() and __folio_set_referenced(),
switching their remaining callers in __filemap_get_folio_mpol() and
folio_check_references() to folio_inc_lru_refs_fast().

> diff --git a/mm/filemap.c b/mm/filemap.c
> index b529d7511cbd1..3974708a4600f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2067,9 +2067,9 @@ struct folio *__filemap_get_folio_mpol(struct addre=
ss_space *mapping,
>  			if (!folio)
>  				continue;
> =20
> -			/* Init accessed so avoid atomic mark_page_accessed later */
> +			/* Init accessed so folio_mark_accessed() is not needed later */
>  			if (fgp_flags & FGP_ACCESSED)
> -				__folio_set_referenced(folio);
> +				folio_inc_lru_refs_fast(folio);
>  			if (fgp_flags & FGP_DONTCACHE)
>  				__folio_set_dropbehind(folio);

[Severity: Low]
Does this add an unnecessary atomic try_cmpxchg() loop on newly allocated
folios?

Here the folio was just returned by filemap_alloc_folio() and has not been
published to mapping->i_pages or any LRU list, so it is private with zero
generation and refs bits (just as __folio_set_dropbehind() below assumes).

Replacing __folio_set_referenced() with folio_inc_lru_refs_fast() adds a
full-barrier try_cmpxchg() and redundant checks to every new
FGP_CREAT | FGP_ACCESSED folio (for example via filemap_grab_folio()),
adding per-folio overhead on weakly ordered architectures like arm64.

A non-atomic initializer for new folios (asserting LRU_GEN_MASK and
LRU_REFS_FLAGS are zero under CONFIG_DEBUG_VM before setting PG_referenced)
would preserve the MGLRU invariant without the atomic overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221021644.2890=
982-1-wangzicheng@honor.com?part=3D2

