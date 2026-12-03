Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9496606A33A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7XL6msb
Received: by kanga.kvack.org (Postfix)
	id 9671A6B05CF; Thu,  3 Dec 2026 09:26:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93E446B05D0; Thu,  3 Dec 2026 09:26:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87C4E6B05D1; Thu,  3 Dec 2026 09:26:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 687DA6B05CF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:26:13 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EEE29806C7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:12 +0000 (UTC)
X-FDA: 85502896584.19.B436C75
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 59DA540011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:11 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E7XL6msb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307971;
	b=EfCoqXHWk4xvRis9a9TcNcbkloIG27du+Lq6CqFemAy8wdlPc7hvsfWITBs9A8Xbw0wLpA
	6nfbJwC/4rn9kMn6U+0XrfGvnfgh88te8REV45Sg862siJWP/4WhSDx3OyxL0x3s/i2ugc
	4FlUNBFVQEeP5lgcW9LSGnBiNozsrGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307971;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PunW3UPFA76DszS2UdQxqdA+Phm6lMJqECqkJmxfYfU=;
	b=JAPjfMQYTQThS0TdLA89Kv87TDFZVoldkkDaJusaxtSZkLpBnSaStyxkl3A6UfAB8hHnfr
	zB9KohqD7vnIGTm8sd5PPgFN7i5xVdBTeOCkS9lNCtOd0DO1ag40kY4YHTQNC+niDyO3IQ
	oItAyy+PvLdozYTkKYGCelbJuHzNn2g=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E7XL6msb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBC4A62343;
	Thu,  3 Dec 2026 14:26:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F36A1F00898;
	Thu,  3 Dec 2026 14:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307970;
	bh=PunW3UPFA76DszS2UdQxqdA+Phm6lMJqECqkJmxfYfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7XL6msbSBZxgtTCAXHTpSYgN/y56n/2nv4QkWFdL22VO4hY93HL3QSpqZVOvMnIU
	 L+Q1eN3AQTUcokiYQfEt32VJz/zvy9/5YkbmrgyjLAGwYsz5un43xkGlBoArAbKZAI
	 iFdoLwcIiPC5mEsUpzqDgRWQjRsMDUWhy8zwKc8VDjIIdqYictVbvsAynPVBE02Zlr
	 6VjUtQGDVhgGkjuf4y7j2Q++6Xn43y97geY5ho63nAnJKRUp99ba2Rc0Y0dXWsm6th
	 c5hAwoh3+6RusxSNJOF8o1DQerFKzS/uNfxcQoIDZSiGBZm/4Nu4dzS+WDueRlhPXW
	 wQaXDvs1OPKVA==
Message-ID: <sashiko-outbox-247961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, willy@infradead.org, jack@suse.cz, david@kernel.org, axboe@kernel.dk, "Christoph
 Hellwig" <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261202142513.2951661-3-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:26:08 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 59DA540011
X-Rspamd-Server: rspam12
X-Stat-Signature: 5j9gnzbqx3a9kyy4tgwxx54emq1ointw
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796307971-997038
X-HE-Meta: U2FsdGVkX1+y7UhPlP/Q8nmCL6vriFqnhBOU7FtBtnaKvRwDnylOtJxo4rNUDcV+ZU/A9XU4fUw7nGPe4Myf4v/xWSHT57KnQ/7bN4HtmRT+/E3mXH3VQLfchvVzWdmC6TWJLrjz/GAkkac5SRPUD1NzgnLXH2vAX7hMY9QRqw9N5kSpPr0E8YkIySOo5rDpdgpBG5f1BtW7kDIp5cMxL5kxsp54OU2rAS+eECZ8s4EsSf9s9kzA0llvVYrQacwUgbwySdyEdz/phVfw94crGoGAMdm/aS3tasOSVFW9zEhYGdxL+x5tigmz63L3FGQ4aCiL8rkjbGx9D40iY1QVw3FRlLXLrVK8vrKxL+yizECiKCcIG55bzKCUQAYFbK6J1OrF0bUcKa9KMLTGFJ1B7f0mpRwwZ+qZhJjqT60lU+e8gUArpCwcenaFm6uevBrlk14Ct3IaSAGLiLsB6+DDwm6kxc9zuFFLI8RxrJ6y4gYmjip8aXI44A1uiXCZvLplDdhv3Jo2IvFSwWbLdJQo4W+j6FuvHQuqXthc12Z9807POWCVwOGr5N9o6Cn+Yo5/7p88Zjc+fyRER5r2tdxqSTxLa6kxFF4cW2fFKAhP4INyy9mQmAMwIZmlASh4A5Hwo7SQT+ScoO0Oue/r3mWG5dCFscZ2c0kAiwyJIw3+1cGNvr0Yqp+NaFjD6lGMhAP1Er0urBFGUnaTFKGPf5fRqL4x+RLFoh/1jWrqYvHa90fDRMhbGZIeu1OdJlT71DeawJSXQmEguS3JMiGUHFMkJegqa8lJhkPyvTDG5+wOVhkzd2E90hdMq4apMQsZN6NN/YlWsDi06N8PT5dyTFnkJPXSitetoo15BFnHjlMa+Y+bibYNw6mZoMAfJmwdcjCf0cjY2O0DC5aMl1xL5R20TZAq1TVOdlDilQV7yBlH9HzXxPPqGedhwNHT0Ii5fBesDhSrmwChJIIPBMODHMI
 PRxlZo+f
 o2QSeGwM+RkSZ4+S4mlRPb5i4HibDOP7MkBl6WFfGlh5sW3U8ueUL/aVnFUsrP7DdCNxxDGbw4n6D/3ZDpzrhAExiiGQ6kwXm0scvQmnOByArulAqCJXfpmdmIKDbtIwKaJw17+kfkWyqtr13GYnMXQw7tJUkrDo23tiYzG6YqjrCKwpdwP4Lc5K7NCvORUY7XhyS/Zuj1ptUKyRrBb7q1ROK6kIdqisOMGKdgpVnRO/C/5tNW0bmQXxuIUy8j8D7WyH25cOYDpTHAxW37NRfYfFII7sMqnRZLOxT+jVpXKBqVmC1MzB4Bw2Nb3EjnRPqmMRxPdcLJamqGpySLiz/RAGwvBGFvUThnefulQfqXppNYCGWwiyha5l1uGLhrjN3ldbHOIzcwqWeXm1gTZHhHzJSDa3vLwDLr3DHiutMdSO5OuVed+tKH3IaafVnk1mm3nUPVULIU5hsO3uscn3+IYRESQvaHocfcotkaJRN2feM0E+XEj5gl12sZxyiIknh7wPeCTj7egkWzLkq/fPi4ARnR/c2xmZ78G64T5kFddP4dr59ncgMM0Zg1urkk11rzV6gDg54SIHMS9PGET6+H9Pp3UbWL1Vrfynm6cvW+RcsbBRB6v+dxTYvIW20yWVVPXgGv8S7W82seGxOX5NwOmBIZRcjvJGCxomQbxiv5ahpv7tSa2CanXROUmy5LabPkNRHgQn7lH0h24vZi5GhaZeG7pJH9Nd8t7LNqX/4fF0Ayk5YvEACtlLGkgs2mX2ayxYn+KqqjcAxznxfwn5twSpbRwXQ9viSUTF5n97bhMf9lvx5z2gSyT+CdDQIXUe58kjUwmwEk/Er1/G5gBIk3qIZP+JWV/MNMXQ6NuHrwqPSMwVAAkG+5TXbYoPVutUujzRIxOaGa/55G3jbZP+XwR8ZPCnK4wDh0b/s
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
- [Medium] mm/filemap: 32-bit unsigned negation in
  __filemap_get_folio_mpol()
--

commit 692fa43d891b2d863f2536d0298d2c5c841d89bb
Author: Usama Arif <usama.arif@linux.dev>

mm/filemap: clear PG_dropbehind on lookup under the folio lock

This commit clears PG_dropbehind and updates WB_DONTCACHE_DIRTY under the
folio lock and within the wb transaction during cached folio lookups.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 64eefcdb24b39..a49cca600f8c3 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2104,19 +2104,32 @@ struct folio *__filemap_get_folio_mpol(struct add=
ress_space *mapping,
> =20
>  	if (!folio)
>  		return ERR_PTR(-ENOENT);
> -	/* not an uncached lookup, clear uncached if set */
> -	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio))=
 {
> -		if (folio_test_dirty(folio) &&
> -		    mapping_can_writeback(mapping)) {
> +	/*
> +	 * Not an uncached lookup, clear uncached if set. Dirtying and cleaning
> +	 * normally hold the folio lock; take it to keep WB_DONTCACHE_DIRTY in
> +	 * sync.
> +	 */
> +	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio)) {
> +		bool locked =3D fgp_flags & FGP_LOCK;
> +
> +		if (!locked && !folio_trylock(folio))
> +			return folio;
> +		if (mapping_can_writeback(mapping)) {
>  			struct inode *inode =3D mapping->host;
>  			struct bdi_writeback *wb;
>  			struct wb_lock_cookie cookie =3D {};
> -			long nr =3D folio_nr_pages(folio);
> =20
>  			wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> -			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> +			if (folio_test_clear_dropbehind(folio) &&
> +			    folio_test_dirty(folio))
> +				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
> +					    -folio_nr_pages(folio));

[Severity: Medium]
On 32-bit architectures, does passing -folio_nr_pages(folio) to
wb_stat_mod() corrupt WB_DONTCACHE_DIRTY?

folio_nr_pages() returns unsigned long, so negating it directly produces
an unsigned 32-bit value that zero-extends to a large positive s64 amount
in wb_stat_mod() instead of subtracting the page count.  Keeping the
signed long nr variable or casting folio_nr_pages(folio) to long before
negating would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202142513.2951=
661-1-usama.arif@linux.dev?part=3D2

