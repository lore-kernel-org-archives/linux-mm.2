Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E79E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7smudx0
Received: by kanga.kvack.org (Postfix)
	id 708B96B05B7; Wed,  9 Dec 2026 01:38:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E2A36B05B8; Wed,  9 Dec 2026 01:38:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5324D6B05B9; Wed,  9 Dec 2026 01:38:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C1BE6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:38:41 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 496B81602F5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:40 +0000 (UTC)
X-FDA: 85523491200.02.9DA5DF6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 995AAC000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:38 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O7smudx0;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798318;
	b=cNougEEmdWz/U8hk2lBOYWW0KZdejwFY5EIzblo6mssTQHc4SjbFpTW7NJ2OZrlb/8WmqZ
	ga5o6crIqoUS53c/AAOyMhRYh0T220xJYjLDtG9vHs3jl/In9XlMpfhkENHBAf8YwtcF5k
	71GbnYoOaa8+NEIHQaHsLLruIbMPEKY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798318;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fgx6/H83uJMES0Tt7FhnYcqvTfprP8DxSdzAeEArfMA=;
	b=IsofdU5oebGNiHSNd5vBwMxHgNKGilqAoNdQVS0HLlWZsMUSVZdTofg9Q+QDtHIfWtNcFu
	d8IgmmrmVtasswCKPnR7iUQMqRGHSnz0+rjSOHnj1Cb2zPvyiMUHemVO5rGkFzx//gtuel
	ZVeleZq/bDaKxiJIIo9PMYJoh9YfmLQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O7smudx0;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB33E4524A;
	Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5554D1F0092B;
	Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798317;
	bh=Fgx6/H83uJMES0Tt7FhnYcqvTfprP8DxSdzAeEArfMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7smudx07mGpAkXT1JIPNonlp+Vq60cLvdSpS9uwi1aiauwqZfV22pC5Svsz9dpkF
	 HzjjojdFHOJsN+DsyAMmzHJlUv4+8rwO+gRJ61j1C5QvHzzhF+qctBZRV/cTuBL2QI
	 kcO2P0HAAUL/lNZNHyAkr970i56ZWJGv0zoKSXq91iFG6bWBgKtwhUYWYZuNbMzYWq
	 FgLZ7HNoZ/CcorV0xGTsZA3BRCa658XdyWLabpDGOEmpUllSNqOYC7mTkbhyZSzJ3H
	 dS8K1V7yiH6gFjPKi9d1cPbmC83zq5BsAdEnYCHZdQHD482NyNA08cyDna5LYE9Iid
	 H/T93EsyrGrEA==
Message-ID: <sashiko-outbox-258145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-9-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-9-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:38:37 +0000
X-Stat-Signature: r5c96ef6pmz56buxra7xgodez3dp8pjw
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 995AAC000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796798318-425221
X-HE-Meta: U2FsdGVkX18QA8Jwg/ThR5FaWvYldxEXEJRRUNfTFWU9D58nhjGrOMtDxT3E9Fr+o44tWgw4N2io2eo8ULQ01SAJthJpBqKi4LEaDDM8sm4VqAWWYMKovJvdIovc4Rn0Oa8Ja970HTsPMq28yCDvTT85kMMdBviPRpHfvEFRNJDjb8iY/Bc/lYlNyaG0Zk5alZOIgdfhUurwiypMKkDaxr7IX+Y9bXWe89bO8uhlsMTuIiORqbvCfHwLPZ745oNebiE7V3qZJf1C8k4ZxuzsFsyNb6/s+wnLaDnL16iBaAjgIWxfaHZMIg3WcN3p0g5Xg//bet14MlAa0WzfhGAAhw9VXyr2z6tjOqLHz2YpSFTMQ6PFrnLiB/aMgBXILRT6W3T78J/8R20i9ml+a5UHd10R+cFa5Pqur6lbh90rLW+23urHT3l7IxbPFMT1BdX8LvGP02d1Eqiscx39rl8TQMUO31wmNR9L7P+zdzxeC50pbeoEFOXAejVaE/IOkFVAjTrnIEP3kGrGh+x6QST+CHXQgUNyGzpqlaEHESh2ZiQAo2hS1VMywQOiMrzOEk/goj0Q+fOhCeQZhZca+ZDt9IzzGqDkMzZYYs5sIgRsU86eEjoQZpXvZQZejGR8yg7XbkAK2NPGkhJ0DcP/nBWrhp5oNm9q+eaZo5BCIfhUXNgzDPua4pvVthCf4BeiZPVZSgxJqAImMcajOPuFvo3tqgZxh2kFXYtwChcA7V0CiYiCNWlcOIZ7G6d5fTmVh6yCfxOyLpbEg3iuR3HzYl8F76i7FmsRfr8g0opD1Bp0XEB9ODVCJVyy5tiAocJBOr/M5jq4BrqKsJUNsVTktj2KK6BA+xuvMZJSkQBlJxBplOBDnw0YzkQKk8BiB0d8RrcjveDd5w5CFLq8egnqvnJZxAyrsgbaF72Y0FoZgjG5d0hmrbXJzeo0M+G1viK2xiLTb5fEr1MXDcDMyHM48uk
 DbnzFPf/
 w21cwWBFeOXOwMP2urxbnPl8P/mh/Us9pstgvbSAvRRE92+8Me5KRQC4Co10tB7BZcxitjjTjuxxfUArjCKt/A8SEPeshhi2U+FaPGIktgcCicxCD5A7iGyKZ+YrA53chTE3nHBay8Hi0Bjcwaq4EbXyiSw0TP2ph/hTo94cAWcWNQOWchUc6HzRDmROPNi7pdcSe4XeAYxh5y+dQFCqsKETZltG9whdEGvmr1iDbiYoRzWPVmcl8tOjcONE2oJtF/0H/mRbueDNJZjIZsCICcz3DGSeuuVTISA8ki4Kg6TCllNxGH5Cadth9gqTVyo1YtSRpyyeRs17OHt6qdpjC/jhiAzsagGlCK4eMuw7CyrsMS4jH6b4bYLYrVtOy/YM2v3HsGmx+yoYrTo8Mz8RdRbLe5seSX1i4HkDJBOWpT7oagOZN1qG8dO+J9Vhg+wS/CSFn17IAJWDpam5iVIjTs/rXMmSvNpFYOqHUDTFUxa2U5P8ptPFYSYaQh5Zwt/rMlv2sKsYvCO//cl/Z5F4Q7Xw9dxatR9iyguWD/LU6aYi+s8548YPnZzJJUyF5RqeSO43OIWvOrXgYtlXNOYeG/wqY14Dw0fGGBHomnKRU+HSvpkvDIDFEceCK1UVGL3puP2EJsr324W7Mznh5eocihJO3r+g8KRMkvp9opGyRq8uoPycstrRNQHeYECcG9b/eE+M33OGthKGD6eJV1+1rXRov7d6kjwGBvFOGubMM3D/Q7Fvb3Vh3NFZLIDpDiqd9CGUehEz6caVTSBQslqyM/pxL98qQ/58zqEpKKNHEbPxB84k6gtK2AhCSeJkgt3oTeub4Xjs3bHY7iuIsz3jCupz1290dK4qpuJEuz1T3iEuQWh8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: zswap: missing linux/prefetch.h include for prefetchw()
- [Medium] mm: zswap: remote-NUMA sg_table allocation in
  zswap_cpu_comp_prepare()
- [Low] mm: zswap: zswap_compress() omits requested folio
  writeback-enabled helper
--

commit 8af78480129b53be4ef74bc60da1544e43166b94
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit converts zswap_compress() to compress pages in batches using
per-CPU scatterlists statically mapped to the destination buffers, and
adds zswap_update_entries() to store the compressed batch into zsmalloc.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index e6af4c483f3ec..d5824e10b0b58 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -946,6 +975,26 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, =
struct hlist_node *node)
>  		}
>  	}
> =20
> +	acomp_ctx->comp.sg_table =3D kmalloc(sizeof(*acomp_ctx->comp.sg_table),
> +					   GFP_KERNEL);
> +	if (!acomp_ctx->comp.sg_table) {
> +		ret =3D -ENOMEM;
> +		goto req_fail;
> +	}
> +
> +	if (sg_alloc_table(acomp_ctx->comp.sg_table, ZSWAP_MAX_BATCH_SIZE,
> +			   GFP_KERNEL)) {
> +		ret =3D -ENOMEM;
> +		goto req_fail;
> +	}

[Severity: Medium]
Should sg_table and its scatterlist array be allocated on nid rather than
on the pool-creator's NUMA node?

CPUHP_MM_ZSWP_POOL_PREPARE runs on the pool-creator CPU for every present
CPU, and unlike kmalloc_node() right above, kmalloc() and sg_alloc_table()
do not take nid.  CPUs on other NUMA nodes will therefore read and dirty
remote memory in zswap_compress() and zswap_update_entries() on each batch.

Back-to-back sg_alloc_table() calls can also place adjacent CPUs' 4-entry
sgl arrays in the same cacheline (in kmalloc-96 on 64-bit architectures
without CONFIG_NEED_SG_DMA_LENGTH, or kmalloc-128 on s390x), causing false
sharing under concurrent compression.

Embedding struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE] directly in per-CPU
struct zswap_comp_ctx and initializing it with sg_init_table() would avoid
the remote-NUMA allocations, false sharing, and extra pointer indirection.

[ ... ]

> +	/* Caller should ensure that each dst sg->length is > 0. */
> +	for_each_sg(zc->comp_ctx->sg_table->sgl, sg, zc->nr_pages, batch_iter) {
> +		entry =3D zc->entries[batch_iter];
> +		dlen =3D sg->length;
> +
> +		prefetchw(entry);

[Severity: High]
Does mm/zswap.c need to include linux/prefetch.h for prefetchw() in
zswap_update_entries()?

Architectures that do not define prefetchw() in asm/processor.h, such as
s390 (where defconfig enables CONFIG_ZSWAP=3Dy) and m68k, rely on the
fallback in linux/prefetch.h, which is not pulled in by mm/zswap.c.
Without it, the build fails with an implicit declaration of prefetchw().

[ ... ]

> +			if (dlen < 0) {
> +				if (!zc->wb_enabled) {
> +					rcu_read_lock();
> +					zc->wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(z=
c->folio));
> +					rcu_read_unlock();

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], should this open-coded RCU read lock
around mem_cgroup_zswap_writeback_enabled(folio_memcg(zc->folio)) use a
folio-taking helper covering both zswap_compress() and swap_writeout() in
mm/page_io.c?

[1] https://lore.kernel.org/r/axb9yK62wSqItol1@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D8

