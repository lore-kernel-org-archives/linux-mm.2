Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEA58606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 04:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXOCc3AQ
Received: by kanga.kvack.org (Postfix)
	id 5301D6B00EF; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DFE06B05B0; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F61F6B05B2; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BE2056B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 23:29:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 21EE11203C5
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:29:49 +0000 (UTC)
X-FDA: 85588484898.13.9B6C5D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 662BB20008
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:29:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hXOCc3AQ;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798345787;
	b=YL73YRFqil6G/iRndrcrRYDr6kBF3Sdqk3R6HNdUudxYybWDurCw5E6qg4f99tF9GXvYdM
	DwJNPrXq5Ryj3pugFi572xbAOiH+GThzs4glkNbXSpm9cAMdD6hfyZfhh2aKIYu5YyChVR
	QbYzOEYMJcjBW6SQ+IqzQHTJwl6LDyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798345787;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GGR77rTwb0VL7JsS5ahZ7i7Mcpbli7FWPgj+Z5JWl0U=;
	b=fnkVVmA0u9DqE7uG93pMdyaD/Cq2j0YmgXHVR8G3R5dl5p5j6qbiPdRnWXzVQuVqTl0mwJ
	0yjpAJoX5XVWL+97zAGWt8wr1Xm22S/M1ipXhbj8ZYmuKeWsouE838r2THFnjPPVu8K8nc
	1iqwW+wS3JW6VUSf2aJNXbriCLUIazU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hXOCc3AQ;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D2A5400EE;
	Sun, 27 Dec 2026 04:29:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902801F000D9;
	Sun, 27 Dec 2026 04:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345786;
	bh=GGR77rTwb0VL7JsS5ahZ7i7Mcpbli7FWPgj+Z5JWl0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXOCc3AQPKHXgKyDfj/a2OBIkvO52kUC96m2mRZEshx97hVIZ2VLGQqWtUFWq9GCz
	 zwmGrE3zSLr4mh2OL168aLAH/bU0yZaNVORLgIECze5sqmqFvBGo9tcGG88Kyx4fo1
	 Pa8Iv0BVr+lYp5rZPgbiKtlhwqH9Iyf5+p0k7TzPFXlMY/KDyuuPtZdkpodKj22ku7
	 Fo6LnATFYX7FO70m2LAO0Uj2L6OXyZRXNVrbev6sKkx+OMVkqH7HfEdOoh7BLxEuEn
	 3jHSv7TH4JoDRYVy2aSoROaMLOsY8Y8g1VihOdaEPOF59Ap0/KDLGCBj9UYAv7NLNa
	 yYfJkQ3Kmy2Lw==
Message-ID: <sashiko-outbox-289400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 1/2] mm/readahead: keep async readahead marker
 out of preceding folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chi Zhiling" <chizhiling@163.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, ChenXiaoSong <chenxiaosong@kylinos.cn>, "Chi
 Zhiling" <chizhiling@kylinos.cn>
In-Reply-To: <20261226042743.1976694-2-chizhiling@163.com>
References: <20261226042743.1976694-1-chizhiling@163.com>
 <20261226042743.1976694-2-chizhiling@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 04:29:45 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 662BB20008
X-Rspam-User:
X-Stat-Signature: 7pq6cqr3t8wh9cy7dzrqhnpcmxhysd56
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798345787-727974
X-HE-Meta: U2FsdGVkX1/N1r7L34Ob9icQR2Yfpu5EvyXq4pqrtUP1CuQ7EL+DDltIWhYPqzgechJccu9RIHDepnEPK+ceH6MOiwj7TLiKPTxNQYaRHddc2n22KdY0jCP9OUI8IVqGeZpzwVFQx0tqfl02lBrTCz3PRZ/uRzXK3yJgBXXV6+sHX4BiQb5wWL2NAaQSlvYivHoeOJuW33Cnw30uTfsQZqpgAd/kio+DYKJBGYjgQ73EPerqMEkCPAmf7UdxFZ116IcVWPXGnLpsYu8ApuXqhQ4lQ1LYJ2r/dAsxi9FXwu0uGNY57YdhfD545S/Ubxsq+Exmg3vMpj0C067gs/ZqjAL+AxFScI6oSIE8AX8+EJa6QBnKD0PhE5uO20rStNlD43Y1iXwqFs2UGQzr1zVMkc2k4hkh0uxDvOykey60ec1YMDlOBL+ZEl8ysKsvVynbeX39e1a9PiXXTrMsX105lw8ZJxmtydJYNNOmyAkDrfODCE+UBYJtlPDY9EGJaBhNm0tp2wCqKeEhHoEK7cLMZsHCERvu+Bcp0FXrGk5DrZ3iLtY7TSQzKnoToCNH3lt4PHLDRusKztgsP4sdfpF4d7gw3JeSzZgddlwdSdQ1SVa8iDttxHLzO1hrJh1hnTGhjsw1vWxsUxwmEovH6AtZ2mrVVRs0DXrkEkl0wPajoYQB3vTTP8iJCEwBuwcK+l9QHGG+qDIOgCUthTwbFFb+NfUtMDcXxv40ClYJKTcoG9gukbIqG1LFOz+TBYRGgI50BeAt3t0Z/SMYWf1brs078KGi3nPAh6VhrUugPguB206Vg/NdyiHdYyTG0WnkvfXU3ae+AEeTz2SIC/eucQLqUG33ZTAeYbGXd/xZ1pnnfGhy/WQqMYv5qEbPxdXPcjMrBCQBlFaige4PmAGuMWIbtvpDUI9SSceT3oc71PnpixwdN16vHI/z9q0CcyjylOfK2EZCGM6nJleEHL44BHP
 +h0i/aK5
 mghRafjFZYo82h6eRpPpD0N02VkArZ+e9nL0TdkVIhwCwHevvA82F7o/SBMrpMghO0j/gp27slnwHTTGeNIKzl5YoGejvItbxq6uUn9WakW1wDEpZPhXjSNHRwBi3Z3VMev+9FZcO2dDF4OePYzS7GfOpEIy+XiVMj79KdmfInz+LEy3mHNdCSgDWftE4eMrvG1pNo3JG6hvmfD7RsUMYjetuMiF4i7Cl5DfGHdXHjOKH93yxAJyDpyFkCBFjt2YiR8YY92ApZ8+stoUd3qA1H/7dye/R9/XGT+anL0cSiZny2ARfPcwtBiSoLWY8yyIDH6hBFDVDhPnditF88VDCK3HE2hiMPdAWpZujA6PdUVykJ1xSvm1QRUSOKh/GvwjJ/UtgnnmYI9BMmrsGsA/yUmxarE4Vt0934ew1yjMxpydnuz/9XvGF9K1K5AhnYBbuAPxWoRFlYY4uTzB1UouA29/st2UgBvVDzQ/E0R5KEF4xOjAbjHgULqmR7AzC0bAj39z0oOPYdMjXkhR2wD6Zrro91yvqFEu9SRl/xK7PMtZ00GjlTOP0jc+249S6DWa4ViBZidXAmn15NLNdDumR65JVH/i06nQyPSJSSdC9DkvxXslnXO4vtPj2Ha1By95UWwU4OoL90KlSSyxv/41G22pmDEDoEcODpeW+9qJ+7+ZkSF+A/DaLNPxBELLUzM9NPF5ryenE6nr8O271a6w3ogiUoBnVoTd7O7KecOqWTxy7ydx39XPhDGDBwtB0VO5Y1bk65YlS9CPLR/3PsBOCLU8x4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: unaligned mark fragments marked folio in
  page_cache_ra_order()
--

commit 08a3196115951cd3f3a4ad8c8be1e87b411261bb
Author: Chi Zhiling <chizhiling@kylinos.cn>

mm/readahead: keep async readahead marker out of preceding folio

This commit caps folio allocation orders in page_cache_ra_order() at
mark - 1 when index precedes mark so that a preceding folio does not
cover the first asynchronous readahead page.

> diff --git a/mm/readahead.c b/mm/readahead.c
> index 26635a9508a05..05b85ee792e05 100644
> --- a/mm/readahead.c
> +++ b/mm/readahead.c
> @@ -527,12 +527,18 @@ void page_cache_ra_order(struct readahead_control *=
ractl,
> =20
>  	while (index <=3D limit) {
>  		unsigned int order =3D new_order;
> +		pgoff_t end =3D limit;
> =20
>  		/* Align with smaller pages if needed */
>  		if (index & ((1UL << order) - 1))
>  			order =3D __ffs(index);
> -		/* Don't allocate pages past EOF */
> -		while (order > min_order && index + (1UL << order) - 1 > limit)
> +		/*
> +		 * Keep the first async page out of the preceding folio.
> +		 * Otherwise reading that folio starts the next window early.
> +		 */
> +		if (index < mark && mark <=3D limit)
> +			end =3D mark - 1;
> +		while (order > min_order && index + (1UL << order) - 1 > end)
>  			order--;

[Severity: Medium]
Can comparing the aligned index against an unaligned mark shrink the
marked folio down to min_order?

Earlier in page_cache_ra_order(), mapping_align_index() rounds index down
to min_order while mark stays unaligned.  When min_order > 0 and mark is
unaligned, reaching index =3D=3D mapping_align_index(mapping, mark) makes
index < mark true and sets end =3D mark - 1, shrinking order to min_order.

This happens even on the normal asynchronous sequential path in
page_cache_async_ra() when ra->start is unaligned to min_order, since
mark equals start and mapping_align_index() rounds index below it.

Because ra_alloc_folio() rounds mark down to 1UL << order, PG_readahead
still lands on that same folio with no change in readahead timing, while
breaking power-of-2 alignment and fragmenting subsequent folios.

Comparing index against mapping_align_index(mapping, mark) instead would
keep preceding folios separate without shrinking the marked folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226042743.1976=
694-1-chizhiling@163.com?part=3D1

