Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6644606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 06:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTxcA0u+
Received: by kanga.kvack.org (Postfix)
	id 120AC6B05B1; Thu,  3 Dec 2026 01:32:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F82C6B05B2; Thu,  3 Dec 2026 01:32:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00E1A6B05B3; Thu,  3 Dec 2026 01:32:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D87586B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:32:33 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CC2EAA060B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:32:26 +0000 (UTC)
X-FDA: 85501702692.07.3B7BCE8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2F74B14000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:32:25 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dTxcA0u+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796279545;
	b=O72pgwf2NKxreCKI/gfkEnEacmRWU9Ma/4CYJtYmq7GbQilV4mzrQTxLFqoCDeqhQDr2Aj
	koItD5R4L1gnXywIfdqFWXtsVT5raflNGvawZ85Cg+LZZ4pQ6/e9CYMHD/NgL2CAahcZZA
	xJ834KWCF75F+L/tgKekhvSWHypmaLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796279545;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LsbmrEQu9zfnL9tBy7a2aU0qZFMhiF8RHl7POFZxJ60=;
	b=oMI5AqTVF5+JNX6w2yMhZ81dux9F9rHSCAgO/ZswwoNkRdswN2AWoSlVoOVzQ3sEyfkVyv
	rMK9wBgOVoZ6iCp2+hR/jRHaTWkj5C9iHu6pd/G2saSjOWP38R52IFWQWx/0zUA4S4tPUR
	Bnhl/cBfLOmQmXbv9vXKJq2GgUEdGok=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dTxcA0u+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 274E8454E6;
	Thu,  3 Dec 2026 06:32:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1E01F000C1;
	Thu,  3 Dec 2026 06:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796279544;
	bh=LsbmrEQu9zfnL9tBy7a2aU0qZFMhiF8RHl7POFZxJ60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dTxcA0u+uUd+jd2DRebWJi3dtC0gi7H/CzUHsip+WrBNGdrIDKRDzmEvxEBgWTOGc
	 j+Eej/Ng7Q0jCVuaWVZXDKyokeo6lTtVbgCLlmb9vFSFDS37OWpxSq9HMUxixhiktv
	 +VEeVFuwgAI+2uTFK7HJvvuhrlM7k7FuPved8ktFLmeOCRhb/5yCUHfeqmFII4rXrD
	 kKErcPNfFxKAug99BlCBqBf+ccagOTuLMguFtMrRYyo9+fM/0kKpnJIA93fDYMUBzs
	 2hKGslSH4iqO7N+7uBM+06C0GkJnzDifeGC89HJdrweG6XfywBbfVx87YmYy85LM9I
	 JZMbvYHX52eEA==
Message-ID: <sashiko-outbox-247237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
 be reserved
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org
Cc: graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
References: <cover.1796126791.git.chris@chrisdown.name>
 <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:32:23 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 2F74B14000C
X-Stat-Signature: 9gy8onhk4app9fszwf88hpdun9b5idxo
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796279545-516768
X-HE-Meta: U2FsdGVkX1/Pq3sMRma8l3j6CDU9iTAfI795+9E5fe6Faw0VNfw/OWgsleIJnhdeJLJVKtrZNQNBiKDwAofFSSxDcAQGWzBAnd3cjbPbkkb0b903iTioVdgoRvD18Ehu0K1ADtQstFEPrUMBRO6zhGa/BIRi+4ekGAHfZ68er7dM0uMKgLFCW5qLj2+56M1OsYI0QOx75Wzkbq+TT09P2DN30SO+86L/hrXQ5FvtAh/5/ahramtFU92JcTWJ1SGh8u2R5OaNLNayFgrl3JYTbNCpfg0X7F2apSXnt/52udz/yVJFRp/Po70PWlUuxZGilFWY0VmcGIL9vOrLEWUDXw6wLo8WpcHPUEYdnvGwfhh2olroN3IcHu9Gy8EmWfYLn91MTn0YfHcnHCFu1PGutDTQb0avc2sEfZ83BynvnkyPu7D1REnZUKsazFr5wfoE5TmxkQD+8zDTJS3g/CFZvvCIY4Bqr1mOtvXTx+R1bBaEJBcWM+bX1YTMQDwhbKxHnWgfQvIrLAmeobKasb031wP+F09QnxsJl4TcDwCvEOOlOdt4Hp4ZqquvM3w0h0/k7/UMKv8pCx8DAnRbUIHDnCgZbIWHLsjLF57z/6XvnDmtlNn86D+L6rYQGBiC1SSzufcUtjeEzYDkboLQj+FSKqaeuEYi7scEc9RllK3FPSBOFI9GEX8IVu1q1ZmdTkzQwj9LlzDHgWRU7kYXLRJUxhcRwBF+zZ7JX5s93fhnBobaERTmtggNGhaJxitHMI/kcNOUmVz49SGeBlwQplD8HnNZn71b6cdB1FwGL6C824nrp4j44D2RvO5xi0xOGo+VrMThp+gMjGg1+2KmC7LCWIgJm3n5cbVixPcS4DfEOfSjGZUE91/SHUdaq2q8xwzr9GKQJgFgW/pOQSkifUdZLSgADcHX19BFo5g+GGAj2zgeu2cmctAiyy1mcp9IO+Q+iiLrhk0YKw3gVSiTiI3
 7a6EJpXK
 mx1ea+cIrWsmyz9gkNBORdziFZbzGROqVxD7AHzNgKaLPTE00ExK/RCLrMfHyYJf9uwUgv9SsirkJn0BOPa1OIPfYHmdAkv1/HCGlbCHqXS67gbVwsqcQ8M/Ud0N+e76MYwE3soVGyJYBXVyh5jQL6Arz+mR8MClfLG7NTtqUE3NBJkN0HhLPcNecyI9/qz0ZuTbgML2aKTSMnsW7ZVwlhMkPfAHS8moLz7lPNoDXjYGtxRYvTzzUiwTjwDO0Wd94jpkWHKSXhYyrryCXFZKqkxctrufJ/GcA0JoWWvaLf4H8ReMiCETIUCHdkxdcWF8kPOjiMsxRl6IwsXOhzZRprTw3c6DOPQ88ZZeSXVso2jf9km8Us2efycniYnpL6FPgK6+Wqias0bK6p2lT53xxInw6gX33d3Oc2ZqFaeBsIFyiHEbeE2lH4COGCrwsqENvwehylRqx65CUTX7YkHQ63BTh4Up3ZItD7yWp+rZtF/xSrm75jpeuCunmdTmFOBKqjXKKue/5zUjz1WtNjdxTmxorl62OqEX/b7INyB7M42hMqVEK1CIeqA0RrdUmm0vmey5/Mq5XzvnY9QbE7YorRbjhnp5Jvip6koHD2RiEIJGMJMzQgHajBbh9N+fpceE7pF0omxmTWxQf6cCFcwS97MNrec0ymhyL0BAQwa801CIsiqPYY6c/5v/KmhWXVFfYOQTEhpwF6LSWdDs/ZA2LvFUtr0yrIRHdCsK/RYRspCEvmRgxc8a/m0GT0w24/wjNsVjzjOF96Cmd4Lemn+dOfH5zw2LIDdOXWEcy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] kho: kho_init() uses is_kho_boot() instead of
  kho_in.bootmem_phys
--

commit 43513d95ccfc673fefadf352275abd473f3def20
Author: Chris Down <chris@chrisdown.name>

kho: drop the handover if preserved memory can't be reserved

This commit checks the return values of memblock_reserve() and
memblock_reserved_mark_noinit() in kho_preserved_memory_reserve(), drops
the KHO handover in kho_mem_retrieve() if either fails, and makes
reserve_mem_kho_revive() reserve its own region in memblock.

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 43ecef317cfdf..a0429e85132bc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
[ ... ]
> @@ -1731,13 +1738,18 @@ static void __init kho_mem_retrieve(void)
>  	const struct kho_radix_walk_cb cb =3D {
>  		.leaf =3D kho_preserved_memory_reserve,
>  	};
> +	int err;
> =20
> -	if (kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL))
> +	err =3D kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL);
> +	if (err)
>  		goto err;
> =20
>  	return;
> =20
>  err:
> +	pr_warn("failed to reserve preserved memory: %pe, disabling KHO revival=
\n",
> +		ERR_PTR(err));
> +
>  	/*
>  	 * Failed to initialize preserved memory. Clear FDT and radix so KHO
>  	 * users don't treat it as a KHO boot.

[Severity: High]
When kho_mem_retrieve() drops the handover by clearing kho_in.fdt_phys
while leaving kho_in.bootmem_phys set, is_kho_boot() becomes false even
though the kernel is running out of inherited bootmem.  Does that cause
kho_init() to mishandle kho_bootmem in two places that still check
is_kho_boot() instead of kho_in.bootmem_phys?

kernel/liveupdate/kho_core.c:kho_init() {
	if (is_kho_boot())
		kho_account_incoming_bootmem();
	...
	if (kho_in.bootmem_phys)
		return 0;
	...
err_free_bootmem:
	kho_out.fdt =3D NULL;
	if (!is_kho_boot()) {
		for (int i =3D 0; i < kho_bootmem_cnt; i++) {
			void *start =3D __va(kho_bootmem[i].addr);
			void *end =3D start + kho_bootmem[i].size;

			free_reserved_area(start, end, -1, "");
		}
	}
}

First, if kho_init() fails and jumps to err_free_bootmem after the
handover was dropped, !is_kho_boot() is true and free_reserved_area() is
called on the inherited kho_bootmem ranges, which are actively in use by
the running kernel and already released to the buddy allocator by
memblock_free_all().  Second, on the normal path, kho_init() skips
kho_account_incoming_bootmem() because is_kho_boot() is false and then
returns early at if (kho_in.bootmem_phys), leaving zone->cma_pages and
totalcma_pages uncounted for the inherited MIGRATE_CMA bootmem
pageblocks.

Checking kho_in.bootmem_phys in both places would match the early return
in kho_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796126791.gi=
t.chris@chrisdown.name?part=3D2

