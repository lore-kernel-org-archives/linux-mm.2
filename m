Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8B1B606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ/4Xk/e
Received: by kanga.kvack.org (Postfix)
	id ECDCF6B00EF; Wed, 16 Dec 2026 03:43:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E56A76B05B4; Wed, 16 Dec 2026 03:43:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4BC56B05B5; Wed, 16 Dec 2026 03:43:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B10BD6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:43:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2C440A0C3C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
X-FDA: 85549207716.15.891B0A5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 76917140006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NJ/4Xk/e";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410616;
	b=DP0LYJkgKgPTf4YMbDyyJ2UGkwHu8ftoZS4BxwQxMOmXP31c32JGxoe1XPdwTGsnrXxy02
	X4zrTwqigeVu8EoEUiv/QsN/XQPiLLe3sms5M2h04J3EtAp4gpDbwFZHQgwPQHd6UMYQpA
	4IQD47jkGTs9F666HnJN30bqmQTJaSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410616;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zRhttE9uPKmEMcWPH42tmHS3dbi6ScTMwNSZsNw7jFY=;
	b=GNdYyhLvK3mBz7PAWXQsllrTHzUMLYmlgr2foEqk8XkMQ+V9amP8aUzIJ76dbxX2m3k0x4
	5d3R+hWCUxIGmHru9UPagROfT5bs4BO+FO1zN+5lTNTgcuZd4I0LgbcYdoQEgD+Mju4tHE
	RqiRO7EyWXq/4bSuLHldJHE1dUEySOc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NJ/4Xk/e";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 181FE60DF6;
	Wed, 16 Dec 2026 08:43:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398041F00936;
	Wed, 16 Dec 2026 08:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410614;
	bh=zRhttE9uPKmEMcWPH42tmHS3dbi6ScTMwNSZsNw7jFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJ/4Xk/eUCv8zxznu3wkOUzl38rWPOlrsY/1mmPVuLMbB26JwmpvzutdCUcyCWNaK
	 oyVfWTe1G2MSSA/buZzk6/G5OKYHrZ96DrjiSyG1Qf72NweYvMNSmN+ZN2FGjNXj5t
	 KtbVxhpXLl76NiCHsOmtwwpXcdJWDaBojfB1B1bnRdlzUeDTUTvAjwUYRU3fYL3A/A
	 Wa41W3QDwVCqjAhTcMLGsnTqoRJAAkPrCjTe9WlFfUKzysYQ+q7UNd0y+8IlOPQsM5
	 B1ib1eiqoEGCZRh7AJkU8n2KWiXKynrY3k+0WM2TKP4HBmeUYreFWGFLgR/IY0PgoO
	 lVHuzBCEN6wOA==
Message-ID: <sashiko-outbox-272548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-4-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-4-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:33 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: k8cissktc6geyjqtgq7uju6iyib6rtzm
X-Rspamd-Queue-Id: 76917140006
X-HE-Tag: 1797410616-321177
X-HE-Meta: U2FsdGVkX1/OBuOfcNOs219pxQ5LnDAKn4EgvdDnN1h0fFNLUTsbI05yG2EL9oDyPAj5DK8JWWUS5+pzOh3GkDEsliwFSa25PY0AsoOJWdvQhSQdKeDh1iYZlXQTTzWy0yw8eB8XqGJtChO+xNKyVBVT2TUG+yOdOijg+yCpazQ5Knraey2KvuZaod4royYJfxsHm9/XvcO9FzVyofFfHz2Gh5VaORturIcMO5CvK5vMU1KruImF0Ml+PH7BCoQ9S80QyvAYPYIsVx/vVoj/l48x3FDF+3rv8FOMipsR6VMw+ZJcCkPG5QW6D/JLRMzAhoJctBRM9p2oRRBdcIQJ5YyjlNT9nd4OBcF+0yqfP5JjziSBNW2RFpRUa+Pos6Fp5gCxneQcoBmXfEoI77nipD73O82d52XpDcu1hdRGgKLBCLDrsuiegLJJdIZxLk097h8BBHR3MulmXW2vfSCGkfCjB0v/gph7BCoHg8SFwM8pULgb5EYXk1x4D1MXFRZKzD7oftEz1kTdW1qH1fEHNh+DRkeyHGuEGXsFdxFZRbxjaDoLWdYeiOqxPweI+ypELeZGMF1t8N1eW128czJE1bigvk4W00V0D9SeVHGguuMWs2wqfEekHxm+urMlt6g+W8qywmxdEHCSkYcMnuQbWIzletcRTXqrOo8dBuWBfKbfK04Y7wP7O7ZxwKwIswucrOpzXJ6vb/5apMq4Fy5P/jDfg/SXkMMLrGTGky/R4iRpiFC5M/5n13IdBvNbJ7/p1/FsVa/6Vuu3o5D5+jQYsQD+9ThXn9L1gHJPOB2VTI2kJ+29EPi+LX/BtQvMHBC6SO9oOwl2LJzHpwcTSCzO/Pjcs0R7JGBActKhGJ9Ig4WwMAY9S9RoJ2FgSeM7h0Tlhw2IavCD4I/ggVtZciCEXDIqnBtC5rFTpVPhBOLtTpcCk5mOG+Xo2t78F0rVnvGbpDEyeaX4FrHyQoY94oR
 h/rPAY4M
 OYUKct4Tfan+Q/1czs8QiHIG1CCs/liFvhkKgrz5/mEMh2w/W9a36RXXX0cW0EwaZggUfSdhBsyWJdvoLFdPgiJ1KnzeLk/1Z8Lw4arukKQtPX33pgb8Pu/KlPRSY5fu297kwJfUQI7uPrESbKVvhaZk6MIgjA6dvZU6LJHEXAX5Dhix7a5IU6muZJfuISPxXhHQascLD1k62OV1C+0s+vfnKUEVkEfxKiiVVZXYjQOzxDFIdzP52VNtjxv1fknt7V6EFj7drxCFXUAX+qemflcZYtkVpjfhnZ9+vzwAYmXe7qDef/pbaqWK/TmISFeoZgJb2mdqoF8yaLW3XVao8t+n1OkPgcai9oVExhyb45VVC3Zqn93pTkYSyjhuLWLQedmzLP8MG04/tB7Aj6+HDC4ViCS+Ib6/mn2+zcavz9H0KukmKOwtJW+k626tqYCxuXl3CQBQ5COwtV96zbkJhN6AjCeg9OD7Rq4ba6AE6a40lY/88HXSf4JZQcbTXZCJYCn2qf6rqHwnQn/rFWCuE49cH1TBV45kcgj1SK41nJMGAcVcv3FZM3Hb+VsboRmljzxLXFw8yMybZLXUBIU0cv2ZB3KL7jqLY1YMj+jsn4Ae7Ju9NUDiHDw4gcM77ypigCrQBDM3iUhkVO8Bf5OEsnenuMzKpN9cB1G5+lbmmUTNfbri1HmN1oNRsKz2okZMO5cJOKH6JLGBj4V4/4Kf3H0tPCf7lBFU0wo6+s8DMjcHsrcjxGR/b3vacrCgABpGjxIlAlREwNh5xQggyqkfeE+bxn666aKecUvk69c7Fv26BcsaxIMmc/SG69ckyRENLGbdy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: zswap: stale zswap_store_page() reference in
  zswap_entry_pool() comment
- [Low] mm: zswap: unaddressed maintainer request to drop
  zswap_store_context
--

commit 23b0b4c89ce60d2d335b7ac5c404749a7205b2a0
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This patch replaces zswap_store_page() with zswap_store_pages() to store la=
rge
folios in batches of up to ZSWAP_MAX_BATCH_SIZE (4) pages, introducing stru=
ct
zswap_store_context to hold per-folio and per-batch state.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index b3d83b932caa4..8343d0505b47c 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -225,6 +230,14 @@ struct zswap_entry {
> =20
>  static_assert(MAX_NUMNODES <=3D S16_MAX);
> =20
> +struct zswap_store_context {
> +	struct folio *folio;
> +	unsigned long folio_start;
> +	int nid;
> +	u8 nr_pages;
> +	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> +};

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], can struct zswap_store_context be
dropped in favor of local variables?

In this patch it mixes two folio-wide fields (folio and nid) with three
per-batch fields overwritten each iteration, while pool and objcg remain
separate arguments so zswap_store_pages() takes five parameters.

Even after later patches in this series add wb_enabled, comp_ctx, and zs_po=
ol
to it, pool and objcg are still passed separately and zc.zs_pool duplicates
pool->zs_pool.

> +
>  /*
>   * No RCU section is needed around the returned pointer: a stored entry =
pins
>   * its pool via percpu_ref (taken in zswap_store_page()), so the id cann=
ot be

[Severity: Low]
This patch removes zswap_store_page() and replaces it with
zswap_store_pages(), so this comment above zswap_entry_pool() is now stale.

[1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D3

