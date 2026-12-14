Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDF74606A336
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdUARzLT
Received: by kanga.kvack.org (Postfix)
	id 157906B05BC; Mon, 14 Dec 2026 15:10:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 128D46B05BD; Mon, 14 Dec 2026 15:10:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 017286B05BE; Mon, 14 Dec 2026 15:10:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 80BA56B05BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:10:28 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 13F9AA0525
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:10:28 +0000 (UTC)
X-FDA: 85543680936.02.278F42A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6260080015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:10:26 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bdUARzLT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279026;
	b=r5O9I7wNUCbTWAtMWUrhBa3Kzzvl44UDis4zvxpPrFff/7pmHwg7kp7eaan6BOV9VgeIvT
	l37UxnclROQy8IO6OjjSMlAbtoLl4Tuqy3u3d2H46b2LNuXs4u8RzWSg3PZQsb3NaCb1mf
	oqIgSRk1kZNXlFHwOTs1Mbpj3SWtWaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279026;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pNd5uNr3bC9ap1PdZ+PHkrXpz3nJaGUccv+R3THPtWw=;
	b=HEs8J7q2vEtEL57U4N5wHkNrD38lCKsRwnhrvwPy/uHk2CeQdLyhG47F9kjT+h+PHSv8J+
	il0n2hP6ZLY2pH4HaEBh5rH5F1srTPo8Y3/l/0CFJcAyqnV9cwTqjJv+4kUk753PXWGfzw
	oRnRPh7dOijqCFj0XWVuUVvma4q1tqQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bdUARzLT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B54B61D0A;
	Mon, 14 Dec 2026 20:10:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484951F00936;
	Mon, 14 Dec 2026 20:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279025;
	bh=pNd5uNr3bC9ap1PdZ+PHkrXpz3nJaGUccv+R3THPtWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bdUARzLTXHRcgeGobYzfduLu3Pph5LX4h3T+XhmLBIqE250zxio2KwH0xK3rcQ28g
	 YP6cAjRU3QOAsehdhgaTVm1zzCDXQSiUuN4Vu75Y4VK8E4DmabcqHK1qzZtFJ8MSpG
	 41ORYq0dET/dNQhVfxLJc6zB9HsE63fT0gzoVh+8qAtz4HWHTpB9j8NmhZdSyCRa/2
	 MYIZuk7U072WGe0W1yepPs6plYSi6D9W+Za9h6F6GXN2IaS+xmdurEd9eQ0O33Ro+/
	 GMFBw5ueW9M8l0lkZpAnt5ibK2h+8q5ntVsAeh5DB76XmQY2e19GpXGOMUHazaHQf+
	 hyvesfrKBCbLg==
Message-ID: <sashiko-outbox-269414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp
 marker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>
Cc: linux-mm@kvack.org, "Peter Xu" <peterx@redhat.com>, "David Hildenbrand" <david@kernel.org>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pavel V.
 Panteleev" <panteleev_p@mcst.ru>, "Shuah Khan" <shuah@kernel.org>, "Jose A.
 Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.5@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.5@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:10:24 +0000
X-Stat-Signature: fquf8gfwkdsxf6dis4yj9tdi7y8c179f
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6260080015
X-Rspamd-Server: rspam07
X-HE-Tag: 1797279026-870845
X-HE-Meta: U2FsdGVkX1/GT7jbEk7ml9UDBCphYu9Pe6JKRH8aIDWi+485wIfpjS0j+3NxOfz2a+baMcJUNaR3c8xKATmdvI29JFXqESeO2cS6dn1Yok+ASH8OBWtp0ZumOD/AAeFNIHX8v85cl280kAoYa8YYCXYadsQHopAvs+7lY3NXJU7ku7fSMAy70x19StyAKMWcNpd4gAZ+bYE6Ftol3mG8K3Lxepin7DtSs7FbYq50NN7am2QrkRQIDPKzqPOa7Nz1GqtiWOx4BXREwPfpJYv7dbd5X2YeGPAKfnoDxs61g/DAWWtcLrCuSyUfmBDBw8EmGnhsZvQfb9aWhMo6z6LDZ9lCO/zMYu+1NYHfHu/4UUu+Wvtd86m69yRC6k5FBe+CXNmixWnvFLhUqCI1FMk4dI5q1pv2UZk3WSwZlA/1duWHxXuXe523cydgdJwPKUZ6b9unnyBM52KhyYJtJwDrF/FCmVa7G+qfmjUGj9BF0+P+dbXUft4/40yb7nCm9Flu6xJFgjJJlJ7ELSSs7alet8kuyaqa/ma/DxLxLp31aDwlMLNwTjKaE6BLfu+N7S/eKBGhfQzXKMVg8GLwa3ncs84+Es7zOx7TcqlCiImdL8dcU197ZEqR/+JIWZisid3J29y11547dgxuzHUUiJ3NSk3l/4qt6HcdfiNAZs1qcHHV+IdAV18sKjOz1iPYJkgK+6XpLXeuvjD2/k3KR+aEI4B2e2aTI/U0C5qU8Up+m5Hiz2+ySo5Y7nsG6QBX8n41+MIkfrJuCpYlGcgMJerJQRkHwf+gunWM1onbcUvM7qP/AlT7k92Rr1ynjF8IxEIMw5vb7HFI88p/g/p9nON8NMOarQqBx16OeQngOy3Kgg+U3f2StwdOZIHPN08Bm+bXldg/AC1de2IW8JAZ3OsqZzhbwWyluYxWqX2h1U1wP9cGdqOWM2w5KYppfXA/ay48Rmq82mzrXpFIXApZcY5
 uhB8BFGG
 vydpd2/OPzhdBuFUhHI9dVfbyOgjzyg5/Scg3UK7plZpfu/vclJBu3CpDd3shjltbNVHEIXPkPytOmO8hcQ7Z6347GTWSK1R5wnS92Ww8vevqL8/154N7BECLehEs6xs4QVvchlZyaJtvXq1YSpQEZ8cSscCCaYsRdSAVmXQ6QY3XX+k0jei3w+KDFu1HB5iE1b3mKqWq9ocQd1FYAEeWNPOeMgQe00VxN6UT/TjFE2sSqA5NKXlW1UIcpTf7G5kq3F1F9IHcgcxxP1xMwFbDvfjcZQxsZwphJK2nOd/q+BmD43IuZoXWdrc+ulOHVKthBf/UqEPKOFqDjSyneK3xfxHHB3q947QsKBDLlcQMJPA5x/Rff6DKLsCN9BTrbqDzZfqYfzlub4RcZXBt5brn2dPH4S6JtZ14l7C9OSO6spN3vb3vOnyXPW4rIC0Ltp0EOPw062rx9kWqaq8HNPscZCsZ+OvuoUrPyyoIkW+waNHltkFJIpZMjVG6x9XRjEcoti3lsS76sx+XVcwXeNNTlwzXfqJiJ1QRTOPfKICA5tafr7zKVf/6LzSZaTcd/e24KwRwpPXXrRMP7svJZ/nB9wwh+7SB1uTEJgIPI9ApZ7U/ZJPSDdYOTP8xhZEke7KMtq2Aw52xyBvYs+y0gVm3yA+fqy+JJs1ulkw9aivcklErqIZz/B43Pnq+uSw3qLwwa5nFav8tzsgCA1GRSFQmvQ2JonHJhXPBrdYk7Wy0AFP0hW2LwZlFdgwbGyRGmerrq6U7bE9YM1aNzZio6Fy/NNbVCB28ATa6o/koWfBH3qQVNXgvyvewrpX3b9JIHfBifnf84uDs8ZOCvBTgv3kPh4u0slg2lNUG6Cc3OHqRA9NQGvfEqn3uBw6YGpAn0d94vKhYbqKUgYlvhJrqBzqolQCyDtD9Ckv2hMZPgs24D+N1maM5GHzyGy9y0fq4UOiWlkwu8GZMFBGirORPn4y5d5VhA9m1
 hvFIeHDh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/userfaultfd: missing Fixes trailers for uffd-wp marker
  handling bug fix
--

commit 88675730f714b4ce42b364ecf5c28a33a15c71fa
Author: Andrew Morton <akpm@linux-foundation.org>

> userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker
>
> UFFDIO_ZEROPAGE fails with -EEXIST on an address whose missing fault it is
> meant to resolve, when a uffd-wp marker sits in the PTE.  The faulting
> thread is not woken.  A monitor which takes -EEXIST to mean "already
> filled" and does UFFDIO_WAKE sends the thread round the same fault
> forever.
>
> That happens for a range registered MISSING|WP in two cases:
>
> - a MAP_PRIVATE shmem or file mapping: UFFDIO_WRITEPROTECT on a none
>   PTE installs a marker, and UFFDIO_ZEROPAGE on a private mapping goes
>   to mfill_atomic_pte_zeropage()
>
> - an anonymous mapping with UFFD_FEATURE_WP_UNPOPULATED
>
> A read of the marked address goes handle_pte_marker() -> do_pte_missing()
> and reports a VM_UFFD_MISSING fault.  mfill_atomic_pte_zeropage() then
> refuses anything but pte_none().  mfill_atomic_install_pte(), which
> UFFDIO_COPY uses, already accepts a marker for this reason.
>
> Then userfaultfd(2) manpage tells users that with
> UFFDIO_REGISTER_MODE_MISSING the faulting thread stays stopped until the
> fault is resolved by either UFFDIO_COPY or UFFDIO_ZEROPAGE.  The kernel
> does report a missing fault on an address which holds a uffd-wp marker,
> and UFFDIO_COPY resolves it, but UFFDIO_ZEROPAGE fails with -EEXIST and
> leaves the thread stopped.
>
> Accept a uffd-wp marker in mfill_atomic_pte_zeropage() too, and keep the
> write protection it held on the zero page PTE, as do_anonymous_page()
> does, so a later write is still reported.  Test pte_none() first, so
> the common case does not pay for decoding a marker.
>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
> Cc: Shuah Khan <shuah@kernel.org>
> Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>

[Severity: Low]
This fixes a bug where UFFDIO_ZEROPAGE returns -EEXIST on uffd-wp PTE
markers introduced for file-backed mappings and for anonymous mappings
with UFFD_FEATURE_WP_UNPOPULATED.  Should this include:

  Fixes: fe2567eb5521 ("mm/shmem: allow uffd wr-protect none pte for file-b=
acked mem")
  Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0fc41fa96449475ba93=
e5606298fa1a9.0@linux-foundation.org?part=3D5

