Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0571F606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFTbPUdI
Received: by kanga.kvack.org (Postfix)
	id C2C316B05B0; Tue,  8 Dec 2026 09:20:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDC696B05B1; Tue,  8 Dec 2026 09:20:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACC136B05B2; Tue,  8 Dec 2026 09:20:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 82CE06B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:20:10 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 91CFE1C4772
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:20:09 +0000 (UTC)
X-FDA: 85521025338.28.AC9387D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 61347180012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:20:07 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hFTbPUdI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796739607;
	b=GJZ0hMU8du8PVQbd9pw6PdW+N2qkQVci9NbkhKe1clsjkLkQyVjckZ9kfrydW3LQ+1ce8e
	OnGT1LjREm+/9APjOwwsfwUKARdK4PsXk1ugw2SbnrWQDRlztE0+p5uD9Y3oa04qX80UGX
	N8b3h6BUkcEzsn/AZXOPzkG3P8ZQTaM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796739607;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zmaGJ+4Z7l6DW+//6YOvxRiX/eelm0GhhHfSgn1n12I=;
	b=YfXIMcuURiU0ZoBfGKN5kPnp5aL4jQ4OKTQ3xQFPikEMKxf9R6sHUzHJ2jmOJg3cwH74jI
	7T2GH3yV3F4H7O220nO5glPnposKI4+MEPLOlax9pvY/DS/KZUT+AD+3T/wzkBDQjr1gnc
	MWN5W0kfDiCF9zjUjhXML15gjPz1BvY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hFTbPUdI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 774CE416C5;
	Tue,  8 Dec 2026 14:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634841F0092B;
	Tue,  8 Dec 2026 14:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739606;
	bh=zmaGJ+4Z7l6DW+//6YOvxRiX/eelm0GhhHfSgn1n12I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hFTbPUdIeYaorSiAouLDAU0XA+brl7ul2MvjhVmnHGqxGIf0XzhV2qOFBFPJPgKDd
	 OnOnFtF8HeDa5+aboPWm7N+HfPlZT6NwC0htPMhhcHrgXbOqIPRIL5q+iysE9GUbk1
	 NQKZDtibw+90up2FgRJehoT0Zg6laFiXgWlSNhoeB6mfp4CDE9mywwqISJp1MMYbWA
	 nYoxXUpn+/tktRqP4pGBBBelMaj+N02AMu7z2mprOwMNNrIVbW8KQeAf6TfG0Jhw7m
	 cHkgEHRoIOIgwRMxep8Zs3vdM2nKMIgOsPcPtHOtC9I4QGTL1eFjjKATi0NpRCtEDk
	 U91Ph66tn0/vQ==
Message-ID: <sashiko-outbox-256726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 RESEND 2/7] mm/page_counter: introduce per-CPU stock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Michal Hocko" <mhocko@kernel.org>,
 =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kuniyuki Iwashima" <kuniyu@google.com>, "Harry
 Yoo" <harry@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Maarten Lankhorst" <dev@lankhorst.se>, "Maxime
 Ripard" <mripard@kernel.org>, "Natalie Vock" <nat@pixelcluster.dev>, "Tejun
 Heo" <tj@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Balbir Singh" <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261207141943.3506310-3-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-3-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:20:05 +0000
X-Stat-Signature: qun5j1jtthbki7z1m1skh7ef6m3xf46c
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 61347180012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796739607-429023
X-HE-Meta: U2FsdGVkX1/5STAGkoAQAALuyuayT1rCRvC43Efb8pNz/Ngqql13lmBTLAN8bbt69UnoRyiDs5YtWHyVSUS6180UZDcpWohTNs2pH5zaxlNebTGL0MZo8KRmXKZKBbKIBESFabNrH6PpZuQM8TeKFDENCJGLTrUmF4oVlgTxSW4xOZpHGN6D9Inn0aL82zVoeSSlfJEEARojku8vsZtq146IBp2ymsfx0TOcFUd2dxiM9piTOfryr5NW++3+giSf/Rzyvj0EoMuvNJK9O2/JyBJP4rUi295dNJ5j1k/o70c4ICTfRyDYKxS2xJlmkyW/K7nZQ7MARb6FtCY89x61Vw4DQxJFqSI8WUpK1G/7qHlBFvFl0m+iZBq+TV2U86UdHoGskGJJMNaThI4UWY/dK5ze9VKjGCGvr+D8QagMg5elD/kDPNvvAL0ChbmjVfWxhjiFtMvXys6hN6NQJyAxGCB9h5NLo7fiLBrhbR4oSAswgIx47YQoaHDIiPyaJV+N/EGofoRLhQ4HJk4tLOAKIPhfWcQHFX9LqosOOnN8b6Q0Iy/cPKG4yEEamgN9dCT4PrYGca/7GGlAoIfButRg1My9zAJI1qF95QVPHMCNRJ9vE/2hXYlbJTHHIP38xy5kpw+Xr4x/x6vVKyfGLrUf4z8RRf9pFUN1lnTzNyLDMXNsQJ4zZ8J5dPIhtdo/RsbAb9XpbLJ4/mDoiosOt/CD92a0M1j8YraaZVBLHCc3NDZ+VZe9IydOPdz2I3jb24XSMNdHPvKbaAdm2IpWB1F1w8dO1Hat9AW6+fWmYgzGVBTdpiqTYO/5EiHBcwCu3mKwIWYPtmlTPYFtUvNrquPmrHvAzOzIE5VbkkMjug+o0DjUj8D7yJaNaDN8lLQoaQ/xxI0v/Lm+/fhsdfJ0aQIOfeNbEhyoK+cfmXnl5rsowHf9Vv4XvfJsvIJZg6xATwRcVD9lyt68LaaZ+Iz1amX
 bqClZrkO
 H9HI+qELBbz/+q3EULufG6OF7UgCQ6VMI6555E9jT3iZeYhxocYUum2uP9PsfluQqgFZQrQ1aPaGqWzBGt3XLeDKfiOkrTDpp+t/Ny1WLvtaKcK3JZdVaVLBbzaosC3KXDvaTDAh6+8ALWoz4pp6KwzRCMwO2PbprYLF34eHT/CAWO9RMT8/nNFl8Uk7LNOpPPq/bXAa/Czwkz8FYSATdDHZ9YZEObY1YnqnMDoLvV18QHl1Aih4DZK/bC7fYu0WoPBW05G+AK3bubQgOpholp5hoaZgnXnxtsEPZAhOAREjxCKuU9cIcqAatJSN34mGUgH2dAAgUxaVqu6jJCM9vK2+iZHX5iaDosZZVvARLboRalJoKkJfyw78ENqrA8WRL2SeaSHjF8nKr7Ig2159GsbfwYhA+uJBjpb4vInkMQkfrPHtZzgtDE49ibl8u4u4Un0kIG+5w8SO/cLfzuRF86BFvvW4n1Iu967IIWtX3GSyWEK+B9qeWWaZ+OTlmeKv3vyNNuFZ5Dqwn3SSDfQFT/N9LK1+O4bLHxPit5aXdd7uzyWA1J+46w1qaDfF+4dYgWOFSlAHG4gsm4coxwC8N74tmhYCHXf0TIJ32/4G/mFpVofqgFOXSuv6WkX6Rh8JjZX59JEpxN9RBsptT7sWuZjeAJk2zXZmmq/fUVpCT4kKelVE6GtDuQH/9otKkclUTrND2XNuiV0oxNFnkAy+MjOjb2OtZGrfYXDMvqsQyDIhRhjE45YYKWz9E7P6xDV35WIUWT8UIlZhUiqwfI8EWXNEoR0dcOeqoqIacnXlco5rgrmxrrW6C/fyyyhMmylU8+3I70JRTXTx9pSe/s/6RHuvFZgCvErTFFFUP33hpLEPiRmrNUpCB7QRAycU+v/VBpRLp0fFxNgSnTSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/page_counter: missing kernel-doc locking/lifetime contracts
  on stock APIs
--

commit 6277a475ca37aa0c4aa34f7a5b1c5a4ba25f5de5
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/page_counter: introduce per-CPU stock

This commit introduces a seven-slot per-CPU charge stock structure in the
page_counter layer along with drain, refill, and flush-check helpers
copied from memcg, without wiring them up yet.

> diff --git a/mm/page_counter.c b/mm/page_counter.c
> index 5293460831f80..70d76689e3212 100644
> --- a/mm/page_counter.c
> +++ b/mm/page_counter.c

[ ... ]

> @@ -192,6 +219,121 @@ bool page_counter_try_charge(struct page_counter *c=
ounter,
>  	return false;
>  }
> =20
> +void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < NR_PAGE_COUNTER_STOCK; i++)
> +		page_counter_drain_stock(stock, i);
> +}
> +
> +bool page_counter_stock_flush_required(struct page_counter_stock_pcp *st=
ock,
> +				       struct cgroup_subsys_state *root_css)
> +{
> +	struct cgroup_subsys_state *css;
> +	struct page_counter *counter;
> +	bool flush =3D false;
> +	int i;
> +
> +	rcu_read_lock();
> +	for (i =3D 0; i < NR_PAGE_COUNTER_STOCK; i++) {
> +		counter =3D READ_ONCE(stock->cached[i]);
> +		if (!counter)
> +			continue;
> +		css =3D READ_ONCE(counter->stock_css);
> +
> +		if (READ_ONCE(stock->nr_pages[i]) &&
> +		    cgroup_is_descendant(css->cgroup, root_css->cgroup)) {
> +			flush =3D true;
> +			break;
> +		}
> +	}
> +	rcu_read_unlock();
> +	return flush;
> +}
> +
> +/**
> + * page_counter_refill_stock - return pages to a counter's stock
> + * @counter: counter to return pages to
> + * @nr_pages: number of pages to return
> + *
> + * If the stock cannot accept the pages, uncharge them from the hierarch=
y.
> + */
> +void page_counter_refill_stock(struct page_counter *counter,
> +			       unsigned long nr_pages)

[Severity: Low]
Should these new public stock helpers and the stock/stock_css fields in
struct page_counter document their locking and lifetime contracts in
kernel-doc, matching the rest of mm/page_counter.c?

page_counter_drain_stock_fully() mutates stock->cached[] and
stock->nr_pages[] without locking, so callers must hold
local_lock(&stock->base->lock) on the local CPU or guarantee exclusive
access (for example, from a CPU-dead hotplug callback).

page_counter_stock_flush_required() scans a potentially remote CPU's stock
under rcu_read_lock(), which relies on cached page_counter objects and
their stock_css remaining RCU-safe to dereference after css_put().

Finally, whenever counter->stock is non-NULL, counter->stock_css must be
non-NULL, caller-pinned across page_counter_refill_stock(), and RCU-freed
with the counter.  Documenting these contracts helps prevent stock data
races or CSS use-after-free bugs in future controllers using these APIs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141943.3506=
310-1-joshua.hahnjy@gmail.com?part=3D2

