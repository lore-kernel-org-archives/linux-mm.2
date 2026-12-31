Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FCEF606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZCEIvrP
Received: by kanga.kvack.org (Postfix)
	id D8C1B6B05B3; Thu, 31 Dec 2026 14:17:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEFD96B05B4; Thu, 31 Dec 2026 14:17:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDC8E6B05B5; Thu, 31 Dec 2026 14:17:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 49FD96B05B3
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:17:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 35C91C0366
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:17:06 +0000 (UTC)
X-FDA: 85605236052.02.0AEAD7F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 80FAB80006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:17:04 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MZCEIvrP;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798744624;
	b=ULjd3qV4FhujXNFFQkE6HovBtchGL+cqFcjtMEhMi3pSLuhDCRn3FUMeaKm7p+JBoB5Gik
	UAaOdyGvabTSh9Pnnb9cXELtoAoin8RWXzmaxjhgZdm+uwxTzlUnMQX0cVZ+9GLzBHXlhL
	Rcq8J003+a7hoXmiaBOPl81qDyEiqlA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798744624;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rYQghVGeeooUBc+CJJmHXxRKxrawFgBNMF7IkvUSWHU=;
	b=cnGe29nlbgon6G13jBxYGu8ZdqD04K1grGvfvn8sUjtORFWySYgHJ3UySmUpufmnXeGjwN
	3ZghFwo769zz+bvcgL776E5l+i33XAlcg6FqedWBpkgTvULmw8v3N9CfOzWy5jLoP7FP6W
	3aE0Kke/83TdmakvYPX0Fbsefx4G+KU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MZCEIvrP;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F06A860627;
	Thu, 31 Dec 2026 19:17:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FF31F000C4;
	Thu, 31 Dec 2026 19:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744623;
	bh=rYQghVGeeooUBc+CJJmHXxRKxrawFgBNMF7IkvUSWHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZCEIvrP2hJoofHJmfWNnenZ+zcQcRXKSOtRlSXoxCB5k7zTP95Wi8AymFMj6Yz6i
	 zHU1FUARABZ+zxI8iBrI7eDx0VezjAYjeeMJVrhX0drdUm/wSj0foRarLxNwX1gZKE
	 NuAoTsU8OGLErOIRBC2nWDIr9cqhQmr3L7PmmL1QJ9W8FNLUM+IswJH6MAj28ZBzyh
	 GUGBQtux0GM1dI32L1H30paP95iqb8cPsj8SojugrhKM4RlYpV8txu0z4D+gQOt2bI
	 3z4BYZTTWkdBIpORzWajCx5dkLV0VqNCXNaLk6q3IHyCd7RKWDssIzj26evbo1YsuX
	 HSEByEeZ+rtug==
Message-ID: <sashiko-outbox-294176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [patch v6 1/2] mm: page_alloc_bench: add synthetic benchmark
 for the page allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Rientjes" <rientjes@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <christoph.lameter@sifive.com>, "Sarthak Sharma" <sarthak.sharma@arm.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261230191633.796421-2-rientjes@google.com>
References: <20261230191633.796421-1-rientjes@google.com>
 <20261230191633.796421-2-rientjes@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 19:17:02 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 80FAB80006
X-Rspam-User:
X-Stat-Signature: 3zejwumbgk5hqx43wq7je1nsgpugc76e
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798744624-928276
X-HE-Meta: U2FsdGVkX184aWXAt/LEg729kaIT/ITGmXemC8jOG2rDjL75HsZ71I2zNcrZUsfy+U9Bx3irWX8NrfgM7q11yv/Ubj5EZ3nPaPMuQQhCxcJUlsQPaQicNdNfyqCgZNIXqynWmefWRBuHzaOAHYNGurv9h/kjVnXnO1eJZRzD7jApRQDWtbBubCuqkdLZZWJlaMxtA3ErJLObsxVD9nHo3ORVwN88HjdVDISVoqEUESxhaW48qiwjdEt52QL4uUtvUMzAPPAmTs+QJQVXzS39Lqqa3oMZHvv+rEOX3eSvCN3EPNtZiF2AfjrGC31oCK7FHlgXPTOdrzffrur/TnTZoqESDpDFJhS3QHWM1vQDTfy448BaT7+mnZmtrvV96tFee86e7Qx3mcgXOi1XG2yueUcs3AeCL0ICwQKI6HKtKm5McE/+/9gknBuTJXO4tnEb0YQ5xTwIalqcCrFqs72UAWO5HsD88kYO6IKxY6eOwBkNb/IwUSza0pPozQesNLXy6Kd+11/D3AQ+Ys8vLmuVpM8eLhh6AQWhJy5UuiRl7SXTdotv1G4gWuDJoyD+X8Ur8Njj012cfGKMc2ZwekTEmW8phM9pIELqxZw9E/rICqpubyxIUz5xLLxIUKn7YwLfBFXRz9NeRZU3wDjhyYjLhemxxuyocWMgmHe8L6ECJVrGfls1v8sTwcbhvlFAiHgyuGcxnJ1dA+oKMPmW3NDAW28K1t4FXXNgUkXfeDvTyqUpk2NTM/akDC2KQZriEOdY9ChiSZx+2uF4Oj48Ol4qRefyXCr5k47F9S/8Bcs76LZR8oqN6KnpKtNWVCEtULEm7ZS5cckWAx98KfZJCEjQtbRi6FtaRyR+sSvvLFE1FsKhWlS3yqnbNnzBbqtHM4YPZavRoUwNwapWAhbpUOyt2zhuFDORuX5SjpfPGezvybV6qyKTAXYfFkJofmy3NLKyanqxwVCLMrPnHwRq+ml
 VrE3qwml
 uSDqRexnEtdj0Zh5OBLKE1CiYXHlqY0G8K2kSOLYtnop4b7RtfT9+hmzglgb04Y/ZmpFaRbo+8iXoLBs+PEueeXq+5bus5jWDXvfr9Wl3BwWBn/zaliwp908VmRpzUBjPp2TEB9+rvJg/r6VqNPH30kykviZmKdd4SKqtuCRXaZ1ti+1QRUPLNO2xQK0+SvZVreBfkZ6AR6qzJdluLvU2+FoN9a97adQK8jc5qZpawQcMGbxmo95rzGuBoRGu9V2EfSkm6TjEnL43/DWdAOmUOgJYcJ8vcwcYnP7572bFf6HWPDFLmez2L8NnzMpJOC5Og/F6qua3De2QvXrB9xV1KTArzC+RY92R2L6WItAQzSnF7nv70IfTl/+da+x01fWYJ41eyRFRUWEzX7onry0OFZJd9V1NcNbz14MII1Lp4cb4WXn2B2vqn8u11VW7eXaiIaFMGLTADfugA6dILvD1Sa77SSU8l1sFchPHSElyCWADrVnOIStGN6iq8jn1siA/+WQ7KSoj2tSEghfaLGUVkY4E/u/XcLaeuvp+m4ydiMWNKTh9I5LStNll8CSLk0I/osX3aXMSWdJlht+ChJH+QXyeETSyX/jpf7g/sfdcpsk7wDAR25h9B4c8c4e3xFV11RtM7S7xwaKTWkxDsWGaj8Rk1DjpSb7d6FL2OCJ23IPeihT7xbnyyegZOS9FIfwSjSlE1jgvgYxOQP/IOG8QvyOwPuPf8v8WmTqiPIiW3saeQ1s/Z3j9N+GeY8A2/ZqC5fs3ddq9edhdjvLJh+/m4dq4Gxn9Hor83+N3LMmK4+yKVw3btUZ5ApL3bZ/MdwK82xbVgo/zBoc2sbMRb37ynPgtEJzr6gSSyEdAqVWoIMeI7UNdMgLO//N85Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: remote_free_phase2() frees O(nr_cpus) pages without
  cond_resched()
- [Low] mm: bench_run_concurrent() wakeup serialization skews concurrent
  phase timing
--

commit 40b01ba4480fb4c67dc9c7c110789ac6a91d1bc2
Author: Christoph Lameter <christoph.lameter@sifive.com>

mm: page_alloc_bench: add synthetic benchmark for the page allocator

This commit adds a KUnit synthetic performance benchmark for the page
allocator covering single-threaded, concurrent all-CPU, and remote-free
allocation and freeing across page orders, along with shared timing and
multi-CPU harness helpers in mm/tests/bench.h.

> diff --git a/mm/tests/bench.h b/mm/tests/bench.h
> new file mode 100644
> index 0000000000000..b74f969fb97dc
> --- /dev/null
> +++ b/mm/tests/bench.h
> @@ -0,0 +1,239 @@

[ ... ]

> +struct bench_ctx {
> +	struct bench_thread *threads;	/* indexed by CPU */
> +	void (*phase1)(struct bench_thread *t);
> +	void (*phase2)(struct bench_thread *t);
> +	unsigned long arg;		/* benchmark parameter, e.g. the size */
> +	unsigned int nr_objs;
> +	unsigned int single_cpu;	/* CPU with a special role, if any */
> +	struct completion ready;
> +	struct completion start1;
> +	struct completion done1;
> +	struct completion start2;
> +	struct completion done2;
> +};

[ ... ]

> +	/* Wait until all threads are running */
> +	for (i =3D 0; i < nr_threads; i++)
> +		wait_for_completion(&ctx.ready);
> +	complete_all(&ctx.start1);
> +
> +	/* Wait until all threads have completed phase 1 */
> +	for (i =3D 0; i < nr_threads; i++)
> +		wait_for_completion(&ctx.done1);
> +	complete_all(&ctx.start2);

[Severity: Low]
Can using complete_all() alone as the phase start barrier skew concurrent
phase timing on large SMP systems?

complete_all() holds x->wait.lock with IRQs disabled while waking every
online CPU sequentially, and each woken thread re-acquires x->wait.lock
serially in do_wait_for_common() before running ctx->phase1(t).

On a 128-to-512-CPU machine, this creates an IRQ-off latency spike and
hundreds of microseconds to over a millisecond of start-time skew.  Early
CPUs can finish a short phase like order-0 allocation before late CPUs
start, under-measuring all-CPU contention.

struct bench_ctx also packs its completion fields consecutively without
cacheline padding, so start1/done1 and start2/done2 share cachelines and
bounce while early finishers call complete(&ctx->done1) against late waiters
on ctx.start1.wait.lock.

Adding a post-wakeup atomic rendezvous barrier and padding the completions
to separate cachelines would avoid the skew.

> diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
> new file mode 100644
> index 0000000000000..d184eb59dc675
> --- /dev/null
> +++ b/mm/tests/page_alloc_bench.c
> @@ -0,0 +1,310 @@

[ ... ]

> +static void remote_free_phase2(struct bench_thread *t)
> +{
> +	struct bench_ctx *ctx =3D t->ctx;
> +	struct bench_thread *threads =3D ctx->threads;
> +	unsigned int order =3D ctx->arg;
> +	unsigned int nr =3D 0;
> +	unsigned int cpu, i;
> +
> +	/* All frees are completed on a single CPU */
> +	if (t->cpu !=3D ctx->single_cpu)
> +		return;
> +
> +	bench_start(&t->free);
> +	for_each_online_cpu(cpu) {
> +		void **pages =3D threads[cpu].objs;
> +		unsigned int ops =3D threads[cpu].alloc.ops;
> +
> +		for (i =3D 0; i < ops; i++)
> +			__free_pages(pages[i], order);
> +		nr +=3D ops;
> +	}
> +	bench_stop(&t->free, nr);
> +}

[Severity: Medium]
Can this loop trigger soft lockup or RCU CPU stall warnings on large SMP
systems?

In remote_free_phase2(), a single bound CPU frees up to
(num_online_cpus() - 1) * TEST_COUNT compound pages without yielding.
__free_pages() never calls cond_resched(), and at order 5 it bypasses PCP,
takes zone->lock, and prepares all 32 subpages.

On a non-preemptible kernel (CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTAR=
Y)
with 256 online CPUs and init_on_free=3D1, freeing ~31 GiB of order-5 pages=
 on
one CPU while bench_run_concurrent() holds cpus_read_lock() can trip the
soft lockup watchdog or RCU stall detector.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230191633.7964=
21-1-rientjes@google.com?part=3D1

