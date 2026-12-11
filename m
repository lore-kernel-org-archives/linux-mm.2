Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A6A8606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWRml0j4
Received: by kanga.kvack.org (Postfix)
	id 452046B05B5; Fri, 11 Dec 2026 12:58:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 428016B05B6; Fri, 11 Dec 2026 12:58:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 317E76B05B7; Fri, 11 Dec 2026 12:58:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EEE836B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:58:49 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1A507C0B0F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:49 +0000 (UTC)
X-FDA: 85532462778.18.5C6F931
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5BA96180009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:47 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nWRml0j4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011927;
	b=Ga+BgSfN8EbF9RarwlEacT+aWSYwiNdV5S3Jt4i0olL8ycN3jYXTQEbMMRt4OhCmnXj5iY
	P2P2OMdhGAZzvKcWTmL/bKTQxUqsTpjdbAjXYZ0PgW1A4FiDxrFnS2WE1J5lq0uA7sCTH+
	5ltohPEzVi57qpFskh3Xarv4EZONDVs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011927;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dvPvftac+YocATlpJwA8KIO5MGqp4+8vZX6GJfyfyYI=;
	b=4cmUUNCFh1zmJDHSqrDwZN5ViGZsnnFi5yvOv0TkfmBbyYhoPBY0QlVmrAxmC6/ykohRxE
	QVIobz97feP5ksaUhk4vv88nprPpRV5nz2yT3gHYUYVR9qg0XE2J/LwiZeyO4RrfjWUYNs
	4FULDH8OdHJ/PgpvLzjui2H2qeh0yCM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nWRml0j4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6880437FD;
	Fri, 11 Dec 2026 17:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CD71F01563;
	Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011926;
	bh=dvPvftac+YocATlpJwA8KIO5MGqp4+8vZX6GJfyfyYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWRml0j44giFt92FJN9n9MsfOnjDTLSf31PcLm4GksiYy1kFJvQ0aw4NB6egUTN8z
	 GTD012/vIHaTRMUfEwPoNQ1X+k+qtyz3vaGJWbj1n6f+7l/TDd0X0Blp3o4xvwpUUg
	 z5urBd4Kgf0cRHLjv4Q1zTitcG7zEUfiC4SQFCnFB/hx+kF1ry07dGfIt1iZX4xgNo
	 B3Pfzw2JRIBN0g8lWmNHnFF6GrNy6DE6npyAIvQQUrUzlQauI0kOamDwXb1iw27Q3K
	 XE+9rqyPUM6mQk6fcwx0FUfn5bhcIhj07jPbpHOnVjs8vWkJ42LOPxUTKUNsvMicpn
	 6IGP2mMXKvdvQ==
Message-ID: <sashiko-outbox-264194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:45 +0000
X-Rspamd-Queue-Id: 5BA96180009
X-Stat-Signature: 53hzwbn4gk39q9pi8rd5k6gqc67nh3f1
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797011927-327000
X-HE-Meta: U2FsdGVkX19icbDZeHfRS1hlk14gsdkdest4jSwflYM9mz/Zj4QncK9sqJ9qmypvf1x63euMHKPTCR4bMyilDAC+ZYQ4mT+mZSh05NrsZDk/zwcaZsTxzAbBhwnGF77knbxrvtnWcTMQzOnTA3qNVfwiBB5gOGaN4jHuizS3ipQl7P8eeg3uyhDKbuawCsA+9vJsKlojL7mdKeUiXLpvpEZfi5fRgW6nr6N+5qJXR5Es7KFBgVpOKiJJUcXjIMlcRRNCN0LAZvWue8xcaXYLeC2yHDWyKjbHy8iic3OHWjlroOxONtYLOLR1mwPXZsoMQYZt8/3fZKa3PKCPnmCm88alVJL2eZb0divrTU07jbwS0/MCVeUPQupo+VPWix3KdYl5nnWwD1nYyu5stu/jYIuIi999T1ufAbptfEgH1wyizhLm/vETNzWbWa+DsLld30Ix7HvEBcrm7YxUh3ULiNm15ayETh2N9C7WyGoHrvriF3eec0n6bP7cuEObvg9rBO2J9wqTc+LWEKUm1s7tDeBIodCvQPpXb6Y9LOLnaaSckACFbYmRCl/TSnTggg2ylXxskUsCwfj07OgBYJaMfX8J/GLl8qdmUd5SXOPKYUpM7PpfXWS+U0EjYtq4VDbvhjYyCRaBLyox5oyeT7rV8IcB9jv1+mj+nhKvH9Gy6cPyTK60arvA05T4QGO13l5rT271vzuMG5qN3fSlkujAP+qPp59L2J1RJa1gDKVhWVNNWExi4KAs+XCK8m7bDoDQDWIvCa8nbLGd/xcrWMBQMf6vv07FIfGX59hcXvWZeI1H3u1/lc1Uv8AQtsWor5uqpdTVjWilRFNUM8gwoqk/cq8+gL9FIwwbsB8soNtxIgrlO6l/FVCEdLVqA6kyOFteVu8ysDFM40y56T2Ra0z9Iz39bPbtl66ehqOQKNnybLyXU9ZRquHhrdWo4r+FDiEcDtBA9RxWu319kZDjS8B
 eJYjOwQT
 5POapXlF5dApplgI5K1L/8l7xZMPhPnG35oSJq3TKFjm+/WXSbfaf4j0d/q3nDSGZ3KoGHdtmFyLsfXrw9lKV+ZQerRd+3YQcDF4YMZ20QNyFczaQrTye0p1voI/j0KLy1GwoVa7Pv+JnsHZi2lA9lLiT62VDZqZA4+/dTPEHvPUdSNWKWlT/7YzH1olbeOamSN4rTH8/EEbuBBHfICH7Iv6Smh5ue/ww3Y1XHSpUqe43SkVz8cxwGWkcDVds7QsToBIWfrNVaGNNV1DI2Xc1OZBF8BCuVQ/vlbNYdscykZ9WhD6iX4CnTYoW9ZMoIrEptHFfvoyotMuQtlV+otsC71vIGZty1J+8ThEFYndd9rptf4Jmuzxt0e593y+mBZc/2Iiwu/s+R3ROkpF+8eHHTXC0i+9e+xjhE+MamF5Y3N7nwV/X2sDnb/8z2lQVE4oddQPpyK71OF95AVah4NTgEDoKv0/jEy7j66jbDIc6g2aimVfgiouaEWphVYZcHwAVcElSkPH0DrY1dNtg3tFgBQzdh+3es/PwNsSr82DtOlFfLNYZ7gh/G8I0Hev7TiTTv/gRT26F7Put4QuJMQZhcJWoiFGAir3v+sKLODoHS6bKUzxmakri+7T/bM4HMaxFhpBYLADs9oUOCKcsxKUq7eDo4nDQODFk5kUf2O+fNCNk9d5OynC7UkEQMxTNCpKkvcqTWwD0qE6hDz5CJwUye6kn7SK6lk9hA0d/7zHrQIRrJvrVwU+rrECowR1Q1h7O5DLarJP6iJhstm8H6KNawF0jLgG4/Md95IFMuQ2sVWYX/U3DcEADpRZ8Zq4PmT4XhPXF3t+ibgFshz9zKCbaSi+SLcsrWEGxDSu20qiZ8vJ0hWt5rkutyAGOPwKZYBiv9zt4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-mapping: lendable-dma-pool bypassed in
  dma_alloc_contiguous()
--

commit 56ced20f64b32bde77c0cbf7dc8c4a91026fb2a9
Author: Vincent Donnefort <vdonnefort@google.com>

dma-mapping: Introduce lendable-dma-pool

This commit adds the "lendable-dma-pool" reserved-memory CMA pool, which
marks its memory range with MEMBLOCK_PTEMAP and delegates pool setup and
device attachment to rmem_cma_ops.

> diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
> new file mode 100644
> index 0000000000000..2e93a0b673c1b
> --- /dev/null
> +++ b/kernel/dma/lendable.c
> @@ -0,0 +1,78 @@

[ ... ]

> +static const struct reserved_mem_ops rmem_lendable_ops =3D {
> +	.node_validate	=3D rmem_lendable_validate,
> +	.node_fixup	=3D rmem_lendable_fixup,
> +	.node_init	=3D rmem_lendable_setup,
> +	.device_init	=3D rmem_lendable_device_init,
> +	.device_release	=3D rmem_lendable_device_release,
> +};
> +
> +RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable=
_ops);

[Severity: Medium]
Does delegating "linux,cma-default" lendable-dma-pool directly to
rmem_cma_ops cause dma_alloc_contiguous() to bypass the MEMBLOCK_PTEMAP
pool?

When configured with "linux,cma-default", rmem_cma_setup() sets
dma_contiguous_default_area while dev->cma_area stays NULL for devices
without "memory-region" (such as OP-TEE's teedev->dev).  Allocations via
dma_alloc_pages() then bypass the default pool in dma_alloc_contiguous():

kernel/dma/contiguous.c:dma_alloc_contiguous() {
	...
	if (dev->cma_area)
		return cma_alloc_aligned(dev->cma_area, size, gfp);
	if (size <=3D PAGE_SIZE)
		return NULL;

#ifdef CONFIG_DMA_NUMA_CMA
	if (nid !=3D NUMA_NO_NODE && !(gfp & (GFP_DMA | GFP_DMA32))) {
		struct cma *cma =3D dma_contiguous_numa_area[nid];
		...
	}
#endif
	if (!dma_contiguous_default_area)
		return NULL;

	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
}

Any single-page allocation returns NULL and falls back to normal buddy
memory outside MEMBLOCK_PTEMAP.  With CONFIG_DMA_NUMA_CMA on multi-node
systems, dma_numa_cma_reserve() also creates non-PTEMAP per-node pools
that take precedence over dma_contiguous_default_area.

When can_set_direct_map() is false on arm64, zap_direct_map() rejects
these non-PTEMAP pages with -EFAULT, breaking dynamic memory lending even
when the lendable-dma-pool has free space.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D5

