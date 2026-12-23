Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCA5C606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 07:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jgqpgqnj
Received: by kanga.kvack.org (Postfix)
	id 857486B00EF; Wed, 23 Dec 2026 02:57:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82FD06B05B0; Wed, 23 Dec 2026 02:57:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76D356B05B2; Wed, 23 Dec 2026 02:57:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4AE6A6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:57:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9FF9B805D6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:57:23 +0000 (UTC)
X-FDA: 85574492766.06.1F1B2A8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id C31964000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:57:21 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jgqpgqnj;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798012641;
	b=ZmQ9hA0aYtd83k+P2SSCyDswNgVu6BQ/0Wij6GjcQA/GMVuS6FRZVLU3w74clwm+mwDHsY
	59Q/iQpB+uvgdWqbDf8vymZvvUEsv4e0oTk2exNahITO9TNKts7GJjUCzxWPMN+P7p4YD0
	L0T+uUOmD6qNt4KqQEKvWkxao0vx/is=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798012641;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nlhhL/UI/40a0H5jCloR4Xuq7vVUD5x81BkiF//80Hc=;
	b=qFSox52kemP7MGu4COZNaLI2qRSW3XUceAW86RkC1AHkIvAN+5/e32cF2sTkKlKqBSyo+/
	hqcdmN+7TTxzV5zQdAEonBO1+GlUKdZal63xYF4RpRcXw7G2flkxSrf4zQjblFx0i54m9S
	Wg7khVUWuwVjG+s4Vbi1/o0DBaeYLx4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jgqpgqnj;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD78B61B6C;
	Wed, 23 Dec 2026 07:57:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289EE1F000D9;
	Wed, 23 Dec 2026 07:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012640;
	bh=nlhhL/UI/40a0H5jCloR4Xuq7vVUD5x81BkiF//80Hc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgqpgqnjJzZrXgWF/YfzAO8zNVpBrvH6W/ug9qeva0P1o8AyYt7K3YfRezrKxJ1De
	 l7Lg6um2bsemq+zs0fDjaCWmbMA4XspxjVouSpRgle4LECJ4+HALGzaOgMBkDgg6i/
	 AVCso7EHXHMcTqFVDtWM0+BpXqJVlPsm0t4q7MUAxKCextRdkTjro/BlU47HCf6oiG
	 slUoMS3cOIO+tPUIsuylUzkVapty2HE3FbRuWqZBBCNiWJfpzv2FdYOSWmGi0Wdx4E
	 jmsUfN02spWMUrpQmMxIjhuC40E8z2+JBbcjU9n/p3HyJssgLeC/Pcs8AV8ELWr7TI
	 JVNJT/86K0R0g==
Message-ID: <sashiko-outbox-285747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] idr: fix memory leak in ida_alloc_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Matthew Wilcox" <willy@infradead.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Yi Liu" <yi.l.liu@intel.com>, linux-mm@kvack.org, lvc-project@linuxtesting.org
In-Reply-To: <20261222075615.686734-1-dmantipov@yandex.ru>
References: <20261222075615.686734-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 07:57:19 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C31964000E
X-Rspam-User:
X-Stat-Signature: sc4guty9tkmjhxfhqnytnsrgc41ep8zg
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798012641-443474
X-HE-Meta: U2FsdGVkX1+eluylb4ofvGRBHjhHKGXPQlKI5IuP4wRyleM1ODy66Na9OyR9DvK8F1n7Kj4ZZPQFt/uJIVSTuItk6+PQ2gJUWk8Y6jODVPcABpheqxBebSVzGJ2Joy/0gBcGSwDD6EZ5fukciUVZ+cNaG4CH5GKuPwSNQYQ/lIYiPHkgTlix/z83z/om+J/enZpWBbmyaNzQq+jhz1X7NtPgV4oKGqbByzo1MfZIDx//XZ+k8oiQr5LVIxPDPFeC305FZRJXGgqtoEGx+ZqFT2aGjGBDgtiIPBX58EVeYfEK+h/XKiFCPtAhB7CIoh7hyL6s1ZG5THK1JgHJxIlEU90aWqTap6dehZ7lo4Dgz1wFg73N8pnLjx2IfgBKucBzALOBI4k9cvB5HzESFLBwFcgjcysUp0ZWuHBQAwPP2UST5GpPYdWK9Fa3Oam7IWt+6K0sQHM0wz8xHriYLnNaPkzjORk2GPeVmZx9cLj1KZjF03v3T0I2WrTopILGf1zKeuTkFVjdwmVxJKtFqkWM3Y4NYPwvCFFKeg/d0fVgUyHRXU0hwGSu0k0z6Qf1q/33Fc1hO5EUedhp77fM3iB7xiQgvm6x6wQ6FPHdLcPOwHQbLP7I83ap9j9jheTFbJ/x+GsVWYYD1+Mvq7+cyjejZrZYUYD5tcpCGLQqpZ3vDL7mPAfOsde42WgbMkmQk6I8QcHIiSt18qDY1uyYPZGuFozpqwAfC7d2A3sKxJYLsIs+QtUoJif7icqELBqfQHkY1ghNm+TARH55lXte6YHXm0yVPlh/Ar8fT8pjMJn4ro+IAPO78YZPi76QtJx/0Uixv95iWLSR/LvvPPFndTDDcp7ofip+TjTAYI6IjPTY1tRKQwgEweZ/LhfeZzriENMAAdk3XxNWW13ZvFBCWxr+lTd2/WR78H0EeYLwLcgjuNjBDravytgaHDX67Nu/8TIHSXh0RCBsFHZm9AtjFCY
 fVNUzK1P
 +KHiASQ2qCeD1lydIRJdeRfEs8+2/0esvxH/dvh/JpTOt5gBVof1Y/JHXZLXmlXw3nYE8mAhPNbVnagYCYk61tQDscmR6dkJokDCLcZYsH0hdho1MEMjzYEibkunTcL+knUnETy4ZB3GGo6LiOVhrFztjuuKub/9oD+ib6mOMaFl0KiDhteeI/OTm9sjIfF0Uqo8dDRzCbMgcUwx+HMLacpxZ5RSxHBVJ9ukPB5mdMMCTdLu2iUBxj2MEQt3ygVHTJhv2AGmIAPE/FT3wAB2ytMKmGv6OjVigcic6tNtTMrExiPXtNMjl13LIgozmO8zxZ2Tsuqp4vRrYVjBB15i+y7LnefRhhyBb3ROUB8k4q+XEPjjTKbeJgRCpyMaLHchCSaN2wY/bu1lO0LLhIX5MpBBwPFRTRZxW+xsp2wHpVPKJRfZQsmSMFTxHRVEkha8sEki9aLSdk5ak+wAm3c5rpL3OJSMcEjdj0UNZOFWZNCLmXey1zlwirTfBthD/tuRMj1YWfQkD/jJzZWorRIM5cfsI9FBV3N9z+kws/LFbXjgPxAUVIJcdUj4UzHACyKzbMc7vwGquCd1196l8WPMSHfd5jAsxZUhalazoqbaaa/3lTMXE+veL6byEXuEJQIoS3ty6cJWt+8PCjVKTNpgJ0s6u0TTMuzkExn7NgwiB8OCXyT+GMcSiacX2kWM3HWOrPsig1298mEjCNbY2mOY3uqiL0dakyEpdgpo3u9vxhEC0A0HFfXLZ2/BAkv3JamVJyQFu7d6Tzn3phLhYtClSLtTgcWZJPw4vBwbVdm+ZolL+kVEi9XFHB464xw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] idr: ida_alloc_range() assigns tagged XArray value to alloc
  on retry
- [High] idr: dirty bitmap reuse in ida_alloc_range() causes UAF and ID
  leak
- [Low] idr: missing Fixes trailer for commit f32f004cddf8 in commit
  message
--

commit fcf9579bfa4db83daf374d37b9e0589371d50d40
Author: Dmitry Antipov <dmantipov@yandex.ru>

> idr: fix memory leak in ida_alloc_range()
>
> Local fuzzing of 6.12.120 has reported the following memory leak:
>
> unreferenced object 0xffff888110631400 (size 128):
>   comm "syz.0.17", pid 10383, jiffies 4294958067
>   hex dump (first 32 bytes):
>     00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
>     00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
>   backtrace (crc f1da05aa):
>     kmemleak_alloc_recursive include/linux/kmemleak.h:43 [inline]
>     slab_post_alloc_hook mm/slub.c:4186 [inline]
>     slab_alloc_node mm/slub.c:4231 [inline]
>     __kmalloc_cache_noprof+0x16a/0x2d0 mm/slub.c:4392
>     kmalloc_noprof include/linux/slab.h:916 [inline]
>     kzalloc_noprof include/linux/slab.h:1151 [inline]
>     ida_alloc_range+0x576/0x700 lib/idr.c:447
>     hci_conn_hash_alloc_unset net/bluetooth/hci_conn.c:939 [inline]
>     hci_conn_add_unset net/bluetooth/hci_conn.c:1089 [inline]
>     hci_connect_acl+0x1ef/0x480 net/bluetooth/hci_conn.c:1679
>     hci_connect_sco+0x43/0xc10 net/bluetooth/hci_conn.c:1741
>     sco_connect net/bluetooth/sco.c:279 [inline]
>     sco_sock_connect+0x308/0xfe0 net/bluetooth/sco.c:640
>     __sys_connect_file net/socket.c:2054 [inline]
>     __sys_connect+0x254/0x320 net/socket.c:2073
>     __do_sys_connect net/socket.c:2079 [inline]
>     __se_sys_connect net/socket.c:2076 [inline]
>     __x64_sys_connect+0x7a/0x90 net/socket.c:2076
>     do_syscall_x64 arch/x86/entry/common.c:47 [inline]
>     do_syscall_64+0xbe/0x1a0 arch/x86/entry/common.c:78
>     entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> This leak occurs when kmem_cache_alloc_lru() called from xas_alloc()
> returns NULL. Propagating this error to ida_alloc_range(), call to
> 'xas_nomem(&xas, gfp)' returns true and retrying causes an allocation
> of a new bitmap, blindly overwriting an existing one. Fix this leak
> by just reusing the latter during retry.
>
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

[Severity: Low]
This fixes a memory leak in ida_alloc_range().  Should it include:

  Fixes: f32f004cddf8 ("ida: Convert to XArray")

> diff --git a/lib/idr.c b/lib/idr.c
> index 69bee5369670c..e0af0d4dfd4ae 100644
> --- a/lib/idr.c
> +++ b/lib/idr.c
> @@ -456,6 +456,7 @@ int ida_alloc_range(struct ida *ida, unsigned int min=
, unsigned int max,
>  	if (xas_nomem(&xas, gfp)) {
>  		xas.xa_index =3D min / IDA_BITMAP_BITS;
>  		bit =3D min % IDA_BITMAP_BITS;
> +		alloc =3D bitmap;
>  		goto retry;
>  	}
>  	if (bitmap !=3D alloc)

[Severity: Critical]
Can bitmap be a tagged XArray value entry here rather than a heap pointer?

When xas_find_marked() returns NULL and bit < BITS_PER_XA_VALUE,
ida_alloc_range() assigns bitmap =3D xa_mk_value(1UL << bit) before calling
xas_store(&xas, bitmap).  If xas_create() fails with -ENOMEM and
xas_nomem() succeeds, alloc =3D bitmap stores that tagged integer (such as
0x3) in alloc.

On retry, if a concurrent caller changes the free slot so retry completes
with a different bitmap (or jumps to nospc), kfree(alloc) passes the
tagged integer to the slab allocator and crashes the kernel.  If retry
reuses alloc as a struct ida_bitmap pointer, writing to bitmap->bitmap
causes a page fault.  If alloc already held a bitmap from the alloc label,
overwriting it also leaks that bitmap.

[Severity: High]
Does reusing bitmap in alloc carry a stale set bit into the retry and
cause a use-after-free?

On the empty-slot path for bit >=3D BITS_PER_XA_VALUE, __set_bit(bit,
bitmap->bitmap) runs before xas_store(&xas, bitmap), and bit is not
cleared when xas_store() fails with -ENOMEM.  When bit >=3D BITS_PER_LONG
and a concurrent caller inserts a value entry in the same slot while
xa_lock is dropped across xas_nomem(), retry upgrades that value entry
using alloc:

CPU0                              CPU1
ida_alloc_range()
  bitmap =3D kzalloc_obj(...)
  __set_bit(bit, bitmap->bitmap)
  xas_store(&xas, bitmap)
    -> -ENOMEM
  xas_unlock_irqrestore(...)
                                  ida_alloc_range()
                                    xas_store(&xas, xa_mk_value(...))
  xas_nomem(&xas, gfp) -> true
  alloc =3D bitmap
  goto retry
  xas_lock_irqsave(...)
  bitmap =3D alloc
  bitmap->bitmap[0] =3D tmp
  xas_store(&xas, bitmap)
  find_next_zero_bit(...)
    -> skips stale bit, > max
  goto nospc
  kfree(alloc)  <-- use-after-free

bitmap->bitmap[0] =3D tmp only overwrites word 0, leaving the stale bit set
while xas_store() publishes alloc live in ida->xa without clearing alloc.
Because find_next_zero_bit() skips the stale bit, a tight range such as
min =3D=3D max jumps to nospc and calls kfree(alloc) on the live bitmap,
causing a use-after-free and double free on later IDA operations.

If min % IDA_BITMAP_BITS =3D=3D IDA_BITMAP_BITS - 1, find_next_zero_bit()
returns IDA_BITMAP_BITS and jumps to next with alloc still pointing to
the published bitmap, which either frees it via kfree(alloc) or installs
the same bitmap into another slot.  Otherwise, the stale bit remains set
and permanently leaks that ID.

Clearing bit on xas_error(&xas) (or setting it only after xas_store()
succeeds) and resetting alloc =3D NULL once xas_store() publishes it would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222075615.6867=
34-1-dmantipov@yandex.ru?part=3D1

