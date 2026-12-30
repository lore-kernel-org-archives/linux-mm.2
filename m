Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B151606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 04:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUbPtnzU
Received: by kanga.kvack.org (Postfix)
	id 34DCD6B05B0; Tue, 29 Dec 2026 23:47:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FFF76B05B1; Tue, 29 Dec 2026 23:47:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 215436B05B2; Tue, 29 Dec 2026 23:47:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EFEC36B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:47:05 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5CCB41C4565
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:47:05 +0000 (UTC)
X-FDA: 85599414810.07.69DDF62
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id B17D220008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:47:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eUbPtnzU;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798606023;
	b=LcLur0GP2YHLDYfOzza19iaQbHnPc/K+0qAfXbw2Irdsq4VZ2Ah+0dK189oCdRAuanE0+T
	aA3qvBLErghEhhtCX1zZkeyokTvXQu4dvE5vDuZM1G9qMAyIUoqCvvJjLjwefeULPnYQPP
	h76yl/oH17e7a/1WM0XnPZ/kdkQC7dA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798606023;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t+rcSNFx9WQFwt4pqC7Il+J42STF87ZHb+HwT+eisAA=;
	b=fFrLiqaZijhOUmPLN2OlhkmlNSUiSWtymkpVKHAoi9GHD0kIGpXwkxH2JbdPV/OLQodEtt
	rprhx1ww92HZi8a37iFd2yYNOAuRP3xNdPxbNMcuE+KVahqJlu/iBeUgJf74s70s0I4dMB
	9oR2CK7YrdwJaneYglB2utk8icLCnks=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eUbPtnzU;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C01160604;
	Wed, 30 Dec 2026 04:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8A01F000D9;
	Wed, 30 Dec 2026 04:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798606022;
	bh=t+rcSNFx9WQFwt4pqC7Il+J42STF87ZHb+HwT+eisAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eUbPtnzU8e/5KKjW0sRLFrsnllyXJDXeOI1QWXS1PdJSY9/yU2HKxXQhKEC4Ji/Kx
	 wSHev9rmcy70anwbymdUDBiv6W+Niph7DcyMZqeMd6KIZ8BWIuc5uYbR87vzo32XW3
	 KLk233XYyrrgYZvKJ1cvccYvdO8Hw+hzumk9s+3qV+SXlv6pvkFFllW91y04nBX9/6
	 9rIbiyMAMhq5/lE9lmS9beanRFHkgmF/UVakJ58I0tCtHudu2sWahoDtRlIMeloBlV
	 JC2Z9D8KGHhV/nLVxptXIj+tk0iuPVWtA4/kWwkIecx+xvET11VtBNANulXFpWK1ES
	 5gRT22OSWv+Cw==
Message-ID: <sashiko-outbox-292298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/slub: use div64_ul() in slab_debugfs_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
References: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 04:47:02 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B17D220008
X-Rspam-User:
X-Stat-Signature: 7a3bsrj7r6ynqa9nafgn54uko6ac6xfb
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798606023-941305
X-HE-Meta: U2FsdGVkX18KImu4JV4E9S25c+HiiT4YTM0ozaOPOtc+cApD23jT/bbpsRCuV4aCpXwZyMiwx/A4YmJ2tOot55Pb2M+3cRwfWo6Mu2Orql17rEIISmNt7kZMUkxixbUerGe5v1rZ+pzka4vR2KLho9e/0nK2IblzajlveUxsqBtg8ENJQjnDCkQ88lftrUnoKBwlNzl6OM1FyKioeX6Sfc09tFnOPg8Ux+vDt/KTGVtit2UvHY5Z4BNMhRo5WtRHR9aQtmFhpE01kuX23Sb4Xo089mptxkb4No7HCDOaJJZ7IPu8XC5Kz3ywNuEb5sSkAI2FsAz38oLWVfFI8lYpv/LhnMCVZuZRh0eUlZaUYXKnw813v1+yP18bJZ5Quln4vzvaCWnMVgK+v8fhXpcfY/31CfvaFcB0EnLymn7CCpJlHLCayvvoDRDdrg5zDeJK4qjjvsPbI3wsOlDmye7ute8hefiuLpnsmVT84N7PpchHlsszYMNpffkBFcAfWfYf6yJH89mpJNtndRfpyld3RRUlpDDvgHvWBFv6cF1GoxJXEwhkB3vIlvTSUUPQauYUSys6z4bjEp12+2r2Xo7lH6oNt+Pd8b1XiZ6sJVP70qUtSpy5lKrK6PaAlCbeVisaVgywGNawUxiDcLR26L13xWHRP2SDfcX+3FDhoju6KuZV37gIrOL+r0LJI+DqU9HgHeeiSL8b/VC/H4e2AxDp+Z/k+GhhDhXeOsqWA/BhMXubBP4uq8cbd7/P9LkRoImBEbxyCmv6F6rHkRIBlKQfSONIKgwX2vvc0+54J8d7/urkfWMMFeelLMCxEtzMF7oJR6R5tmKczsotpS0UpgvARTBOEshQh9ANhZ6veneDz46zeSt8rSPQheqA2eddkxvn3q+siKO6Z1/C/vEupmeVgmwhlUWyFw1aGml6v8zLYxnEBizB6EnZknCBN7nc4wgftVfKlP3xDzkKQiyJccY
 kxOT+m53
 y4027gshEDTibAKb25zjByOdCWOkV/zacnamUSvliugLka319n2Z0c6BJBn1JR7MC412KqJiicgaol2uEM934igmgSifAjzlmd6uk6kRi59i6AzNN0Hw/HDIWWIwjuReI1rlIburVeKZYXiIWcagbeJVsVsADhqe3n3yFRcu68seAcL9RBgl6o+HZjmoisZJNVwqsLp/zSthhd5eLW8SzjqcThOQqGWvJcijtNHKvrn12TTiWkfsY1LyofMFpdXSrGivoTJNZHUBSuDH/hjdy/ZafFcwMOA17aDpO30JFK+7jJubFO60uk39ivOXUKddBqaF14ZZ/uTFtAeWu3KmL/MDN+NFpnAlmAJ9j5OZbGXVzWb164rJTOI4C4fD7oFuOqXkjQcuHs0vktPiYb1mCCOMXdn/0iL1Si7AM/uteD8z6sgSiMRoLzSMVKDsbyexMUX6Q21/Kpe5X661I8+8LwVidk+d2WhSmhK+OHh/cAfIzlQU7Od8vks3HQol9gT+jKBSB3jJj/gGCMINCsHXc9Qg82J8uOLk5YYDtL8dXzsQdX7XqdtCxCxeNcB239il1dMCO91vXhUEqfISBuFjULRSnBJK7S0V0+HVo1+1fMxfljBxkxlNeVPevCCeezW4C7n6yVLwN3VhXcqlU0aWAyFdpW8HYq862vWiITz3vULeF8tdcjVvtnL1BD7e4Xka0r7QGN8VUNMgMwpSSrQ+lyUmiRaky/SxF4yFYZ+A+WTUyDCITEhR2/O0KMU+YdumSsnxFSscdNvl/f2tOI86hVHUmb7otrWiFI6HhL0ZF+/3Omu8XdzoVbhEkR7B32Yk7i3Ea
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/slub: Fixes trailer cites move commit 64dd68497be7, not bug
  origin
--

commit 0d1c64b71f4fcf3299cbb60c55c23c6800d7a77a
Author: Jingyi Sun <1045704958@qq.com>

> mm/slub: use div64_ul() in slab_debugfs_show()
>
> In struct location, count is unsigned long, yet slab_debugfs_show()
> passes l->count as the 32-bit u32 divisor argument of div_u64():
>
>         div_u64(l->sum_time, l->count)
>
> On 64-bit large-memory systems with SLUB tracking enabled, if a single
> call site accumulates >=3D 2^32 objects, truncating l->count to u32 prints
> an incorrect average object age and triggers a divide-by-zero exception
> when l->count is a multiple of 2^32.
>
> Use div64_ul() instead, which performs native 64-bit division on 64-bit
> architectures, expands directly to div_u64() on 32-bit architectures
> with no extra cost, and returns u64 matching the existing %llu format
> specifier.
>
> Discovered by a deterministic static analysis scan for 64-bit divisors
> passed to div_u64(), validated by code inspection, and compile-tested on
> x86_64, arm64, and 32-bit ARM. Not dynamically triggered with >=3D 2^32
> tracked slab objects.
>
> Fixes: 64dd68497be7 ("mm: slub: move sysfs slab alloc/free interfaces to =
debugfs")
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

[Severity: Low]
Should the Fixes: tag point to the commit that introduced the 32-bit
divisor truncation rather than the debugfs move?

Commit 64dd68497be7 ("mm: slub: move sysfs slab alloc/free interfaces to
debugfs") only moved list_locations() to slab_debugfs_show() with the
existing div_u64(l->sum_time, l->count) call intact.

The div_u64() call came from f8bd2258e2d5 ("remove div_long_long_rem"),
and the 32-bit truncation of l->count originated in 45edfa580b8e ("SLUB:
include lifetime stats and sets of cpus / nodes in tracking output").

  Fixes: 45edfa580b8e ("SLUB: include lifetime stats and sets of cpus / nod=
es in tracking output")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9CBA4F15364=
25BF01C68AC2D07A760EE9908@qq.com?part=3D1

