Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC5E0606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvX577IO
Received: by kanga.kvack.org (Postfix)
	id E00E86B05B2; Thu, 31 Dec 2026 14:17:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB1346B05B3; Thu, 31 Dec 2026 14:17:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC8AE6B05B4; Thu, 31 Dec 2026 14:17:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EB0C6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:17:07 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 196A28032C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:17:07 +0000 (UTC)
X-FDA: 85605236094.28.2E96C51
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 67595A000B
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SvX577IO;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798744625;
	b=IJeUqDaW2UR31MCJj+Adn+YT1BALb9kjN3OzvdmanioUCxGrMlPbcghUMHtUz3Z/WWYJab
	jM/w/9IXA2TPpk4S0XYfFCHCkOKoOQpdT4Wbym4eTSJOxaqVqVerbRGwMlgncDBI8k5gkN
	9HMDNZK30TCvAtZU5s3BpDR0h7u1UFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798744625;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IwVnCCjLcC5Zzz5fS4agYxL8nXB8rct9enxEdR0Cq9E=;
	b=MtkEIvFYG19rsgann0G4vcTeNY0ojVrG4NCKxMXo4T0s/55D2qX88tl66Ore0OeKj96X9s
	hBwQUIJPjs4YHerI8bmzMOQLdb4sS8c8UGJlA/voDnbeYZncyqdhzjMiEWwauIJeRkyIHl
	oIY2uAlpVPRQ2sSBeeBfEJoqH74mGG0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SvX577IO;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 117AF60E07;
	Thu, 31 Dec 2026 19:17:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FAF1F000CA;
	Thu, 31 Dec 2026 19:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744624;
	bh=IwVnCCjLcC5Zzz5fS4agYxL8nXB8rct9enxEdR0Cq9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvX577IOxiuB1YwqivWWxHb2/B1vxHk7s+mswYynAIqIOG1KzLivwyDN40jsCa94e
	 ahlaVxtOSPanH8S7qvHep1d7OmDib5emqixtANrgd7G1PihEcJBSg26Nhni3u2Z45E
	 VsmuxqIHmv4yeroFhktoUluq/opiSe4D1IzK9P+XJocgt9utLDjsJV1Om2/YDA3EXi
	 CYJ+6x8QVeEdxYs46ruN+8vRwhTrUFN/MmxiXjbwcfzXxo98M14fREwoehEMQGWzH6
	 3u11fTjqX3Ka17wq3OpK3gNpcPZ24EoKkFsyqeL8S/jwHRsehHhrT2/qP6LzVExEMv
	 5xV+mlIJbiy+w==
Message-ID: <sashiko-outbox-294177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [patch v6 2/2] mm: slab_bench: add synthetic benchmark for the
 slab allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Rientjes" <rientjes@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <christoph.lameter@sifive.com>, "Sarthak Sharma" <sarthak.sharma@arm.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261230191633.796421-3-rientjes@google.com>
References: <20261230191633.796421-1-rientjes@google.com>
 <20261230191633.796421-3-rientjes@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 19:17:03 +0000
X-Stat-Signature: 37ec6tpb7ghjc85xftk4i1b6aenphuii
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 67595A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1798744625-500355
X-HE-Meta: U2FsdGVkX184aeNWU+LdB3A/g9Pp/CKfq2uayMt+XlBCjsGv9NoVo2o7sRynj4EqRRa7wIU3dbQl/msCmgeA6CJ8J6XYpl7PH0Ul34JxT1uDZlcgXBbh3XVBqDZzCK2DejUxL334jjvb6+O0W7vqzsLQ4C4edr8sGGxMgh+pUnwL5snD89gP21T70O+xtiBc6sf18xb79bFXDN0DMP3aEdO7CyEVY7eQwdvojt5G06jEoWLtOtxbJAiDu8SBNBqezw1kw2YQKNyyBU7IH9YpmrKADroLvfOAuFOCwWO1GBkecT9nbiTlUeblNKpbEbiI2glhIx/e0EvCkqwH3rB9Z8Ckg3UHB2lngfLHK4LuEQyZQ+wNUerolZQ9DIOTyQBlkm04J5UBb/tFd7iNLlA1672LabyUBovpSYebci01iW4w4+HfqfOhRxhZQqbi7qplnHEUzr8S3jeVC9BUO9fDLiQp5/Eyzl1kRT0oI1u9QVLpuCdMy4OOg+AmVPZ0qyDc1Zsbt9f/SzI+K8EtO9fcu9dAv8bPi+BVUySDdWjFRBEQPu8OzoePDzLzsAIATy3HTMjxZINXIhloxXSlGUJMK/7cMncYTdJ8Eh5k0Dl/j6Vf1qHTxy3pWyKLhvTkWBvCV6d7IZ8uDQFUVw+cnqvpnaALqSik/ciFH+hUkzgI0F32eWuTV+nl7JNLuJTU5uCOfK4gKo6mH2jqkcj+VxGpO3ixUSN4Sz8csvOr1j2aitRGwZLyj4ph4ZrwWFEQYC2MKV10o7m1WyZgZYWdQV869RzGQB5dXnqy3TLLrR7ohtXmMBcwmPRh6XQZ4FZkEbFwhMunnPr2gBSvh4bULa5GdGpKrKQyGkZeGCHOg55QvOHvXlyh5swMAKGD8Cjy8ELISfNWZYkbGha5nf4FzfIHpX49jyFESOZFUCkT2dmdKiqi9w7YaqaexNzefzQX85zUAxzpQqmzLD58xcmpG4R
 gI5V72uM
 N47opEqrQrlxbSR4yyEzFCEayCyeKhrBFfqYrC4xqtKsi65Oo+izlimlcrXZenTMRZB/dxgYDM5AvxGtKBbQQkjZzbqoFhAMam8mk5F+DyaL9K0CW8oLzdMHLeENJPHJWqq7RX+71pHSqdwCKWJV/QM5hln0K4eB1o3VXN+k1NKlQvPeIKvRfEZBWSErUxdzrJxnZ6GsVv/Kqst3SOn/mpAqUdTGKqpyLonYZtahgM4Rov568DTjwdIXdpf0dJPkMM9nhzJritDbxpCJIRVP2/oE6i+GnYZzzvr851zvjS0ELzFzrf68SfNj5HIbW2W1mVEtk4XhbKV5jb9vnCfjLVaPJPsmGkAbsd9EaLTH9Y8dp0nH6eSxb7+XGZ+iXrJ+prV8j4tNfi3VWgoIb9vFdnwN/2T+bkgiogC1OZqIMZku5/i7NYCCoKTWNawG2CEKRL9+3H2MIxEvfnBfOsa3Ix592nOGknGfe56LhHR4w+WjmK9MBoMSA2iTkKzUnuqGALRmoBES4oV+gH5lQjFgjE1jyKPfPSo+jtzUHSTWAIGMSQXdu2mn4C5r56B98wKSdlOWu/pWRZnC+mB+xPsQ2w8pxYw/UrAT28J7NPkfvXDfHludxKRoVhqMnaZuZrQJP+2Nxqv+cApH68hBv63w/Yoh+XE8s/AODK4IG6/CarbQisMdDp3oQwXl52GXXMq0DojItyMDalcisQdsQrqIX6J9twqxmxkqndJhlpdPSTo3LPbS9SoVNOKNisfAoGlMmH3m8Z7pyUG5y8xvEhnltahYBOo+a8BishsWC1ABHn/AN319TdZtslqtQmEKSHXU2G296RjEU0as0LAgJXp0K27gl4+IcAwBVxrfAdjqTVGqyCrIkOYRCKLDpHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: slab_bench: missing cond_resched() in single-CPU O(nr_cpus)
  loops
--

commit fbbadf1d5e9580d3ccfc532bc93edc86b9d565bc
Author: Christoph Lameter <christoph.lameter@sifive.com>

mm: slab_bench: add synthetic benchmark for the slab allocator

This commit adds a KUnit synthetic performance benchmark for the slab
allocator covering single-threaded, concurrent, remote-free, and
one-producer/N-consumer kmalloc() and kfree() workloads.

> diff --git a/mm/tests/slab_bench.c b/mm/tests/slab_bench.c
> new file mode 100644
> index 0000000000000..40019d4bf6e36
> --- /dev/null
> +++ b/mm/tests/slab_bench.c
> @@ -0,0 +1,438 @@

[ ... ]

> +static void remote_free_phase2(struct bench_thread *t)
> +{
> +	struct bench_ctx *ctx =3D t->ctx;
> +	struct bench_thread *threads =3D ctx->threads;
> +	unsigned int nr =3D 0;
> +	unsigned int cpu, i;
> +
> +	/* All frees are completed on a single CPU */
> +	if (t->cpu !=3D ctx->single_cpu)
> +		return;
> +
> +	bench_start(&t->free);
> +	for_each_online_cpu(cpu) {
> +		void **objs =3D threads[cpu].objs;
> +		unsigned int ops =3D threads[cpu].alloc.ops;
> +
> +		for (i =3D 0; i < ops; i++)
> +			kfree(objs[i]);
> +		nr +=3D ops;
> +	}
> +	bench_stop(&t->free, nr);
> +}

[ ... ]

> +static void alloc_n_free_produce(struct bench_thread *t)
> +{
> +	struct bench_thread *threads =3D t->ctx->threads;
> +	size_t size =3D t->ctx->arg;
> +	unsigned int nr =3D 0;
> +	unsigned int cpu, i;
> +
> +	bench_start(&t->alloc);
> +	for (i =3D 0; i < TEST_COUNT; i++) {
> +		for_each_online_cpu(cpu) {
> +			void *p;
> +
> +			if (cpu =3D=3D t->cpu)
> +				continue;
> +
> +			p =3D kmalloc(size, TEST_GFP);
> +			if (!p)
> +				goto out;
> +
> +			/* Pairs with smp_store_release() in the consumer */
> +			smp_store_release(&threads[cpu].objs[i], p);
> +			nr++;
> +		}
> +	}
> +out:
> +	bench_stop(&t->alloc, nr);
> +	/* No more objects will be handed over, e.g. if an allocation failed */
> +	smp_store_release(&t->data, 1);
> +}

[Severity: Low]
Can remote_free_phase2() and alloc_n_free_produce() trigger softlockup or R=
CU
CPU stall warnings on non-preemptive kernels?

Both loops serialize up to (num_online_cpus() - 1) * TEST_COUNT operations =
on
ctx->single_cpu without cond_resched().  kfree() never yields on
CONFIG_PREEMPT_VOLUNTARY or CONFIG_PREEMPT_NONE builds, and kmalloc()'s
might_resched() is a no-op on CONFIG_PREEMPT_NONE unless reclaim sleeps.

On large SMP systems without preemption, monopolizing ctx->single_cpu across
the batch can trip softlockup or RCU stall detectors; alloc_n_free_consume()
already calls cond_resched() for this reason.  Adding cond_resched() to the
outer loops avoids stalls and compiles out on preemptive kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230191633.7964=
21-1-rientjes@google.com?part=3D2

