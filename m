Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8556B606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YACQwtzI
Received: by kanga.kvack.org (Postfix)
	id 5173D6B05B1; Tue, 22 Dec 2026 01:43:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E0026B05B4; Tue, 22 Dec 2026 01:43:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3828A6B05B2; Tue, 22 Dec 2026 01:43:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C79E66B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:43:26 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3F9141C271B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
X-FDA: 85570677612.21.1FF01D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9CBF2180010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:24 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YACQwtzI;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921804;
	b=rNfle3PYVYJKqqkXOByuutA3Fnh4T22bCzIkGrygbNc3vdd8d0w1bmpwW4LJeJjp0JWeM8
	zori8TtG7kRFdfHh3fYx/inYsok2xk4/itixGti5T0IuSKEo+VIQX/cWsqrDfzUeihlnCt
	edPQS9+uQ2TBMEpHELZEj8UeYi1NCNw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921804;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=phh7Xxb/Y31IIpAeK8NyEc7O9V2QhXK/SVEwW5Hz1ts=;
	b=DcTgxyFCjRAfZU/S1dxoAL4EejFfZ1xnvWA6DL54Gnvy0L0R8ktSYYTiqqw24qt9iWwYHq
	dYt1fC4c6bdrFzyAIyYAyEoOCl7qlVWa4YxTyY3IWMhf0Nfxh1R0M83dKz2Y/qmMAX9j8W
	UDy7Kp9MfSMRjmFz83LJpe5szU8eWdQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YACQwtzI;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5144A6013A;
	Tue, 22 Dec 2026 06:43:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649F41F000D9;
	Tue, 22 Dec 2026 06:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921803;
	bh=phh7Xxb/Y31IIpAeK8NyEc7O9V2QhXK/SVEwW5Hz1ts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YACQwtzI/V5rfeZAsFBj9t0kPS/49awVKpX46tcqDI578TWvCaxeGaohIL2Wga7cD
	 8rQ+C7cG5yXC1GPnURfXDeSTAiWDvzxpSbBeip0Bu7hY5Gvz6s7fq+tlAaH5oSgOVg
	 cykjMdUm8VGukdh8yAnRWMFBBvkL/+KF+SUCPZdUxGycQ+l34ZoM5O+Qsyq0nzWb6Q
	 DVNPYFj9oFNx3I9yVs2O70X+UkEBexE62W7syK47mBveeMfKTdsMNx3S0yECc82r5a
	 vHSHYSdHHb9MGuP8Tx6JlZzyiQ9qbWrDU0W6VCYXmhlhF1X0/EQrV+zeG/kHJhMMaK
	 Nawdb4lEKVxyw==
Message-ID: <sashiko-outbox-283875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/10] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-4-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-4-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:43:22 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9CBF2180010
X-Stat-Signature: 1wmw5kbo88mifd393btgysa5x99j5k8n
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797921804-747219
X-HE-Meta: U2FsdGVkX1+iYnRs+rxcUh4cKRgBeDo6bd7HUDK4tTI/4FPfU3U8hchr071edrSZBvzn3ya2w7YjSPqoxSb0vtnrFNtHPWp0MZE8CyPPlzqsBMEtSRYbsl0vWgBykkh0Wg6k5j62yhfJBcU24zoWqOnSliQHlp7VWKk0kE8liaIA9BNnEfkw23Ymm5+gfTqTJkQWHtDRBDpQSOEd6rh06rUUsdajbiRPswurL8pDTMrp009auf/e2krT8aZNCsKZYoZSHG3zNeBjojL94sRTS17mrrle+adtVDLI9g/7YSrHuu6GHYUUATONNC/1TGrOskxrF5vkJ/Qac6C4xiBSDGaJAxiNmbeLgogqc2jxb56/nzn4pBxFeCL9TsTuo4KGwCWrHu4dqaE37rgpR3pCqXqNC5TSdoZhfK2zFbppT0lgDCKwCzmDElP22cGu1ARTEt1EcQ9KFcHL4ezxZ4Unu5JuBzZHhHSR7zoNNGoKpPOdqZKxJzbwjk8S6cuDBrkezOPTX7mN3FR2YdwwuCCYJsNfYgQk9pP6KABNT+63FKiXoz/IXt+r/HXmMfVjFKtEnomZ0edxftOcruMEnjuCibPMKdV1tUR3iFhSkFQK5mNeLriPGONdwc3TZr6hmwKvN2HnkLe2Q5rij1+bkOBRkbGjbU8ZC1eMAirwCQWCEuhmeZn6GspqWh9f9TmPWlzFrbLGJbm1ouBD6MbveK+6dgf5yOaEHsGtSEJ0HDC2BdPrJd81LBL4kGMxRGuENik+qEilQ4+WhCO6ViEgtYO3QlldocWZEzkVspY3RDJpVT+80CFb1B6j8/Cr5mP85enFY3kcWqbdez0QbPT0aNaA9JeMUJwQwju56UWh6su8mKvy8lIdBmzYqVTg6s9jutu5ArO1x6YVU2Vf+rzaGZyOnMuITQuHrxzOBh3wgWnegjxj+kU3/dlC2pOaXA7CvLNOrvdhlfZ/DXB6TqQ6hIt
 fbI1Q6vd
 sfNX+o4CBDYNWF1McSp75kPZ3MS1Yd9qlJDt3zKyjjEtdQKS5UZG19VhBreVx63NSctMbM5LXatWCMhD5xviN20b+KjnZcuNSm0QU+CstKI8u4ANmmvgepnK6/mbRFuijQqOzo7+86vVDzSnCWogwZnoqk/DTSswd37whiRs3jBUf8076PHmrIh/mg92UZQAGq6qtQqi1sSXLRnZX+1a6VdYmOb/zGGod5ntTQW0JhM9rBeWXl44w5cV23raZScyWj8H0iyevQ1VSwIjTHLfU/y49ikUgj+4/KQBMbv71xM7X9y4I91iTGkN/poTq9uPDly+TxPS1y2Nxqxlm0CbnGx9fcy4caPYGX9Vk6rdJSrQgo5tUPtzoV6xTeGEwIqRtGb9JiNgTnhFx8LbzhK1egPXQoKiRqt0DjKCE2R/G0hciT1vA/MxI5/opeHU0FS1bTv0GYfQy1v6vdBl44vlMgX7Me6ZPyNLHHQUr6Vjp86RsZghOGehFh7hcxomBj9N/dcBWsq4GGW8U10498nTxV4f+XLE8WgvrvKbMU0CE0nGiUOuN7MzdEEReDcjAwbAkmq9K095ICI8jHExMiVRvanhpWvzss/DSzv0uUyOJ/jXXzkduuhj1X2jkAP4qJkR7JFHpTvLqkhCHYd0zsMGBzDo33GSWlZXBLSEGJfWZ2Tr1ba6TTWiY353AlMluwKFZmBuvaaXjA/HdvCDltioIaCVRzKcZ61n6EC0/D8MC1KuEj5iQ9isUlkrNtFinaTnP9/7Mp8cIXC7BeFJjN6ew5kheUGh8sRpxDVh70WEWm9J7HhkCGmA/e5xwcH+VzsDtu0cp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: drop or fix struct zswap_store_context in
  zswap_store()
--

commit 88eb352381b6dc22b532ed96116f60ef055281be
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This commit replaces zswap_store_page() with zswap_store_pages() to store
large folios in batches of up to 4 pages, and introduces struct
zswap_store_context to hold store state across batches.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index b3d83b932caa4..87613267985b6 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -225,9 +230,17 @@ struct zswap_entry {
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
dropped?  The commit message says it caches batch-invariant state and
keeps parameter lists concise, but it mixes two folio-wide fields
(folio, nid) with three per-batch fields (folio_start, nr_pages, entries[]).

Batch-invariant pool and objcg are still passed separately, giving
zswap_store_pages() five parameters instead of four.  Declaring and
zero-initializing zc at the top of zswap_store() also keeps the 56-byte
struct live on the reclaim stack across shrink_memcg() writeback I/O.

[1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D3

