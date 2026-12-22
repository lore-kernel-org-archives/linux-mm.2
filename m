Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD758606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiYjStl8
Received: by kanga.kvack.org (Postfix)
	id 09C936B05B4; Tue, 22 Dec 2026 01:43:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04C966B05B5; Tue, 22 Dec 2026 01:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA4D96B05B6; Tue, 22 Dec 2026 01:43:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C1B536B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:43:33 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2D479C0163
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:28 +0000 (UTC)
X-FDA: 85570677696.15.5D5E651
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 734C514000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hiYjStl8;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921806;
	b=uQ7JN6budzmAfa8KI89R3nf7rSqw7tBJNlLBk5zaBnziCHHduh3O9TEjNht8JzhcX+i8zw
	c0Y1dOA9iXim+F/9HnNi5ez1Gl5Sg6RwCNXPeUiA9UoOABgD6UkdZNn80Ptz6uxTylhGpg
	fEN97uQNAVufeCT8v6vLPikm985Zwvw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921806;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Bw3D8w2SHwBVvqnBOd8A0rpQ8FJK1pOyzzAGeueUQ4=;
	b=FvaO3bPNlEZxBCTgt5z6+5Ock7MjvqDmSLbOUI9fPX/CV3hvzkEgkCcU5Zz3P7OG0KlreB
	b3Y2/eO7akNLkV/qQMaA+L5it8NwSFFn3exeE9gep4zXDRXabJCvM6nqQpevoYkQzAZntV
	+wX6mhvZ/LjfAyaTvYaVW9Qq5XZY6wE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hiYjStl8;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55B31443F1;
	Tue, 22 Dec 2026 06:43:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981161F000D9;
	Tue, 22 Dec 2026 06:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921805;
	bh=3Bw3D8w2SHwBVvqnBOd8A0rpQ8FJK1pOyzzAGeueUQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hiYjStl8dVLQSSXh/3HcGi02DtWTh8tUFzP52zMUrC91awIDYSaNSCEoKGtW3FbQ/
	 yHVYm5w5zecVjeQDsO7e5HVmAOZyzwDlrLlM9Ajmkcn/zbNSfDW9ma2CocIlVLsztS
	 XCPGn3T7NsCvxM2xBzKasP//lyMDyBlgyFpoGVkqqQ50cxld2b8JVtem966hisenv9
	 gGIJqe7G/01UBzI+WwWsOTqjt0lS4F2gDg+BQsOEF0Uzw8OuC5l6fGEGsPE/jL22Lo
	 qXFlf/HbXe1hcENwTwqIGUam3giCiqREWXs5eekJ0OKOaPjnx/tOWSwidf51J942x8
	 ihQm2m7pcpyeQ==
Message-ID: <sashiko-outbox-283878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/10] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap to
 PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:43:24 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 734C514000A
X-Rspam-User:
X-Stat-Signature: xc6fihadhystp5i4bnj5rj8z6qh5mq9y
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797921806-291511
X-HE-Meta: U2FsdGVkX1+Ks+D4QgYwCY1DNYpAe21DPgvGC14+IysMjp113iGCYLIRILoz8ywrrXchTkTXb225HbzJh7qjCiNtZorMbqbe0zMSdW36LskNr7MTMSbdVpz69oHs1Ctd/weQ3CFV0OIBiqLrOH7IOx/odsy/9/ps7cI2sFd8R/Y9oWVeuASsDOee09TJc7JlNJy+O7vA0LXfrO9bVe2D6ETt3xb+jMDfsJZzaJTKlozK2H2KJYkBa/YaFO2fr+K8fuDTOEKJ1rnaDXe3AtUR4dnsFFC8cVvGmlaP3Ypbl57QP5sDDmNo2V5oCBsNo4LILMBuojFFeU2/Q0BoZQ0niQ2JBhGniXsxIAPrBxvOB2VyMu6OxlnzVxyDeUHEmv+gEoAGXxHhwAeUZIK6x3aRYuxVzMQPWtlQL0yYYqcGCdbULhCbZxjd6ja8Ofd4t+gXVmC4VYujuXSNxgN9BtxUVBhtxMtOKcqQmrWjep26FJWpda6UJwHy2iytErVM0eG5h17tvgd1eOoZ7mSxG7zXXCMg2oyNfrn8RseKDZP5HuuIT5L3tUtMcIyVnRUMXuLRnRfueesxI1FPbC2ZYzKHquLMYboa8cuI3oF3sCgVzArC7OLEuNFGm3dn002IEH4ZpCTEhENkPlONkUE93rjgsc9ZBL84fREy3AqkouoHAb450fmmTCoNreWNUIQyxzZ/pAj/z+6x8lsKqY+uUa58Ot1EIPRzvAihyPcORn5iHH+I3UaD4K5CUiBYZYGvav4ioCiGe/pHQksl04AXZfXhVAXV/jr1ReGYBycqZCzEXwTCSf1loSqkkW/+mDMpiuRks20UfuPpcsbzQcsHFc6kujBRnv4ogn9Abltk5m/HsKmRI3Q3zMCKGYTv827b4GedkNDMukUHfVZzhrd960aidSaVEn29PBKPWliUvmwZN4maKtEPl1T37lzp/6rxgbDWnsK0l1eMfHchIcxkrGn
 KuCbZMsg
 HnqOrBcUMQJuKDaMuIIHG+/db/Y47zn+Jr7nCX1DUCQEzGfXjSvIxmegwrL+STtauRRstQyZkcunRmm4am2iPnQ+LoHHq11uEKjD7jTRk6ojA8/pQtnmVdNnSssP329LKcNtEj5Uc0qveGF/7Dqj6bUjoc3x+/1w8h7kBCAzN3obRZLmpM/3t+E55H+AJAO5iRzKwnYe6T42YSmv8vp/UcO6ZoV1vfBydjQ0Ym4TwdPWzLsKU0m+LLIYp0wzU9fA9RNEr7iWbICZW/aD+3soc87YnTgZU46+fr9I1jNbVxUya/L4Y22S5YsrF2T12jVT6pud9RMyq0+MZbYyUH4Pl6440hxDuwRYShTS3ZSvVG3rfo1O+wbyM3BcsZKEOb4b3hHXIDeQ8S9Jyzp51oK6S4EhdySjktMTrxK/aIud2s9+VqK5OwVAHwhHonoKV3UlPan0kUBVauvM2SN4J0T1HDKAL91idfAK5IqA3Qm+XW2f5Xe414NYzI+xRYCLnhfElDXy2KRtOp/HG/KkxurZTxrBSvuX717z7UkC0XsqDhQdlzUX7J1HyT+0p71aADnBjzuS+bvnXzAoEbN7eMmj3+aN6PrCvhNXwQXk1Xg1Dv0+jST6+DHU2qQYxeUK4KD+DsR3pey0JBOE9K8LfNJ5H/n35baXX1xFWSkRfPHD4jrlti31VURKCPwE8WKdNFDlURh3ad6gqlbfEuAoAAjwsctlmfCj2AfIPDxVHLzYhWiIor5ONfMp6iM0J4DFgFrNP7HE3PtiMwI6iDt1GwI3vOnc3y2h12XnGmgCOQi/KoVMUfFvh+/7BeDtA0Tk6wBXWNha+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: unaddressed maintainer objection to compression
  batching
--

commit b0651676f23502b6a84622d90ac0e76717f49b26
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap to PAGE_SIZE

This commit adds a unit_size field to struct acomp_req, introduces
acomp_request_set_unit_size(), propagates unit_size in
acomp_fbreq_on_stack_init(), and sets the unit size to PAGE_SIZE for zswap
requests in zswap_acomp_req_init().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 69faa4dfa81d6..e84ef2739502a 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_r=
eq *areq,
>  	crypto_init_wait(&areq->wait);
>  	zswap_set_acomp_req_callback(areq->req, &areq->wait);
> =20
> +	/*
> +	 * This should be called after acomp_request_set_callback(),
> +	 * which initializes req->unit_size to 0.
> +	 */
> +	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
> +
>  	mutex_init(&areq->mutex);
>  	return 0;
>  }

[Severity: Medium]
Should zswap opt into unit_size compression batching here while the zswap
maintainer objection to adding and bundling compression batching remains
unaddressed?

This series still bundles the crypto acomp batching plumbing and batched
compression changes with the standalone zswap store patches without any
Acked-by or Reviewed-by from the zswap maintainers.

Across the tree at the end of the series, mm/zswap.c is the only caller of
acomp_request_set_unit_size() and crypto_acomp_batch_size(), and no
in-tree crypto driver sets CRYPTO_ALG_REQ_SEG or batch_size > 1.

As a result, crypto_acomp_batch_size() always returns 1 in-tree, while
commit "mm: zswap: Batched zswap_compress() for storing large folios in
batches" unconditionally allocates ZSWAP_MAX_BATCH_SIZE (4) PAGE_SIZE
per-CPU destination buffers for all compressors.

Its benchmark numbers also compare only the full series against
mm-unstable without isolating the impact of the compression batching
patches, while noting a slight latency regression on order-0 folios.

Consider splitting the compression batching patches out of the standalone
zswap store series until an in-tree batching compressor and isolated
performance data are available, with zswap maintainer sign-off on the
mm/zswap.c changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D6

