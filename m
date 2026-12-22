Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F977606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3Wqgcj
Received: by kanga.kvack.org (Postfix)
	id 41F296B05B0; Tue, 22 Dec 2026 01:43:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F5B46B05B1; Tue, 22 Dec 2026 01:43:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E8E66B05B3; Tue, 22 Dec 2026 01:43:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 003B96B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:43:26 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6F3EB1A0204
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
X-FDA: 85570677612.17.63389DB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id CC9891C0013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:24 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F+3Wqgcj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921804;
	b=SZjNGyI6L/iebavEnWAAypi8vhjwvODA8NhPFPAl8GF05NvqSbVslcAIN6H+8pnEYXSn1s
	6J8J9mFDiZonNNeYhbUVjA271M9ibtDDDGjdW3PzVv+SKw2nVODNwp4wAWJKC+4F9uS6cS
	BolzKK8hVIqz51CNe6U1sN4ZadFKsfU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921804;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SZnSKHLL45297RYgb0dVzRo6+pXbEkZcTnTHOBq/Qtg=;
	b=4cA1MKg3kbF6pbk1ohWKxSkiQYMG+dmP3yzxKUb8Xq2uxOWRS8NhKgB/utjfnOjEGfyXX2
	MCIJDu22Hi/rexPyaQ9/tUc7zLbCVTJ3O/eF+AFWpfi4llyU0fiYnoi1TBIooEwvuYADMm
	752NCLa6yLYnHaaQyVvL+/UlHfKTRdQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F+3Wqgcj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69126609F0;
	Tue, 22 Dec 2026 06:43:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3E31F000DB;
	Tue, 22 Dec 2026 06:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921804;
	bh=SZnSKHLL45297RYgb0dVzRo6+pXbEkZcTnTHOBq/Qtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+3WqgcjcR8RMiK9nVF5y07rH7H5Bogzd6/MtCmw2zmFdYqc+TVUWl6FS8bIa7dUp
	 ceolSGgkvrI9bnHfG/afB7bCINKnnhHX0rXFizvS/mvsq2pti3+MQKqAZGgjQXKdnS
	 gRut9/kQRFo/5Ssx83dB/OioHhYUy9cr4bMaLPmmJntw/4U+lhHAODlQuehgGDrkFj
	 Sp0O9R5XUsRatVFyHwFe9eJbET696U/0rJkr34aUal2aPBM+5cnfp/EIm9H7mJfECE
	 eXeZuuBa1Dnj7KLJ+5HSm2f039dEfrXkuExbQaTpFhEkJRj6P52lnHt1uTklqNGyWV
	 SI3eAW/cSiCIQ==
Message-ID: <sashiko-outbox-283876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:43:23 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1bqzt1k1bdhrufajs88u8re8w3u1s84r
X-Rspamd-Queue-Id: CC9891C0013
X-HE-Tag: 1797921804-710066
X-HE-Meta: U2FsdGVkX1+wS6PTxIibg2b/iiuRgDkdhQK28jExvv7kp0m3kjDYrcxWBdIrKyNmu/ai6UNDSbt0wUxjNAVFwhGu6Cr9OTtLfi8KhdCz7D6H3YDgclEmiXfiP3kQTF/bxf/WRAgK6jsGzqnrm9bdqNLxJDud8ZCKB7WM91tpvP0RZAMGcd+nLSBblqhJnGCFmKww7f6voLjrdimPhuZz3IrlEODf18KY60cpxnODJ62VppBuvY9EWjY/lqSjD2CU+EWIbD02lpnxxPc72i5Iet0siZnYna9vGhSx04TTvbBO785qVLmcYQBU9JXuU5oVNwEmwOVSkQ0aO3cHpr/dETyEzSxOR7t70WEGKIi6wtzvS0Cik61pWIMG/I/o2wwT+M91cNRXyXv6+0mYnHGKADlBu6B+/YH4VYN7tKYPMfxSe+H/lTYe8zBakGH7DfYu8K1NN4KjWJ6Yyd1kOkTIJ5ZhXEQ8nae7mIxu9TrzT39WYJKPAaau2/rpWVBLSJ4rFygMBGQdYajvZPm4dhb+sTU1/DYJxviSfiOULIP1DEZH1wgt90F1tEz1woZI3x0oJmMacY96rBA0NbGvb5+y94GiIEGygbKrGA+Zs7iHuXc+DJHjYUY4b76NQGBVOFJf/J7p0lmdV6RyyXSGyqT0fYmDotjqzbyV9QrzPcSuri+TgtqD1HP3tQ/JAK0M4PJPX++ynwT7ClmBUQua7sg9xUGnZUcJXoMpQR6c2iJxUwU7K4gy70jDwEP9qvRTkRqyucVv64AdWA4PaVoOWnCTAfRG2GqBfnf/ZPFC6ScmDukPzvSrB0txy9TPxoPv7IT0i1ZA36Kx3vV3pD17gr02gTzitp+NbkIypiP1p7tQopIkAl9L0YNEc6EtbSSkSvJvE9DYgYH6mqi6CtRz6O5QTuPVtmgjW17G4lWLuMNqIlx867skJh3uVvk0DYA38xKVz0gGZ+eMVJuX6C9jNVc
 hIL1EEKA
 V6pwG/7mfImDkK7z82/CNmY20qgK6s0o4nGvg+kS0i0R9X/U6mC6uj15XMkxHiaRA29cipUi8lzhakBPm4W8RYCaW+MOc/QZ2CZFjojKJFKpt+JdPUP/9ODXU8e3TvhgAw8h4lVCe6wl6qCHX1DgOiK3PzyW3CQ6//xSjAvB7CJ2hlQV6beUqzTL/keT8222Ih24HmwDv33SGbnwipMLmeOcBKXYFzATJl9SSx2WcLe8n04RYWUjVtNQV6l/U1wUzwPA//dF8wPd3EreYYq1d+A3gGwgdnt42lfxCXpmK3JhLjrk+RL5KC96dZTmuEYzYqBOEh4grisbkJNhWJjQ6T3G2NRVfmS3acn2mudQdUVny+mK0a0BF0bcN7YQUDlcMHHEEad+MFnC6j9rF0zy3zb8hWnke8eMHRM3Uc5Dzrl3GF+3DYsIk0p1PpmJVK1djevA+18+1IaczlCnYARI/RJHtpqpCN0kT15PvDwZm/9EqIBqHcLCzIoe1hw1wPF2LW8k9HTuRzP7sfp+0wwh9wI5o5oCgAr8G4t6k2P6tfEc8V9RRXCvc+vvby3a6oNS5lAw5QWNVcDk9tqpIcJavGYi2VXwGZCtMLAAmqsB9W+Ah/TsGraO02xJSToZRcCS0nTouG6okaKg5Dh4lcR6rqkbyll7KNwhX+Zi/gKd8CeyCOzkMLNV+1rF2dAD+DTR6beKC0UEer6Dlo39s9UEkBJTEc5Lbs/xU9430RasXF2L37TfFL3DSmpZXj75iG6viUmT4e5KIql7aCM4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: memcg: obj_cgroup_charge_zswap_many() splits batch into
  two page charges
--

commit 3fc2617b940ffc283bc5ad70bf59401fb6ec9be0
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched objcg charging/referencing and pool referencing

This commit batches pool referencing, objcg referencing, zswap atomic
counters, and objcg zswap charging in zswap_store_pages() by introducing
obj_cgroup_charge_zswap_many().

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339fb..13bbbaf5b75f9 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *o=
bjcg, size_t size)
> =20
>  	VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> =20
> -	/* PF_MEMALLOC context, charging must succeed */
> -	if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> +	/*
> +	 * PF_MEMALLOC context, charging must succeed. Charge whole pages
> +	 * directly and pass only the sub-page remainder to obj_cgroup_charge()
> +	 * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
> +	 * on 64KiB base-page kernels).
> +	 */
> +	nr_whole_pages =3D size >> PAGE_SHIFT;
> +	rem =3D size & (PAGE_SIZE - 1);
> +	if (nr_whole_pages &&
> +	    obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> +		VM_WARN_ON_ONCE(1);
> +	if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
>  		VM_WARN_ON_ONCE(1);

[Severity: Medium]
Does splitting the batch into separate obj_cgroup_charge_pages() and
obj_cgroup_charge() calls defeat the charging batching here?

When nr_whole_pages >=3D 1 and rem > 0, obj_cgroup_charge() misses
consume_obj_stock() with probability rem / PAGE_SIZE and issues a second
obj_cgroup_charge_pages() call.  Under PF_MEMALLOC reclaim,
try_charge_memcg() skips restocking memcg_stock.

For 4-page batches in the 2:1 to 4:1 compression range
(nr_whole_pages =3D=3D 1), that averages 1 + rem / PAGE_SIZE hierarchical
page_counter_charge() calls per batch, matching the unbatched baseline
and leaving atomic contention on memcg->memory.usage unchanged.

In addition, on 4KiB base-page kernels, incompressible order-0 pages
(size =3D=3D PAGE_SIZE, rem =3D=3D 0) now bypass consume_obj_stock() comple=
tely
instead of consuming cached bytes on-CPU when obj_stock holds at least
PAGE_SIZE bytes.

Checking consume_obj_stock(objcg, rem) first and, on a miss, charging
nr_whole_pages + 1 pages in one obj_cgroup_charge_pages() call followed by
refill_obj_stock(objcg, PAGE_SIZE - rem, false) would cap each batch to at
most one page charge while keeping obj_stock within u16 on 64KiB kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D4

