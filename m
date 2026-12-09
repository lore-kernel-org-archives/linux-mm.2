Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 267BF606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArnMgxSn
Received: by kanga.kvack.org (Postfix)
	id 2C5096B05B1; Tue,  8 Dec 2026 22:46:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29C786B05B2; Tue,  8 Dec 2026 22:46:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D8FF6B05B3; Tue,  8 Dec 2026 22:46:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EA6AE6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:46:45 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6FFA61202AE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:46:45 +0000 (UTC)
X-FDA: 85523057970.14.90C42FA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id C40EA1C000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:46:43 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ArnMgxSn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796788003;
	b=KV+NV7tXDmh38gvfyVbCBMkVFK8IivEGXU4RMW4t1fJCWAeC2jTJJ5Pyy2Mq00vdQusJB+
	c4PBuAKwdlYGn7GVv9trcxg7StcbXKy5fLR8w+oVUGDjuJNRU+2JdTCuv8SZf2Lae0IsJd
	dqIpbtlbZbQOvCyqsqW35TfcHHMUKsA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796788003;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=alt+xk+UL2NsbAb6ak/LdNrIY44Ev37Yc1HCB/GSg3A=;
	b=ZVsUKeQIIxLKsIQogoM3COb8DDeYW4MqkAFPiLH8pur/a+gTlWay4jF1PvehFKI4y5lVIY
	1ad07ywEA68Xklpp2rKIBZAzu2Bh3uPuguexgcZKctTiRMHIJ5tW9ZuQ6REJFnObWKLGT6
	olI/2t4agB4RNflVKj63qyNWEdH8Dhs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ArnMgxSn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0840B402BF;
	Wed,  9 Dec 2026 03:46:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FCD1F00A04;
	Wed,  9 Dec 2026 03:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788001;
	bh=alt+xk+UL2NsbAb6ak/LdNrIY44Ev37Yc1HCB/GSg3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ArnMgxSn2RkcTEv2L8Uv3lzzcuFH/tL+/esdTrfhW8vAuGVwsU2KVxp4SM8462E+n
	 6iPOkNCuGzOB/BQRYzkQM2Kw0THYIWGDEbcTzDDyEBFuQ1zd8h3oD8XWrMd2qAalfB
	 M9NHW4UxWc2AVVfPohIlfX0rR4InAS/YxQcA0PB3PK6ell+tbLTPYosa73UXe/klR1
	 n3rFimHbYNaDi0juBZh1NFbc6ZYMHkNHq+cEf7MmIllU356wWsT2ZY+UCT3sjYEDTU
	 5qxRucSzNfYY+LiEMxSWGnySc8Wd3WalbNd+kmIHL1aJVArC/KdaS4LoSHkBGZF79h
	 Rg1EPgBrdislA==
Message-ID: <sashiko-outbox-257994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm: fix /proc/kpagecgroup oops during large folio
 allocation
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
In-Reply-To: <20261208-kpagecgroup-alloc-v2-1-06a9ba0f700b@samsung.com>
References: <20261208-kpagecgroup-alloc-v2-1-06a9ba0f700b@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:46:40 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: pf8pwfttoujbo4cxngtaypkm39nsihm4
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C40EA1C000E
X-HE-Tag: 1796788003-777990
X-HE-Meta: U2FsdGVkX18BjKsqUkHWffMXhjDovK/PArln93oSKat+PNeLp/6dF1z5mBJYSAsQNSizwOsUltvRW2xYKdG31KjR22uR0Og5Wod4N8s9gHShXc0whMaw7joGkHCVNGl5Y0t2vn+dfr7hMwvRdyx2DvtxC4A337i7Rw0LFXf3DaspR/FlFKRh6bn96CQO7K936TqrnQ/p3rXjFmDMQQL7baVvI6Rfwqs4JD0ssHdRtje0I9RwWjvM2AdxRA35o/AGxJSTrGM6+g0vsXU8QR+K29Y6vGcBXLh0XemdfWNm1sACZB2D/hgQMUIOqj8kC6uJn8YVfQwyPSORVBIcnfLuTZlnX653w6jaDOVxoGaQqUqOPA81cZO4i8sx+GR08KxUro5lbDNobo2dOBb6ixwreyyA0cpd+/BvdrZwKSwWsyEoLwRR4Wk+6BQ3IoN6CDytCeB2vjSObU18LakohqHH8Tv9DaNN9RkR3CKHd7opzhYklntfoUvAeRkxCWHrRCUuaYBlvH4zm516dX8yFcLFPM3REXOnKbnTFqAImpM+UlPVdGe0qe9aEbm3pvwDIQNXIa3hcHoe8zkUW4SiOyCDQujFLCjCSZaCxwF0jExHzSsWP/IV6q7Xp58AnpNVPRTtWofFCcy41hLLfC9Q5supobrgXaaJjNMn6WIcOZAT8OTG612QxAB73Vs5LixJ3QvwExYs09N9x7AHI4WDF0kyDW8NRFk5oEgbA5v1EoiPJe/T6vWkUk+WE7e2WkEX6buhw0Qt19ReowoYEs7pbwtsIUHntNogNJztHv0ogOdzNqteinNqmF8R+902lPkn0XlRu2pdNaSDZv536ONey4Na0uoncppRtW/JnfaSQ3NEnIqLRbKTlHuxFZLrZYziXNsxqk1rHikgMdmj0IcMxz6IttAwFBabH8sl2cALJrVoHV42Yu0yr/bDNbj9Nq1eIdm8ZmDEmmv0ImR+s0PAZI6
 fZNBwzFr
 bRfoqqbmgZ9Dvs/DLMYayYLKVU/8zvKmFJV6LyKGOe5kr1fKMaiSJsDAP43kOm8DFaql192DRMAEnMzYlh6aupji44jA4T5DzUEPJoCP9LTYzZ5WN1lIHmnPijvsz82Xh034xsyWb0VdKwWtjc06BuvEo6kbPiXhRWJ8EbOSw81Mcr67/v9NsnFm60rF3Yet3jpht3icT9ErjMkR7/qtYho3sOf5akiK3am3qf+LaaHlZr2ua2Vn0GqUspYXF/Tzki8B0OtiEQOHBZiLslDgqzx+USu/S1hDDbm/w/L/v48ca9Bn1Jpuyy7iC94Nit6nJc8790y+34M1/Bx3qVL/hctY+TmWFvbyPa990mM32QJKTM0qVuPe9OSnfmF29Vmwa7zU76cTc5/ev6aLGB8O4QvXHyZwaP0sQbouSnocPv9sGwEmeqo8vS259dMhikHwgOAg9ln6s+xBgHponXSd28ZbYmXCpnSmQTZU+Ek5hxPXHEZSsYrr1sAiS6uBGH6ppP0jRK4OSpXejEpq9XrTZVhuO/HYEmvYTNf/EwFhGxn7iL84Mc9O0Wifc2tI+im/9GU64k8I0HAq2jrDXtRSMEm9gWd8+A/MbplIlw010+itpSMqImXDitEBqjcTuG3SBspm0EjpYPr3AHJpBVoTiZyoZXJ1zxjS7RaxZ1sCG+aMqhXh8V7DG/1+Rm4lgrAwBXy3TASS63p8vEZFkKjuc/0rJlH9xJH2LtKweLyzdc4Rq/xP61lmX8yWBnr1jh5ExrgAYXqKpt9ayUfqt8EnY9VKT1A==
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

commit 5cd5a0027e4ba01ab1493918142546eb7d4413ae
Author: Daejun Park <daejun7.park@samsung.com>

mm: fix /proc/kpagecgroup oops during large folio allocation

This commit sets MEMCG_DATA_OBJEXTS (bit 0) in folio->_nr_pages and widens
_nr_pages to unsigned long so lockless readers of the aliased memcg_data
field do not decode _nr_pages as an objcg pointer, and adds a PageSlab()
check in print_page_owner_memcg().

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
Should folio->_nr_pages be written with WRITE_ONCE() here?

Lockless PFN walkers such as folio_memcg_check() (from /proc/kpagecgroup)
read the aliased memcg_data word via READ_ONCE() concurrently with
prep_compound_head() -> folio_set_order().

With a plain store, CONFIG_KCSAN_STRICT reports a data race against those
READ_ONCE() loads, and the compiler is not prevented from tearing the store
and briefly exposing (1UL << order) without MEMCG_DATA_OBJEXTS set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-kpagecgrou=
p-alloc-v2-1-06a9ba0f700b@samsung.com?part=3D1

