Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FF29606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRI56dS8
Received: by kanga.kvack.org (Postfix)
	id D782E6B05B3; Tue,  8 Dec 2026 22:48:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D28076B05B4; Tue,  8 Dec 2026 22:48:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C17476B05B5; Tue,  8 Dec 2026 22:48:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 42BE96B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:48:49 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A4C47A024C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:48:48 +0000 (UTC)
X-FDA: 85523063136.02.DEAA973
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id EB3741C0008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:48:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VRI56dS8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796788127;
	b=JGiOnmzonzXchd7s4/5eRxN21snV9XjfkhCn8PuziKCbACweUc2dTP0C0+VMyAx1WQKNWx
	ERm/dKeQVp3ypkZ9T2AUAxhMpzhpor/Ol8704LWFgJjrStNsRj/Zrhipv6DRxVLXSHv1Gl
	+MX6HS9f85iwAAPaVR8iFaI+wcaJj+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796788127;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CZ4mvvWWNJZi3i4c0NOP/yldnQTeHbsGbK3QXajdM6U=;
	b=befZyrGFVq9gqF3Yb7dqd02plwD/Aas5wjwAdi5StNJpkbuAPOMgenb2tlCWfoPBbgQrbP
	5sdrNJwy66HPl1mgMLIGK8PxHTJv6+oy/G/KTyYPw0/NeBYXBq9ORa/FUdHs5pWeRtXcly
	ql4vF/FuXfVdvI4TxtEDA9SOjH24gNs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VRI56dS8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71ABA44596;
	Wed,  9 Dec 2026 03:48:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC641F0092B;
	Wed,  9 Dec 2026 03:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788125;
	bh=CZ4mvvWWNJZi3i4c0NOP/yldnQTeHbsGbK3QXajdM6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VRI56dS8QGmfpYvYtNdjOGkkRe1OOkvWMQgi+iJchxbNHJxo/yseaStRESSx9cfQ7
	 RtPO/ukwC021n2d2px/7wckpTLqBsGx5Bh5ry/cpSJLTx7kX3O8DzdBwZ2b+XADi+C
	 IoEvYdgE9LnwIFxu9TlKY0cykjMNkfMaSkHiEyU2H4DwqfvImnI1NXA+gOzq2fPwBY
	 LssqhGxttb+8F2vq0ss6+E3z1OKVhkrDut2eu2XEp0AB92axmwAfIVyqP4VVGfQmyN
	 silE0x4wX+uwKVpmnt5Whm0r8DXAqgzo3lAQFjsjCeeJXQvMrWDhaqx/YjwIDOifq5
	 B5A+BK2P/NG2Q==
Message-ID: <sashiko-outbox-257997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiteng Qiu" <qiuzhiteng@hygon.cn>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Ying Huang" <ying.huang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Alistair
 Popple" <apopple@nvidia.com>, "Xin Hao" <xhao@linux.alibaba.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "Yuan Zhong" <zhongyuan@hygon.cn>, "Shifei
 Ge" <geshifei@hygon.cn>, "Jianyong Wu" <wujianyong@hygon.cn>, "Shijie Huang" <huangsj@hygon.cn>, "Yibin
 Liu" <liuyibin@hygon.cn>, "Fengyu Wang" <wangfengyu@hygon.cn>, linux-mm@kvack.org
In-Reply-To: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
References: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:48:44 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: am8ycz6ukcwroyccqtw8ngy9c3zu34yb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EB3741C0008
X-HE-Tag: 1796788126-840961
X-HE-Meta: U2FsdGVkX1+Vu81k4iBEIE/rtYfiLRT0MWSJg8tx1tF8X8+IvTbxpuhQ/KNwhSRTKcB7ANs0sd3Oo6r9HGYHy8obA5Zy8zIG7il3hSl70/HonuxXlf/G2bnNnvUVbKO9na/mMVM7Osgtwd4Z6kVUzz61wAsvnayTfw9a4nAaRfeS7TypUYsk2Gutda1eXHSawn3CmrCAy2aXcyBkHEVljko0aLpCW++LC5Zoc9n9632/7roVB7Fp8bY/4/JMb2XlEUlozBq178Xqem19sI7j4B1FfJ/2tH5riARmODQGDuK3k7wcR9UIkWBIf1oSxC1urC8ryfD8DTaNsSlQmg5u1sZ85gFd7MfvZh2NaTItA9o3R1reGXsBnhI9d1K/VhFZxoUtZHlsgy4kPTYQYqC2Z1KccWbzFpKcgm2iw32Yg4KfPXFS02YauP+HWWSy9zPE0rURo1DDiPBopPcj/3bjm9GZsK2F0L7Xm32MY/brFSkN/h9mPMlY+xX8BIP3ZT+lo09F2F4wm2flHTJeUbI9DdNHd+PzuG9d9woRgZGMQXFMkj9SaslcZWBIoeHHl5Q/Ab/W5l755PHjfLp9orM+1gBvD660uYGNKBCKGhZaZ5RztvkJUKfAsglPU4k1Qf4a9H337y0OXlTc5d+qgZUblxSCjyX5OVWBMxO7itVZgjE8FB9jurgcSxnUSZr2HeflwIxK50D+h3/1EFPZO73kJJQDJavXx8rWOJWTZCjptX5s9ZC6l2zXqLFvlAe8YBdOY8YBuQuq2A/2fNoxvD4INbepCAof7t/81DLIQI6EK9ob9M8Yw3JI8Z1wmN05Weax+fJ1a2cc7sXUUmG1qO4l0DF301EuWLN7AUqKxA2EpfQMjnmzwwKlPcFw+NcH8OTmYocyghANLwRykXflvlPoNSq2weNGbWUp9uz6wfONRKYRC7Jels1EWYu7cFOYKfJRsFMJpvLJSctXN8+YSWB
 ZNyWGJWn
 c/he3nQvVNb8znJAd0g+wUCGf5vki4kE6N+a7kSKf2qzwqgKEpoleOvnpi+IUqrHoaHs9oVnQa4rEKXGLdYp+JwKdlqDicTa+E/GohUkwyJxlb4EAX06wcvFF7mtqd8iBj3raFL8vHDvh5T0HAwWhDF2vCybQKfBEnDOqGIviWmbPK7DKb6uvzNtSKX5Q8+l8jnftavq+Ge07tAffaI23HKOzKXl0+hjdqjuvcsDEELGhWIo8HO4VxKJPNatJ1BMqJjXsPzquoctoyQhQTZ5Pn9vLztaeeL68ofUs1aQB1NdWAGhJiSyRzHzYbIvfGO6cuYzjtY9taJZhzCqKrel3bepScNc0BYSVbDHKzCTVDKGgdkmGn6bQc5LXBThxfgPzvWmh6tGemGeNc377yG7R/FIBVk70O6xiOLEGn5hXr1/lrVHLs1tMOqamuOjiPbiVQeaq8CZAlk04JsidTRLul0kgnF/9F3eQ2zpdjMsMdyxQUDltMlD/5+KO5t937QGF0LXy9iN5qcQn/+xXrvvG63y90cNgc1nYVrQ4K25+3daWW+ZJHILl6czT1xMC+VNohCSnfC0WYGRKIRjNhHZKVlxx+SNceBwwvBhAGgS33t+Va+lFyiw8AdAIVuz3kw6lD7Llu7/K5ro02ihablwhGkJSnNjOUveftKyKLjuWC5bvFUXydE647MuzcMJnCClXmSiLIxjq9bq5lBfJkecFHdyEVUdIEb+w/Y8F5FTOFQHd38XcDiPOxbP/ifVsGDA7f01aVe154WBRvF3BBPLeWT2hR0DRE/QC74z1/mmFl/Pyra8twhlj8A0U9jdQNZu9/CSErK3JYQXGSrQ0ktvrD51zpx0PzbsxRKwe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: folio_migrate_ttu_flags() omits TTU_BATCH_FLUSH across
  -EAGAIN retries
--

commit 2ac3ab9a56b5e7b198144399e68ad121a64187db
Author: Zhiteng Qiu <qiuzhiteng@hygon.cn>

mm/migrate: don't batch the TLB flush when there is nothing to batch

This commit adds folio_migrate_ttu_flags() to omit TTU_BATCH_FLUSH during
asynchronous migration when no batched flush is pending and only a single
small unshared folio remains.

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f52..3f10c2fe8353b 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1229,9 +1229,39 @@ static void migrate_folio_done(struct folio *src,
>  		folio_put(src);
>  }
> =20
> +static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
> +		enum migrate_mode mode,
> +		struct list_head *new_folios)
> +{
> +	if (mode !=3D MIGRATE_ASYNC)
> +		return 0;
> +
> +	/*
> +	 * Keep batching the tail if the current task already has a batched
> +	 * unmap flush to complete, possibly for another mm.
> +	 */
> +	if (try_to_unmap_flush_pending())
> +		return TTU_BATCH_FLUSH;
> +
> +	/* A batch with multiple folios can benefit from a batched flush. */
> +	if (!list_is_singular(new_folios))
> +		return TTU_BATCH_FLUSH;
> +
> +	/* Keep the existing flush behavior for large folios. */
> +	if (folio_test_large(folio))
> +		return TTU_BATCH_FLUSH;
> +
> +	/* A shared mapping can have more than one PTE to flush. */
> +	if (folio_maybe_mapped_shared(folio))
> +		return TTU_BATCH_FLUSH;
> +
> +	return 0;
> +}

[Severity: Medium]
Can omitting TTU_BATCH_FLUSH here cause repeated synchronous TLB shootdowns
across -EAGAIN retries in migrate_pages_batch()?

When a single small exclusive anonymous folio is GUP-pinned, ttu =3D=3D 0 m=
akes
try_to_migrate_one() call ptep_clear_flush() under the page table lock
before folio_try_share_anon_rmap_pte() fails and restores the PTE.

Because try_to_unmap_flush_pending() stays false and new_folios remains
singular, each -EAGAIN retry hits folio_migrate_ttu_flags() and repeats the
synchronous flush up to NR_MAX_MIGRATE_PAGES_RETRY (10) times, instead of
deferring to one try_to_unmap_flush() outside the page table lock.

This is reachable from memory-tiering demotion (shrink_folio_list() ->
demote_folio_list()), which queues cold folios for MIGRATE_ASYNC demotion
before checking folio_maybe_dma_pinned().

Returning TTU_BATCH_FLUSH on retry passes or when folio_maybe_dma_pinned()
is true would avoid the retry amplification while preserving the pass-0
behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208034810.2845=
727-1-qiuzhiteng@hygon.cn?part=3D1

