Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42561606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lt3Fjkv0
Received: by kanga.kvack.org (Postfix)
	id EA0036B05B1; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E292B6B05B2; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D65966B05B3; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ABA3E6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:36:38 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 104B7A0C0A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:36:38 +0000 (UTC)
X-FDA: 85537698876.04.11EC680
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 679A61A000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:36:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lt3Fjkv0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797136596;
	b=nwFonoIgxVOMSrccug2+M1aFkjWEjn8Dgg7fACI3QalZJI3k+xicpAUoHVKgHVmqsg62gt
	O7x/Q0zcQJfIa8G7qUmLh263vDNS0pKSdfDj1O5fUSgNMd0fTjHdyKg0DkP1OXwnFGBHvD
	SK/Qta48h2ieOz0UlcD/eGv6gbnK5E0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797136596;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mkxeN+vHWph2Y0Ndpmq79Z8JJevudu4e2BA5ll0ktZA=;
	b=XuVMV2PID32oy1Rs4tgHj/3BuRv1oBclnkUzbCsNBHQseDB2rKZc0SHdkJqXlrLJbH8N/m
	2Khhla8SHaBi8jQhIIwEtHroBl64Mzmhtn3Vcte6JcdRIz3EPrB937Zi4DbuINMJ/4w7Ii
	NrwFLyFsTV22BbeYe/nl/UbMiQtl5BM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lt3Fjkv0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CF3C4023B;
	Sun, 13 Dec 2026 04:36:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD541F00936;
	Sun, 13 Dec 2026 04:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136595;
	bh=mkxeN+vHWph2Y0Ndpmq79Z8JJevudu4e2BA5ll0ktZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lt3Fjkv0U0wABCpSHEAjzUHfcvMuD+nvXeLC0/AM+777lhABUEFXxQlZjGevEvy5j
	 fgKzRF5YhxRkIlCq4LW+PySvy+JUaDeXQDNpIB8qRKQwhTzYX4DwKeo7IVyRrqlu71
	 LyKYFqFLDHXpCbbrCI9nolIrxhs6nUPn4xOAAWxJ9QdbipbDWbYssiZpWOteJSeDP/
	 /L0BqXmxWSK5cG6YH+nd2lSdswDYX02OCBZXarSKMKNgRQB96/KGxCyi5CVsVHdwcD
	 o9D9BeU2uz5L61VI31FnEbANyqXHGMnS//uBxElQ0k8X8AwVU+RD2ioSbfLzV0UcEU
	 FsDEdyyMqAPTg==
Message-ID: <sashiko-outbox-266282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] Documentation/mm: generalize vmemmap optimization
 documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Jonathan Corbet" <corbet@lwn.net>, "David
 Hildenbrand" <david@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>
In-Reply-To: <20261213040601.93822-4-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 04:36:34 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 679A61A000B
X-Stat-Signature: p5cmmzwacj5qaiaxzb69ykwz6t6b3db9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797136596-59666
X-HE-Meta: U2FsdGVkX18pUHqNiYLl7Z2B94T/ghN9NaKh3HJVXV6eZa5ygBtiaaiIlNpnXKHIe366eJKRoeLX9G6FTyCPjKwcd+Tv1MRcVXHZC60M9GqiwTqA2NRFKjFUO3uTK3saiM+KU61dFKeq0VuGqTZ5kp+Jvy3+0V11WPwVpg8RcdZqoLccpWr4ChXzQxL1+3tGZ7Ehi+0I++B8GQtWhRL3bTRZYPXOlK7xNIbdJ6cAMlaoOHuh3iFmMQ/jUvoeY7bEsXRSqMk4bBzVxwVa+KcA9463NKTHKxo85a0S14DzzHridYSVIvk+fNSC8UsFFl17JWeKcRZ3YwdhtjDiW9iYGVLpRbkb6M2ySmG+eNKL1TNUz8BWlsBNnO3/Yl7JjioEw9CYly5Sx9lVeR40cBUctKArsN35zqrJRgWDr7tBtXJ/yqijs1nqEsJIAP72uV60CHo67NftZCnSzhrkLbDUPtqAzls445jt58YMlajr4MnsCDIodz6UjQsZZwfgyt1zrXSHt9F7IuPY6gCrlUhMcRxaC1+cM8RFlbK7+N2pHNiIOtemMDMlny/ekwA8fg6fRK90nTleu1qlzdcv3Z+6y1yScgYlKHgt9TAccjBAPmrJf2LNEk6oDpunJDZVCPVsxe4mCvbt0B795xO82iquOSTkWEiDjA2KQvamdtGGokXhC5/So5NJcu3863tYfLGXloM3+tPJlig411IcB2CxeTJnjUHm6hB/yTrDFI3A0NNyGmP4xQaUjySQnyGdWYFFSYusKAS68EUOpdJ83XMYRKlZZOQrczYDlWqVJzZpke8ZcKL+/1UP3vs+9jayegl33x6yE8w/mxwQfEZRznKhgffvHb/SrjQDWE8vYVDu74RoSjDs3WVAsE9kFo/4t+84w9aDTVnwKFSnPHHp22ZKcNsPblrEJ5igjWJ5SsD3DWibCupuBHtNigaY3S1jR475OKvHgE0nu3cEpAFHBLl
 JhwRGLUd
 c0rcHaBF5c7FKROvVYVcacOKxFplkW7s77yqlw5zqf/aDdEiZy+32uox2kEky+qO5EWogJ+KM41miQzHECSk4jCkjV6vxiIMHx7KlzZakcQlBmLPJQEMfJNB/pfZ5pmdqKo6LeXSFs8nudalzaoBHUEkClnW2+GDw9Nlf7YPB7+3c1PSPcY1qVh4YtRM5alqBrrbt8fjrhIkNcelBbVB0vyeNv0rXUc1/ww+/3N1AQB1lKMW4QhRTCaIGifCVzPMF9gVYlyVS3sQRykqfa+tnApdAixrwwlw83eBpz2AWOZLS4bMzX07J6rb/FvfNgc+806rcP8ImdO5+0oolPzmGqHOERx0CAOLgNUJIv2LsiwM4vsZMKofcFpZNc02FHl9P2VdX0ALSnSddVOcDtl0EGaOaXB8YCaRCLQ6otCIg7wQpPpFIQwG4biYNxEydyGouig9ZrriCnleAqlz0oNXnkAfsEsMEzeDKMqnYheDre5sHnJXhgtmTppfMNNhnRko+eSjLppC9Vp9t0yV9jYgJVwPPdQLrsNlPdPcRM0VYNPSCJ0U3AiqxEXjMrRAbALQwfM3EjeAY/YMLjEl3/RpDTIag2DD61wponh367dmPY5WVKb8gPvfXXwy5zueSKvuNr5nPUWEy+e248CXv4O3G6rzWwvZWGhwKuZbS5w+LW5Fn7TCHDrQKYRfb81dEBaDkukH/K/Vqvk8J8R5dSv8d8DxCwFlt3a6HmpCcONiQSgsiX3dzxkbfOdxiZ4U6ab57S2XYTQHI++peXIw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: wrong vmemmap_remap_rwsem and deferred TLB flush rules in
  docs
--

commit c3c4df5613b2a277a9aac991017c9b659a0aeeb8
Author: Muchun Song <muchun.song@linux.dev>

Documentation/mm: generalize vmemmap optimization documentation

This commit replaces Documentation/mm/vmemmap_dedup.rst with a common
vmemmap optimization document covering the HVO design, section-based and
folio-based interfaces, and architecture requirements, and updates
references in MAINTAINERS and the code.

> diff --git a/Documentation/mm/vmemmap-optimization.rst b/Documentation/mm=
/vmemmap-optimization.rst
> new file mode 100644
> index 0000000000000..6b51a7b6f6b2e
> --- /dev/null
> +++ b/Documentation/mm/vmemmap-optimization.rst

[ ... ]

> +Remap operations are serialized with ``vmemmap_remap_rwsem``.
> +``vmemmap_pteify_folio()`` requires the write lock,
> +``vmemmap_optimize_folio()`` requires the lock to be held, and
> +``vmemmap_restore_folio()`` takes the lock internally. TLB flushing can =
be
> +deferred with ``VMEMMAP_DEFER_TLB_FLUSH``; in that case the caller must =
flush
> +the TLB after all remap operations are complete and before releasing the=
 lock.

[Severity: Low]
Does this deferred TLB flush rule match vmemmap_restore_folio() and
vmemmap_pteify_folio()?

vmemmap_restore_folio() acquires and releases vmemmap_remap_rwsem
internally, so callers like hugetlb_vmemmap_restore_folios() flush the TLB
without holding the lock.  Holding vmemmap_remap_rwsem across it to flush
before unlocking would deadlock on a write lock or a recursive down_read().

For vmemmap_pteify_folio() with VMEMMAP_DEFER_TLB_FLUSH, the caller must
flush the TLB after pteify and before remapping starts, while still holding
the write lock.  Flushing only after remapping allows overlapping PMD and
PTE TLB entries to map different physical addresses.

Stating the locking and deferred TLB flush rules separately for pteify,
optimize, and restore would match the code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213040601.9382=
2-1-songmuchun@bytedance.com?part=3D3

