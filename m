Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3129F606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNSlG+MT
Received: by kanga.kvack.org (Postfix)
	id E3AE16B05C3; Tue,  8 Dec 2026 20:11:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEBA36B05C4; Tue,  8 Dec 2026 20:11:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDA666B05C5; Tue,  8 Dec 2026 20:11:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A1C306B05C3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:11:33 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 24D57802A8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:11:33 +0000 (UTC)
X-FDA: 85522666866.30.E7475F9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 78018160012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:11:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PNSlG+MT;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778691;
	b=34kmj2puH+IU4fcN6DsLvqYIrLDvDf8oxFITJ1uEkyIzZ4XX6Yyf6PM38dni/t/DGwxhuM
	PyX+vJBUGzLzMDwl6fwtvYWCSWrpsJQwuz8b7t9CPxI2R0epGha167TRIwav1uYiNEWJ19
	jwwhTBPcYWlgbN5n2UAr/fKNXsccVJc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778691;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J/0KyBcmy7G76ucI+1SfBSRpgj7sab9/vPnRpDI6+jY=;
	b=oGHmBYGwodrYVkRIfNuj869qKqrKXQ86DOz+9LbT3cl34R3FYZaiq8Itu+Rv7y/i65yFJ4
	eck/vjtAFLeuOMEOQR8weTFjRFzFYQ9cbZUWUC4Sx0IB6nj/iObkkYxTtyNzDmnetn+REe
	tP5cgHGmm/iDkmWEZYsQQMLh6gFHNkQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PNSlG+MT;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5D1D60D07;
	Wed,  9 Dec 2026 01:11:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F89C1F00936;
	Wed,  9 Dec 2026 01:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778690;
	bh=J/0KyBcmy7G76ucI+1SfBSRpgj7sab9/vPnRpDI6+jY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PNSlG+MTYceM6uDsOc/uhAaNjWnRvegcwUV4FNWYNOGSBfJcCEWjPyMAA65aspfJo
	 nbHSL9kQT0MFp+GxxFFif8zZIh6c1dU3AZLkn4foDYM2xvFkw9YuHAftSvso+E2kb2
	 T1hrOUHbhSgpBE6oc2SMHDxwPGkcDc/P2HUW9JOGQ7MpMioTj3VhetlqXsxvZql/Oe
	 pik99m4eLOX8ccPu4Twody096C2n35ZSypBY6QX2BeAddNDaY4HRL+QDjOMQb4WROH
	 ftj77B0dGJL71FbMaQdSTuCXVAEmWAfOf8L97Faw4uM1cjLZUhp1RzWgDXxyN52eqk
	 rRN3BQCstMz+g==
Message-ID: <sashiko-outbox-257764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Matthew Wilcox" <willy@infradead.org>, "Zi
 Yan" <ziy@nvidia.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Harry
 Yoo" <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 01:11:28 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 78018160012
X-Stat-Signature: rajmg3qb61xihetq1juxsa46u1yipyhs
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796778691-39508
X-HE-Meta: U2FsdGVkX19qyRlEM0DvwOOgiPluj7tAT3kJ1HP0zb4qOLboTK1NZO7p6mj8rjD707FCFQPOrPfb+M4qGbk8ErjAzDT702SQ1Tk8k1x/oluiv2QLfD78S9sNJ8WIM1dJnsZF6+cISiju4G4ngm1NrY6fuJz1CABpZR8IzIcjFxPrCCjM2w2tHjdixFBEbJ/1keuxbXcVbNNBkmA4jnp+3V4kL6FBL8G3mFuzy8E3efIfpPC2uB0VCW7g/t7ATzts+YZlB9Dq6BuXu68us12zyBMIoaz+vF4E0sfGPreXVb9n54ObRjjxsUaWTfE7O8en6xuIPewES4QQyjz98vMUX9TdJXz7Qqgqbp6GdMY5XxkJ/BQ1s7xki73LRyUOtZ++lFwrWlaDOE9zfcuuBku0gBCKC0a9ZdPR3AAjm2Pc5hoH9ay3pGKQdtnK7bSqHiGkW0XF/V83sCDHVg8Gbq+rvSnJKNqXA7wk2fMvKacq6+ios5FjPNdDfB7AE111zvON5UDDoK5vRW9Fj6m889T9RCzc4jbDKNG6QzxuScM2b74SCYFHBbNCd0H0gzOKCD0G1mpcwqexep/MMy0vhZ0xZfvyOEBygAtaa5Op8K99kJ99nLXW/FAygqQUmyQIqeiD+GMOgV4LnOPRyKV5GYB7bHwS2V5yq3LoB99z0aMqRc1msZxnxL5xocyrFCN8E3n3uGsvORSz88w9Cu9lDPpcaUmblyeri5f48j5/+f2iCcAilfpK1dtJDsxDjdaoA3xE1Dn6tg5q79UVMTvG9ai8FaofIUjeyWa6as2PQdcqrgDOrlJ/dlAyvC17oSKlYGOF92l4MSWGg/A3A6Qp8P/oOOI3uwRiB2BucP1e70NpkNxQaPux5KX9CYk71BftwDkfaQPFlOmlyHsj9I6ocwh0gaK2NT1X8zS4q0JCUDeSykfPgy8cQFOXyrbl61qN0J9Fd7jgRkz7U35ES9x09Uk
 oj/Si8RO
 NUWwfEQZQkxOlTQKV/JewobMMjEqRBOwQxa6Rn/+rr1SN//gnnaBfnQABgTFz63bex3iuBvqKNoJ0B/Htqhf8alzLiVG6TZGPq0lnfaKr/MCYrHeoT8Zi8M3TiLLNFLNf3G+NNgCzuEEwi8NKjstQ5b9Io9/EwRSn6jTm15zc5iaYoLf0q09tUBNp5QJUtkAhEf6bijKa9Ar3kUmqwwhgxMDPDj+NgEUxvFr0bqM8n5MPgJFnaHxIfRTqk9ZP7N52nhX6W5r8EWPddtVbn4elwEtfcgkaUoFrNHm3MVA/eN4aWEnOAdWx+7wbXU/HkreNXKy+BoQWH86V3YGt9B348Rdn+oX57CKnp1g5r6U9WY5MxqeDCelJkbD+2GDeROfqRSLrZKdENDRHk/uyvfPkkUhAEfoIT7x80kb7CwvMY/P0DYRjeG44gfThNfioUvLFVUYptAf4gHyYZ0S4OTc5hRopa2jnO6EPfxo1GrIjZoxgSF8qgqc2K8zlV5V+56u21B+2r3GCFkB824zShcmX7T7LrCwsC3IaBqXigikpcFg826bSMGJwItOWw/I6bZ9IggFQF+hVS7gHb9i6pxS6n7ToUUfpgbgxyMij21oNBQUdOUxeDYbvJtAyccF0gA/rXQYYM/t5BGmcZEvMSHaMBLQxtAaac6zqDmmXOooyoU5xpqLK2l4S2aZxFkM3wOhS8sZWTtKqxeoeb9+m6zbSQTdqeHzL+h3Q0IGJUGQyvxI7SEqBzNo2OERVa98QJdjgZ1sJ2imyO7v29yCzIPULKc/I4JPoJrXt1rzuQVLnOGimgftXuLDuIfP9L0etVy8+4HZJJKkU9pbIeg/QGJzb0oLusjk5dfugk3K2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing WRITE_ONCE() on folio->_nr_pages in
  folio_set_order()
--

commit 7ec5e0cc29ec25822861dc58a86142d717af37e7
Author: Daejun Park <daejun7.park@samsung.com>

mm: set bit 0 of _nr_pages so that it never reads as an objcg

This commit widens folio->_nr_pages to unsigned long and sets bit 0
(MEMCG_DATA_OBJEXTS) in it so lockless PFN walkers reading the overlaid
memcg_data slot never decode _nr_pages as an objcg pointer.  It also
updates folio_large_nr_pages() to mask bit 0 off and restricts the slab
message in print_page_owner_memcg() to PageSlab() pages.

[ ... ]

> diff --git a/mm/internal.h b/mm/internal.h
> index 8942e57744a96..df0a04e920707 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -785,7 +785,7 @@ static inline void folio_set_order(struct folio *foli=
o, unsigned int order)
> =20
>  	folio->_flags_1 =3D (folio->_flags_1 & ~0xffUL) | order;
>  #ifdef NR_PAGES_IN_LARGE_FOLIO
> -	folio->_nr_pages =3D 1U << order;
> +	folio->_nr_pages =3D (1UL << order) | 1;
>  #endif
>  }

[Severity: Low]
Should this store to folio->_nr_pages use WRITE_ONCE()?

folio->_nr_pages overlays page->memcg_data on the first tail page, which
folio_memcg_check() (via page_cgroup_ino()) reads locklessly with
READ_ONCE().  Without WRITE_ONCE(), the compiler is not prevented from
tearing the store and exposing upper bits without bit 0 set.

Because folio_set_order() is inlined into KCSAN-instrumented callers like
__split_folio_to_order(), this plain write also triggers a data race
against concurrent /proc/kpagecgroup reads under CONFIG_KCSAN_STRICT.

The companion zeroing sites in free_pages_prepare(), folio_reset_order(),
and zone_device_page_init() also clear _nr_pages with plain stores and
should use WRITE_ONCE() as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-kpagecgrou=
p-alloc-v1-1-8e17e17687dc@samsung.com?part=3D1

