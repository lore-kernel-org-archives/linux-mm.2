Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DA16606A329
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uiwq3zoD
Received: by kanga.kvack.org (Postfix)
	id 379B66B05B5; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32A606B05B7; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CAFD6B05B8; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B30E46B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4EAC1A8CB1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:20 +0000 (UTC)
X-FDA: 85538736360.20.70FDF0B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id AAC77180010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:18 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uiwq3zoD;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161298;
	b=QXpirbj3p7nZvyhdw3p1DX0ycXQs/CTAJWU2cihLgSz5xVxp2ABZIUyRnOtkDqH0f6BDq4
	tLx765q9Ww6Y1duDBKDYm2yoh7b2a54cnWCjjRBNYz20CsKE5saqMnbjN2ZE/lPJM7PGeL
	Nyc9sSxRKALPJoPsXKzRuXXmoxvi2gs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161298;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iGMgnauYTMvtGwbktue/O51gV0kpe0EgcLX42hSSorE=;
	b=DExhf5rUabKt7hxICSTsFL1VLCG1YqL30BvwhP/LK9B/mlgtK5+9mVITfQgyMALVPIIva5
	Jv9yHPHF4kNaa+mcgpNnzusGaMkURxViI1lRf9OOph+YwW110uQwQiE3o1JAkLLT8pA7U1
	WUUkyw2oM/JpmIBXQz1f+hthMikrLK4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uiwq3zoD;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D69D44F82;
	Sun, 13 Dec 2026 11:28:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB101F01567;
	Sun, 13 Dec 2026 11:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161297;
	bh=iGMgnauYTMvtGwbktue/O51gV0kpe0EgcLX42hSSorE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uiwq3zoDN+c/0cl0MOAGYl/9rM7fIvWrfrNaVjSzIcPSCweOuUg4cjCeuJwH70Mv0
	 cfq3lULV2De5Nf+CSBjLl1brRVevin9y3h8Ie+hYrqFqCILwJhMiHkJFACDISfCO1W
	 MaO+4qAf70kaL3I1VtKgfX+UYi91+oYuI5PS15nPyoMpwmhC37hStcY0VlguCqgNxm
	 1Jztr8+LuXre8RkN4lZ/2WUprh9hyjNGgnJx1ld2nm7qmSBr4atjkxA1xtYke1ONLV
	 SZTn+ScG9hJxWkRI6QsVSO6OkbXdEKYwdluO8urqY6he1D3j04s2z6hGPT4L78CydX
	 YSI87F2l20ZFA==
Message-ID: <sashiko-outbox-266690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 22/23] nitro_enclaves: Index CPU pool cores by
 sibling mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <b77689a09de1617ce43260708b80474499a36663.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <b77689a09de1617ce43260708b80474499a36663.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:16 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AAC77180010
X-Stat-Signature: s6usymydjengu1gamdz3n65tod6agntq
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797161298-885324
X-HE-Meta: U2FsdGVkX1+uddC8iN2fCTumrQtx3F2jxmnVOg9M+PF2I5/vItNs5RBFNm0QoBj7oaj6jHTsJAxvfo9m+bCqCgbfW5vI9sFtw5U+QzJVXSqbIt2pOi4Qvrq+croie7qVyQfKiJv0rWXnVb7JVM2IiiyUZ318uTlhj5hfGzu3n96ltT9PVnWnJBMMEi0KObLesAlAgQncxlLdd1LCH3XkWJkEbQ7UhkIs8v4Tmc/Uvde2e8UvtasOilYjAo8Nt26cMY5hhagTuUC8mHNrAKawHDfBTbWVXO4tQ1haAC2WfiT64sEprYTml57Fx+EKoOH3ILSo+BZpspzyn7Y+5N/hkEl3NgrpS1tEs3CVRHv4V7xjyq/pfqlwE09M0RzY2mOL+woBheY/DYWOEZ27iNf7i+Sqb17Yo/wqFBRy7D8etCrmmIMT1LJTHD+ySexK/ukYWMMpQ5Vg7m9Dm7BQTJEK4SXMlGlI2cM+yrSomWyaiDfgHReO4vususVSTBOQHuuQwPwx27IvU/L9/MoCuLX2GdHKZYXuybyFNzKQICkQyUw3g/slFKKNXO07G06ELhOk8szHTv3IsjJ2jFBn4zfQ5VRDAKM/pJ+YxKTwiFUiFU2oDmTBXigRxwCc+Li7LWmgT8N6AWF4sjN/CnbmkXliKzCI2cSfqmaTkxxMLXrAF6xYSpptgqHZNGoIybhnpUVEXTKUaXbImjfxJqJM7L/uYPGFvmlcSLBneqp311T3gT9aVefg46SsJhOGRnqjHrieKIo/GmUDFkoBbe+xr4DF0W2EGhX9uVocggTRtlxI47r9/5r6b3iGNgV75FvjInGdZJ2iuOaSxAuzKLJcFn0K2q9inrwstrB2tkHmJzyIyxZhRhIMBb3TRBSo0Q4xxurxmuompXPfo+1hqPPkg8ETmsUjaAp5TkDjehk2K0XbQO3ziqVv/ODOOKOn3gzqkEizdI8jo6kYR7bezIcs9Wj
 w6lqHSSA
 ooB1sxCdjR/R+KLfWKhAege7csifxzhgMQkIGG2/Zqq7Bx9Q4U9K2ZgoZWrLgu3TgqdNgCuJoH/QbDKANn0JJVmRzwX7sXBqqhf9Kx9NdrJU2NtOgu7nkfmwLiSeCKNFyR/nCoytLBo1ugAW4n1CCQ73Z8vD3vZaTSoHi0lXn93K2w+b2cAO22p1Wz9yjFTixc4gc6xXBp53L6Xj9eiOXzMKzc/+vrhk3KiqUswWr17kETvwZWd5jRHbUKrn7V6FQHHuiowuvb/OOiDnqPVhgM/pHkR4rMR/GBd2QodrRpVIoodSa0+jsQgp4oXzenLygpa6I1hqHkSTgUX3frStT/aks9vwJvNejWcSTxFKf6njQmvecOlUrEBJCNCL5jYWOxOagYh3SQWpSXWNV2WBuD352ME/xS7gTzJ+n+ZpOZzLujfq/GCsBaggXbfur9g2xqK/n5IPooBlGczhxPofmNr6lmiHUE8rRAEbCEpYfC9wd6Rqz0wsyUBLvEf8NPm2yMZxj0ZZz8Z2USIrYIOUwKw2K+qlCX+B49n6RZ/oFKvIZRVECzOzteTjFJ4E79xhtf4tNTTJZk+u4qnlnY0+osqly2Dxgz+Y2vSDjAS6lunDhTW0XFhWiiADe7NoPu/ozRTlbtK4Q/Ar5S1TM4JTEDGFwb/P9YuvnnBb5pHJm+nVZJahReRgCcY2zZa14+Ak+poZW0cqI8DV+3CPBIf1eYqB9einm0SEnEPJHMLnSvvR4GpTxrfreASy563DZhcPg1IiWf7JfMoMzjjzr1tXHqlvHSv/NXtJ7IKwdjTq/Io1OYrL3xIbU0Laz1R6qRbmaSwpk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: commit message misstates old NE_ADD_VCPU vcpu_id
  bound
--

commit 2c708f277f0afa98c9f60dd58d80c8e8263cf7e9
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Index CPU pool cores by sibling mask

This patch indexes Nitro Enclaves CPU pool core slots by walking each pool
CPU's sibling mask instead of using topology_core_id(), and updates
NE_ADD_VCPU to bound vcpu_id by nr_cpu_ids.

> NE_ADD_VCPU now bounds vcpu_id by nr_cpu_ids instead of the thread count
> of the pool, so an id above the old bound that the pool does not hold
> answers NE_ERR_VCPU_NOT_IN_CPU_POOL instead of NE_ERR_INVALID_VCPU.

[Severity: Low]
Is this description of the previous NE_ADD_VCPU upper bound accurate?

Before this patch, ne_setup_cpu_pool() set nr_parent_vm_cores to
nr_cpu_ids / nr_threads_per_core, so ne_enclave_do_ioctl() bounded vcpu_id
by (nr_cpu_ids / nr_threads_per_core) * nr_threads_per_core rather than the
thread count of the CPU pool.

When nr_cpu_ids is a multiple of nr_threads_per_core, the old bound already
equaled nr_cpu_ids regardless of pool size, and the error code only changes
for remainder ids below nr_cpu_ids when it is not.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D22

