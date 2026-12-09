Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 648B2606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWs3nRpe
Received: by kanga.kvack.org (Postfix)
	id E19696B05BC; Wed,  9 Dec 2026 14:45:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7C766B05BD; Wed,  9 Dec 2026 14:45:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6A446B05BE; Wed,  9 Dec 2026 14:45:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A21256B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:45:08 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 37B6E12050D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:08 +0000 (UTC)
X-FDA: 85525473096.01.3DFCCA3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 998DF160006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kWs3nRpe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845506;
	b=fUDOQTXYDhzPjODBEkifXFaALVbTFIzAG1QClBNM5VW5Snkio7moG3nLFUw7LQ+bfAGPl9
	XQM/xc0rg11BQbBJRQD8U+hg52889aOPXMpUwnEBFRgzZPZn8olSmmx8f5j0nhTzH191Ft
	7YlbvopN9IhumAWCBlYYMypqvj+1a3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845506;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PEk7d3TFbM6oqxYdVV8kpohEEwG6qXZRicPCH3x2b90=;
	b=VFpRoIC3qKwrZd+D5tvc/A9Tgpsjo6YH6QfwVlFkc+bGksdPBZZK01ucmv8XBUgd34RXfE
	/vngrHxpzqstGJrVKL5PgyJre+l2Xy/ADhKy0wHrRof4KxOpPtEFYqZinId/+nxVkRjbpV
	qa3eTG2JBfq18lwAYtITISJ3PF6sau4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kWs3nRpe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC0194471E;
	Wed,  9 Dec 2026 19:45:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90201F00A10;
	Wed,  9 Dec 2026 19:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845505;
	bh=PEk7d3TFbM6oqxYdVV8kpohEEwG6qXZRicPCH3x2b90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kWs3nRpeCbKxH/7Z0DBnP392qnmUtiCU+fOj6++w9pdXTee9rnPrFi2xR2yv7s0Ce
	 HAAHj6PGSJM3KXrKbyNUTyDnkPo6azyI7y427sPnDo9UoqE6gD2rvAqOxHz31J1EDq
	 DqckQot85YMuZNd5EdaHryowGCFKeWr2Nq6z3ikHOIvhAkWgqZ8COjloXsMH9+xlPa
	 1Yz7wp23VqrbzBs1kq9qBzr+vs3Q2qcC45Dj/XwHPcCnEZD7Qr1uA6Gk0kDZtu9b/4
	 mfMPeckWWDRDAdKAMtw8Jd+t7Zc42+4mDbcWvhwssuIdqi4HJXL3z0RypxX/MlsW0h
	 kVHdN4rYKYrZw==
Message-ID: <sashiko-outbox-259538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/5] mm/madvise: skip the folio lock for exclusive
 folios in MADV_FREE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-6-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-6-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:45:04 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 998DF160006
X-Stat-Signature: cfapo5fadc3n4yfs7pjgid6tee3c37q3
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796845506-651382
X-HE-Meta: U2FsdGVkX1+VupZ4fbznrnsc9JwLPzame2RFNkGziwtocC7dFS2PH2iN8v/HxYgf10+KcKhf3UFb9HM0hCcE8zxi7vY5nZ8ctkesqRL1IuIQLg0f5t/ORdrMEIrg4URYc8K8Wx3N4i2z7tcBTESQf3/mB5qb/Uh1YVOjgSFfT+VK8+lVrVlqwZ+Q4MZXHI9ufOJvHmKImp9QgoxjCdwgOrDq9f7NWxXSzEmzfgFRrw7ACavLk73sesaTUHUDufnOgT1K8YyWbv793KJ+Xsm8zSoTv4aj83TUoAD8M5lQlQt4tsyMGIeN7aS0oQ/Ep3D9TJHPOOSnzuYD6EIiRr2lCb2Z20BcWzR9Isa2L/OwoRI0XFW0pwLAVpDKEzdx5XAoITQTca11yudbdP2edSfo4Vso6eUqOKU2TG/5BjeT5GHrVYtynru/3sR4WBmINZfoqjCSBHGT2AEKEDGQaw0sKhu9YdYj5K7Y6+XfZEg21P1OezawAeHPMo9teasvyb4pWzmaXNlpMVn9C/gqnl77mV+Tq/fZfRQIXerNO6U4IWolUGQRGpvkeN8+KwxZivvPoUYjl8VPOn7S785y0h1nfQr4rW1b5Fj6W4OIE1L1q5cl9cnSm+7ZmNAnoXlWYxisLJKKAwPax0lAQSjZfAJpgLNZUdqJ3imi70NKGkIZ+TBeTROnmqwoMjl8YNomuXnynU7BZuEFNEghlDpnIJyAMEu4ZOIy71qiaanG6u37Itfg89Zpt4a0ywfArc6jWAw+AFthhk4dfY2ktARX2iIjj6ka2kHeqcMpt9U4T0pB/eRp9BGd+Sp+b2X8yCf/RIsEuvDubTikjlgp94Sz1y41oEj41vxbLLsrHSpMI6sTea5sHizKAenEIHHh3QQWN/2856FRBfaIcv8jmcVddWGIPgbRU5AnHVkG1HefdJGAqDcC9o0D5HHMa74ypU5itRdXEg3QOcgax0LbJc5ojXz
 5b9obB10
 5k+y4Uf9uN0jult10yVic/5MPTsbk5DCzji3N6KCTBIZzkyu0VQCr9TBgSoG68jmboRp24P8YGCTFrue9OedwlW6otOcQLkpaQft65YncVrQIbX2OoHQKKqQTGZyTr8F1Ja9kWYjmgJq9Cu/mFVSXt17uU/NWGYZ82DH3hCQsYUr6e22OBND+NmLkp7Xw0Nnh833OrAO282t1ucqruH+x9RfumN/jZo+Tmuej0hL4N7vJfF9tBaRwNvPHmy/3adBqlu0w/5xQHD5wEIPxrIiJXecAhRjgW/VLnEtj/GIpp3gPi4UvTrsf40ImQgQqFt1iGvcSo5tsNw0Vxa/nSfUJCB9dxbCm8xR/L3bBmFIzb3gUS8MoPGfU1TEaC50mHELiHCAa4EY1OMiHvTt32xMkJY08juHkpzzfkXyJ+Lc7cSopzfuX8MMvvScRW9XTWsvLjffF2tRdxogsTCV0UZeCA+NOCo16NucA8uI6jkhv7C8W1CXMqurYFCOYFYECUMuohsmIqB8UFWuanjyUOUtTpDK8aptqwL3oC1V9o5tQYMdNrB/MYn6zQWwg1DmC9WmYLNDdFueShrdFCJIb/Q4guSsrwCuYvvMhXbZysRpn6S7YwmnKF/WAFV/PiNFmxJeVlccpe8rDk56HsNoccRmFPlJ09+NAa9cU6sa9TWYx81bsI8Dc9Vo2LjUzPxrjVOdP+dIG2po62DR6F4CAN4Yi5HJYUjj4G27orCI+kVySxJVEniYrh4P/Xxi91P70bMOgsvZH9+ZgYulxZ23jAkwxQKA06N68XyLpZ7d75dDv7Igf+o4uhJfpz3G0Si7PpPONc7fsxo4AMkO6MPqpy8YRdzbLghIZewcJoHgsOXLSisc8Hs4gh+wASBQ3HULmSicHpaHi+onFMUwoFZA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: madvise_free_clear_dirty_nolock() sweeps O(nr_pages) tail
  struct pages
--

commit 93d106620db1d9848ae455b0d336eee803950069
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm/madvise: skip the folio lock for exclusive folios in MADV_FREE

This commit adds madvise_free_clear_dirty_nolock() so MADV_FREE can clear
the dirty flag on exclusive anonymous folios outside the swap cache without
taking the folio lock.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 0940f28db71e1..b8b90c97434b9 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -661,12 +661,54 @@ static long madvise_pageout(struct madvise_behavior=
 *madv_behavior)

[ ... ]

> +static bool madvise_free_clear_dirty_nolock(struct folio *folio,
> +		int nr_mappings)
> +{
> +	struct page *page =3D folio_page(folio, 0);
> +	int i;
> +
> +	if (!folio_test_anon(folio) || folio_test_swapcache(folio))
> +		return false;
> +
> +	/* KSM and forked folios are never exclusive */
> +	for (i =3D 0; i < nr_mappings; i++) {
> +		if (!PageAnonExclusive(page + i))
> +			return false;
> +	}

[Severity: Medium]
Can this loop regress PTE-mapped large folios by scanning every tail struct
page?

madvise_free_pte_range() batches fully-mapped large folios and passes
folio_nr_pages(folio) as nr_mappings without touching tail struct pages.
For a dirty 2 MiB PTE-mapped THP, this loop calls PageAnonExclusive() on
all 512 subpages, touching 32 KiB of cold memmap cachelines.

Before this change, madvise_free_try_prepare_folio() ran in O(1) per folio
with one folio_trylock()/folio_unlock() on the already-hot head folio
cacheline.  Restricting the lockless path to nr_mappings =3D=3D 1 would keep
the speedup for 4 KiB pages and PMD-mapped THPs without this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D5

