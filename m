Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1B16606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IX8RRE1f
Received: by kanga.kvack.org (Postfix)
	id CCFDB6B00EF; Sat, 12 Dec 2026 21:34:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C80AE6B05B1; Sat, 12 Dec 2026 21:34:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B96D26B05B3; Sat, 12 Dec 2026 21:34:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 283796B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:34:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AAA64804EE
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:34:07 +0000 (UTC)
X-FDA: 85537390134.18.7DA8FB0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 03CA280011
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:34:05 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IX8RRE1f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797129246;
	b=Zbx0jqQRnkJI7s1DBPC88WgNZHvN0Nobm/K89n/q8rlKJPxol5Ekl+jY1yWVLkd8G1JIrO
	CuVs5EQ5jUu/fe5w7lAnGqVjk6b+01r0q4hHxqDwjAC4ofQ0G1l29VAfn7XuCc6XBarDsg
	ke98sLdpf7kNjIhzzOm3w/P20b+hp5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797129246;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YP2sOcjSBiczID5yZDXDSqNY8TrcttXEQNgbfuQ9FXQ=;
	b=yZwDnQYjNfm/lSWUQn4WUHbKIB8tk37jfqv47RtaKnut7KXxEx0sgieNyyvG2hG/LuR8mS
	qsZdx8RvQUA5oymoQk+0D6iXMJohclgME3SJfl/JXb+nOVRaAj9PXMElyOpb7jakg29NdA
	FBJ9phqkqq21NUTEcgUZsEtMy1MshJM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IX8RRE1f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F104144D18;
	Sun, 13 Dec 2026 02:34:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780371F01562;
	Sun, 13 Dec 2026 02:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129244;
	bh=YP2sOcjSBiczID5yZDXDSqNY8TrcttXEQNgbfuQ9FXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IX8RRE1fZVmb5wTJC3cRqo2EvrgnbCQ7xykpJDfbnbi9uB1zKrrENAdm4PWEYA8yo
	 wnkllwmpzaLD1ApgiKbVYgsysuw66GsvnTm8MMir/WJIjB9YRz7T8R0rG9I5vlt7Bt
	 N8l1JenFRDrZgA7+ewLNe8rJeJddIoeGSK1s+L25glYPQBPMfWuUCciLY30prtMoFK
	 AXVLGJxHyIPH4PQfGqQb7eQ5/Kb+EmNpDb3F96c/Bg6+IP01ylipLdrLYKGVkXEFBq
	 ke0300+HGUqrL/LPcj9ZXMDz58R76uVm8JesSJ6FnP80YYUQlCZf38pjGfAayPD6mX
	 17imgm6qXLwSw==
Message-ID: <sashiko-outbox-266231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/zswap: make zswap_pools xarray lock IRQ-safe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Masaharu Noguchi" <nogunix@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jianyue Wu" <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
In-Reply-To: <20261212-zswap-pools-xa-irq-v1-1-361b5247d372@gmail.com>
References: <20261212-zswap-pools-xa-irq-v1-1-361b5247d372@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:34:04 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xa3bdmqs6pbqqfccqojeqn4g4csu3j4b
X-Rspamd-Queue-Id: 03CA280011
X-HE-Tag: 1797129245-952305
X-HE-Meta: U2FsdGVkX1+DoYPVXC2z/0lm8C++72mQEdvZ05r9hSJlQ8LFpIsRHIj6m7Jlrv5f4kO9aPKBdtndIczg8jKi3qfN9hW3vnNRwfmLShiX9W66De1BrC+iPvp/GHFobya7Vzq9hWEbpYGnPWPSFZ1nnEY7U2rPrsF0JqG3kpZED9nfP9J9O/bxZ8EynsoAhpIoEd5vKrea/j2grUM5PUi1MkwXX/uAQaHYTi3M2Cl9RuJEbqo3fG6Mf6qYDGNPs2jI+U8XMFneWg/fP0dh8tfuh5+m329B6xzzdcsfhoZZEtxVtKjr6SLbEEQ2ZAbZUWRYWaAwhq5GWZpXAacY03iw4F5wdNZU3QwDUErfF2zpg6F3kzuBJ42nqhM7hcYbFjO1mBcvEOs2nBwwRUu3bfCGoMQmq4LC0I0kGsXdvuu3X3ieXMh8/2G1QufYlRZjCdSCVETm4+W9XuLpmhdlLTFeGrS/47HasLiK0N/Pu35DZt1LPZh+6I806JQ4LSYi5MuHzd5vbH7/S8eRz9IsvIT50pMUhneJKiUuZsBKw+ooZnc/wFfYyL6p5xqzyY7RXsgXnKv9u+mCii4ubMglXep1pdjf/Cxs1XbmyoYQxQ4RzbjYndHkoFT7FqTt3qWraH+4iHH0jGZXUEIhUyp8TlJUfY+8yyqJNRRp2I5NSht16oj8a6VXKZPuBSRphGRAKqybOaOnn5DWS4cpFm+3AV//gn5/msdKfW9rnFvBlp/rXFqCvkEKrhGsZ12SNkX6ZGFLdQOZeYPdIBvwU4Jc4oZm2o31K5xxFGSzLx2wL6FIOqbTjGN9Pjid2fo3Sp5pPhxKMuiEhj1U8R8EwzHS7P28UCOWbpGPYhLId1+7DW3/SE9YHiPKE8puWi3+3dJJz6B7Hw/110okNAS/f+1wR+iBffRQHSbo9M8UHhDe3TdF3++jYxKz8MIFnhNtsfIoChFBEAt0d6/ZSidx4unW95B
 MW70vHCH
 gSf++6sfXkbkMGOcwdU9aYgybEYZ8BtsqMCxa6KGjno3yNicyLomvcoJS8rTWfHArrcqZU7soWktYmG7EzVByyz32LlHD8bWP5q9sE0ef4OuvNu1haZB7q1TqfMyugN8VnrzRFNhG4E1ywwT0XCqKn75gAHchBt+dF6ocSSCjfPmWaUXXuxg46GN7ENEYk6SeDeoaTNhJfEV4AH/IOjRXxEmQuiH747YqZdAxq1/1Vq7VYDsr8ey3grp/tcPwqmFqzRjR83MGmk4iJkv7Im0He6FRnWRF913aDZgxKfWgbTaQpgd4z1YRXRxwVQTU8grElPD1ddOMh/gsFDu12efe0UJKidyQYYBW6IqfyfzZoBuvmx91ggT6Z3y4FRiA6A7jL7YVuwzTOTbew/uJI2f+gFbbwkapN4l1HWB70r+ESbBig2JfzjQ2Ds1nlbPVYnEQc21PDZo9wyCHmsckxIg/CcMsFUyVCqwXcEbVdIIpQAs9zMxpSRT8J5nk6xEYrRVPl/x/1wh+gk5lFnxYhT3wwaiaIO/+ZP+ViwF1S5kRETbNoDlcNQFVxQSUf6JlMjoh0TpGX7ASbO38fSGS0eVJEf7O2mgdbbQlUYBwoqpjrL03ZXf0iPVvwpZr9FEYBGLmQUoJnddTUz6wUPwP0mbL6W0fDusBOrGAkNGtgbMaxmVfS1SXMDptbc8NykAHfC+FK48BgLKoKr8AjEL3AViVm4acaUPg8xQt8BR5MCFP6ADXuLMYYmDB+l8CI1TTYtOClyxriOQjU+rYdjbmfsKYE6LdQ2kw8ZsXI7yd0MJrhJOEUQWIvvsziykVlOFrsh6eesWF82XKpX3jv13SzuFEurysjgP4JwxJdeN+01qTTqa7mWa17cB6FsPeU/uPr4hZ6OaxtU5Ax2H3Ezpr2WB8Eg1hVDRiyydR3g1x6uXs2f5NHNaAwCMH59JOSN9TzhKP9Vm0R9hTPlJ/JcAcr0W2M0xza5yI
 5mwHkFW3
 4+3UmWBilmuml1OWmRV7OpZrtgYs9Hd3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/zswap: Fixes trailer cites refactoring commit 6ff57b96ab6b
--

commit 8d13ad875cd1c53ff0c034327f20967971377530
Author: Masaharu Noguchi <nogunix@gmail.com>

> mm/zswap: make zswap_pools xarray lock IRQ-safe
>
> zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
> via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
> runs in softirq or process context.
>
> However, when zswap_invalidate() is invoked from __remove_mapping() ->
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> swap_range_free(), the caller holds swap_cluster_info::lock via
> swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
> zswap_entry_free() drops the last reference to a decommissioned pool in
> this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
> with hardirqs disabled.  Calling xa_erase_bh() then invokes
> spin_unlock_bh() -> __local_bh_enable_ip(), triggering
> lockdep_assert_irqs_enabled() in kernel/softirq.c.
>
> Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
> zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
> xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
> caller's IRQ state.
>
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspotmail.com/bug?extid=3D8c0d16449ca24f4c9d82
> Fixes: 6ff57b96ab6b ("mm/zswap: replace the zswap_pools list with an allo=
cating xarray")
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

[Severity: Low]
Should the Fixes tag cite 2732acda82c9 ("mm, swap: use swap cache as the
swap in synchronize layer") instead of 6ff57b96ab6b ("mm/zswap: replace
the zswap_pools list with an allocating xarray")?

The xarray conversion only preserved the spin_lock_bh() locking already
used in __zswap_pool_empty() since 94ace3fec847 ("mm/zswap: change
zswap_pool kref to percpu_ref").

Moving zswap_invalidate() under swap_cluster_get_and_lock_irq() introduced
the hardirq-disabled call path, so stable kernels without the xarray
conversion can hit the same lockdep_assert_irqs_enabled() failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-zswap-pool=
s-xa-irq-v1-1-361b5247d372@gmail.com?part=3D1

