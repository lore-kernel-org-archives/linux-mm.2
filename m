Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06E49606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbOBqNrm
Received: by kanga.kvack.org (Postfix)
	id 072586B05C7; Mon, 14 Dec 2026 20:29:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0238A6B05C8; Mon, 14 Dec 2026 20:29:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA2516B05C9; Mon, 14 Dec 2026 20:29:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C5D076B05C7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:29:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 42480C05E1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:29:29 +0000 (UTC)
X-FDA: 85544484858.27.A813F42
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8B43F20005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:29:27 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dbOBqNrm;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797298167;
	b=LEyQ5YxIGHZVINtz8iZw+NtY8MQtRVW1cnXZlJ8+9kochwe5b+86cahBFRspSBtZT0O2JK
	rEteTYQQ4gLLvF7pN3qJnD2NUO96spr0jJCGCx2Nrn6Dr4Yrh7P4pmUWaUwnh5lh+uVDWa
	/N/BaYv/ojs8Vcdj9krFN6OSgpbecAA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298167;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qPHE/Xpt6+BG5NRcOjNn9oF3KmGvf++/Aloe2HAcrlk=;
	b=oqJHpWamj4qIZH5+EYlvRTihnt6FhjBc1WVVpgFBfkw5B7pWLSB4PpFgY7kSfukWSMYz0b
	gpd5txRAPMFphn8RhTVREp3BI8dWkbEVLFomDdTFsvg1lP/XfaHBc1DIA7sjKpS3fOjKzI
	DAJO2yCdP5XuBaxKpiaeE0SY3u5tMBA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dbOBqNrm;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2D4540146;
	Tue, 15 Dec 2026 01:29:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767A21F00936;
	Tue, 15 Dec 2026 01:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298166;
	bh=qPHE/Xpt6+BG5NRcOjNn9oF3KmGvf++/Aloe2HAcrlk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dbOBqNrmpFQ8nbcFQ7YaF2Im2fE5DgCiZYpmKJsnoSMy4YAXp2JPAnqVEFJllC7iO
	 oIek+SErXOrx8e5r/neQkjp0MGs6JeaIh1SRfKi3vHQHzHSpdfuC0rZMOUTnmO4cti
	 Vuwet7Iwbxp5XrquX7HKaXYVgE2qCm2RVlzOGoiEmH8S3tBD6/3IGL4Mh2V1F99FbW
	 xlfY3e59dbWUK//eDdyPiB+ONEBHDacIDWyf9HRIq0P67MPJ/lJVX8WyfyGk8TVbfH
	 45+EtdNZXuhQRxMMJpj9Jt/Wpq6cPiMBvnfGC7azUPIuZQJcG+jj11xOG7aloHCcq1
	 weGo8wxQBoPNA==
Message-ID: <sashiko-outbox-269779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit overflow in
 node_dirty_limit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Jan
 Kara" <jack@suse.cz>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-mm@kvack.org
In-Reply-To: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
References: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 01:29:26 +0000
X-Stat-Signature: 5xmhkfty6uuh3j8yehixmxnu71b61kr5
X-Rspam-User:
X-Rspamd-Queue-Id: 8B43F20005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797298167-564184
X-HE-Meta: U2FsdGVkX1+pYPT03y6LhCV011YeGbQjWk2oQanW9gzDYTo0u9t2FfwRb0WwPe+84C+H/GNBSP24wZhucd1Ig1m2hNkQL3QxFvgrDPO89DnjXCp8W3uyrFEw2YyJAoKXBc4Fi8zQrxGQUlGRZPe4Vwz/kKigNvJM+XB/orSWo45fkmbCeslWIw68oQXt5X2l2RBYRaG8/Y294OWLzNYQ6PLvwoVmLV+OphdOIa2Hdf7qqMq6ogtXPYMwYxnXs0QmAgKaJ+S3sWnRgCWLWRDWL5QSx+YhZS8pTJqg8RtDJOpILQ/u0Yidfwh+2ZzdPAaemGOdNIiyiXt6Gc8dcwwz97JgJC/Nuv/uGC6BDhpyiUDLdTmiLn4ZLWwLIshPbWKyPwhp+Z7QeqI+NHKaGZ9ooBzNm9T+fVuC9BzxPoUcphQ3t+R05POUK9cTxvTkAPun6Iea4DRvQmftGw09ogGdHOymTOOrcBp4LrF16liyCLyrV5cB1I8e1Zb8/M11YP4JvBa88bp6FaJcp7XjXVuMyRoAR96zCP8a43iL4rW4smDagd/AkOmB9X+wzCF3pxFKhB+Sk35LmIcSDmbwBfQv/MQJSj1x0eyQHweCanlYtubCoSymfcOsV4Yxrfcv7Aya5uPzMv9qQtguXvgfgDFd5rV7vwogmxxCKyZ9kXKeFAFczvTO0lKi0bT16lB3CKuxeNCrqFX/odLhtqVyhFi6D6qYmeJW5Qqbnc1Ipdaz0EfiVgRR/Q341cYiuq4UCV5JDnMyTnmw6vbA0KrMYXogLwxJzY/fY+l7Cesrd4cYrH7chXMWdgUeu8e/velNepheLPmUlWgDUuZvWQt+8kbEA2DG/BbruQ/w1VhGtHn4q2PcOAjFsvq0Oy/UwU+hmXL1oXy0xpso++KIusMRtpRvLePTHUB1QY+ijfkq5pHrYvNqJ+fb7bLNDpjVAFXHBeGw9Q16skmj360oXlzK4Un
 sFtA/y9t
 5aQ8aA+sCznfoDAnFck4NngdOHzE0dJa6cnpp8+M0s2+G89tyabsUWicZTuim8MFgy8zXCRzMku9FXp1jhWVtTZBmLC75BKLy213LIi7N+5/LdE0098JorAW2A7TQo/21/PicMpdlAj0MzH2mTZFP8UB3GYjOdpGAtSDAR0m8T6hOcsaKF2D451NSaoS1FRksiyS5SZePBEYPWIIAp0JKo32DEVt8d3kEBxkluSnW4mQ2UqOvzPjGFO1ivtv0TmgkKoRO49doSRZwJM5r4sr0ggAts8Co70w8WhG7Vnq3VWEzg7xZj6gB5eqy3yLNMhy333qMtpaeO+G3QdUXPTaOu2gfy3EVtT+qo00GPvm7X9KyHop1DASireIMz2p5NDvl8qdenrvYgee1j7iwqGvZeZpDHIoF3A/9wtgQD+p9mvn/ZvBwyJ0xr+C2EUrwHhAWMZMK4iuQP1VD/5rX4cUIE5jPCJYWj/bV2TLa0Od+9Gk71C7OhPMHGssw9LR1Xgz/Yp0IcZOhHa6QGEa4tt9TAZfvWZK7cCLjPUBmoIaPS2dLAPClJ8PeUYfTU++XBVPxaTFUaPSKPiaucYvEi8LpanJ+pDsHAOSp6wuJZ9lCuoYGiT2UVmCCrsC/ICSmA3rT7STIEF54C2qrJpxPGicjE0jiBWL0G8OyxH6cNNaWJ1azKl8s3t+ZtbLlvxIHgLMcJ6wckM/cwha/dl3as3oOZHEFfemhQxJTk/MEqlqhyY1xNhQaYcAM55DdQdE1BbDjkzGVcVbTgdWhIkZBQfwkqABcQhrXcmxULYp/7O08MikWXQ9Oz9HcdyySQReUnuqNiDzV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: x86_64 #DE divide error in node_dirty_limit() via
  mul_u64_u64_div_u64()
- [Medium] mm: 32-bit truncation of u64 result and RT boost in
  node_dirty_limit()
--

commit 4d8b8d03addb7425ea96432a8c467f27ec8a411a
Author: Jingyi Sun <1045704958@qq.com>

mm/page-writeback: avoid 32-bit overflow in node_dirty_limit()

This commit replaces the unsigned long multiply-and-divide in
node_dirty_limit() with mul_u64_u64_div_u64() to avoid intermediate
overflow when vm_dirty_bytes is set.

> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 5e3e70f2f560e..036601d4c5cb5 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -441,8 +441,8 @@ static unsigned long node_dirty_limit(struct pglist_d=
ata *pgdat)
>  	unsigned long dirty;
> =20
>  	if (vm_dirty_bytes)
> -		dirty =3D DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) *
> -			node_memory / global_dirtyable_memory();
> +		dirty =3D mul_u64_u64_div_u64(DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE),
> +					    node_memory, global_dirtyable_memory());

[Severity: Medium]
Can mul_u64_u64_div_u64() trigger a kernel divide error (#DE) on x86_64?

On x86_64, mul_u64_add_u64_div_u64() runs mulq followed by divq with no
overflow check, so a quotient above U64_MAX traps in kernel mode.
Because global_dirtyable_memory() subtracts totalreserve_pages across
all nodes, it can drop to 1 while node_memory remains large.

In addition, vm.dirty_bytes has no .extra2 bound, so
dirty_bytes_handler() stores values up to ULONG_MAX in vm_dirty_bytes
before checking > UINT_MAX and rolling back.  A concurrent
node_dirty_limit() call can then overflow divq and crash the kernel.

Clamping node_memory to global_dirtyable_memory() before calling
mul_u64_u64_div_u64() keeps the quotient bounded and avoids the trap.

[Severity: Medium]
Does storing the u64 return value of mul_u64_u64_div_u64() into unsigned
long dirty silently truncate on 32-bit architectures?

On 32-bit CONFIG_HIGHMEM systems with vm_highmem_is_dirtyable disabled,
node_dirtyable_memory() includes highmem while global_dirtyable_memory()
subtracts it.  Under lowmem pressure, node_memory can greatly exceed
global_dirtyable_memory() and produce a quotient >=3D 2^32.

That value truncates modulo 2^32 when assigned to unsigned long dirty
before the UINT_MAX clamp, which can collapse the limit to 0 and make
get_page_from_freelist() skip the node for __GFP_WRITE allocations.

For the same reason, the RT/DL boost (dirty +=3D dirty / 4) can also wrap
32-bit unsigned long before clamping.  Using u64 for dirty and
min_t(u64, dirty, UINT_MAX) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_66672DB6A7D=
1EE57BA0D15B642CFF0456808@qq.com?part=3D1

