Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F50D606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 04:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfhykuzR
Received: by kanga.kvack.org (Postfix)
	id 065596B05BD; Fri, 18 Dec 2026 23:29:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03C666B05BE; Fri, 18 Dec 2026 23:29:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBB6C6B05BF; Fri, 18 Dec 2026 23:29:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C66D66B05BD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:29:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2955E1C4600
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:29:52 +0000 (UTC)
X-FDA: 85559454624.14.1A644D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7EFD0120005
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:29:49 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JfhykuzR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797654589;
	b=YS2U+/E5ynvnoUVgrr6PhaGlprBlWEgLDJGBOHMEiI2M2kXB9Gz3YPufSZSOOEfZ0W15MA
	NSogudist152JrQEQmMKF1VVV8Tc8eGxpneSyTai5U9J9xdQtxg7Sd5kmyd2VpnZ6Eu3uj
	+iU+RfmJvY1fwvUmdefgGCuxQySK9jI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797654589;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wes2hkc6II13xz/X2bYoRNTHUQswCvFeqImvQXFoeGY=;
	b=dNKlAA5mZfqcXjLw5lbaufIYYZ53sd9B48opzVf7cDCY8c+JYjMAmRxIf/AEEr1kvjDyaH
	3eQhAmfucx0LfG4nj3Dx3NTBN58rTq8aNJ/9F2yJFLFc0WCL6RhIbzZZXIfkrC70Uff2b6
	KCnWbEAlK+TMYiLRNJb0WgvEWgbFNyw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JfhykuzR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A264A60D60;
	Sat, 19 Dec 2026 04:29:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB031F000D9;
	Sat, 19 Dec 2026 04:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654588;
	bh=wes2hkc6II13xz/X2bYoRNTHUQswCvFeqImvQXFoeGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfhykuzRLEOyvX5DBHW805zhI1+zrB4LzGa8XUE/cyR8VsV3Gt03CE+VyN/GKm4O6
	 TmRbYYGzR6h1rmQ80T6Jtwux2CbFaCT3riF8ZTe+vWZk3KrJD2Tk8Vw2Z4CcJ0Ku2i
	 DxTgr/NXT/nPPO6jwthTocwb7D27mzsLG2k9sdBC5aWQc1LqcH1dnqnCJdyvWWtI89
	 dtezxaJ83piz7m+vCuZ+ia5OSrkETF/426CkCA3qO53o+icWvYl8bblcHDijbkco1W
	 C8fFfSHtK3yNsrZ6UATbp15Xg/r0PpsTJ1jRXsZl14m3PjWtOnSq2DxNXwC78QFUq3
	 ANidt0Myp3XQg==
Message-ID: <sashiko-outbox-278990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] mm/damon/paddr: keep the workingset
 classification on pageout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arijit Desai" <arijit.desai@crusoe.ai>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Pedro Falcato" <pfalcato@suse.de>
Cc: "Aveline Noir" <jm5905938@gmail.com>, "Kairui Song" <kasong@tencent.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Yu Zhao" <yuzhao@google.com>, "SeongJae Park" <sj@kernel.org>, "Yuanchu
 Xie" <yuanchu@google.com>, "Axel Rasmussen" <axelrasmussen@google.com>, "Barry
 Song" <baohua@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
References: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
 <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 04:29:46 +0000
X-Stat-Signature: s11973edm13nachiuwddaga1gxm11dcy
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7EFD0120005
X-HE-Tag: 1797654589-451431
X-HE-Meta: U2FsdGVkX19FbkOiU3IrPg7bvUIhFA3moP7EyP5l9BhZ0UyadQTTCgNE5NTPUt4TlPC+EMRFKzYi3SDuzRrECig2l989IEGS0HEy/cYf5Zq87ITU70GriXN60QlyZF0+lcCauyPDMa4UGR/tYLvoRnMQtDhwaUV4LQN/52HpWGIysZXxjICjZMMwZUxthr+YyWAfc3cLHSojBmKyUWyrwGvcTXLx4JzFRA7Vz84K/z1W5F/KOkrja4E6EgT1iwKsbRRGRCYtxJ53XOdLNN8HpA32Ok0F5myumhG5KARNvYn6F5pQlG6XmVLt2e0J24BOZkf6W70sfmjHmpa/PceAPM58k5UEk5C+JJIUrh5aWyZ02e8lqbY8Uiuq2DyRS0MOtiHMwlMKsH22RSn4qb4IdIlD1Wg+0y2DLgAwu4ZPfbUnMy/FtOFiCSEXoOuNIufE0xqKq4FE4kGG6n6EbbLLAY4WtS2k2PICCASq4k7cqLWGEJ0CGGPOC35KgTy3ITAf554ci/rDqXZZ3w+lw/y27KFMTfN8q8xunO4q0Lxc3uJ+lx8w5DArVmbDr7p4S1oSck/fCXlpZWlNe4t/14i+vqfisauasZ7x4cYwBJbOpnFA3G5kvPqhwNSi4DcaLCGOTS2kgigThlRtvdJahMWDZU0p7vJ4xRN7CNDW/pkTULTKx1OhZxGdt/HI739IsNgeDV3ebaXGN6LRZPkIRChilvDJkF8RjxhMV86axPnpkRiQrDTQmxkZ6/0Hj1LK4xb/X5At7m9x+epBoylY6Run8MzhlH/KD3qc/5tefUZP+XwpWdrVXKOljgfFhkLj0o3vBgSbdLk06mefl1hvRALRQElg7ZmaIb1+hof1eVYNhMwmuHzXsGjNmsY+eaU9SJzYCzhrdsRvesyLh+DBG4i87kuC18ODwJZc+lkvtSoogE9XFFI+ui8C38SEz3zo8BDaf1zb2f2LB/CX4CJSTYc
 xrcIBAR9
 5kQbwwCIPEI3vFBWIFfNaczhZTHiVYVg+Mj81q+fogLPUGoGziGNnjb3rpR/Ed1VWAukSawiFdKCofJVSl2Uy++HOF3CS4Bx6Zjuh2bp0w75eqT8EMHvNL3txm3+NdbAShctfU31us4jD9wEnqi2bZcC768gm6hky1UprZK2a1L3NyuyX1mwBTcpsji2tmN0Z4rKpIbKTKydyxke5mnD6ezOe1/CraFubZz9X3R6rDLzaExo7JIEJjJyLd93J4yc8Vlag23ZW1J0CKq20mueSx35yXywcNVhSoLAxSYJaD/hv93P0IUyymGI6bk+pGQT3gvdfo4zyoLVw7jsvWjvh/Dj5+B2PuKBnYjUWjKmgH6XpovRkdM1sBiCd+3Sf2bNztYEt+aHNDXjf0LbzatVpl1fT3DbcRXTkhz9yCkRTFhexrqv/eWwwC7Sk2MXGER5xscHWTfauInRa26N3+m5fwi3MT8YwK9Nna2Js+eARbshFpu3ehEJbjCdpRpCfy5rR+VyPuyoh0gr0Y5MFfDwdQTuPYnuOAkEoelkvZQb9HAeH4x4/tRrlkWEdLF90hFJo2psBcLK0ml3nG8FSZ8fscTSond58qV7RnduTfz3VIBoI0O7ZYhg7p50L22sKpAUf+vW4OCqiACsIG5J1Tt5JD8vh/VraNew4EGGFpll6SmuPME75kGGzhahnkhdy8OdmMFmgpCfoGnsnIWB/7JlHk2ppaLvEqnGRKD1ETaypCor/WRuat96uUtBOQ2xGdTTZBe7jA0UfkHOq8uSbM7oqTK9T/hI99DsuNIDUK0qrAEg6s6X9+deORjlLhtFEKVmkxE3h2yxYSkFJcDx2QP0RwSnSo9zAEUK3N3ds2Un4i55ML9g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: build failure under !CONFIG_LRU_GEN in
  folio_pageout_cap_refs()
- [Low] mm/damon: missing Fixes trailer for commit 65e4e46b5c31
--

commit 82baa63f7db83572d4600ab47d496924328e26f7
Author: Arijit Desai <arijit.desai@crusoe.ai>

> mm/damon/paddr: keep the workingset classification on pageout
>
> damon_pa_pageout() clears all LRU refs before isolating a folio.
> Under MGLRU this also drops the workingset classification, which
> MADV_PAGEOUT keeps on purpose so that the folio's next swap-in is
> counted in memory PSI.
>
> Move the madvise refs cap into a shared helper,
> folio_pageout_cap_refs(), and use it on both paths.  The classic LRU
> is unchanged.
>
> Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tence=
nt.com
> Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>

[Severity: Low]
This fixes the regression in damon_pa_pageout() where
folio_clear_lru_refs() started dropping the workingset classification
under MGLRU.  Should this include:

  Fixes: 65e4e46b5c31 ("mm/damon: convert to LRU refs based operations for =
MGLRU")

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 01cc4da50da9f..ee00883455483 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -341,6 +341,27 @@ static __always_inline bool folio_test_workingset(co=
nst struct folio *folio)
>  	return lru_refs_is_workingset(folio_lru_refs(folio));
>  }
> =20
> +/**
> + * folio_pageout_cap_refs - Cap the refs of an isolated folio before pag=
eout.
> + * @folio: the folio, isolated from the LRU
> + *
> + * For MGLRU, drop refs below LRU_REFS_WORKINGSET and cap the rest at it=
: the
> + * caller suggests the folio is cold, so the eviction shadow should not =
record
> + * its hotness in the high tier counters, but the workingset classificat=
ion is
> + * preserved for memory PSI.
> + */
> +static inline void folio_pageout_cap_refs(struct folio *folio)
> +{
> +	unsigned int refs;
> +
> +	if (!lru_gen_enabled())
> +		return;
> +
> +	refs =3D folio_lru_refs(folio);
> +	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
> +			     LRU_REFS_WORKINGSET : 0);
> +}
> +
>  #ifdef CONFIG_LRU_GEN
>  static inline bool lru_refs_is_active(unsigned int refs)
>  {

[Severity: High]
Does this break the build when CONFIG_LRU_GEN is disabled?

The !CONFIG_LRU_GEN stub for lru_gen_enabled() is defined later in
include/linux/mm_inline.h, so building with CONFIG_LRU_GEN=3Dn fails with
an implicit declaration of lru_gen_enabled() followed by a conflicting
static declaration.

Moving folio_pageout_cap_refs() below the #endif /* CONFIG_LRU_GEN */
block alongside folio_clear_lru_refs() would make lru_gen_enabled()
visible in both configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-psi6-2p-v1=
-0-4b87777e7d23@crusoe.ai?part=3D1

