Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F38A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m09srcey
Received: by kanga.kvack.org (Postfix)
	id F202F6B0627; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA94A6B0629; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D70F46B062A; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B4C5B6B0627
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 47710A7536
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:41 +0000 (UTC)
X-FDA: 85497938442.05.76E2DB0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9C0C5C000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:39 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m09srcey;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189919;
	b=e14bkCdOEossSmQ6yyMu8NTLvPLiH5DAc4fp0VRyQOE/X5kgpoO1ughCNJ3doOBUsPjeZd
	jUg63hb571iYtJ4OOhOofDfufcjsNzRPLFmcXJQzpsBqm4dq12exNhhhh5pMW8yGVqaEPt
	q20lscL5biAOrE2wbCroRJsUKjrQVH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189919;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ltv2MM5VSk4N+VpnSMTpLDXUtsVMjsytdF0zs1K+I9E=;
	b=55i6uvzQxhxnC2mOgh3OvkX3BaSxSuJAx9zXNuT+L6nXrnyf+kKFPNwpUFcQhacKwE+zL/
	yLWSmZEp/c8kMKiYMQalTJoJZtv8liPVLcxaUSNEgKWJ74o9yg6IRPg/k0mlreqEGpr93Q
	CimV9RUqXlFby9kV78SQe/6kJDxFiyI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m09srcey;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C14F542E88;
	Wed,  2 Dec 2026 05:38:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C921F00893;
	Wed,  2 Dec 2026 05:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189918;
	bh=ltv2MM5VSk4N+VpnSMTpLDXUtsVMjsytdF0zs1K+I9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m09srceyyctqvSNg2V2ChMKM7GGxjlFvQXiCG5aBqDwykNKjVCGRzx5ZzLdV05yPq
	 CybDvkaQ98WQBYYhi0vstb+0av5qWnMLyQ2vpwHEv7Gq4zgyBwwEzs7ImWQtc1fTNW
	 vs2TCEjjAahRgpYqqXyLV7nI3KXghncVZPF29ra2zPVOirVvQotdiSdKOvI6nXch9/
	 ACyegdqeZBuDZdvrzLDXsCqqfwJLY8v1G7KE5IDXU48l/IW9gcTdH5RTVX1x/LfORr
	 QjNJLkvAzpJnU1lci7IDvU8tjZtrvVteZFSzMvJpU+2gOZ7oLzDRVNUSFUyrA2w4Jj
	 ZR7FGZerTRscg==
Message-ID: <sashiko-outbox-244915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:38:37 +0000
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 9C0C5C000E
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 34qckdm1b7mkesmo6epnz4ii7iskg75w
X-HE-Tag: 1796189919-181644
X-HE-Meta: U2FsdGVkX18mfnpp/GfdXP1ZhcvccrAAxePEcVofkKC9fG4AT8Qk+V0XqDlyAXXPum8O/E9jXHc4PaGq+d9A3B86a8FGXwQjSCmp49VZmgZlEJBNmKYLedwub+E3tGPviLGjx8N+9n35CSijeyWLq62JO4mdciHGW4xPA5CN4q0JhYjrWMAGm4dnGHAGRpkFgTXEuOI4vqGU5TJjRBOX34MTyUJE9HwCGiOXqlL3VhlKksXf/MZWb5m3WcKlQcj1ytTAkfuwGlY/3dLDgj+CtLSeU2bmO40UT3+3k7T/RhhqtqESu9mJUG+0xb2jsqzTwmnVuN8bOZXEgqvurD3NuOIGhV1BOFm2R3QdYAdfF9VfgvB16aA+iEYaqKTBN85cDj5Dw5QDLAuv7WrQMyUK+eQcOaOAfcUMC+5LZBvn/6IYK3jECIEtqQ028/HNaLuwIE8DFc3lEIO7yuSpvnCPq6Yz3araobCkf9JBh8szhDQCe3XCKa42zksQxHtkQvSZkAJCVFO8+m/1RYeY5GlhcQLfixtLEM3oUWiokt7oQo7k0AlfDF8sM48YqVwzGgFl3WBl5Xz/SdqyGLJV4I5iQ4l0healYuRu825By7GGMlD2gZyb+Bq1urEahXnH5BfyQtfJzlZu1KuUTiGbhy0+ZSP2JbkjAWAWxukyAvkeGNwz8PR05ZJtqDKFZfN5pS8pro9msPxt1Fx56SYWtcbIvdT19UqL2+3bsn4SYmt5k/nnPBXWkAI3Ickk5wPgZu8Ee57irYa86TRQw8FD94davaiTZEukX2+GGlzOf77yz8eYOVquRjo/HwwF5H3MvcbEYlIffOvGjumP4bfXolNBOKsAkz120mpxCuIM+CAGo3PvoBePymqbC8xyw9qdcLYdgwgdxEe5EejdoKPM7HVgzdgDJsy3jJyo/j50VVXrpmqMwyCRvv6SVv/4E6fy1owaeDNIY6Otj/+qNdlu2Ro
 mXM6S9pE
 +48K5fYOzftw1PYnD95guIvsuNde/Hd4mlUZbSsDGosmG2tSsbRSMHLhb0HIt2asjwNQrHMieB0PWR/FHRwWTBR1kEPgU+XaMXvhsTqsB1//HWOluZpg/5Ys5sKVEaSkroNX1NjUgz3U2WNTirknAcp+zcsCr/8fJJpaT8THOgQpEaRpos60NSHwzvh3jE6yCmUjMbjZnzRtTRJCpeyKkYAs6YFs2THnO/q6MWaCw4S6G0QmlGAuuAGzwiAU1z/pbz9yWV1s/yALgk1to65Lye1KzXhASqitqHCPH50ux2bPlJXWDUW12NG5DmMFrAPAVOp+4D/AXvlMAJEwQVEiwyqDokHn0QFIwOHQZf4XwnMtralZzO6Lwk0ao7RAT7k5zlDRXWvcVO0QGJysY+Ycp6qbRJbg+7eDjKulXVQNIBJ4yn8rh5SS1xyT6DrcJPlwWMmCvJuDeG3Tb4UxElt3oKjRRcSkliH/8pJihB0CwrXgYirlMNy6Yivk+/SEUeUXn+kHHeZl1Tkg+jqbWjsLPPh4k+BAZZq8MFf/gtqHJxuPpjMIoDoe2zwVqGIwR4WwvFwkANSbTuyP6ZYF6cB1uyEWJjJSb66fG28ZbI7RDIezTZC9YuxImICsUJRcEMsPAwcu38P1P8MRVO0u5VnonFQPHJA25WgSva14TciSrNNrEkbqtFsr/jVuDZLZBO29ieFP5YYXtY+UzqiG9/mOG03jBU4t1LdDTUlfA9z7Dx8ooROIiuJc9Y8EQnueC67KsXGfvgYlf/0WXE08nuGx0VPBj2IDPQ+LKlsa+u8ROfY3b8S+hERfZv9LRnSxX5YaxAIGr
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
- [Low] mm: zswap: signedness mismatch in min() in zswap_store() on
  32-bit
--

commit 33d59deafe5bd8836dd31d0cfe74c0ce9f35c05c
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches.

This commit replaces single-page stores in zswap with batched stores of up
to ZSWAP_MAX_BATCH_SIZE pages, allocating per-CPU destination buffers and
slab entries in batches.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index c0c00696599b1..acfb29f3404b8 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
> =20
>  #define ZSWAP_PARAM_UNSET ""
> =20
> +/* Limit the batch size to limit per-CPU memory usage for dst buffers. */
> +#define ZSWAP_MAX_BATCH_SIZE 4U
> +
>  static int zswap_setup(void);

[ ... ]

> @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
>  	swp_entry_t swp =3D folio->swap;
>  	struct obj_cgroup *objcg =3D NULL;
>  	struct mem_cgroup *memcg =3D NULL;
> -	struct zswap_pool *pool;
> +	int nid =3D folio_nid(folio);
>  	bool ret =3D false;
> -	bool wb_enabled;
> -	long index;
> +	struct zswap_pool *pool;
> +	long start, end;
> +	struct zswap_store_context zc =3D {
> +		.folio =3D folio,
> +		.nid =3D nid,
> +	};

[ ... ]

> @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
>  	}
> =20
>  	rcu_read_lock();
> -	wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	zc.wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(folio)=
);
>  	rcu_read_unlock();
> =20
> -	for (index =3D 0; index < nr_pages; ++index) {
> -		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
> +	/*
> +	 * For batching and non-batching compressors, store the folio in
> +	 * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> +	 * are compressed in batches of the compressor's batch_size. This gives
> +	 * better performance than invoking zswap_store_pages() per-page,
> +	 * due to cache locality of working set structures.
> +	 */
> +	for (start =3D 0; start < nr_pages; start +=3D ZSWAP_MAX_BATCH_SIZE) {
> +		end =3D min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);

[Severity: Low]
Can min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages) fail to build on 32-bit
architectures?

Because ZSWAP_MAX_BATCH_SIZE is unsigned int (4U) while start and nr_pages
are signed long, start + ZSWAP_MAX_BATCH_SIZE promotes to unsigned long on
32-bit builds, mixing unsigned long and signed long in min() and triggering
its signedness BUILD_BUG_ON_MSG when the compiler does not fold nr_pages >=
=3D 0.
Dropping the U suffix on ZSWAP_MAX_BATCH_SIZE (or using unsigned types for
start, end, and nr_pages) avoids the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.8090=
-1-kanchanapsridhar2026@gmail.com?part=3D7

