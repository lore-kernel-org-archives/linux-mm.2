Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E69A8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 06:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4rFGx2u
Received: by kanga.kvack.org (Postfix)
	id E51D86B05B1; Wed, 30 Dec 2026 01:02:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E03756B05B2; Wed, 30 Dec 2026 01:02:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C57046B05B3; Wed, 30 Dec 2026 01:02:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 57E6E6B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:02:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C3273140AC6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:02:00 +0000 (UTC)
X-FDA: 85599603600.16.271FE8E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 193A21A0012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:01:58 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4rFGx2u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798610519;
	b=yPtZrw5UAG0CgCN8gxz133mdFrCeNH2kwM2Es4grtqCFx805HpjJeFOGTtGzKMt0IH6EiO
	Xe4jcrXggqmmjLtOLyZARSsfraTz273/2HL+sYTSHyfNH2x0hpMgkrN9KrRSy8uwWqiprE
	c+D2bOXtwdAhee3YmrlhmulKavUIb8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798610519;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bjE5zUgVmWk1ro7UomvJs88HzzETThCQNENk95MXDOw=;
	b=cP36dgS3UtAjBzNPbgBHgENpn5TQ8KSspMAwi60gvQvqblzLuN5FUo8hCZcBmJP8KY5kPJ
	OexuDM5ZUdyppmLhWHoddckUED/GFONPmzmbnBowg6hkui0xRZBxyRMVivafngE1u7hzoT
	XVGZF/TLihPApOkROFAFGtpDlu/Eg68=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4rFGx2u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 672BE43A5A;
	Wed, 30 Dec 2026 06:01:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9CB1F000D9;
	Wed, 30 Dec 2026 06:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610518;
	bh=bjE5zUgVmWk1ro7UomvJs88HzzETThCQNENk95MXDOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4rFGx2uDZ/rU+CGXWpIJjMb98B/ucjLsnrIPEkTuL45abZ9j19lINoj9e2bnY5t3
	 VbbGku9lLOVk0j9S9r2z6puYWROhndvzpTaPGcbIhGrlz1R8WeEmrIjHIVJdIotd8a
	 X+EbQ7OFAxCq8SzbK+YnJlwLdWHSw3krq9eAXQ8lbVBb6MQh9L5XMJM4iYCqWROGGO
	 YoGJJZ0zFGt8nw3ZFkH9C+q6EKg1jx04H/hQWmlHOykOclW+b63xXG1XBEI5kXVLcI
	 iNc1TwAyX/qvCfVXtnlCHLG4gqhOqPUtJ9Mreg6YMpGAR6zPn5SX11eyizkgPKcOF5
	 lPZPadkdba4sQ==
Message-ID: <sashiko-outbox-292334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [patch v5 2/2] mm: slab_bench: add synthetic benchmark for the
 slab allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Rientjes" <rientjes@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <christoph.lameter@sifive.com>, "Sarthak Sharma" <sarthak.sharma@arm.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261229060111.4114083-3-rientjes@google.com>
References: <20261229060111.4114083-1-rientjes@google.com>
 <20261229060111.4114083-3-rientjes@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:01:57 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: k3qcej169s7idim6bna6efjwe1wuhfse
X-Rspamd-Queue-Id: 193A21A0012
X-HE-Tag: 1798610518-935747
X-HE-Meta: U2FsdGVkX1+VH/ZKcjBbpl2kB9ZD/3TIMQB7XdwO5xgdn7mbbT01seyBi/bFVMRLUDXJpdqbxmtZO1U0+zvuReGyuskjp/gKkvL+8O/mryxI2ezyry5+sd1kfP7DPXfscouFuHdkDuZnuh/mhKVsRLZAnB5W9tJBEaj3WOzVzVT2FrMn3M8jUcFGiTdERvwVctLUml8i6WNJwssaDU1gD7NFcGyvkYMsVxy1si9Hwy6F/0xydLhG8APXuTRfghe3nNYXk+fNkG6tTgZpevOUSsXqUjZ8RGr4IWxWQusVs2fAKrCc+n2ETKNYhEArUKkG2K0xuEa0T0yiZBD03M2Q4K4qmADer0GiYPlEJ8C5xcDVEBYbFfuGO1kdV6yOS/XZVdfczY+p/E+gTHmCC5yWTl60MhtS4syWbKpGIdmb6zaYWB577jtSz3SpiaN15NZsP8Rv71B9w8AaqTUdynfRXdDqlexCBteIZWVPuujaatl69FfZg9L4U+FhL8zmTzbCgRCo/h/vQbEEgeuwqmaNXMpEieUczx4+ixyOCZx+Clyt0B6Nj4dLZ5CE4e0LwXPIfbYN/nOE9sCwIv2LoaweEzRD+oXAaZwUYXJA9fCCNRPus7xkTAa1P8W4Tmh6KOtFbPZPQq+hnkE1R0IGSDJDpWK3XduvOMxHGdY9mgPQ0GaqsBYNQxVOMWO3Uz9MUDHqIxoku8HXH6HKZ6NMsaRaHPnZXtf0kvFIFsnx691jsnESAN63M2PJXeAH5gYdUvggr+s9Rsc0KsH+vhhjn80X8LQdmNXyUxOBlGe5x5e4JPx/5KAweL2GFxUSNfBBkQwIpDpUdqTSkRVtQk4LvYR+26UeESYVEQi5sFp2sKv4SGQ9LWS9WpRv9kicI1hlg+2y7FgcZh3Mp0keXzeltGw3wgy6jyIRQBxLz/SE19u7DsRXRxEhd9QCCsJ9vr5F3f1aBle+LunnJPizzEj87QY
 Oh+Eyfo0
 prd1bLlNwRrCo5lQbTMSBe2mRs78p88NlUfGvxRqyMY+F/O99ra5zhlE5Ep+z9ARpToUVqOgG2rdKN3ghRUV29Ia2k8FM1WzAP5C5y6qzE+vmaX+Ho/PEXQDxDGdZeXl5GcCxQUlMHQ6ntZVf64r0hgp4AIN40OAUGzQGKQovWBFx1JMo6deJKexJ1zgds/PmoQewbtEh7kN6wZrv4/wKwwmC54FyAFSCsHMZyb7IjT0HUbFmNXnnVVI0johj7sdAgK35b8aqqvhk1PXYt6UxIBclhu3iVrIzsFRt/STqX7Kd6rF3WigR20mSCzSG7o77WMXg89Vk2nppErSvbTS7IjJLm0G0Qkn40wSY0YKDQ1OOQLdK4b7B8a28RBfsPG/Ec+KxuZMiGdPKYUJpG2j8EJG46EmL8cMWF92dazGZTldMYvK9bQBWONn4jrgB4/Bz9qHGH8MSWRwFgT0RMILGXIAeASAPihIOJ7m3mFojQxrww4IvLDlGm/YRyMlA5Gaj2V/30QSN2KssMVVWvPtXGcDwT7VFZ+knSnK9Y69LC5bWZs+ZDxbKBX8wcbIP+c2/RVbt6SvjZDmzPSrQ+9VtQgoWhRNbZ9jaYi/siydFZa+CmhjqBrNx8YY8VgS6NIUM2/bMHE9XW+bJtwbg9Eb+cOmtV4aVmOERv1UqPhe1IP1KPHNwOZhyroOLWyOw9M3Gx7tT9Bkq+HnD5ZSXKd2Qr8EaaNr1aiWLtYtB3GVJn0Ydw2sFd5Y4CL7XmKe67fo8/k9byMmgKAeHdMXDFewOsHXGRgoig0UJJjy9mpwtKRywcRIkGM8/aw6wJeoo9JmKJvRbENMzCq7my9CELhEKyRJ02XiMt7ZQcMcbm/HEpxRVXkp01FQkYoBALw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: unbounded spin-wait without cond_resched() in
  alloc_n_free_consume()
- [Low] mm: costly contiguous kunit_kcalloc() in
  slab_test_kmalloc_then_kfree()
- [Low] mm: duplicate benchmark timing and kthread harness in
  slab_bench.c
--

commit 36ad6d75706cea703aab6ca50192717484f05a2e
Author: Christoph Lameter <christoph.lameter@sifive.com>

mm: slab_bench: add synthetic benchmark for the slab allocator

This commit adds a KUnit synthetic performance benchmark for kmalloc() and
kfree() covering single-threaded, concurrent all-CPU, remote free, and
1-producer N-consumer workloads.

> diff --git a/mm/tests/slab_bench.c b/mm/tests/slab_bench.c
> new file mode 100644
> index 0000000000000..033f78bc46e6c
> --- /dev/null
> +++ b/mm/tests/slab_bench.c

[ ... ]

> +#define BENCH_FMT_LEN 48
> +
> +struct bench_stat {
> +	cycles_t start_cycles;
> +	u64 start_ns;
> +	u64 cycles;
> +	u64 ns;
> +	u64 ops;
> +};

[Severity: Low]
Can the timing helpers and concurrent runner scaffolding be shared with
mm/tests/page_alloc_bench.c instead of duplicating them?

BENCH_FMT_LEN, struct bench_stat, and bench_*() are copied verbatim from
page_alloc_bench.c, and slab_thread_fn() / slab_run_concurrent() duplicate
its per-CPU kthread lifecycle and four-completion barrier.  A local header
under mm/tests/ would avoid maintaining two copies.

[ ... ]

> +static void slab_test_kmalloc_then_kfree(struct kunit *test)
> +{
> +	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
> +	struct bench_stat alloc, free;
> +	unsigned int nr, i;
> +	size_t size;
> +	void **objs;
> +
> +	objs =3D kunit_kcalloc(test, TEST_COUNT, sizeof(*objs), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, objs);

[Severity: Low]
Will kunit_kcalloc() here fail unnecessarily on fragmented systems?

With TEST_COUNT set to 10000, this requests 80,000 bytes (order 5 on 64-bit
4 KiB pages), exceeding PAGE_ALLOC_COSTLY_ORDER without a vmalloc fallback,
which will abort the test at KUNIT_ASSERT_NOT_NULL().  Using kvcalloc() and
kvfree(), as slab_run_concurrent() already does for t->objs, avoids this.

[ ... ]

> +static void alloc_n_free_consume(struct slab_thread *t)
> +{
> +	struct slab_ctx *ctx =3D t->ctx;
> +	bool *producer_done =3D &ctx->threads[ctx->single_cpu].producer_done;
> +	void **objs =3D t->objs;
> +	unsigned int nr;
> +	void *p;
> +
> +	bench_start(&t->free);
> +	for (nr =3D 0; nr < TEST_COUNT; nr++) {
> +		for (;;) {
> +			/*
> +			 * Check whether the producer is done before looking
> +			 * for the object so that no object is missed.
> +			 */
> +			bool done =3D smp_load_acquire(producer_done);
> +
> +			/* Pairs with smp_store_release() in the producer */
> +			p =3D smp_load_acquire(&objs[nr]);
> +			if (p)
> +				break;
> +			if (done)
> +				goto out;
> +			cpu_relax();
> +		}
> +
> +		kfree(p);
> +	}

[Severity: Medium]
Can this unbounded spin loop deadlock or trigger softlockups and RCU stalls
on non-preemptible kernels?

On CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels, the N - 1 bound
consumer kthreads spin without cond_resched(), blocking per-CPU kworkers,
watchdog threads, and RCU quiescent states.  Meanwhile alloc_n_free_produce=
()
allocates with TEST_GFP (including GFP_KERNEL) and can sleep in reclaim:

CPU0 (producer)                    CPU1 (consumer)
alloc_n_free_produce()             alloc_n_free_consume()
  kmalloc(size, TEST_GFP)            for (;;) {
    ...                                smp_load_acquire(&objs[nr])
    __lru_add_drain_all()              cpu_relax();  <-- spins forever
      queue_work_on(1, ...)          }
      flush_work(...)  <-- waits for CPU1 kworker

If the producer waits on a per-CPU workqueue item or an RCU grace period
that depends on a spinning consumer CPU, both sides deadlock permanently.
Adding cond_resched() after cpu_relax() prevents both the deadlock and
softlockup/RCU stall warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229060111.4114=
083-1-rientjes@google.com?part=3D2

