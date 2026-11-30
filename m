Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A33A6606A331
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCC/zz/J
Received: by kanga.kvack.org (Postfix)
	id 5ABE66B05B6; Mon, 30 Nov 2026 10:09:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 583496B05B7; Mon, 30 Nov 2026 10:09:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4722D6B05B8; Mon, 30 Nov 2026 10:09:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CCE0D6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:09:46 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 58D60A0ADC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:09:46 +0000 (UTC)
X-FDA: 85492119972.24.D170AF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9A9AE2000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:09:44 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CCC/zz/J";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796051384;
	b=L5ZUd9Y/mI/rYvyrX9mF1rqgqiDp4YzoVhNooBnusdOVLJpu/2TkbL+4tcGWPo7z7uAB9i
	chIRkMLFRtYSXo9ioY2dVYCjRKstpdmvSKKb6GKY7PXmi4UWTjugY3/XwYeTGULy2PmPmS
	eHTePH74a2ApDdkAwjs2x6wwbp6JzQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796051384;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WPKKQBMqxdKzOHLzjAdAzcG1cwKsrmT/G8MxdOmZS4Y=;
	b=RaZ/9bD2WrJuTXKDIfmip38m3oSQmT7dD74fQG7N2yR9/Y5VtHe52I931GR6qXi8QowMKP
	/GXyTR6ouJ3C1As7wa2Madf9IYDh4TAnxOcqL+Aep9L5xKB1ed1JQEZGmGyeTJLhNlJuNP
	25pNjCZrclg/7b5oyW0IEXb9AzdhT/w=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CCC/zz/J";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DCD8A40F09;
	Mon, 30 Nov 2026 15:09:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3FC1F008A0;
	Mon, 30 Nov 2026 15:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051383;
	bh=WPKKQBMqxdKzOHLzjAdAzcG1cwKsrmT/G8MxdOmZS4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCC/zz/JsgIHwZsUkS/9HkRoI31+34BUuXrwetCjxe2q9WwoWM9tI5E7CvxuHUvDF
	 Sxst8ErF6sX9Othiu9lsdm16EDOiou8xNDkEyNXrxTPoegpyxNkmdVIGVSe2tcOpAs
	 yz8Q6WhGMlfB9JV1QyRzSrBg8t5pAu2nY5OTBrOF0RMb8ccudh6Ebvge6NUUlFTZEo
	 FoKCghdDEDx4yBubgPxYSf1EmoSYcDg4uLZjrHIfqsVLcOEI972dq8NUBmlP+gr4ut
	 0I7NAbf7dM7Orm/75Oi5W1a8F1NzcTPAnqTzTb4tcoaFdaWHUvd6R+aXhlOP9FDKsr
	 vymGiyab4gmfQ==
Message-ID: <sashiko-outbox-241468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/14] mm, swap: let the command line set the xswap
 device size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baoquan He" <baoquan.he@linux.dev>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, david@kernel.org, chrisl@kernel.org, kasong@tencent.com, urezki@gmail.com, hannes@cmpxchg.org, corbet@lwn.net, nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com, shikemeng@huaweicloud.com, yosry@kernel.org, chengming.zhou@linux.dev, kunwu.chan@gmail.com, klarasmodin@gmail.com, "Baoquan
 He" <hebaoquan@kylinos.cn>
In-Reply-To: <20261129150755.191662-10-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
 <20261129150755.191662-10-baoquan.he@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:09:42 +0000
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 9A9AE2000F
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: bmxjyawytja7qmbzp4xtyxa34n9us9xu
X-HE-Tag: 1796051384-3234
X-HE-Meta: U2FsdGVkX1925vipbNgZRY/rQniBGheeTrb6Isl4v/6/7NNMKXXuKA/Fdq1bvLbV9z333qwwHPRYj71ia5jm/85hFeB9UHVq2gSdStCZ4jVpn/WbHZp5LKjBmgSErg01G/zsKzdOipL4vv5rKhAuEr/gqexFnHJnzD9+EpYsjzonrJFXq+6hqen1CSgeFAACtN5LWUApbMa/7q473922uapml6yLqkoq61vRY8yUuzb/hH4owVT6HcppNYTi1erAlmCj7a9qRjlRzg5MF2Kzza8lhwu/Gys+d6nCiRwhSF+GQb6xf99oacj6p6ln8L/FqInQzOBrd30dQeNnRrjATDhVk52i3ViwdL6m/YXUiQ+ZJ+mpRRKRpYT9eSm+OGEqa638/hma7Ga2g0wqOmQBvSoAbhWYRaI3PnvGK+rHt1FrV78znqtkfpHu5ogwz7POSw3DpAm2HE3Cilv04Nwul8T3bPFxTaENCcbhVdMPWtptHtN8kPDE41Q1p6sIt765EHlgoA/y811CKEZ0A35aS6I2B45fW1Z8wWcxvDSHVrUtfzxSkFxe091minpovifLhJ5ItrARi/Gv12W6MURseeO8fYt5XCmKe5VGDtuWS0uX5TzAaMr5Gl0qYnBTvvmNM/p3qWO4fWpKk1kt+lm8EFmLgE70T223haV4MhYzM1OERKYG5Igt4wfRZ2fav3UvhCSpHRmyK1rlBy7d6zExTS5g0ltZp/2ZvHGWHKgFa2gFjw6rSBa1KGuqpoFkzYGui30f5z8dAxTskWNd6cRml82vsMD54/r4k7Ph9d6h3jguG9AjQX6PUZzb1ULtUbnNmtJy1ClAwlyWt7+bU6nWS6da0QxdlA0hxGDeq0DBxIbK50P1guDpMXimKVAnQNS5+2CTTTR7QxH14BaWLN9ISQXqaIMBTSLLjYmudQbDsCzQv8pPwKX/i45a/kP4Y1KD1t71GbKXCSUjMVgBzWn
 d+WvNDUu
 6tZ24S1JX9AO5qz1lI3v0ci04uG2uXT9mmUhyX0q75XW1piE5/SULQntbwy9jvvTuk1SR2zMhSNV3tIxTdVCieoYYsnBq/9cYrZ5ewm4lumyPB9hCsOLTAqSq0NJBDiJporbEWeGL/pdr+haadsFUik9dPKwq1O+U5gU1CmoALNyPVesusfy/e2s4EZ1jOR0345J7bthTAl5fcvKxoajQoa9vpLHFUcuMH0emFw85hNojPfaX7ZDkRCmYA1ai7swCLqE2zSaoemz7Y0Ri0jYlTEB0PqtMV3nPGyVezPZHiMwRO9jlgySoRvj2bVvnmKjXq23rAOakIarYm5asrrUlGxWJwXK31WGXxvP6U2C6bP/mIZ6do78KbHrBUUvy1VEdhC4dnceKaZThqJ83u/aZjdYZbwDE6jkZVnjEiGTdSJtD+tmDM1viNgxbraMU4btTczCPZmz/oylXNwqpcODpYbF1Jv6M6ga0b+ehipiZyOqn39QK934PfpJYYo1HNlgQpFOyRhS9c6G5KSYQmTZeKVvrk9HuNOIffQJH0PiK1XOBOPpH7PKNr9gJf8R3/JULWq5h3/1cSWDtt1l8eb2OdoMO+tj2mu8sfJ8O1hu3Pg+v+1Wz3X1mVAqqQ+WrZV2m/OLUqO9hWQq68jdfTxb4NKeiyjBZCXgUwJhdA265yiZS8pPg38QGmzk1rFS2GTh6Iwu7rRAnqjPzLg+H648qugXpNON5/jEou3sZ+lTXEmufNuV94Tcol0BA1SnkAQL1Az6YRBbnqwjaiYaCJ51B53kNGHmUYsRUDY5/Th59v7PG2IYEgCNPfC1yJGYGlvnIDlPomjufva3goHqBrMzdd8REzL68SU4qOo5cVTqWWaI8gGo=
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
- [Medium] mm, swap: multi-GiB eager zswap allocation in xswap_create()
  on xswap.max=3Dmax
--

commit 907eeff02d0e504aa197c941cec5a5a165686a5e
Author: Baoquan He <hebaoquan@kylinos.cn>

mm, swap: let the command line set the xswap device size

This commit adds the xswap.max=3D kernel command-line parameter to configure
the size of new xswap devices as a percentage of RAM, a byte size, or
"max".

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index ba899e349e992..6ce5dbb3b1035 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
[ ... ]
> +/*
> + * The most a device can address, whatever xswap.max=3D asked for.  An x=
swap
> + * slot is still a swap entry, so the swap offset limit applies even tho=
ugh
> + * the data never goes through a physical address.
> + */
> +static unsigned long xswap_size_limit(void)
> +{
> +	unsigned long limit =3D swapfile_maximum_size;
> +
> +	/* A cluster index is an unsigned int. */
> +	if (limit / SWAPFILE_CLUSTER > UINT_MAX)
> +		limit =3D (unsigned long)UINT_MAX * SWAPFILE_CLUSTER;
> +
> +	return limit;
> +}
> +
> +static unsigned long xswap_size_pages(void)
> +{
> +	unsigned long long pages;
> +
> +	if (xswap_size_max)
> +		return xswap_size_limit();

[Severity: Medium]
Can setting xswap.max=3Dmax cause xswap_create() to allocate multiple
gigabytes of physical memory upfront in zswap_swapon() or exhaust vmalloc
address space in setup_swap_clusters_info()?

On 64-bit systems, xswap_size_limit() caps si->max at UINT_MAX *
SWAPFILE_CLUSTER (~2.2 trillion pages with 4K pages and CONFIG_THP_SWAP=3Dy,
or ~35.2 trillion pages with 64K pages).  xswap_create() then passes
si->max to zswap_swapon(), which eagerly allocates and initializes one
struct xarray per ZSWAP_ADDRESS_SPACE_PAGES (16,384) pages:

mm/zswap.c:zswap_swapon() {
    ...
	nr =3D DIV_ROUND_UP(nr_pages, ZSWAP_ADDRESS_SPACE_PAGES);
	trees =3D kvzalloc_objs(*tree, nr);
	if (!trees) {
		pr_err("alloc failed, zswap disabled for swap type %d\n", type);
		return -ENOMEM;
	}

	for (i =3D 0; i < nr; i++)
		xa_init(trees + i);
    ...
}

At that limit, trees requires 134,217,728 xarrays (2 GiB of physical RAM
on 4K-page systems, or 32 GiB on 64K-page systems) initialized in an
unscheduled loop before any page is swapped, failing with -ENOMEM on
smaller machines.  In addition, setup_swap_clusters_info() reserves
UINT_MAX * sizeof(struct swap_cluster_info) (~192 GiB) of vmalloc virtual
address space via get_vm_area(), which exceeds the entire vmalloc space on
39-bit VA configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129150755.1916=
62-1-baoquan.he@linux.dev?part=3D9

