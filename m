Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCFE1606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 12:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzPJdjHU
Received: by kanga.kvack.org (Postfix)
	id E10216B05B4; Thu, 31 Dec 2026 07:42:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE81F6B05B5; Thu, 31 Dec 2026 07:42:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFE9E6B05B6; Thu, 31 Dec 2026 07:42:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B3C9A6B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:42:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 45B43140CBE
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:42:17 +0000 (UTC)
X-FDA: 85604241114.07.57A6AC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9976916000F
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:42:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RzPJdjHU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798720935;
	b=NYPrGieXmTjooK76Z6TCtizuWj/qBnJZF+qJE8STx5H8hZqbKTv/rFYVtbgbOq8ZQKt8+I
	3IJCzsO43hgG82jR06dQoAaxBKF9HeVIxwQw1M9dmTvfgFyBr8rRGocjySzlHCPv8gXdL5
	K1D5R/7bVPZXkleymb4jDDbWrtRrKFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798720935;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UvRA5c6tjcDAxZal+nJUluchABTMbcI+O/I+cxrT7kU=;
	b=dg7q+3BWgAasa3i1OQQtmL9Jjx4f45OTJEacbp8ZO9QgZuxtcEh2IaCxi5l081IgNNtR/+
	hrxbCoKdAR4gF9Jm4BTfb0CNafgxXcoz4CRc39s50VZ6QIiqiwH8p89+Wr/W/P+f77ihmY
	kqnV7xQ4ef4gNe3E5ZCMoLYwnE6geSs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RzPJdjHU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C446C43EEC;
	Thu, 31 Dec 2026 12:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35BAC1F000DB;
	Thu, 31 Dec 2026 12:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720934;
	bh=UvRA5c6tjcDAxZal+nJUluchABTMbcI+O/I+cxrT7kU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RzPJdjHU3nE6ZFdMnk52RDzu6lv7Yo32krBFmLZChMzLz5+xMycHhMOTx7TYNT+rX
	 pw6WurzGGbQtYhxmordrqopKbUCcNXZ0C4rq/r3QW2lC1YTl2iF5E2TEdoCTxgkrHK
	 TrfYYD116ySkwYMdZK1qp7DQqJUg4DAIhczspneROBGZPBQ90r0DwjxurqHhMUVe+Z
	 EM7AV3DKmZ7NemXBJabr1eKQ7UB5Cx53TDJzUPwk9Y8Fvthxa8476yWOSlkfLNANr9
	 2JCmji21XFM+aPCVI9XS895ssUy2Ov1iHqIEinK3imQJ2N5oVQfYMbGAdqYdyTu8/h
	 ODXQXFtSwRGuQ==
Message-ID: <sashiko-outbox-293930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/page_alloc: make decay_pcp_high() always make
 progress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xavier Xia" <xavier.qyxia@gmail.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>
Cc: linux-mm@kvack.org, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Ying
 Huang" <huang.ying.caritas@gmail.com>, "Dev Jain" <dev.jain@arm.com>
In-Reply-To: <20261230123845.2439799-1-xavier.qyxia@gmail.com>
References: <20261230123845.2439799-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:42:13 +0000
X-Stat-Signature: fqxa6ukaxs37n46rok3a4gmecowz9dm7
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9976916000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798720935-700281
X-HE-Meta: U2FsdGVkX1+V0dApV89f45U6NYRm0zUmZV1XNINPOT8v5cXyRO712o4PpHcOA6r55TgeSS39HVp7uI5uiMAohtC3weTaoTXJ3UmRpXdf+Vj9qHRkJVGbq0sa0YLusUKGv0Wh4goVpiqQ7aEMEtL7yWIvp04qUjcy7f/7oF6lVui/U1kgUJ60FakRCv0g9XCCx3UeWGeRGE/cxflNHF7kL22i6kWjPLcUl6Jeu0ocy2q0uZS8+ei8bsFjcLHzNdb20ZRuljbQ9rIh4GMtj5Zv1j5PNrAoQNExsKJlfodyARl7yYLcuFktXqcYvwTHX9t8D+Ii7f+CZmH6SHQtkbgLW5anFiSHIpdITATkGrBMA0/ylO6iVr2sDYf5y8FZWISpolUagTV8T0daDNDUQbrpePCdzXyMqjLJ7llFL0nUGsSOfaeQFqpyP30NXpC/6YgjUTFvu2CzbrywJsqzZcQFEfh5dda6vW20TyzWz+GmFU/Am3f5qKg9tNoHV4lNlTV1tYqT3hvjJoVbI+7hFdHE1wi9mFeKOW01TlEnyyLx6PzzcybALQ9DJcoO2SzKLljmkv5E6KnMfpyhPFXxSqWCKqjmk7UxGsm8TDDsMfNwNuZAQeYSgR0d9SCMdfM47wnrm7CcEUKEbXmXeQ235RquTMzDnjSwkS8UULQFypn1VMqRYeQ8hu1Xxx3z1rCphHKBUDPF+Rg+tCtSM/eG8lswqgWIf3EvI7/blY2sIwrx7nelknyAL4j4fzGzR8jOyVSddHD8jO/HZNUlmyBqRaHeYhO21QamY8fAjVI2Hek8jnh35op3+a3hI1bmfsn9wVWBxvGHl1dfMkq1OzD7s/L3GKbq/CJWH5TOfdGx+ABRlL5CQ6qhVVRVYW5ahusuO4UzsUw3UwLQiRCQTbMJAak6ISV5AopET40vWPVyfLTPj4qkUeOvIiiQfQBtyXnjFXLWwE/XkPrbeBYcJC87ji0
 V6lD1VUw
 uIOxTmhAL9ylvO0VWWNpHrdMMvnVzYwB0+aMPvERsWqB86d8yy7nfkiG9wSvFCIdsMLihi/zxWj3is3eOB0isTBqJiqqdndhAqo7C6HOHAeXdW7XjA1lTflzkYDt+EZTA8acNl+LGVCZM5bF4IPAKXVw0nAQ0J6KYcEy6iPPk220bIkImUpWS28ofDAuJbWIR3dT0PAAnx/CZGkGSS6qhhRUvXk99spt4OA7YtF4Aspewn47DvPlukKqWywcOm43ZfcDcMjx0vNcwEOLHdrFQCtXBIzA2+DwZGac7O3eHRucOD8ZnU3dGY6VFNweJgvmPHfGagkJ55Fj5PlPsRvGApjGwhJ6negEvlQX1A3dg7VIymfV0r0xSZB5vgtL5lRHQyLDox8rcs1n1TNY3roY4amxBxtlncOlGWmJNtMrHr6YMXXC7J8QiPgE/vhi1u7316n/ofWGA6STMg8qU95+cnPpeG00RWQqxT9v4aoPqZWcY/LddPEUFnaldsKca0JksGaZN+8N95reVszuF/voTeV6dNUn5btzIA0zGcRcPxAMWMt+PtUPkmIIU/9g8PkPj11idA0FV4tClTdXW6lio47Ld55XEqkSy+aAimHD/zV7P4Pnks9FdIOc9mc5l1YAvPKQ3XulO9knFc0S5cXexyJPzzTg5rW9zpzCr/p+dNOMEKpes/jlBlv3Re55oM7K3qacY1W9fkZ5Bm2eWpqtsKoXKIFCeM9iRBcZep1maLNoiC4c41ytpJbFute7AnKjU66IQ1Y/9pDSWJ9pRRwItISSGN6uoyykJ3ppwYo4TiALCk6/Fw2Uk/xaqOPg+qxNvKKr8tXsV9esWE7VUiuXlJKHUy+W/r42nSGivldtrQccmgT3NaDm/6pmY84C42Ij36m44sPduaJUTY7Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: capping decay_pcp_high() decrement at max_drain causes
  O(N) linear decay
--

commit 3492bbdc547b8be8ab8120e1c9cd84c6221f9272
Author: Xavier Xia <xavier.qyxia@gmail.com>

mm/page_alloc: make decay_pcp_high() always make progress

This commit clamps the per-call pcp->high decrement in decay_pcp_high() to
[1, max_drain] and caps to_drain at max_drain separately, so pcp->high
always decreases towards high_min and never increases when pcp->count
exceeds pcp->high.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index eb64be8f8848e..e985011e136c4 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2604,24 +2604,26 @@ static int rmqueue_bulk(struct zone *zone, unsign=
ed int order,
>   */
>  bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
>  {
> -	int high_min, to_drain, to_drain_batched, batch;
> +	int high_min, to_drain, to_drain_batched, batch, max_drain;
>  	bool todo =3D false;
> =20
>  	high_min =3D READ_ONCE(pcp->high_min);
>  	batch =3D READ_ONCE(pcp->batch);
> +	max_drain =3D batch << CONFIG_PCP_BATCH_SCALE_MAX;
>  	/*
>  	 * Decrease pcp->high periodically to try to free possible
>  	 * idle PCP pages.  And, avoid to free too many pages to
>  	 * control latency.  This caps pcp->high decrement too.
>  	 */
>  	if (pcp->high > high_min) {
> -		pcp->high =3D max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
> -				 pcp->high - (pcp->high >> 3), high_min);
> +		int decay =3D clamp(pcp->high >> 3, 1, max_drain);
> +
> +		pcp->high =3D max(pcp->high - decay, high_min);

[Severity: Medium]
Does capping decay at max_drain unconditionally turn pcp->high decay from
exponential to linear when pcp->count is low or zero?

Allocation bursts in nr_pcp_alloc() can raise pcp->high to high_max while
leaving pcp->count near zero.  Because zone_highsize() scales high_max
with RAM per CPU while zone_batchsize() caps batch at 63 on 4 KiB pages
(3 on 64 KiB pages), linear decay takes much longer to reach high_min.

With 16 GiB RAM per CPU and the default 1s stat interval, vmstat_work
keeps waking an idle CPU for 4.5 minutes instead of 46 seconds on 4 KiB
pages at CONFIG_PCP_BATCH_SCALE_MAX=3D5, and over 2 hours at scale 0 (3
hours on 64 KiB pages), while also leaving pcp->high elevated.

Bounding the max_drain limit by pcp->count, such as max3(min(pcp->count -
max_drain, pcp->high - 1), pcp->high - max(pcp->high >> 3, 1), high_min),
would preserve exponential decay on low-count lists while still making
progress and never raising pcp->high.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230123845.2439=
799-1-xavier.qyxia@gmail.com?part=3D1

