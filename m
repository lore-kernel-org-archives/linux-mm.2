Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BB65606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZwF6Rus
Received: by kanga.kvack.org (Postfix)
	id 6E7EB6B05B2; Thu,  3 Dec 2026 06:09:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6721E6B05B3; Thu,  3 Dec 2026 06:09:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 539E06B05B4; Thu,  3 Dec 2026 06:09:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1F4906B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:09:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9A7F340616
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:09:20 +0000 (UTC)
X-FDA: 85502400480.18.DD50F13
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id DF2771C000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:09:18 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iZwF6Rus;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796296159;
	b=IRAVQBGbw9UUsYRrTaDu1ok2V9BpSnfRk2uDWaBnGTCX6ze6pkOxes+KcDzG6F9pZy+ZW2
	DzVGTOGNoZhSxFAd7KwISn/09ej6RODgN3FgHDFhP70VfEJMi/xvPsXcQPWlnEAOz4TSlv
	9GgKh0jzFxnhVc/bjco9+zMe/mKbSQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796296159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QmSuzKW/qtprs3AHxdwB0m1y80ipi88UpiF/j3iyycE=;
	b=Uylivr3k8tU89u+A3WnpvHb4LSLf58Svj0gWFvurGXclTHDsF10nQb1n+cEDdtBlXHvF6L
	wTZKVUalModbbYtMrnmZbBdsVzIfn2fvf4eYqkRIh9ed1ymgov5fmbS65lrITomMQcpn5U
	2NKYW0efJZZ6A8mPorIPlsh5cL+g2uY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iZwF6Rus;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EBF06193D;
	Thu,  3 Dec 2026 11:09:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16261F00893;
	Thu,  3 Dec 2026 11:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296158;
	bh=QmSuzKW/qtprs3AHxdwB0m1y80ipi88UpiF/j3iyycE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iZwF6RusJ+NZ0hVPw3mtALfRtRiy2gBlktCysPKCjaQtGPmjTFDz7hRzTAvvlq3nZ
	 gZF557JUN4Wmn0RrrYxTk5IBcmEf0lJ9bAxOtzNUvarQsOVlreAqceeGsdULhiQY7i
	 fgrQ3zFfBgppfdYQdYIQwxi5GgP4rMw1mWHteSquXVgHeht0iyPP2UVkpnwJ9RhKyU
	 +k58ZfT7xsw7BTKdJqtBfBZUe0PdJwyf6ZL5pd/iZO8YHWtJ+fEK69aLHr3Qgtv7iL
	 8N9tahTRROiYI0YfTsFvdC/ggCCO/QpW6qssAxLWdS388n48aRsggR4VpxMl/YT7jX
	 QA5uQ3ZXlYpaw==
Message-ID: <280f3916-d1fa-48f8-9c26-e0e4ff680a42@kernel.org>
Date: Thu, 3 Dec 2026 12:09:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/compaction: annotate data race for
 zone->free_area[order].nr_free
Content-Language: en-US
To: Hui Zhu <hui.zhu@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>, stable+noautosel@kernel.org,
 Dev Jain <dev.jain@arm.com>
References: <20261102081919.80625-1-hui.zhu@linux.dev>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261102081919.80625-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: DF2771C000E
X-Rspamd-Server: rspam12
X-Stat-Signature: g9jax56mj5iq14eikn7u3jpwwmmk7cea
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796296158-752675
X-HE-Meta: U2FsdGVkX1+WNS7NSnVaTd3YRneADTw0UXINkX/8p3BC8/b7tkS5Ikd5ALJ1ivRrfgDa3mV7NVi8Kt5WLno6uVuaU/WzTEZxaOoN5s/dMTRdrxCXnpvaFdPNUOSxRnjLI2xC0jXCuctiQWO1qQSiMH3rTsM8+33DFmDWk3ceFfhhho9KwrhTwbCjfiMeK8U/pB19fFgQUzdiamvEaT0kP6A1M5ZwCuCiqks2nOtTspejooL/fvxO8TWKUY9sznc8+oFoMbJu1q6sF0RBPggAmGTnrv9P0cp9e4JjDarVX/X0wejn/krBmHX/8BQlV49vr/8mN/sSsdPXaBFKtAm7aRA29h23GVyXKlscebyTZ0NZnj54Ym9elv9lZ9UkJDBbmej0k4k2wM70qzUOFpKAd6xVmNB0Ap6ai4iuv++hmCrns8p4cZhhHV+atGVEf3Ibet/SDP8mTYwBjZb4CJ/auOEJsMvQHmdqwUsprR3klCJLA70Bw6UGtrQn6jxp7NTfSR78MY9mzexw9nsbV1xu8HuhAFVXYPkAM+XNpOMQm4GUI0J0aL8BB6HbqqViR0RszAaFuOOKuWbtzogabJ5kEeFCuUVGkY7DjTWbyqYfHrHynwdYAl69j9N/tDC7ZQDeoo31gqZUKwGsKkT9Yv/OjwPPvHZOAeGnzryrZ83MsqqM9yW/Tn073KdEY9wTJsCU7X35h4vt7jqkfAb8zQ/t8IQ2qq83CnUkz/a0H0O8L7NC6tpjKnmejapRc5gGYYDtJSQlnpWiqlGhUwjrTDr2i6ghL9huOML5I5pSPAfWqdKb/++Jpku0cUOaZwL6o9cb9GJ0moMrVQNO339iB5abgK9470HawMzUrK+ZGuSZeZaJpHQ9cUEHSubnLztQm6MiePFFuoGJYyGj5x6zZlFvj/DP8cG+IMrt8rTMZFH1u9wQQI94P+if93j6tv+gJVKC5nOU1Rm2myS3EVGl5qF
 yGsGeP/j
 7FOmwBbqBm9yHCkMJLKJxxpOe+Wv+Mql1JT9PJEhYetmKDnUijI6T6TOBMzAho75baw+YCTZ2Is1qx2az+qrWayoVBruLTOBWdBoVMzjCOiu3+rE9h7wImOdN8HjdMF+0K0Cux0mDLezj2rSUCXWsLuS5+Q5PqiV5V3yFIGxnz1YGf0QfiB+Mmwj0GVfbpYzUY+uEK/vnh19IuqERbcZJ6A0Y0Ng35EBwM7srKosoeQQ2gpNrQEYavQRZL2KIbZCyT9JgUrHIHPCnzQuHV126iGzyfH0Q+OEAP6BdF09BDTEOTOknS9rdW6njCKS6EMkPgXwLaoBDZTGUyLl9Jm1I/i3yVkKrY/P/ugJypz4F34a9d4w7X4TJ/hCQgfQp0UqtNo4i7IYM1Nwp6ulSHxc08uz5KYliljOsMzR9iuBPI6AcDQTXtbjMQmNRaMbC4A7ujpMK+eGtn89GmwSn3uNYFdAoGcP7zIT8ES1vdH1mlV/AI8cbDEajppIeO1rY1LGEU+K24iRhzA8QGIfYckCV8G3zM9MsAe2L3gzpmNqt7JAlEB8wO696vtT+Eqm+hp/tkmAfh+Z0ZMN7lCjXD8FhT/xP6Lj2JQ0JmVxunlCLuF8fWskqRT+wJUBimHQFxsH9ha9OCLpAIi2h8YRDMPZI0V1hDjTgJSBt5p6jrK6AvciPLGDsKQnu7ee8pLd9VwgwPoAJjD/GJiRFX+u00MnVJOsaWKH1OjSsc9wQTZpeAOgrRZuEBkKKzVG4IQofxC0w3dOW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/2/26 09:19, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> KCSAN reports a data-race on nr_free which also exists on mainline:
> 
>   BUG: KCSAN: data-race in fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
> 
>   race at unknown origin, with read to 0xffff9894ff3dcb60 of 8 bytes by task 179078 on cpu 12:
>    fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
>    isolate_freepages+0x52/0x650 mm/compaction.c:1722
>    compaction_alloc_noprof+0x36e/0x3e0 mm/compaction.c:1850
>    compaction_alloc+0x21/0x30 mm/compaction.c:1880
>    migrate_folio_unmap+0x7f/0x820 mm/migrate.c:1177
>    migrate_pages_batch+0x37e/0x1200 mm/migrate.c:1762
>    migrate_pages_sync+0xce/0x560 mm/migrate.c:1928
>    migrate_pages+0x8c6/0xc20 mm/migrate.c:2037
>    compact_zone+0x539/0x10b0 mm/compaction.c:2660
>    compact_zone_order+0x1b8/0x230 mm/compaction.c:2795
>    try_to_compact_pages+0x20b/0x630 mm/compaction.c:2851
>    __alloc_pages_direct_compact+0x98/0x2b0 mm/page_alloc.c:3722
>    __alloc_pages_slowpath.constprop.0+0x452/0xdf0 mm/page_alloc.c:4401
>    __alloc_pages_noprof+0x28a/0x2d0 mm/page_alloc.c:4794
>    alloc_pages_mpol_noprof+0x1b1/0x470 mm/mempolicy.c:2270
>    alloc_pages_noprof+0x7a/0xe0 mm/mempolicy.c:2347
>    io_mem_alloc_compound io_uring/io_uring.c:2848 [inline]
>    io_pages_map+0xb9/0x330 io_uring/io_uring.c:2892
>    io_allocate_scq_urings+0x231/0x300 io_uring/io_uring.c:3933
>    io_uring_create+0x29c/0x9c0 io_uring/io_uring.c:4091
>    io_uring_setup+0xb6/0x100 io_uring/io_uring.c:4203
>    __do_sys_io_uring_setup io_uring/io_uring.c:4230 [inline]
>    __se_sys_io_uring_setup io_uring/io_uring.c:4224 [inline]
>    __x64_sys_io_uring_setup+0x66/0xe0 io_uring/io_uring.c:4224
>    x64_sys_call+0x1816/0x1d90 arch/x86/include/generated/asm/syscalls_64.h:426
>    do_syscall_x64 arch/x86/entry/common.c:51 [inline]
>    do_syscall_64+0x70/0x2a0 arch/x86/entry/common.c:81
>    entry_SYSCALL_64_after_hwframe+0x76/0xe0
> 
>   value changed: 0x00000000000002f4 -> 0x00000000000002f5
> 
> nr_free is only updated with zone->lock held, but fast_isolate_freepages()
> and fast_find_migrateblock() read it locklessly to skip an order that has
> no free pages.  page_alloc.o is excluded from KCSAN, so the writer is not
> instrumented and the report is of unknown origin.
> 
> The race is benign: a stale zero only skips the order for this round, and
> a stale non-zero just finds an empty MIGRATE_MOVABLE freelist under the
> lock.  Annotate both reads with data_race(), following commit
> af1c31acc853 ("mm/vmstat: annotate data race for zone->free_area[order].nr_free"),
> and say at each site why both stale directions are harmless.
> 
> No functional change intended.
> 
> Fixes: 70b44595eafe ("mm, compaction: use free lists to quickly locate a migration source")
> Fixes: 5a811889de10 ("mm, compaction: use free lists to quickly locate a migration target")
> Cc: stable+noautosel@kernel.org # KCSAN annotation only, no functional change
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Acked-by: Zi Yan <ziy@nvidia.com>

Added to page_alloc/for-next, thanks!


