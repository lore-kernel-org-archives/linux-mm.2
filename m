Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E9BC606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 21:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7Ui5Fqp
Received: by kanga.kvack.org (Postfix)
	id 160316B00EF; Sat, 12 Dec 2026 16:54:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1113A6B05B1; Sat, 12 Dec 2026 16:54:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3FB36B05B2; Sat, 12 Dec 2026 16:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 822736B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:54:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 07CF8160D15
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:54:09 +0000 (UTC)
X-FDA: 85536684618.18.94BEEBA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 42ECA1C0004
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:54:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a7Ui5Fqp;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797112447;
	b=POa4iCxntSPuig6AzGQ4s1TpWGanpf9Aa4r4Eu8wOTpqdsorEB5ZSIiUmlm48e8WdUR6p9
	NFaotKCLtg6zBV55mKhjJAvZ3MZCDUKetxuyb/+UJwwTXf9+a0BihRBWdo3ZzKR4wOfxUj
	cfc/SK8UfdjiqhwfV2n9UQ/2Che+Q/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797112447;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fdpdfd4mbIdNvBjh0fPFVGuVJ+dWWtGezcqi892Frd8=;
	b=4JTvVzSo2WpcKxHQPQaf3R55gh+hA4azE51Qe1lJ7Mw3RE3mMGhS8iiYnO/rVioP0RXsnY
	RDs3Y8KNRPx/0voGrQ5k0H+bQD2osiJmanKshpjfVy/IAG0Ggma2C3dCQZft+uU5QLIFtc
	stHDleyY/pyKL3HeAT9+ElAkwG3DyTc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a7Ui5Fqp;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3389740111;
	Sat, 12 Dec 2026 21:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BFF21F00936;
	Sat, 12 Dec 2026 21:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112446;
	bh=fdpdfd4mbIdNvBjh0fPFVGuVJ+dWWtGezcqi892Frd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a7Ui5FqpoXk5OnPWEnsOtjrhMVCyOoMDLdWPCplVxPW9zrFLIMqK9ykWnjvkLYfyT
	 ke+YTtYAuc1pld//AJsPudDI0ylTQfg2RTd+YLUmLz7ybBvWDjSfrJGWProCfJ8o+0
	 vDYV3y6laqq6DUP1apYqKi+gOvQ0TJ/EX7KF/yP+OaQWvSqaFZDJGGBlOyoHDlsLDF
	 TeDlLg+JGMR/WGyyJpxEfDJO6p+pqZ6iccB6MsHGvU7T5/HxKjxjWBRDWtZTioGVxg
	 Sy/G5QavVenohfLidmcBJJqFr9OhQpVkvesiKZxbvMpGS4jR3xeDoD87TJ899m6Y+N
	 ECJzuBNnAXyhQ==
Message-ID: <sashiko-outbox-266058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [patch v3] mm: page_alloc_bench: add synthetic benchmark for
 the page allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Rientjes" <rientjes@google.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <cl@gentwo.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Sarthak
 Sharma" <sarthak.sharma@arm.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <f0b77945-c1d9-cdce-3c7b-0940a7432111@google.com>
References: <f0b77945-c1d9-cdce-3c7b-0940a7432111@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:54:05 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 42ECA1C0004
X-Rspam-User:
X-Stat-Signature: gfok1omfywa8k3ifsqgy96qfyth7m7tw
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797112447-794001
X-HE-Meta: U2FsdGVkX19vaYdV8Tb7wBg7/OL/P7taS9XnywrRmhaFuaqE3il/Qfln9zd7ODVbNc46YqeVu+AX6VkgZYgX7bd0HUNWi84hGhB/j0DYkJSET0LSK/wufxAhGPJs7wSK4h41GAo9Ui7/hScBeQejLEc1gAqQNoPV7Q4sEQ+R3vtEbuJp7WaU/yElMDZhv8DLVnsW9VbPkGGp9dJHME66DERSrmKRde9pJt3AYWFawhGc57HbrmLz9ZPd42CF+CwXaVPRoGVP8cnJmKFu11x2Ug7M2HOVWDL/1CmdxAnuCuvCTygmJKPMSVQhqGvdzzvy26o/+ZX11tuDDBE0Izpk3lCEzDMMK2EQvtdPagBVNil1CbkWZce6Pr87yqWZalnFaJJs1NCY7F/0BKP5nOXD2AeoQwbVWm/K78bbTFH58e7ezxW7nEmsAlXj5B08Tl2AVq2km0YO19NHPLTqNFSbjXaLOju6BEf59EoQqUg8IZYeOZ+0bgfujhiDeScaLG/RRtQiL/dG3Hyc3XPDdt6raxCWO5U5yAwUPzr9YE0r2IpRqHBEyAqJelBrMvSRBX4z7I34azbZo2R6PQXffjr4iNpOcN4z5Weabs5iiZik6gY+zZtLs5hZzYe+0L44snJHf3O9tbDXh9oGBcB8fU+uyddBtP+5LcVKo51p+wVydUiImz1Be8w+lD9Gnfl0spaS6q7SE46UaZs0G8s8ejJStXCi7fkQzNjDonl1bDD08ms8MAVgHz51cR8aWki1JQAQ/bU5M1SFhJU/skeBf9UCilLMVsdqCt/KIw/6QEZPPhFac5garPGex5LPy9/BHTHU86T4AeJwdpXCyW8vqvoAkrEaYNs3z0bJjt0sIV//CnGj2xAhZhk1zfWL1fblnIFGoiC2n+N5bwoKUVgYdgDDqnYQacHeQwOACPyHGuMbZbcF231hco/VRigFDVzymg4PUotUcwmku1UlkV3hjWm
 9wwP3CF2
 N2/1Cb78yq67Qg/R6lurpZaIJcDg4uQClUzEeEQubh60tpdmc+zKhvIPQuPx9/BcKp8PABRr905KfahTHLUbVXNkG+8WpUJizm11aGUOjL7NR/lDX1dRmWSqa0NsWpEhNNaxP53BzUS1HkfZ1McSs7LOGDCowpMiHpB9AvPpfELKE5Z20pw2nCQoK0TkD83yZmpjh8V3F2S/y4oCGlOaif6/4W6znWQ3oGybFZ9ajkdGSnHO8Q5vpernvkOZUCPWyflNrjoZxzuMWx6H2Mtct3EEZLD+KVqftpKmNqPZcrxnd9RKQ/ypbXprLSbzxEX+hvNlYsKZVsszdVz991zKrt9RT9+sQNaFHjwOphn/wED8ELx5kv/numuj7MZ1hIK6bMqIpc6FZSlzp2O+jAG1DDtqjKEmuPV4hyzk/kYDDQyJP5ZNIX9bPrrvpu+cqglXcIJ8dG3P41pGLaKDnDnlduxruhk10KV0/HvhcGt4/ntoDvv3Mf2Yep1XLVRnVTNH2a+CgVnXbrleDszm5WyLhhD5Xes1WfmAnKtMyyOM/qMWKLdDAIYYeT0AJwemWMUvVyupmbtbW+mJmSPDthYCjMQKQqv26eSLSFqUOsSGEWr2eGti8gKF7P/QJqTGAVCRFls1yUPKld7c8LvVVEa5i3WuFWZlUGo6Yh9ZuE/JS4MCTI0Dpw4/tAVabE6yENctaYLNb11HqkYZqIeHzF6v9NYh0xKDap3K6VaxOeR6WACbCpuL+poSVfkBr9erejNj9XxOJYqb3NVtgrQfKJSc5OTPnBtAx7C8G5w7Itc4gySazEUyvwL6YBPlDh41YhsDH1qEVfrRvkjfirgBE15mj3PLIPzgutnbxkHmiOjNgJWJ2XMdGuVTEllJ69frBE5t+jzlXPJ6fROCdpcR9wAKDPQx1SuFTYn60FbRN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: page_alloc_bench forced on under KUNIT_ALL_TESTS without
  KUNIT_CASE_SLOW
- [Low] mm: TOCTOU race on num_online_cpus() in
  page_alloc_test_remote_free()
- [Low] mm: cacheline false sharing in page_alloc_thread and
  page_alloc_ctx
- [Low] mm: contiguous kcalloc() for ctx.threads in
  page_alloc_run_concurrent()
--

commit 76c2865e95e443870580897bc5591d3dad8a8fea
Author: Christoph Lameter <cl@gentwo.org>

mm: page_alloc_bench: add synthetic benchmark for the page allocator

This commit adds a KUnit-based synthetic benchmark for measuring page
allocator allocation and free latencies across page orders, both
single-threaded and concurrently across online CPUs.

> diff --git a/mm/Kconfig b/mm/Kconfig
> index 18925ccb4adc4..c3ccc490baaba 100644
> --- a/mm/Kconfig
> +++ b/mm/Kconfig
> @@ -1494,6 +1494,18 @@ config VMSTAT_KUNIT_TEST
> =20
>  	  If unsure, say N.
> =20
> +config PAGE_ALLOC_BENCH
> +	tristate "KUnit test for the page allocator" if !KUNIT_ALL_TESTS
> +	depends on KUNIT
> +	default KUNIT_ALL_TESTS

[Severity: Medium]
Should PAGE_ALLOC_BENCH be opt-in rather than forced on under
KUNIT_ALL_TESTS?

With "if !KUNIT_ALL_TESTS" and "default KUNIT_ALL_TESTS", automated runs
such as kunit.py --alltests cannot disable this benchmark, and none of
the cases in page_alloc_test_cases[] use KUNIT_CASE_SLOW() so speed
filters cannot skip them either.

Unlike correctness tests or opt-in KUnit benchmarks such as
CRYPTO_LIB_BENCHMARK, page_alloc_test_alloc_then_free() holds up to
1000 simultaneous pages per order up to MAX_PAGE_ORDER (4 GB at order 10
on 4 KB pages), exhausting memory on default 1 GB kunit.py VMs.

Because __alloc_pages_slowpath() only strips __GFP_DIRECT_RECLAIM under
__GFP_NORETRY above PAGE_ALLOC_COSTLY_ORDER, orders 0..3 still trigger
direct reclaim and compaction across all CPUs.  Making PAGE_ALLOC_BENCH
opt-in or using KUNIT_CASE_SLOW() would keep automated KUnit runs fast.

> diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
> new file mode 100644
> index 0000000000000..b2f17e9db6b53
> --- /dev/null
> +++ b/mm/tests/page_alloc_bench.c
> @@ -0,0 +1,481 @@

[ ... ]

> +struct page_alloc_thread {
> +	struct page_alloc_ctx *ctx;
> +	struct task_struct *task;
> +	unsigned int cpu;
> +	struct page **pages;
> +	struct bench_stat alloc;
> +	struct bench_stat free;
> +};
> +
> +struct page_alloc_ctx {
> +	struct page_alloc_thread *threads;	/* indexed by CPU */
> +	void (*phase1)(struct page_alloc_thread *t);
> +	void (*phase2)(struct page_alloc_thread *t);
> +	unsigned int order;
> +	unsigned int free_cpu;	/* CPU doing the frees for remote free */
> +	struct completion ready;
> +	struct completion start1;
> +	struct completion done1;
> +	struct completion start2;
> +};

[Severity: Low]
Can cacheline false sharing in page_alloc_thread and page_alloc_ctx skew
the concurrent benchmark numbers?

struct page_alloc_thread is 112 bytes on 64-bit, so adjacent entries in
ctx.threads[] share cachelines between one CPU's written bench_stat
fields and the next CPU's ctx and pages pointers.  In page_alloc_ctx,
order shares a 64-byte cacheline with start1.wait.lock.

Because the timed loops reload t->ctx->order and t->pages across
alloc_pages() and __free_pages(), waking or finishing threads dirty
those cachelines during measurement.

Marking page_alloc_thread with ____cacheline_aligned_in_smp, separating
the completions in page_alloc_ctx, and caching order and pages in locals
before bench_start() would avoid contaminating the timings.

[ ... ]

> +	ctx.threads =3D kcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
> +	if (!ctx.threads)
> +		return -ENOMEM;

[Severity: Low]
Can kcalloc() for ctx.threads fail or stall on large-CPU systems?

At 112 bytes per entry, ctx.threads exceeds PAGE_ALLOC_COSTLY_ORDER on
4 KB page kernels once nr_cpu_ids >=3D 293.  After earlier orders fragment
memory, this can trigger compaction stalls or -ENOMEM assertion failures.

Since ctx.threads has no contiguity requirement and t->pages right below
already uses kvcalloc_node(), using kvcalloc() and kvfree() here would
avoid the high-order contiguous allocation.

[ ... ]

> +	if (num_online_cpus() < 2)
> +		kunit_skip(test, "remote free requires at least 2 online CPUs");
> +
> +	for (order =3D 0; order <=3D CONCURRENT_MAX_ORDER; order++) {
> +		cpus =3D page_alloc_run_concurrent(remote_free_phase1,
> +						 remote_free_phase2,
> +						 order, &alloc, &free);
> +		KUNIT_ASSERT_GT(test, cpus, 0);
> +
> +		if (!alloc.ops) {
> +			kunit_info(test, "order %u: unable to allocate pages\n", order);
> +			continue;
> +		}

[Severity: Low]
Can concurrent CPU offlining cause page_alloc_test_remote_free() to log
a false allocation failure instead of skipping?

num_online_cpus() is checked unlocked before the loop, while each call to
page_alloc_run_concurrent() takes cpus_read_lock() independently:

CPU0                                CPU1
page_alloc_test_remote_free()
  num_online_cpus() < 2  (false)
                                    cpu_down()  (1 CPU remains)
  page_alloc_run_concurrent()
    cpus_read_lock()
    remote_free_phase1()
      t->cpu =3D=3D free_cpu -> return
    return 1
  KUNIT_ASSERT_GT(test, 1, 0)
  !alloc.ops  <-- logs "unable to allocate pages"

When only one CPU is online, remote_free_phase1() skips allocation on
ctx->free_cpu, leaving alloc.ops =3D=3D 0 and reporting a passing test with
zero remote frees.  Checking cpus < 2 after page_alloc_run_concurrent()
and calling kunit_skip() closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/f0b77945-c1d9-cdce-=
3c7b-0940a7432111@google.com?part=3D1

