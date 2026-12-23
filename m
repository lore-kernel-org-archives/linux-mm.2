Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4776606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgZPJeH4
Received: by kanga.kvack.org (Postfix)
	id A918B6B05C5; Tue, 22 Dec 2026 22:22:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F3996B05C6; Tue, 22 Dec 2026 22:22:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 930D86B05C8; Tue, 22 Dec 2026 22:22:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 534996B05C5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:12 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 600E0A0504
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:10 +0000 (UTC)
X-FDA: 85573799220.15.87473D7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id C7633A001B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:08 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WgZPJeH4;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996128;
	b=mgzqZB2gyEzUiDInXBciRnt/LYtrAo9iE7rEZIA8NCLCiBETQ5R9yaOqJJeBTQkCm6GDAy
	TxVI8aTQRu16ACiWM4Nzrpfy5Dm0t4xwLTDor/6FtfUKKSZLtSdJbMXumcapc/rro2nAWw
	ndBkmdoAVcDeoXkrS/1mJw/T0PL91Hc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996128;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P0odLXFMhHITfrzCtcwABgsK+JCnQBtG01oyi8K9sMI=;
	b=Kxv9KQBymcqp1mGaVxD4c5U4dz8HGSCuBOGwE5WaKtqG6k+PTjMtOWvEcJdJ97n8Uju3TU
	/4ILhsQMN+GtB9jrDqmPujG0ROuLnniJgkzzzrM6QtpRBn4NcfF1DITMsBfZMQErcVNRAM
	tEoYib6Zs+0IdSDlyb6j8g24gB+RUBc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WgZPJeH4;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D03060A6C;
	Wed, 23 Dec 2026 03:22:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4811F000D9;
	Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996128;
	bh=P0odLXFMhHITfrzCtcwABgsK+JCnQBtG01oyi8K9sMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WgZPJeH4+LoIsBx5tC0n0Myl4o+c+/4A+xH0no03SnblGUwBRtrwYx/3j+WHxX2o0
	 7c9WBCVA6GheqHooEvxjEArCGZ5HYZ+6ykg6J9F85PCp0rsYkYdDkvF4pG9DobdUuv
	 vHW8gU5LP81wWG/Ox41ojuYo8TVIXLemHyISfm0AzsrQostjZPO9CMz8evSYoRmu8w
	 u7S7/TzdkSI4QIRkYRqxqBh2XSBNK+Gar1OdI3CSu0QYRqAdqrMUr2G32XFt34aeg4
	 AS68AWcBO0NO+5ZzDW31Ce4sUUHPMb47VRg1augMBDfsvZEIAnwXdqkq35y5F6GDzJ
	 RYAZP+qX4nq0g==
Message-ID: <sashiko-outbox-285372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 34/45] maple_tree: fix root rereads and min bounds in
 reverse setup
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, =?utf-8?b?Sm9uZ0h5dWsgS2ltKE1hbEh5dWsp?= <malhyuk97@gmail.com>, "Alice
 Ryhl" <aliceryhl@google.com>, "Andrew Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-35-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-35-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:07 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C7633A001B
X-Stat-Signature: w4c3nza7femq5o1i8fbnuwoc6tnjiqda
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797996128-629756
X-HE-Meta: U2FsdGVkX19NKUAkzaE/yjTOmVR+ZqQ2EbiQ76XuRa6FvM/1x2abrKE3VHNtkP59VJ0XwrYjCH+rk0sqYa93DITu1PmZBAu7dokhLEBSPc1cXNYnua0dsttYDmPU1nRtqSRjUJopsO/+2Kpt50UPh12ITMJxoxnpLTfcAlUp9b0/5kq88aMAYn8KRdCmDihen5CrL1erlNlGp6JsX+n85t6B/eCeTir1u9gzv1Ot2Eq+rGaDq7QBAOW7o/Z0yC0JmILRK0+hygrhvgJZW0UtEywUNUBrzWp8wn8QOwBD7FCFp8wx+Mnh2WWucc7VdN1/qbJri/YOWVReptuo60NbD5sALu/3JJZo59PYBdU99BcfIJpUngUrXxJaoXZXn1uab1v+Z/ZNgJvMlDnrYvf6Trsv6MZTeNzggp1DZp3v7oQm9jEs8GheyXgM1JWzD33hFnQn+5NtotpXTCfFQd3nbJGEGN2qTSKwqUxRnVYItnOO5bJszFJgHZIkKIF2Tiz0/+mfh4h2yllcWWm8vz2ucudDsgvu519ZKjwHOy5NiTMiOgl97z8gpE4FLKU3vw9yKr3JF8octDrIiSvRhMabv5A6aQf6LoXnEb7xyVDWLZHWhO50vSwKbppnHJ7h8oHgSmuxgn4oqXUPU2z/n2iavd2cRlAt5kfEhkMYhlixV3enw2gxEYDsipp4G/TeopZ9EEYwZTvDaCbx0+q1vWnJAyQcQm7NXI6jUJ07+eEDaJ3KEO0DW4NN27QatBk2qmjOTCE50k4/LkAmOR97ryFSmuj90dcc3DUK3SHMh1zN9x+3xpB5KHlOiOVYhCIE52AdeaDLwgZneq2OqUH5mLT2Z2OhwhZrXSU74S0362noarUjFCEcST1xEgEcE+iYgFf3dMkFkvYrTZFUAoobweZ6ciNnT9ig1GWp/N3DvF5wcUFwcWLuvOY/ChJq3630Py3RZ23fQm7sa7mhtF2kuJs
 xMtV+VSI
 ISDxxMfEyZNNH/UIZHy7QgAcVWNbCQHDejk8B/SpHpw9eSUI0zGCpWxasyp4a8NAk2vOrcCC2wEYrs8iJ2ekscvLZmLSDzC8Um2dQ+oRq9ku6P4TfmPV1icKaleMrDWiAZ9mAbY36/KlhEBGNXQoURnmVBtyeRmFwXM9O5kwEye5q1zVXj/zX3gM7EJa9InUhzIOHp7mi9ZKwstsi4CNEj46+s4ZQ+FxithwVq/sCE10l8nzHDt+3KEr18BwxzJAJUY1EugquG0BablWiiyrRxFtrm3zk25pQIKDwP8X0SP9rv4GcKtCgCLercVkuFCS6ess8DJF5FLoRnLVkAucIazO6r6s96YKoCb779oGylkgXMBS1nXs7JzpFJzLhzRZLOQgHtHjVyiIXS69zeVe6iKgXKiShkbEA+eAgToMD0IV1IrfUf/LpKDh/YE2gA2FP8MJazXpV2Z5yGOgLd7NiipsRDHdEz5keBBEXEdvchdgStXgKIL042DNE709WV6XbHT0abeUhtDzN6lfu08ORUax1jk+WiKHTe/zPHnqy/4Jn1gUxNPNxGrBxpy8S0f4Nl/b6MybwUrSQcqQw3liNoa7V7iMENEnytNl/NF+x9bcVZpw+j6RReamrEa+GkwPzln8QW+IPdpg5SrQmyYTFrVOt+hI0BF3j/yBIzQ+fJTsCI2TZmcyuY5cK/dliOfpuqybKiNP7aioaq7Q/kwMrQn4JujegLeEysOBsIc41/x2nswOe0ea0GlBxP/Q7kWr0faYO60SGaKKFwuCOijbg6EJRH0tVkrROpj4Qfq6MBLy/m/NcRHW0+7SRY7tbJLa9CQn9QziqvvC56l4U9OpQ6+1akY0kj8hQ4rS2CtFeQQI0kIl4dl49cEvtvMLSMD9bTL6R1VaxYXk/Ci7Qa/2AABhMU6hgk3H+lIahFyc/u2xXpMXSwBXjWwlP3uwpHZ1K1IjDyPuroFFfp6boscSivVUARw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] maple_tree: wrong range and underflow on RCU expansion in
  mas_rev_root_ptr()
- [Low] maple_tree: drop inaccurate Fixes trailer for 9a40d45c1f2c
--

commit 85d449eef455fe0511aeaefe51b9be41bcad29fd
Author: Liam R. Howlett (Google) <liam@infradead.org>

> maple_tree: fix root rereads and min bounds in reverse setup
>
> When mas_walk() walks above a scalar root entry (0) or sees an empty tree
> (in mas_find_rev_setup()), reverse setup re-reads mas_root(mas) after the
> walk while ignoring @min > 0.  Under RCU, a concurrent writer expanding t=
he
> tree from empty or a scalar root into a node between mas_walk() and the
> second read makes mas_root() return an encoded maple_enode pointer as the
> entry, and leaves an empty tree marked ma_root in mas_find_rev_setup().
>
> Add mas_rev_root_ptr() to underflow immediately when @min > 0, and
> otherwise walk index 0 from ma_start instead of rereading the root
> pointer directly.  Keep ma_none on empty trees when !mas->index.
>
> Fixes: 39193685d585 ("maple_tree: try harder to keep active node with mas=
_prev()")
> Fixes: 9a40d45c1f2c ("maple_tree: remove mas_searchable()")
> Reported-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
> Closes: https://lore.kernel.org/20261212150825.178168-1-malhyuk97@gmail.c=
om
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
Should the Fixes: 9a40d45c1f2c ("maple_tree: remove mas_searchable()")
trailer be dropped?  Commit 9a40d45c1f2c ("maple_tree: remove
mas_searchable()") only removed mas_searchable() and unindented the
existing mas_is_none() block in mas_find_rev_setup() without changing its
logic; both bugs were introduced by 39193685d585 ("maple_tree: try harder
to keep active node with mas_prev()").

> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index a2b30201ea877..965089267babf 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c
> @@ -5323,6 +5323,22 @@ void *mt_next(struct maple_tree *mt, unsigned long=
 index, unsigned long max)
>  }
>  EXPORT_SYMBOL_GPL(mt_next);
> =20
> +static inline void mas_rev_root_ptr(struct ma_state *mas, unsigned long =
min,
> +				    void **entry)
> +{
> +	if (min) {
> +		mas->status =3D ma_underflow;
> +		*entry =3D NULL;
> +		return;
> +	}
> +
> +	mas->index =3D mas->last =3D 0;
> +	mas->status =3D ma_start;
> +	*entry =3D mas_walk(mas);
> +	if (!*entry && mas_is_active(mas))
> +		mas->status =3D ma_underflow;
> +}

[Severity: Medium]
Can mas_rev_root_ptr() return an overlapping range or the wrong underflow
status when a concurrent writer expands a scalar-root tree under RCU?

CPU0 (RCU reader)                 CPU1 (writer)
mas_prev(&mas, 0) [index=3D10]
  mas_prev_setup()
    mas_walk()
      /* scalar root at 0 ->
       * index=3D1, ma_none */
                                  expand tree to [0..20] =3D B
    mas_rev_root_ptr()
      mas->index =3D mas->last =3D 0
      mas_walk()                  <-- returns [0..20] =3D B (last >=3D 10)

Because mas_rev_root_ptr() discards the original starting index and walks
index 0 directly, mas_prev() and mas_prev_range() can return a range that
extends past the starting index instead of underflowing.

If the writer instead expands the tree to [0..4] =3D NULL and [5..8] =3D B,
jumping to index 0 skips [5..8] =3D B, and forcing ma_underflow on the empty
slot breaks mas_prev_range() and mas_find_range_rev(), which expect
ma_active when landing on a NULL range at index 0 with min =3D=3D 0 (matchi=
ng
mas_prev_slot() with empty =3D true).

Preserving the original starting index to restart the reverse walk on
expansion, or conveying empty =3D true for range-aware callers, would keep
the reverse iteration state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D34

