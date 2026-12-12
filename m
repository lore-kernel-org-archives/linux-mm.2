Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57B4C606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CABRk9ka
Received: by kanga.kvack.org (Postfix)
	id C6F966B05B1; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C44AF6B05B2; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5AA76B05B3; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8FEA86B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:46:08 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1A2BB120AA0
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:46:08 +0000 (UTC)
X-FDA: 85536362016.17.2059C0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7D0C51A000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:46:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CABRk9ka;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797104766;
	b=elAeffyh70HIiH9RXYXZ3oycCTvE/eWOyUi/VZv1XSXO/mufeR/p3zijGCQw8QXOA3ECrH
	4SX0+9QRpUPQQU5wVi8oejW7SOy8/gZ6uKL09o5LYs3x7OlVX/nBNAUlBnJ5mKFLDRf4Tp
	d9ZRUR94wbwudWJUbawuGB4K87MIaHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797104766;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4jHRDc1oaXz+Js7NEzzGBZeTegufCJR1BI0fxNC63sw=;
	b=LLf33NU71fkFj7J9F4KnUFeD8C7zgd0tI8l+adGHArT+RX0rSgATGdzijG2L5PKlrsAWh+
	jXkD5Ksp4jPBGLmleMDV7pWw/Rdp2pjuOQ3jNv2NCjmbUoo0UMdYrPKd8TyNsK2zcZijfE
	9CyDf5B0HgH5+9D5B6WME9EF4xrq5t4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CABRk9ka;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 274E461227;
	Sat, 12 Dec 2026 19:46:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D309D1F00936;
	Sat, 12 Dec 2026 19:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104765;
	bh=4jHRDc1oaXz+Js7NEzzGBZeTegufCJR1BI0fxNC63sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CABRk9kabZMMC1TyPm7mH8EGz5Dkoq5ego1a8GOnRDMpI1/GgssTmPI11AJ4UluPq
	 zMW4fFaKN3BQwsZst1TEU47yu7mvRnRsgd1NkL7cFq+xxYzMBvwsgO17KI7HgMvlih
	 DPhbSf1fAmBW/PCkRIuOcwRj7kmLzR0O+zuG2bzhiERjNoyqgMbCDY8GcTZKXzOZP1
	 A0Y/WqhujnviWoy+pyu3QdsACGRLdbx5lLcE6QFwNpzHJb2FpYcG0ALciOxQpzSMtE
	 W2b5Gc22BweTmBRPsXEuTfbcKfkz9DSVIvS7w4cUwrZm1xgcIljDzACXNInXTav/3f
	 Jey5Ikl4aet7w==
Message-ID: <sashiko-outbox-265976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] mm: Zero tags along data on anon mTHP allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Hugh Dickins" <hughd@google.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Ryan Roberts" <ryan.roberts@arm.com>
Cc: "Will Deacon" <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-3-7503207c0d31@google.com>
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
 <20261211-mm-zero-thp-tags-with-data-v1-3-7503207c0d31@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:46:04 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 7D0C51A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: awpu6xspc9ioyhk1pmsxe4mbnee95csb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797104766-408857
X-HE-Meta: U2FsdGVkX1/fVRds9gSNcjuCnsZ2iy+j8DeNQKpW4Rs9lxkghCw2aqSyEOfAhLZNfGnIkClRnYTRxNZ9XlM2MGnAzsJSEhewKDX19g+QQHRPe/b2DF68lckJsyyPIePnRs3Ca3EanuD8s02gf5cdPTxiwXLSCYz6cjpIR8JZkJKc2p+5o22V1NvnNCrV3THACv4uB8c7B7JsEg4IZXudX9madAmEh52nlAuSAwBqrtLh8YGQ62ig3eaB6jbvYoh+/s9W5QBmRRuxnlmEGXMwA12MlImepI9OgODvjDbOwlygnpqvMfu0i76jGqNP8nuD3lvznZ+65ANitfXsvJQjIInlUEwdkYZ2rSoDcAaCVSEW/1O3bt25L2MLFA1JYrWIfLQLN5yyRXRBJCnn8Fj8Z5W9HiAuVuzs5BhKq0QZqUZTKEEf9+Dn5TjjnBR4RxsTMly6xusgk9bBe71nqTvpvyWh5L+3A6qMDGjWOhRPBLN2fSrcH1KUFBnVwbIEOvuDLP0sSk15QRaVH0W6WVUyPSzOFNACHBO+KDkJHGdar48P+KD6lWo8axWUS3WipAygTJ6ZFhR6r/fMaLtB5q8ioi52yY1GHwPrmw7aJxEOpa0WECNy3LuEzCzXNA49thV2mfXzBSvCh0q0ybqej+cs7qcyr235nx/yHgGNKTfhc478s+HOvayuvvsZy4h31DqoDlmmpq0+LuJGzwZXAPa++k17jETZVuSPtaOefG7kF56GWuXrDenYkUov8KH+nNpg+jz8dBp9U8vjHSaEQDE3c+ATcMv0tPQ4bNhebQ5YkvuDX0/3LKornKP6NN054xEDKc2EqPbjfsHrHZxkfn5k8u/SCU4VGkV6+a87hdhPVHCjIehKsjvW4WgoF68OGQVXdLcDQ62S3Sv3zUsmrbyAdVxdd+JtdwUYhBIztrwvcGTAl/QOhFT6OeFZ7A4qJLVEnAcPEz6Wn7OgTkHUtUl
 Tj7z00RS
 AQSNvvoWx7hqliAd/WeQfRVKjN10zWZCOZ2IKYaTMlzJsC1uEdCgKrt1ek+xina6WC5Z+i5teDz0x7MmDT1WnOcDn+eSTus4tdkiUwNHSO3bDI+WEoInFcXxIbigB673W0rmfjRXUld0FL9cp0e4X2kFSsANZUZsI6NF87pzcx/RxpIEqOE0DZ277fHLJv9NNxBttMHK9IddlM4Vv+IgkAYVGzrR9nkudAgoSt/I++5YQw34dZMF08YQTys5E918e8XEgrPvTfiGTSsvuLPFlkwb67cmkT3Q2fhmCyDpVjGvo98Q8tDhj1+4XzHeAFhCfD9JVj9vxTjG5Fj1i+8RSguyOyi4lzbq+rZwgTvFS97p9XBd7UlXVyGRQ/mke/Tz0+5svzjh8dR0lYChOWeFN2K9E7evbUw8I1Xj+1fAnAwPt3LlCjKmAggPNyHlXvqCtBbOqFD2epiaMSCUYCbAVgVWSI25pA8+QtpT2goT6FeQ6tQJtAmVxgyAwYz6cXmvEIVV9PmJREjjwJixs45nsTmu2ow/9FQfc65oPJ8+3CtBfUXbZHHZHkvyD+ZNC607Mlvh1p1/M9kIde8sZOkkuQqZ3iv/yGeEH1IF6/s400Ak8sTaIP4AGoxpyyeQis8ws9oLvsbdESPE1SPCPTHTAJhqEolEnhxhC2yPUhGNItKieZe0REB3mb07ap1RCXzToZhbMTxBnG9HpFFHVfPc2hqlZH3+l18DqAmoerJuW2guXUb1EAKdT3RWevonurMPFJfsuP+uVhZ6r684=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: wasted data and tag zeroing on mTHP charge fallback in
  alloc_anon_folio()
--

commit a37d580b3a12fddddb03df962a7f66899817ea35
Author: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

mm: Zero tags along data on anon mTHP allocation

This commit adds __GFP_ZERO | __GFP_ZEROTAGS to the allocation flags in
alloc_anon_folio() when vma_can_zero_tags() is true, so PROT_MTE mTHPs
have their data and MTE tags cleared in a single pass during allocation.

> diff --git a/mm/memory.c b/mm/memory.c
> index 19b6898894556..0d1718006119b 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5497,6 +5497,10 @@ static struct folio *alloc_anon_folio(struct vm_fa=
ult *vmf)
> =20
>  	/* Try allocating the highest of the remaining orders. */
>  	gfp =3D vma_thp_gfp_mask(vma);
> +
> +	if (vma_can_zero_tags(vma))
> +		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
> +
>  	while (orders) {
>  		addr =3D ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
>  		folio =3D vma_alloc_folio(gfp, order, vma, addr);

[Severity: Medium]
Can setting __GFP_ZERO | __GFP_ZEROTAGS before the retry loop cause
repeated wasted data and tag zeroing when mTHP charging fails?

Previously, folio_zero_user() ran only after mem_cgroup_charge() and
folio_memcg_alloc_deferred() succeeded.  With these flags on gfp,
vma_alloc_folio() -> post_alloc_hook() -> tag_clear_highpages() zeroes
data and MTE tags for each allocated order before charging is tried.

Under the default defrag policy, vma_thp_gfp_mask() returns non-blocking
GFP_TRANSHUGE_LIGHT for non-madvised VMAs.  Near memory.max,
try_charge_memcg() fails immediately when headroom is smaller than the
mTHP order, zeroing and discarding every enabled order down to order-0.

Deferring combined data and tag zeroing until after mem_cgroup_charge()
and folio_memcg_alloc_deferred() succeed would preserve the single-pass
clearing without this fallback overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mm-zero-th=
p-tags-with-data-v1-0-7503207c0d31@google.com?part=3D3

