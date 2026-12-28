Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18F13606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 11:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpy2x5p/
Received: by kanga.kvack.org (Postfix)
	id F39DD6B05B2; Mon, 28 Dec 2026 06:23:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6EED6B05B0; Mon, 28 Dec 2026 06:23:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3DEE6B05B3; Mon, 28 Dec 2026 06:23:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AC8B36B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:23:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 37FD11C3EA7
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:41 +0000 (UTC)
X-FDA: 85593156642.14.CBCAB32
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7A54F40012
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bpy2x5p/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798457019;
	b=cFRohulcoBiX+CBYZineZZ4dtS7DBIfLgCjmPSxj3SzUca2pewpWP+rzkvjgXnW9jX9Kx0
	jQTbQPots7cFJAnNKOIus5ZytyFN4oD6nXCLJDsozToo6pFoKmljiyHL98RalVLnTXwcOk
	ZQT31g9B7diP9GJtvDLEa3dxzg38D5c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798457019;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r351tfy28a9pLlilYTC/h81MrK683qXWRgi+tetVZ2o=;
	b=Q0DreSwADboEObPChg+Mmd58V3918H+fjZoD82Vb3zLJ2+f9hmKt+TzHm29VkMCe+VIZ51
	cjWf1GWX/ebrjUd/+bEFKyvVuz7WDbs3OzG3bsDajIR2mezXSOyC3aUoLFipoi6tdzAncv
	aw/o2rfvGNqAcT0S0PT4xSLmdsnG48o=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bpy2x5p/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDE0741788;
	Mon, 28 Dec 2026 11:23:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF6C1F000D9;
	Mon, 28 Dec 2026 11:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457017;
	bh=r351tfy28a9pLlilYTC/h81MrK683qXWRgi+tetVZ2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpy2x5p/sMt2Dyy0qp9hAkVUQnG6+K2AT5TyZ6P9kHyynLotWKDxHYMa6giRvItQy
	 AAnWdgSnpngFDswJ03fN2KcA+Tffzd1he46f0wR1z4ydG6Tm/Su9gISYs0ahZn4621
	 3N8xi9WPTQRIYd9wrJAVpoYn2OayWJkDrP02WCha1tZGL6X5Bs7LMl8py0rdIOqn0G
	 o5ML5E43V768I/1skr8NHid249NLCXOirybrKaBlMsSt9qGn98/nv/v5IjaKh+37eZ
	 QX2IBVj0xKR4BCVOJnB75G7WGDZhJhQBuPaft9672MCypeQHrcEniOFoH/QiyZwYw6
	 VerHddbhriE1A==
Message-ID: <sashiko-outbox-290297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/10] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:23:36 +0000
X-Rspamd-Queue-Id: 7A54F40012
X-Stat-Signature: q3q6kbf33ppwp3cq9gfep6peieim1k1c
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798457019-572313
X-HE-Meta: U2FsdGVkX1//UHNV42ZGnb6ieN5B8X95v/INtpwIBgx4FrbmKyDjUPL+pKZsBwVIGNssEcbDIJcWbNymdNriMKDuIPmw3Q94bY3Hb/SlqjjQ5Z3SGTCzaOmDw1hYGQy1uldZzZDDK1XSvCJtoPsOaOhnlxm+jkbnw7tFt4XEGbmPi0uvGnyGp4AYpM6ZAN1VDvDfHWBBjMPRopBGIyRGIlHe9nkkHTMZWELS+dRf7ALAmVgvsyESZ4WFWC7ySkZEn3VMtVDDHrhuiEgjGwjFziL8whu8ofR5gVkzX4HQpxwhqkjmgYW8xKjUu4ErwJrv9CiUZZxESs9f9pKiE07byBmgU8oON5DW8Wj8e8DNrWDQ9Wd5Nvd2NlYD+HUU0YJpd7OUAGgVRS7wbncMTmi/3yBDWec+UldQYFKF/nIZ8tXv9oosBQXw0fCo0tAbaTRWLt9J+PhTNi5PxT+7IIOhHNiBCaXBJ4RTqSEju2F0iL82n2yTrPzPJcmv2fuctXrexTzH3AZPhZYV2Jap48CzPd8Xzkr561tj3zIyyDDRUZaIvlBAOW4jVmPFVCJcyLIVjkfRsVjj4OOCCO8EgBoYclHC8F/BjaspLYLZNYcnduvUl3mBUqFEJKp2oFvRHfFtw+Kb43Iirba4ibZyh+i83spqk/mUu/Bub7ZzIBijoviKfSs6cilaBBQIVuV4EWxW+jOqJnF/wgoc/TjX2rf+SFtLZC7cbi4Muu2Q96EBNryydbr4vEDyuCDlyaI+bFrvoPMmT+5oOTyYoiJKfxldJFbPyDo5NOPNVL4rqH0bUm5IKA6vsdyQdNx1qAMiz30zra8JJMjCfnEKUbrczjMhX/OH0HxW5HysCpURRQgGkT+y+nWslowFirOAPuLJi20F54CdGLw1HMq6S6QICOpSqTPaDHaVLyWAjxW7FMAEA/hozRjGbsMCcD3Y0Y8sYIFVejBSTxvR6EYd1+F2xH4
 8V6b5fyT
 wbRdVJ5ydXF/0LjYKlL3Fe8F4InL802YJQzzi3403LVCNjbxb3BT24j4BgNGoYZqw8JFToSm59uSMpt4DqunO5bDVsUL49rQ6RTjtriKV4UUWJ+HlyUGRO447mPA5QROSSDvwKCZA2y83HDxOFnXIjdJHIa/MHdj3tXvVKFafQ+Rx/EDZ7xzxo8VNETVThmEmV+JMXsz5t0jJx0Y5nzzv9Gsp/gnjHY0yJlQBIebEBorm8ggwseQ8mbjM9XhQ/6tFT8waTFIOubzkYB2Wi74AWFCjcGt97b/dWYb0aHlButjxk0uSrDj86RVauqaIiQYdSxM5Gn7dfFgVU3DDJ9YdrSRuRNZvH9uR3iJz3JciuInYgLPhftlU0T5xA7P0TbW+THydfjSKnKZU1DN7RlQo7K+WGqaNuBKKYUourn3okKG1eKZwXPtkgEYXv+zbsAjuRxBPRTCKxYmVGsCr48uGozh0k77PXjjkaCVHz84SH8S1xG1wb5NTKUjQze5loXw/g4NU0Kd/ZTXJAr2CCtNswQodoLMUwp2KnixX6zlWO0gQCDs6ORRZ2jrLhUSGtEmOdvP5eeg+UNBm58AexYbRn7oxM7KN7qfhawRE0Z2C5yNFa6lmEeJwavO3XljkjKrjFf8oaxWrppUl1mMGrEIJeDCnfjlx7IkXj8v1kYtBjs4Q7S3EqEEukKFlvzAZ2A5sJXHmvhGjmKpZwmAYKMeidKr+XS8U2NShHWDM4DiwfHrC5ioQBRCg5osKTANjCdqaNmaEfGqx+DYnrpFqEb/6LPkQxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: zswap: zswap_compress() still calls folio_nid() per page
- [Low] mm: zswap: batch slab helpers loop instead of using bulk APIs
--

commit cc3afb35728507494302f51c5c7ba515c276e978
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This commit replaces zswap_store_page() with zswap_store_pages() to store
large folios in batches of up to 4 pages at a time, hoisting the folio nid
lookup into zswap_store().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 8b1ec698b894a..bea3775e2489e 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> +static inline void zswap_entries_cache_free_batch(struct zswap_entry **e=
ntries, u8 nr_entries)
> +{
> +	u8 i;
> +
> +	for (i =3D 0; i < nr_entries; ++i)
> +		kmem_cache_free(zswap_entry_cache, entries[i]);
>  }
> =20
> -static void zswap_entry_cache_free(struct zswap_entry *entry)
> +static bool zswap_entries_cache_alloc_batch(struct zswap_entry *entries[=
], u8 nr_pages)
>  {
> -	kmem_cache_free(zswap_entry_cache, entry);
> +	u8 i;
> +
> +	for (i =3D 0; i < nr_pages; ++i) {
> +		entries[i] =3D kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
> +
> +		if (unlikely(!entries[i])) {
> +			zswap_reject_kmemcache_fail++;
> +			zswap_entries_cache_free_batch(entries, i);
> +			return false;
> +		}
> +	}
> +
> +	for (i =3D 0; i < nr_pages; ++i)
> +		zs_handle_init(&entries[i]->handle);
> +
> +	return true;
>  }

[Severity: Low]
Can these batch helpers reuse kmem_cache_alloc_bulk() and
kmem_cache_free_bulk() instead of looping over single-object calls?

zswap_store() runs in sleepable context with interrupts enabled, which
satisfies the slab bulk API preconditions.  Using kmem_cache_alloc_bulk()
and kmem_cache_free_bulk() drops the manual rollback and amortizes slab
hooks and per-cpu sheaf locking across multi-page batches.

[ ... ]

> +		entries[i]->nid =3D nid;
> +		INIT_LIST_HEAD(&entries[i]->lru);
> +	}
> =20
> -		WARN_ONCE(err !=3D -ENOMEM, "unexpected xarray error: %d\n", err);
> -		zswap_reject_alloc_fail++;
> -		goto store_failed;
> +	for (i =3D 0; i < nr_pages; ++i) {
> +		if (!zswap_compress(folio, start + i, entries[i], pool))
> +			goto store_pages_failed;
>  	}

[Severity: Low]
Should zswap_compress() reuse entry->nid instead of calling
folio_nid(folio) on every page?

The commit message states that the folio nid is obtained once per batch
store, and zswap_store_pages() already sets entries[i]->nid from the
hoisted nid before calling zswap_compress().  However, zswap_compress()
still calls folio_nid(folio) per page:

mm/zswap.c:zswap_compress() {
    ...
	alloc_ret =3D zs_store(pool->zs_pool, &entry->handle, dst, dlen, gfp,
			     folio_nid(folio));
    ...
}

Passing entry->nid to zs_store() avoids redundant per-page folio_nid()
lookups (an out-of-line memdesc_nid() call when the node id is not in
page flags) and matches the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D3

