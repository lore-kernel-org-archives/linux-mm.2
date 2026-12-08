Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC554606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY9PcqMs
Received: by kanga.kvack.org (Postfix)
	id 9058B6B05B7; Tue,  8 Dec 2026 09:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88E246B05B8; Tue,  8 Dec 2026 09:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72F1F6B05B9; Tue,  8 Dec 2026 09:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 560D46B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:43:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E2999A8B49
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:34 +0000 (UTC)
X-FDA: 85521084348.29.869773F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 33DBFA0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:43:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WY9PcqMs;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741013;
	b=2rR3utqpmpCky9GDpB0Lb/hFHTzOQ0qrQUi0+9hlrMEF6kZeELCZRGt+a+5Hm70hQHiq8V
	fz8P3jlfa5/iayeMdGev2t88Oc4+J82gXfNvMEu8045HyfTH+ebN4jGlpqu/u59l3NQWVo
	yGT7+kYYD2r1yfiE+dvUp2Z10mMWDFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741013;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Kq9kRXJ5qUy4/1TAeT+oeK+c+hJT/idTqHsV4/k+iY=;
	b=R8MF9YIxde233x0jK2hTVTmbvx4AeMkVLQiwpQRZldIMmJICcT0V+cVPWMSzyNXnZh4io7
	Jx1wOlTLAEZemZ7ElBLkLQ9tFCn/6zwRZuFILe3tMJm2/4r9L+BWxX6hQoqy5V6dvod2go
	aUkm7Yb1dr9NOGomXCGPMQdWuhNbC/Y=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WY9PcqMs;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B61E406D1;
	Tue,  8 Dec 2026 14:43:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149CA1F00936;
	Tue,  8 Dec 2026 14:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741012;
	bh=/Kq9kRXJ5qUy4/1TAeT+oeK+c+hJT/idTqHsV4/k+iY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WY9PcqMst4mOcDoJs/45289vLTA9f/++3k0WzfQD4Z56Yh4jZybtv6d95neTOIgmd
	 JIOT9oDfTVZkS7XtXxME+fIoEemsAdXjaOeFfIurPLgBI04jB0BOqSHGImpD2pE5CB
	 oCm1yW7+BX9v96nb10+N+OXhGq0oAC1ie0SNplisaquXPtfb6W3aCRjhaKYvOlXahI
	 5wr5dho5oPhIT5BCSTb6qMFt/iiTl+nSL1OBOtv2FpSZI0Kad3Ei5vuhfcC5eVOOJ9
	 IDIot3xQumdvYtfsMz0wCjh2ePwUzBMp/jukm92qWFgohBRe5vozCwSkeHAhE0pq0u
	 HA2UmQYcANAkw==
Message-ID: <sashiko-outbox-256784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/10] xarray, radix-tree: enable sheaf support for
 kmem_cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Matthew Wilcox" <willy@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261207-xarray-entry-send-v7-8-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
 <20261207-xarray-entry-send-v7-8-a49dd24aa827@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:43:29 +0000
X-Stat-Signature: pwbj7i3uc8kha1gj6p9hwdemgrh4m3uc
X-Rspam-User:
X-Rspamd-Queue-Id: 33DBFA0012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796741013-727186
X-HE-Meta: U2FsdGVkX19vg+n68U/334VD2OY9/se8a/BJ2pwv7r9qNvDofBVBe5M+MUg8uHErJyWG2g5XJ0c4Hdg8eY7ep8poIhidvpvyQP8o6UVtlkFlAfcxsxQ0YdZdnx0+3nEs3JYsY2BaVMWksWr0zxXir+VSbAUqRvro5MW4kfkyHcwA5zQRKtZstUOrmUtUvnRXvcevwnTV/ZcWUDaVj5lpykafSfR7sTgjFFGIld6kKOITX/TN2E+csK6UgO9aumHjrnoErPqLO/AGYwft8RhCAeMafotLdIsTdjWH6I/DDwr/p1hPewiqOt4Od2UGiomumeh3IrF12PDlkPkPbcPT/r/DxLE8ts/FTG8pKkWNeQYCwTM/49D4/3RVGx+F+iAix3GDEE8Mf2lIsu3sx9GOKrucLG4eGLaBcXyCbDRI4uhORAZcbWa4QiDW22Tkav2DEgZ2G3cN2dKDKQF32Szz6N1GzDxqSb2HZlOvX8T1h+5/K0KWkCujLcH1CisPZPBjq9v/i/BcwVfXc1TohhBMCQRPIfI09f4zf9MP72r6AlfEWUAfLWhkKaj4ga0dKvZ/AvnhRatiyAPdXSjmU2W6DizpjxC/P/K9PO6+eZ0oLLjUMBlpoKTUdgvBiVLa1Ng3EpOZ/2Bdn97JFqBTr0vGUOVLFh71Bx/zgUT3SUp5+gUNk+PE+z2CE5hSnWS2v3RCe2ZQPjOv8zz5rT16mTStwqbWEFKYgyXTZ4XvKmy3HCUlHpLgoqUblFufKN8F2cRdi/g813bsE4WmvqNXyu4h8q/wU1M3yNAcuuC5mAG/uK0PLMarUKNbkRx2B/Gr7LDxjLfK1k8r7uwL0Xr6hX8NC6p93YkYjEwpn1oIW32r+RT9GWwbC4wMHCCCtkb8+Jfcyuq3TRLJkj+s442CtP3Ww9zzwuohRKtJ2IgwImoqCKy9n0SJxENDR9PngYT1y6gG7xMmvnvq0Scf49T/CkF
 pgoSnl0Y
 BXRntb4vY8h+pSNQEAg39D2mzwghjf5lHmzh9Yhczc+FHAxXMI337kwf3VVslbhEonpskmoEjbrqfe4aBk+0AtXKiR1HFfAN86c905Jsjgm2WoJm1STTw0rPclGENdy/ri9o9Igi0gOyDljGR4Tdo/VQyEo4qyKCNEdhr+Iuas0EAHN9GplLmMDzz4qFPnFZdNVRpJ+bMNJunkk57YQYBLC0I0IIx3MP7gp51/zFBt7cecXxlnuwx+WMeibt8vsSlsnomqBXYHUT0yvtquWZR/UDzt3bQxgbX75G8Zluok0U0nQcw/Gysh/hg79OhgG29U8O/GaGAeyRTxs0b+zSlLTK4zxb1vSWdm14noRAmWuoh5btA6Nf9xtRkmAvNJFkKq3nWaP3f/kcPy4RW9moisyrme/44OuaPC6okv6xIm8MzvN7TEkdKmWaHNp9sFVlyUDFgHezaxX9PsN2fLBd4ENzT9OEYDVi62OSBBWEta80CBlQqJUnTN7rWStVaCDrTws4Kl64KNQw0RHud32sbairGc5wnNY4neTfY6T9LDAsDrIqhdNh2SFu/ow/QHWnFlzawUOf+t9HkTBYGm9YZNsXhWMkVQMfE9XB33TEfoo93PVX3P86Ia34f7ZFV0rlbhCcGM7h/ylIIZDsoVpkjypuVAGqVZPaAiII/jXmJRI10fvDnMW6tWyGY39rgEboAsJHDxr92NpF/mNn29bs5bRoFJbOGtawHVNQ8Bg4EyTuIVkeJyC8pCsdZCoCHf+17PBBzZCNYZlzn4A9B8SqNvgJJBnjeTUCyW/VaEOCzG/IcN9em1ryTX+TDeSy9SdpymPv/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xarray: unnecessary sheaf_capacity=3D64 in radix_tree_init()
  wastes memory
--

commit b4d33c4fef159c0bcd28b6c16e700128aff3ad82
Author: Andreas Hindborg <a.hindborg@kernel.org>

xarray, radix-tree: enable sheaf support for kmem_cache

This commit switches radix_tree_node_cachep creation to kmem_cache_args
and sets sheaf_capacity to 64.

> diff --git a/lib/radix-tree.c b/lib/radix-tree.c
> index 976b9bd02a1b5..1cf0012b15ade 100644
> --- a/lib/radix-tree.c
> +++ b/lib/radix-tree.c
> @@ -1598,10 +1598,16 @@ void __init radix_tree_init(void)
>  	BUILD_BUG_ON(RADIX_TREE_MAX_TAGS + __GFP_BITS_SHIFT > 32);
>  	BUILD_BUG_ON(ROOT_IS_IDR & ~GFP_ZONEMASK);
>  	BUILD_BUG_ON(XA_CHUNK_SIZE > 255);
> -	radix_tree_node_cachep =3D kmem_cache_create("radix_tree_node",
> -			sizeof(struct radix_tree_node), 0,
> -			SLAB_PANIC | SLAB_RECLAIM_ACCOUNT,
> -			radix_tree_node_ctor);
> +
> +	struct kmem_cache_args args =3D {
> +		.ctor =3D radix_tree_node_ctor,
> +		.sheaf_capacity =3D 64,
> +	};
> +
> +	radix_tree_node_cachep =3D kmem_cache_create(
> +		"radix_tree_node", sizeof(struct radix_tree_node), &args,
> +		SLAB_PANIC | SLAB_RECLAIM_ACCOUNT);

[Severity: Medium]
Does radix_tree_node_cachep need an explicit sheaf_capacity of 64 to
enable sheaves?

calculate_sheaf_capacity() already enables sheaves by default on
non-kmalloc caches, giving radix_tree_node_cachep a capacity of 28 on
64-bit (kmalloc-256) and 27 on 32-bit (kmalloc-128).  That exceeds
RADIX_TREE_PRELOAD_SIZE (21 on 64-bit), so prefilling already works.

Overriding capacity to 64 also bypasses kmalloc bucket alignment because
calculate_sheaf_capacity() applies args->sheaf_capacity after rounding:

mm/slub.c:calculate_sheaf_capacity() {
    ...
	size =3D struct_size_t(struct slab_sheaf, objects, capacity);
	size =3D kmalloc_size_roundup(size);
	capacity =3D (size - struct_size_t(struct slab_sheaf, objects, 0)) / sizeo=
f(void *);
    ...
	return max(capacity, args->sheaf_capacity);
}

With a 32-byte struct slab_sheaf header on 64-bit, 64 objects require
544 bytes, spilling past kmalloc-512 into kmalloc-1k and wasting 480
bytes per sheaf (4x the default 256-byte allocation).  Even if a larger
sheaf were needed, 60 objects would fit kmalloc-512 without waste.

Raising capacity from 28 to 64 also more than doubles cached xa_node
memory per CPU (up to 128 nodes vs 56) and per NUMA node barn (up to 704
nodes vs 308) across all systems.

In xas_alloc(), GFP_NOWAIT refills under xa_lock now allocate and
construct 64 nodes per burst in refill_sheaf() instead of 28, increasing
lock hold time and making partial refill failure under memory pressure
more likely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-xarray-ent=
ry-send-v7-0-a49dd24aa827@kernel.org?part=3D8

