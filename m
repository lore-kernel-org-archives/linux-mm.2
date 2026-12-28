Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93C8C606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 12:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meDGoy3a
Received: by kanga.kvack.org (Postfix)
	id A11506B00EF; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C1586B05B0; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D9146B05B2; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 64FD56B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D283512041A
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:21:59 +0000 (UTC)
X-FDA: 85593303558.23.B408CD0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3A34F80006
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:21:57 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=meDGoy3a;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798460517;
	b=2KfbumjIpFv2EjuM3U1ZKBnRKJJgWZRaXQIfOGw6k++w6sO0kb6ULjOhSMZDdjb3mvfLgJ
	lXm5YWxX0aK9BulpHgYG5GD/pOy9JsNPFiJ/D5mJ9BxO82CLncyxAdQhDxFFm/4jnifuXh
	nR9MfRezwLaL1HLdofIwQjALI9ZiNfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798460517;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uG25A31ejG0XR/wJ4j7zAesJw1J9ZUE2UPGud8irJUI=;
	b=EsbayN8uc95D+s+NWDL/gFcbjjfF6QRqVogGbJ0q3et7IST+i0fzpZvRdkdyzqkQp5jefB
	Bz4Cg1hdjxbFlL8NQJjzIjXyIAD1AWL64fUs2JiWGHueti/HPSxTp3puXPwObKQhxXC0zm
	pd9Hai9R7MJe3Kt6kmAtXtyBbCwRimk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=meDGoy3a;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9062F601C8;
	Mon, 28 Dec 2026 12:21:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395A11F000DA;
	Mon, 28 Dec 2026 12:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460516;
	bh=uG25A31ejG0XR/wJ4j7zAesJw1J9ZUE2UPGud8irJUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=meDGoy3apHF5Aa18ZqXykY+pl4e0F3DMHPDn3Hb/61Xak29uClQLusjyZQY25+0eI
	 JANMCoKy5pATLcTDgmO1UdRAkRh/+awtHPgqOKyjgHTgT9aGDzrb2/UyWdRcNQVLBj
	 kudmYGtM0gBkCHNEvO3NAkBvKexpJPPOU/lErMfw5VwzDPeymCjEnAYgJ8WseETTiR
	 fEMqVcv5lIYI2RgqfXO3dHSoTWbY1YfnoaUhSYFGOGfVMscdzCYLgUcSj9yaDmhUI/
	 ErPHHXmNBwTOmDiWrMh6cd4fIFz34IetE1xi8tACPH1e6wtG90wpKOwJ0EZY02hQgi
	 eB+ReL4EmbHrg==
Message-ID: <sashiko-outbox-290365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthias Goergens" <matthias.goergens@gmail.com>, akpm@linux-foundation.org, linux-mm@kvack.org
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik
 van Riel" <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Minchan
 Kim" <minchan@kernel.org>, "Oleksandr Natalenko" <oleksandr@natalenko.name>, "Brian
 Geffon" <bgeffon@google.com>, "Steven Barrett" <steven@liquorix.net>, "Suleiman
 Souhlal" <suleiman@google.com>, "Yu Zhao" <yuzhao@google.com>
In-Reply-To: <20261227122107.169580-2-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:21:54 +0000
X-Rspamd-Queue-Id: 3A34F80006
X-Stat-Signature: db98izau8jg6kj33oiyhyrzc3mrwt9rt
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798460517-768895
X-HE-Meta: U2FsdGVkX1/kAxwGRBO+X2q33hsUhPxmH3cfTfUhams/ZDOltH0GeHQEK43xlMyM3S+fyTbM+EFD3qt2TpHaVQn4M8SVIu/H7sBy5ilN8ncAoZXw+RNCDS59otJBmBNU/IAMOIzbWYqoPdD/EOSEvKWTNV/IDR5JBAhdB/ERQEqidFxl5icG3YZq5bUiogl4FXd6W6K68CMJrSdf3t4KsqIYCN4B21DcYX3fPzKpvCftR8yM67TpAr4OMUQcPSfJBV1aZsX1s/X/IX2rYGvTcCz6c3q+atrldtRVdwqPJD2vZUZ++e23WTL2x0woykhlMqvwPpY8Iy/TWerncRO+BpEnV3IplXytDGKCE8AVhPeFx5kzaBQZlJF8tEIBpvlLQgpQZ7tpg9BTPZ8xK1koIDEomKM9FcXgwQIRGX19z11uilHyJ2GVUIvtwD79AukO0bGGl1ZTVQRFLyQ5WrvW+YYgmkKak3JAxbANiHrCF6CienM352h1tN61oNRcAY5TBBFJ+onzvPYxCymoQTtm//u25hy8ODNEfxXNCiAA1KoLFBJcIo9jS2wYxgEkjDWYA1qi/YVurpvZ3BPY+S1Wiw1lrNmd8PVocp3eBPjxsIOAn8Vv1G+FoN0kLddJtc9VfBq2jgv2JpAq8yIxmaVcVTHHx0dIWtnfJ+cN9ON7HlblpBh5OAdY59S19M1d8lRKeMDtD6xPNMeBnSTRVZFMOpQK46LgNXSJpfS3dH77BsKGY2ii/d99gHg2IQEiARQOBVlAcXPwTzfnfMY7G5HtgEwrdW0LbxyANpF0SIjlD1p0qZ3l8s7b+reUAvDhNZ2Fl5h0H7WpwGf68pkuizf8VPi265nmSwikQnJKT6WGVdxMgPtC7XajLUYmDsJFAJ0OuzVWu93gtmhBdVtiqJE6G7OF/x2vCXHJ3fHAC/FNfsf6kgVa1iJ5+7F6uPhYEjQGqPAz28EkyN79urLbmYH
 zMTa7Hic
 H6483Nrx4B+iyoZXslpIblXF8XRNdOzY1b2WzGQ/J29cCdKDto/HqIEEjxZwjCSapDqrT2Z38CJhDxSaef9NZCuTiIVu17M76Qz43dYk5r5ksEenv2WqHssXcVGs2BK7YDI2cPArCKolvIWwRgODydtmptXB6TafnkhmGIxlA4+89/+2AJ8z4k/4SabNZBQ9JLZGCtrgHDh8so3RM33wsVrM79iVVhHWNVF73CMdrDdhrrgmkZQBh9YpXAyryZr2M+4DSUfwUoqUkYJKkX7MPVjR0eq0K7hYnG962TkZF21JM5RD5Y3+buGYgBWXjGWyb0rJiYtVK4br8JGd3RXFYKzTk+68JxLrugaHH8j1wMbf/4eJA/U/52vtCwSP9lYD1DSX3wAcLkaakI7Aqvr6l89/BoQ8A2i4n45GPXWC7QApAA8zu0Q+CugnyGFilsF3W/9LTm8JWNiwBpOdpzPg8n/54C9Z/m78vuh7VS2iwNCRj2tXvryYeFkhA5OaINDMr0RvUUi3GYLcmKsq4hfFR4bXE7QqG9gZBH+gbxxycEijLxPTfHfNWDO0JtF0PKo1LP19FIVo8ype0+41KgKK2OtmvoQrbJEz7bnthfh4977F+nrC9GQHLSYmB9MlsnBuOelZMnGHbQt9O2O4IHFN/b4/YrvOgDnWMRGKOUeBw7TrgIWVP0OV+/ZZXv2FaALgy2RdJIVvxceECKdxTJ9+DxSfISi2W+QWe+Jx3szKEYmuJDmx05+iJr1qaGYQ0MQs3ORpSGuDR6JGHCvigQA0bj5IDZ4TPbxB92gJAO/rMwiNW/DMQdFNpK3VStEKO7Xso0eV4BUl9CSVNuQkHBqlFodErTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: blocking rmap lock at priority <=3D 2 stalls non-OOM
  reclaimers
- [Low] mm: blocking folio_check_references() holds staged.unflushed
  folios locked
--

commit 2d5c8a17da0dba4f8811a647f507cc220ea6b01e
Author: Matthias Goergens <matthias.goergens@gmail.com>

mm/vmscan: wait for a contended rmap lock before giving up on reclaim

This commit adds a try_lock parameter to folio_referenced() and has
folio_check_references() wait for a contended rmap lock once sc->priority
drops to 2 or below.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bd966d911f04b..d5f9732af11e7 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -1118,8 +1118,13 @@ static enum folio_references folio_check_reference=
s(struct folio *folio,
>  	int referenced_ptes, referenced_folio;
>  	vma_flags_t vma_flags;
> =20
> -	referenced_ptes =3D folio_referenced(folio, 1, sc->target_mem_cgroup,
> -					   &vma_flags);
> +	/*
> +	 * Don't wait for a contended rmap lock, to keep the latency down. But
> +	 * a CPU that splits a huge page may hold the lock of most of the memory
> +	 * there is to reclaim. When about to give up, wait for it.
> +	 */
> +	referenced_ptes =3D folio_referenced(folio, 1, sc->priority > 2,
> +					   sc->target_mem_cgroup, &vma_flags);

[Severity: Medium]
Should this keep using trylock for reclaimers that do not trigger OOM, such
as kswapd and node_reclaim()?

Gating only on sc->priority > 2 lets balance_pgdat() block at priorities 2
and 1 on a single process's contended rmap lock, re-introducing the kswapd
stalls avoided by 6d4675e60135 ("mm: don't be stuck to rmap lock on reclaim
path") and pushing unrelated tasks into direct reclaim.

node_reclaim() also starts at NODE_RECLAIM_PRIORITY (4) and loops down to
0, so it would block for three of its five passes even though giving up
just falls back to another NUMA zone.

[Severity: Low]
Can blocking here hold unrelated folios in staged.unflushed locked across a
long rmap lock wait?

In shrink_folio_list(), staged_folios_add() keeps up to MAX_STAGED_FOLIOS
unmapped folios locked until staged_folios_flush() runs.  If a later folio
in the batch sleeps on a contended rmap lock here, tasks faulting or
truncating those staged folios will stall behind it.

shrink_folio_list() already flushes staged before sleeping on writeback.
Trying non-blocking folio_referenced() first and flushing staged only on
contention before retrying with try_lock =3D false would release them witho=
ut
adding TLB flushes in the uncontended case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227122107.1695=
80-1-matthias.goergens@gmail.com?part=3D1

