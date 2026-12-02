Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2ECE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRS+6l1w
Received: by kanga.kvack.org (Postfix)
	id 338B66B0626; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29B196B0627; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 163266B0629; Wed,  2 Dec 2026 00:38:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 989D36B0626
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:38:40 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EBF2DA01D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:39 +0000 (UTC)
X-FDA: 85497938358.23.599123C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 598F3120006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:38 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cRS+6l1w;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189918;
	b=dIUJrQj57Bs583S0+tXJvzr6pOwbCg2zKAFL5y4XIybeQja9meZWnlyiInw3G77jz2/wIf
	nPTvqFAEulr/BzRDwUYhLVU+q8p3r7CNx5Vepx39Ck3ftYWaa4H2AYyz7c4NSpQUumRwok
	vpid0LJEhzjr4boWeeOxFzf12UcICc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189918;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8XWGmMO4Ix3I2MUTEZ5HN0tCTKxTrb/utCts3FDBeEQ=;
	b=tbWTkx2uxWAn9+wE7awn33IypJqCDCp5WMoGWY0Vjq0ictEgaB2p8l4s7QY8y0E4FJcZtR
	G8N/T0xnSPd3gDtEQTk5FzxfI0Ic9BHZNYv6C3F/NCbf9tpcLMpBM6VR9FgVSX9uWp8Lpo
	rKFn9W6WA374MAvf5ItMDt4mdD3twPo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cRS+6l1w;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDC9361E7B;
	Wed,  2 Dec 2026 05:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EAD71F0089A;
	Wed,  2 Dec 2026 05:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189917;
	bh=8XWGmMO4Ix3I2MUTEZ5HN0tCTKxTrb/utCts3FDBeEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRS+6l1w+swJtZd2MtpEbgrYTyqM5XeIzqOmJfJCyPzeM2R144HGL7OcocxdynXEh
	 QxvVnsFL////u8BUjElaPrj/jFGI57FAO2vTTkoNhu2usvpzJVI9+M7eKjF+U4mvv1
	 oZqx2cK6vxVdg0fC1Xa1KO0LbAqXodzB8OK0NNQRHgRJa7ES5cOhV2wETJOoQIEA9A
	 TgUTWFvnlc21LW9sBtMVr/EJIFzdUJlTcbHECQBXYtMONE+HrtbyQ70t9CqhRlp9of
	 Q/0IwVSDJgZfrXWDZsUuKPsSm+XhjFX1YCtVK6t2V3mUqEVHCq0HJi7sH3WA9xFWG/
	 CEkLWjf/XDp1Q==
Message-ID: <sashiko-outbox-244914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:38:36 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 598F3120006
X-Stat-Signature: 88ttt5qptrc5uz3qp6ehwjyuhjfbcq66
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796189918-353955
X-HE-Meta: U2FsdGVkX19n2CH/BleQ5wttjavsxtZOjFFIF7bQ7hDodaFXdtzcZTvNGzPFZ82KBQ/jrzQD/OT/mvAefIOIVOH7QYoXWcnpFSyc7kzGJdHMJV0OLLupbc4ovgsYrRIIKqwPGUaOKAz1MM7Sarl+w9wyPTJMG1JHGYW72RlGyXwZw42hPuwtUw4XLjTv+nY/oGczDIue39TQxOxjELDMJTz3Ku0Q0LSkN1gvtSKZfQHsTTe4tXUxYB1VmGGqG1tjGm5O4FoGYunN3eJCSWIJrqevm/X2au8zblC/Y8u8rl+hru2lBIfjug3ogRzBj4CCAe/TusVqk9xVTPrTJq2NPSzrzfR4ykESoqICyvX2nYFaPBCmMr5qgbR+QuaC6dxi3bYSI0kgFap4jv9j+QI/8U/IyQmt3q7fd8hm08qZKs4dyUj1yAIc7plzYJmGiUfJg4wEi17eeyAYjYL2cfHRFDkvsz6+wqXdSpsm6KrjESlPxqB1DoR2JzF36RNv4BazKy4MuWG3ccDF+fMhhkMEFXsKETx3CpysUGwqdoMaEIa/CXRQDnieaYLdg6hTCLXivDet85ONfBh3+Crth+SyuH1ry4cZmO+bnJ0XvaLMSi3iv/78NPjZcCbsRbImnxaoZssECsGLmw1vcENHWYgpdCJjwpT+V1eajBzohPfDpIu7ov/RdcyLbfti1FKXI7mnStwHnNWXeWBX8SOuTuymtjMumQNsiBD2N9xQLc+BrPbPSXF4ugaNKuV6D4MT7sPGle5Pnm+GZnO4OENN8rNFubGvS/WB3LU/T/gy3AnmezlT30jTRBbNQ8K9t2K7/RrbVeDwbAb83cXpsgcZrJgZ3jcF9hn/hAjx+PueHhmE6hKxSk2hu0GjQ3x4Fs0GbNqej3SNE5bdaQgAKmIA4pTf1szXNRQwEKwqgT/6wb7xiPswwflmAuHF5mHfELWPZwnMRkFprN8DU9weTKtfv4j
 izgVG221
 MZ8ii3X5Qj05eIsaFJa09Uw2obKTNFl5VnymUuhNOkhpwCShibilWHLQqvOBiyr10Uj3HrRsHEMrhv7PBpkC1vwbtNG6p+MDOt63XBzNhUiBmYFawSIk6B8LXm/4YcMb6tKdakhklSR8PStAjPtjHRgae7/B1zB67gJfFDk/WA2+xkBA/kMHr51svry2zlBmsACxmb1buxOu32lDIn8InVSsVoeF52xrRpDy+ePPt9dOOgj3xYiVtZWyjLljKxpgR18rf++qO9K21TRD3Rlq/CnoSGjlIt2W8SXsLIABW6RZfJuB5WSnT/gGMup9gcsxLJLvpXemlk9QPE352XuiLjUSDXkkMKDe3fMdEFgSnYqXLhHqCdIcvEFfGgd214RZxrxv1UZoZgMxyJ5qADIR+28nY/QgxdpAbLs5WR46zFAE9ujsGveKTdYtRsL2Q7clGT3VmKpc5kLpsQWwoVEQLgaXxmpqD+V+j+c5v8Z0NSECVDwNom6VJ5lBCEaR2dfGOEbcSIyjHrQk7yDZwnafLQRBWyTuaeyR/oxMe+G7w/tXEGvQQBhqq6F6jzQi4mxevl2Y6PG2TKEnRnMqV+RTSqpVDBKiywp/CQyeGjhPAdzlULDmlxtgzY30OL+spLSJLagjJkqdfRy6n21XJnQyY7FUlmfdtYLA74JvULhfDcf1td9Fv5kccAe8xjVBZ1Aypdr6tcGK2Hy99ITe+n4i6+rD/NHVc6fUFTuVzaKqlYHLQlG8yG0wcHi9IvTCDHYhxn5XSz3upKnrRRi64PLEi9zX7t+fqo0FsCQdj7VkjIJQK/05VWQmXlUoBOQuPzmQvSiOhgpkNbMp9yylOVRINzFCAB1zgA/Qpt0ZWia0c81ATY9E=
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
- [Medium] mm: zswap: unconditional memcg walk in zswap_store() on
  compressible folios
--

commit b0a698a16636e6d780852601de469cf0d0c4e0bf
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Obtain folio's wb_enabled status once in zswap_store().

This commit queries mem_cgroup_zswap_writeback_enabled() once in
zswap_store() and passes the result down through zswap_store_page() to
zswap_compress().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index cdca497ef8dbb..c0c00696599b1 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long=
 index,
>  	 * to the active LRU list in the case.
>  	 */
>  	if (comp_ret) {
> -		rcu_read_lock();
> -		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -			rcu_read_unlock();
> +		if (!wb_enabled)
>  			goto unlock;
> -		}
> -		rcu_read_unlock();
>  		comp_ret =3D 0;
>  		dlen =3D PAGE_SIZE;
>  		dst =3D kmap_local_folio(folio, index * PAGE_SIZE);

[ ... ]

> @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
>  		mem_cgroup_put(memcg);
>  	}
> =20
> +	rcu_read_lock();
> +	wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	rcu_read_unlock();
> +
>  	for (index =3D 0; index < nr_pages; ++index) {
> -		if (!zswap_store_page(folio, index, objcg, pool))
> +		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
>  			goto put_pool;
>  	}

[Severity: Medium]
Does hoisting mem_cgroup_zswap_writeback_enabled() into zswap_store()
add an unconditional cgroup hierarchy walk on the hot swap-out path for
compressible folios?

In zswap_compress(), wb_enabled is only checked inside the if (comp_ret)
fallback when a page fails to compress below PAGE_SIZE.  On the common
fast path where all pages in the folio compress normally (comp_ret =3D=3D 0=
),
mem_cgroup_zswap_writeback_enabled() was previously not called at all,
whereas zswap_store() now walks parent_mem_cgroup(memcg) up to the root
memcg on every folio store even when wb_enabled is never used.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.8090=
-1-kanchanapsridhar2026@gmail.com?part=3D6

