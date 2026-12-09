Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DA0C60A261D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm8stwZd
Received: by kanga.kvack.org (Postfix)
	id 9603C6B05B1; Wed,  9 Dec 2026 11:50:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 936FA6B05B4; Wed,  9 Dec 2026 11:50:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 826F76B05B5; Wed,  9 Dec 2026 11:50:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 58AB36B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:50:39 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CF2CD1C36FC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:50:38 +0000 (UTC)
X-FDA: 85525033356.10.004169E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id E874F180010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:50:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fm8stwZd;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835037;
	b=XrqTq/ayGux98Bzaa0RoAHqKmXp3LwqLHOrKvbtEMq46j9m0iYeuZmIJByBhGvxfzdd4wd
	MYb3fejR8XexidHhdUdpT5sg58scN6spJnUnP/3AnomfeS4tRu+Y0zy0wd1HD4kMLtJWMn
	gwlh2fdJY0CvjbIhpnBygC7AbW7ULTQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pP8XejYVfU4xPcSAr7NDR4m21/TReirMJ6McI5nDC5w=;
	b=SuZgv1PJXJxCh1jSBHxg32WVvVd1G4ZeBefoWa/PDIq6wSRt3vfcbJt13ynnDZWwPOmmM4
	/58pnO14zuaA14B3tCAOIixZtBDM325tn0uTlTFVqdar4FIi63KxqD25L1t1AxQzfDfKm6
	Wt5byHok05y5DufNmM4ZIr5XvFStzHU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fm8stwZd;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 31DAC626C6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:50:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA7C1F00AC9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835035;
	bh=pP8XejYVfU4xPcSAr7NDR4m21/TReirMJ6McI5nDC5w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fm8stwZdC4k+7XnKJIK9mZxlrXvDY3Q0q3vcj99pgNaSLynYaabINebSTexvJ2k0d
	 zanFLZkluxPmXY7UFUYxPSUJpKQ+ZpQjg9N32u3ZEND4QrvthmTRiOott44fyQM544
	 0cNKDDeKaXVbm2NyZADkjqprUCayGxrWQU6I/NNiuXVQgMjsVuDA5yQTmSM2rG1CM+
	 cdgK0w7HZYzDFrE0ZJ833g4LKDBSdcZ7Uil0H5Ii71P8CEYtCUnIexcNIur6F8kEUa
	 3eFEWmzjQzStbhHeWRRhJxelTdOHzAr8gpu61gx6/wyazrHhW4nECAiC74Ccuy2gDn
	 bEZJ7IB98/OKg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5545be0390so161395566b.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:50:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdzWd4uYzHXZmo/QRAYS5w7jg908TS/xfwnoxG/icPX6Y7HcSRBmw1kF2jhVqQDUzr4a59Mv8gfA==@kvack.org
X-Gm-Message-State: AB4q+uGpztWr1Z9gggggEUHCxy/Fkk9afLtTYjCRkHO30jQsR13UA4WQ
	kJ5p53Pn3A2Zq5Z981tBaYgSqqibeWLuYxuHiewCUI6Y+BLbIOdSh6kwnpAFvM8x+gUCjlAHK8U
	THtA4Wp6bCVGUNUg7R7aI2pb+S3WS+Fo=
X-Received: by 2002:a17:907:658f:b0:c52:51aa:46bf with SMTP id
 a640c23a62f3a-c55966b5797mr259536266b.36.1796835034793; Wed, 09 Dec 2026
 08:50:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209081416.1152860-1-alex@ghiti.fr>
In-Reply-To: <20261209081416.1152860-1-alex@ghiti.fr>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 08:50:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
X-Gm-Features: Aa3M54rVTv5Wr9AnjnvHY22ZNK1pkFFNr87_vX_cMfR8hq4lu1KiBq4R4-i5xN4
Message-ID: <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
Subject: Re: [PATCH v6] mm: zswap: don't evaluate a refault for the writeback folio
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E874F180010
X-Stat-Signature: 75dpncjtdbuxckwbzc59b4979bpqk54g
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796835036-36780
X-HE-Meta: U2FsdGVkX19ZNxWK6VcGMkweR2sALpVr8pgy2UXTJvgkxNgIjH+gH46zHl2M8PSHAxnu5vmIu2fGMo1DWDnD6dZ6t5MGPsxCvHFE6pWMSGW8ojWD/LmtEv+xEjPe+4lAliNvqMvaJjOIQjt6YkBnu+RbnGP/KoUXH1TQGFU6puPk5SoowVFDYPF5Z0J1eDch+knMH3jxiuCOmY1mi2DFkeYaxg72ZhDAcIDNfZ2G+sAV/64Mr5Pe5Pa1jVxTf2tK+9MAsFoC222TDqnzhjpbLUfSvtTif88UhskFSQ8ONZL8go/1WTAuXf0dBY5LRTx7Y1dA3fIEAICtlZKpm7hIpIu6ii+nr3pbpQWZXq8puEnuXKfuGhbk2e7Rd5Tz+byZHHXX7zK5npHh6XEIasSXbiwN5hwKgSuEzT+6AdfrDX0wNPoJhb7BUHZmbKD6Y+3GMQWwa/n2zkPr55uvLZXSfHdeuu5cAQzlxoFm7CwCEM1Jz8LKiocLBq3h4Lvem1PB9PiG9q+UhhwXflZkpX2/MgcgsY7iVU4T8Dy5OhaMjklAMndN1/2TljaIADQqlXXTKDnYWlHr0kOqUKvWIDX0+1iZWdSaBEcs+hD+HexGZ/NgG+1mV350xxUBbKnecSieMJHYq8nglkQJW8GnvZtwc/3QSeOQY0UdQ/R3NIyjMIAFXcsfS3gngBfT3NpVaJzCCa8fe7NrhYNB9Vvuj2NxhCUhmDr9czuvnegSb8gvvkuwIcs1+70YL+8+7f0AVwLq0RcqMgYPDiK54fl/F/WDxLaTGvy6llR29P9KVFdvXq33EF188V+52Y7bfZanCZr/zQqWegWwbXFffjDhtd6kEbxADaju2TsevSx2r3grZPOQDu1OK6qeQX3Ysrsb2akFUJe5hELDjIawYtUkNC7KxiND6PEXR6YtwrRyH5JhFGWCwgU4PkvqJThud5ojhFC1eNzjSCIR6L+/V3jGyuD
 QzsohVrk
 JBB0/dPxpFxy/nQCO8R9N6F64ZdqoF9LbVfellQ3pen6EZu6mTxEymT1JiMCjZF4O4dLlj/g5Wxbau4CknRJpgpsjKfRxKtQi1IolUk4FTZ+qQULbJyyDHX3YAh1D18fr198PFfHgrQO1r9dNuLZSZToy4i/v/sCCNeu0GSwlsj+Aaz3SbioD4L5YOjtZbeXgWXT/yZTWlaSDBoCcETE2gkcgaKKvFMBqMARKCDqowg7KFinkTfVar/XfMbQ8zVqqBdGleu9kCz/m3nZCy88nv3QuuGOYKiVJy90cMfj4IZbOI0t0DyaGNX9a7MG2Q9OJw5uyvnYHGpfLeNqMydrECwDbGwkdUc3jbZ0QbVoUjZ2qXj33Uq0segR/vmDknpaJkTi6j65n1V8lQDZOmEludoLo9Qrovdy0ff/5AcJ0Zd7ra9NXhrXAvbDSK/oKyffLkNgI4FqvPM8o5kA17EWVNujTe12WXcrAu6BGpWLXn1tOQ6Cvu0BX34HadcA3GPVdIudpJ82MYrAZdZfVBjRaQRF4usN+Q5yQNGJ0XN4abR1Nvtc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 12:14=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wro=
te:
>
> The swap cache allocator evaluates the refault of every folio it
> allocates. zswap writeback also allocates through it: the shrinker puts
> a buffer folio in the swap cache to write the compressed data out, and
> that allocation is then counted as an anon refault (and, if the eviction
> looks recent, as an activation) even though nothing faulted the page
> back in. On a workload that writes back continuously this inflates
> workingset_refault_anon and workingset_activate_anon substantially.
>
> Add __swap_cache_alloc_folio_norefault() for zswap writeback, which
> allocates the folio without evaluating its refault, and keep the
> evaluation in __swap_cache_alloc_folio() for swap-ins.
>
> zswap writeback has cleared PG_active on its folio since commit
> 4fce3f3c696d ("mm: zswap: drop cold writeback folios via swap dropbehind"=
).
> The refault evaluation could set it, and since the folio never reaches
> the LRU, which would otherwise consume the flag, it was then freed with
> PG_active still set, which bad_page() catches. Without the refault
> evaluation nothing sets it anymore, so drop the clear.
>
> MariaDB sysbench oltp_read_write (10 tables of 1M rows, 8 threads, 512M
> buffer pool) in a 256M memcg, zswap with writeback to an NVMe swap
> partition, classic LRU, 6 runs per kernel:
>
>                             base               patched
> workingset_refault_anon     19.51M +- 0.19M    13.12M +- 0.08M   -32.8%
> workingset_activate_anon     4.06M +- 0.11M     1.17M +- 0.02M   -71.1%
> workingset_restore_anon      0.88M +- 0.06M     0.09M +- 0.01M   -89.8%
> zswpwb                       6.41M +- 0.05M     6.42M +- 0.05M    +0.1%
> transactions/s              868 +- 33          878 +- 18          +1.2%
>
> Without the refault evaluation, the buffer no longer picks up the
> workingset state of the slot's shadow, so the shadow minted when the
> buffer is freed does not carry it anymore. Patch 3 of the previous
> version [1] keeps the slot's original shadow across writeback, which
> restores that state, so it is not fixed here.
>
> Link: https://lore.kernel.org/linux-mm/20261201175729.790028-4-alex@ghiti=
.fr/ [1]
> Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymo=
us LRU")
> Cc: stable@vger.kernel.org
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Co-developed-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
> ---
> v5 -> v6:
> - Send this fix alone. Instead of moving the refault evaluation out of
>   the swap cache allocator into every swap-in caller, add a separate
>   allocation function for zswap writeback and leave the swap-in paths
>   untouched.
> - Drop the folio_clear_active() this makes unnecessary (see changelog).
> - Rebase on mm-new.
>
> v5 also kept the slot's original shadow across writeback. That part is
> postponed: today the shadow is replaced by a new one when the writeback
> folio is freed, so the slot looks recently evicted and loses the
> workingset bit of the original eviction.
>
> v5: https://lore.kernel.org/linux-mm/20261201175729.790028-1-alex@ghiti.f=
r/
>
>  mm/swap.h       |  3 +++
>  mm/swap_state.c | 43 ++++++++++++++++++++++++++++++++++++-------
>  mm/zswap.c      |  6 ++----
>  3 files changed, 41 insertions(+), 11 deletions(-)
>
> diff --git a/mm/swap.h b/mm/swap.h
> index d488a69c2809..778c0b2c10bf 100644
> --- a/mm/swap.h
> +++ b/mm/swap.h
> @@ -316,6 +316,9 @@ void swap_cache_del_folio(struct folio *folio);
>  struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t g=
fp_mask,
>                                        unsigned long orders, struct vm_fa=
ult *vmf,
>                                        struct mempolicy *mpol, pgoff_t il=
x);
> +struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_=
t gfp,
> +                                                struct mempolicy *mpol,
> +                                                pgoff_t ilx);
>  /* Below helpers require the caller to lock and pass in the swap cluster=
. */
>  void __swap_cache_add_folio(struct swap_cluster_info *ci,
>                             struct folio *folio, swp_entry_t entry);
> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index da65d75ceead..5ccd93946132 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_i=
nfo *ci,
>  static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
>                                         swp_entry_t targ_entry, gfp_t gfp=
,
>                                         unsigned int order, struct vm_fau=
lt *vmf,
> -                                       struct mempolicy *mpol, pgoff_t i=
lx)
> +                                       struct mempolicy *mpol, pgoff_t i=
lx,
> +                                       void **shadowp)

I was going to suggest keying off vmf not being NULL instead of adding
a new *_norefault variant, but I realized vmf is not always passed
through in the swapin path. swap_cache_read_folio() always passes in
NULL. Is that intentional? Seems like only the sync swapin path passes
in a vmf.

I honestly didn't look too closely to figure out if it's the right thing to=
 do.

