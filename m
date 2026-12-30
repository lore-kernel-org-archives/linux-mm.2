Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B0D0606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 06:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cF4it+Fo
Received: by kanga.kvack.org (Postfix)
	id 8111D6B05B0; Wed, 30 Dec 2026 01:02:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79B5E6B05B1; Wed, 30 Dec 2026 01:02:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66A236B05B2; Wed, 30 Dec 2026 01:02:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 45C4C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:02:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C7E39120B2A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:01:59 +0000 (UTC)
X-FDA: 85599603558.05.447C08B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2973C140005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:01:58 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cF4it+Fo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798610518;
	b=4l37lKWBP8adtBAjor/BLtwkerdd/NEW2+msSSMVieXBSIMAtdhgAcjnDW3dWKqlrYRGle
	DcPgdwdud60sbYyT3EK6EIwVrrEwzHfb6KVnZ+v2MnQ7G4sm1dyMI96l5x21ysxc8bLz6f
	t3/BBv4//J9Z6yHD5IlWZR15Epk/Ahw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798610518;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jvdwsyhoqkEHjYewkRGTi+ZOOGfW+C4bOkQ3ruBmBE0=;
	b=o0eUYLrDote9lWY4r8OofIKHvbcux2FJHXvY9VxEnFFGDhsRxeA2ooYI/f0Yx4EQTOFLMV
	sGhGxEk/rwJ1r4zBhYODBML2bIoDEHlSxLkWu6VlFLgdjMGfmIQZ2bGPGoGKcrKpawxeLk
	R2YIDF4XN7izFkuOvqQ5/q8Nh+3Mt5I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cF4it+Fo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5783C40A5B;
	Wed, 30 Dec 2026 06:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB671F000DA;
	Wed, 30 Dec 2026 06:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610517;
	bh=jvdwsyhoqkEHjYewkRGTi+ZOOGfW+C4bOkQ3ruBmBE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cF4it+Fo90kPL9Q5diJiJ66qFSXuIjdq+O7NEIea4rmn+inKJBJhzzT8v7PRNcjJc
	 kbRHUjNu3acGMCV2tDBD0BfbvOlPbo1qAC6YxFBThSsQMOUTj/HlsmcihnwF24zakh
	 nFNm3nMAm/XuTvwp3+HmcOwi2NwbJOedhijVcKSZ6xqIQHkz0QLJKhdG8Brn2LCssR
	 Gcc5m7FAhfS8TY2b5+DDJWb6lY0OMXLq7nAxY+00TDEPnMENlnrEZF/M4EAflW30LQ
	 XFf1Ns7zJXSZ3TnQZKWd4tQtFjfUAZ8vJyQUabiMbZMNqCW2RS1YLYMLT05KdVtyMO
	 q3GeOwjEX+EGg==
Message-ID: <sashiko-outbox-292333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [patch v5 1/2] mm: page_alloc_bench: add synthetic benchmark
 for the page allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Rientjes" <rientjes@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <christoph.lameter@sifive.com>, "Sarthak Sharma" <sarthak.sharma@arm.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261229060111.4114083-2-rientjes@google.com>
References: <20261229060111.4114083-1-rientjes@google.com>
 <20261229060111.4114083-2-rientjes@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:01:56 +0000
X-Stat-Signature: 8o9qcog5mnqfyqntfurnfbn3uyr6r1gn
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2973C140005
X-Rspamd-Server: rspam07
X-HE-Tag: 1798610518-226376
X-HE-Meta: U2FsdGVkX18KI5XNv/8FuHHr4MFBLGAprZ1MjkAw3lvM4HxsdGbBNpgEMtUBhmCnMHDa3GohZORoh05ler9T/TdoA6+/tUQJ28Z6M2+pb9m9ikeOkw/2Oo38NsvjiYine+C5jeMicNPwbLbtWcrDFqmpXQYQLV99/5fEIQQaU0+hQ1Lud2LJ6x2FAjFJxAx3AG8WDm4Agy6VCvm1kyJIRh86VFja/pzuTosr+BrpE/jwCLtSQSVKsypNLmu5ps8I1K0+rOUUh3ecwxuuuhdhRhaBsrLiAakqT3D6zM5qBfHB9DuzOdKFsrQzzF+XdxoTHNl28zk3naezMHoz4EYRf1rGxMaxsuq7Yg77RWSrT0218DOem5tf+RclzZwQyv323imlQMoRozdYhK8XYhDqHSWVGp5732wYvAbjQkzG3hti6h5e6QPX3w+f+Xt8rov5mqSYXX6W0+VXRIJ0QCfLBTuUpUXDGyvBXSap1Fcw8G58s901ZiZMNv3m+Q4a9K4PknekIU75575pGti+RL1HU3dVolHVPcPDizsCFOvhtXzXD0POtPAez0X4IORV5SRjT+WseOZQZtZhm3BeFngn+dF38GginoYoGAr6WHZa8i8D1AL6tCZdb7GzQZYScwIlFu5FzjluYvhZzh07oAWMGK4ufWsHeQCv06qrKmAXHGSbGIPlGKtJg5op62uFbQTGStj55PseX0ck3LkCITJG9zVYtQoAZ2uqOaFFcaqtlq7IgsowHA7fgRNVCWoK4GDDjM0Sl1/raTHw5RJc0T3YtjxADzaV50ZjgZX9Q9tDsbwUE12LyZ/0MQNFajm5ydYL66QKOrA3pOfLQWRgZJa/L+CL2RTj1DZ+l3Lra39rzlIj1M7XbN/G1tudHQVaOpqC+rj/RWqYgnd4Ow4CuLi8YPVjncDnV29/aZfFnLsk5+t4RsSTobRIqRTQQY1QcLlmLCrqxYGuzsmHS07i+Xp
 L6RPcFyt
 1lSu+wrb9WpLx8PYZKIu5S8Nuv9eT54TOI0uE4pbDSLxCxsmO1r+9lC6SthEK5PonlR6cuxNaI7yvKco28iBo6nUg1mohedOsrw46FLjXMTRfv5XdX5IpaaSGp1OJKou9hGvl4H4OLru2g6aC6ReTpH5P1itNzUntV0JxViFKKY8pHZGqvFnOxbogwgapg26EgLPrZC4uRpwCTyDKj8QvxQVxQNODO5R0w23yQflUged4NfTQ/absbASPczuOanysij87JZzBZXiTBvOkSXvx9bODGxgD6iovvaCF0sMDQh4fePAfKwfftYJqL3ddSCHWRkXhQbE3v9JK1pNWUEu3g5Yx34vEr0sM6shGulrpPsNBmh3ppUsygMT5D3X1hfDmB7PLGidv8a3jhekqElU82BYBLBLWPEOid47nj8wERONlE6rJQAm8AX52XqkvmJJ+I5nH3+j0SBiZZcBSFfCDIW4/f7lVBxNCHXBj9HETQuSI6EQk6yCo0oSvMkykw31lSHizQQG4XwuH7xK2FnjdQOnjqA1jdmTs/sH0Nc0TGq4L2mn59Hlu9md2mV+zjWhf30ZYBDRt5Us/ZmjjdDsK9/2D/2avYvLcb3mzUy/XGFAfYJEPR2VJKLC8qFSbLe3t+7e1diumdT7Kp2MRuigptL698d5KxUCBsVE5gOphy6hKNmNzG/cUoHANZ/XYfbErhwNebZkqujqY3+5DzKl+eiL+JHuluE2+7DLxzVXWFO37eW+qvQPEF2A9KR6HC5l1O7MXV/klCZuj5exYwqU+e5ytaMeKhGjWTNgb6/3UKViBe3emZ7RKhxdGsVrOQtXul63B64HCiRDJhHjz0BkjeIjCCZE5ANNGGt5gDl6fxT+Nct9n8HyoeGG0IQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing phase-2 barrier in page_alloc_run_concurrent()
  overlaps teardown
--

commit 4b1a38ca3be9fc7845ddc9c36469104a403a868b
Author: Christoph Lameter <christoph.lameter@sifive.com>

mm: page_alloc_bench: add synthetic benchmark for the page allocator

This commit adds an opt-in KUnit benchmark that measures single-threaded,
concurrent, and remote-free page allocator performance across page orders.

> diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
> new file mode 100644
> index 0000000000000..9b727e97f602c
> --- /dev/null
> +++ b/mm/tests/page_alloc_bench.c
> @@ -0,0 +1,503 @@

[ ... ]

> +	/* Wait until all threads have completed phase 1 */
> +	for (i =3D 0; i < nr_threads; i++)
> +		wait_for_completion(&ctx.done1);
> +	complete_all(&ctx.start2);
> +
> +out:
> +	/* Threads exit once they have completed phase 2 */
> +	for_each_online_cpu(cpu) {
> +		t =3D &ctx.threads[cpu];
> +		if (t->task)
> +			kthread_stop(t->task);
> +		kvfree(t->pages);

[Severity: Low]
Should page_alloc_run_concurrent() wait on a phase-2 completion before
entering the teardown loop?

After complete_all(&ctx.start2), the main thread immediately runs
kthread_stop() and kvfree(t->pages) in CPU order.  Once earlier CPUs
finish alloc_then_free_phase2(), reaping their kthreads and freeing
t->pages adds allocator noise while slower CPUs still time __free_pages().

In page_alloc_test_remote_free(), remote_free_phase2() also reads
threads[cpu].pages for every online CPU, so avoiding a use-after-free
against kvfree(t->pages) relies implicitly on ctx.free_cpu being the first
CPU stopped by for_each_online_cpu().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229060111.4114=
083-1-rientjes@google.com?part=3D1

