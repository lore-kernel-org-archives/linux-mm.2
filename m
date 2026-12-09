Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84633606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiGoV3bw
Received: by kanga.kvack.org (Postfix)
	id 9D0726B05BA; Wed,  9 Dec 2026 16:43:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A7AD6B05BB; Wed,  9 Dec 2026 16:43:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BDD76B05BC; Wed,  9 Dec 2026 16:43:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 701736B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:43:08 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0CA93A7FA2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:43:08 +0000 (UTC)
X-FDA: 85525770456.07.5116F52
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6F895C000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:43:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eiGoV3bw;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796852586;
	b=Yl9dQpBKGRDLZ0zW0wNRlYFqLU+4/0OAcuE7oNq81Kpq0sHkZW1NbLwbUKkRKVEZBgvBkm
	+3Ww8GKjrHSrLXoDisFxS8eRHoos/pYDw2gXKHAfnZVX9/jIE3pqDAWR1xZuwrvZUgwCVW
	HIZduFiic8jfDWqgcB+Hz/6A9OOV+GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852586;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lWXl9B15c9O+IIUg97D+GsItuHRCNgYvY/XXwditp8o=;
	b=ar5yEuVn+SQ7iEQBGZ5cXWwIFF3aJsdS17LclB716xYpO8OUbSRxh2xabhZfdZWmIqy6M+
	eAr+Fhan64i7KPV7olsj872+NSMuG8O8dU12RcDM0lR1VlE+5tXX0vr9G9oU2TmwAilZPo
	WlHD8zUbRVs00kn2alzqbbHClqQRsBw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eiGoV3bw;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89574605E3;
	Wed,  9 Dec 2026 21:43:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BAA1F00936;
	Wed,  9 Dec 2026 21:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852585;
	bh=lWXl9B15c9O+IIUg97D+GsItuHRCNgYvY/XXwditp8o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eiGoV3bwA6ie6NUzQJdyv9L6wCFzDL+LBQeszvz7Fcefp7PKFF1gywpVeG3v6ZT2K
	 Cawd4f9rZNueL7RcwJ5MvspP5lRzZncJwx7GeaQCOiO3sIe2fd8rKdR+zJSABAYtkF
	 i+ZARydOwmmbzF44AxJrvaAMWXk4iF1CkT0aRm7fwDDbyCA6WMQ6tgW5IKsKtg5cV4
	 mqtkaRBGm2ork1OPc/7AWM7LQOVp746X0dRlCMQJkMb1AHCQtTx8X+WzpB9lC6Nsff
	 kc+JIeHCA3cfC+JTKQ+qY0SO4m1eRZK4iTohBUyDMo0V82/f0iBDABkh2gDE27orvB
	 I+gY9LWrRmwXA==
Message-ID: <sashiko-outbox-259761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208214248.2212252-1-usama.arif@linux.dev>
References: <20261208214248.2212252-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:43:04 +0000
X-Stat-Signature: zgj4z6je4ritkyfhif61dw5akdymygan
X-Rspam-User:
X-Rspamd-Queue-Id: 6F895C000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796852586-298060
X-HE-Meta: U2FsdGVkX1+ZNbQd36+DbuWhzc6H/aiMl4h4qqEChlwcg/52lMVj1PV0nlKqn8iUXvfV2dBjGIZoiGyhiTUQdzlK59EKeOaIKOa6NJy74/WxyEt/SBCPV8XXHkYo3lhQsS4uMvf4izb77JNi5RvrRuXRv0BWa4iNbA61ULzq0KJnl2vIN0noLo2g3IixyEWUdCBI1TaPxmSZeIVVoe68bWOztcFEs4zguZs9jJTNjSs9ebeOXiJLgUR+/J2Uw5yfRZ9BztfSEXGIKYula2IeOpFwJbDCJr4sYBgIlZ5yHrWx5jgz/IgEeT/kFsYYLPferImuCfvA/urfa35kBkjTIIEx3EZE24JOD9m4Zv7lD2mitfX5CnJSWupR0d7U2wc6vCcCrcvG2Sy73x+TGq9LHpz/o40QyzXMWi72k0cLBEHM2nqFpDflMSTLrcWGndeGZ8mVs/d7Plk6/fCIuCBBlDoGYoyPM9PqVka2Br8gVVBLCbVztIW7J77yVT/HR5HsyEpglMNoxZMZtM0XCNnBu3lvwLrVefy+/K1pLaO784G/HePp1CaMS15W+2e6PHxPU2ur2ik9EYDZaRMx3GCgzed+FiTWqeNGm5qpicXd53updUmI4q++d20AiuxPUktEcoS41Z+3/fmlQc5UdAeL7Q6mBTpz/duZ+v5sx2mkqFE3Gk9HDZ1fCHFoasJMqJL8k7mM1OUPgXnuSJ3Zjiwi9YWT1o7xp45UprOR7uyrLIKsORgSIOvN0vYlDZ1KdVE4SZI42o7M7xwUCdrfXct3hzSmx1DOY5Ov/Bmb2u1hwSa7kOAuOmsvO1+G21nUVeEsU24PQY2WvUd7ISCZDKtXMmWt5VapncARGwpgrkCmHT/uNtWVnmGruRVjKFgWwAaKC1MCucC7aawiCrNvV3fE0A4gA3kUnbtYEVWgahLOEiQ4PZblCQZ0OSiTTHCKgGvdYKhbHEwZB6+znH1bg52
 B64aHx+K
 CuozlhxnbEkrj137o+cnac/+IUzqUR+Hw1g0VM4wWrE7fnPXqVdFYlZQE4Zj6I7JTm2cpHXgFVRv5xFChtPhQ72OxyzInJotuclN3rMADKYV0k0SkD3t8UGzrDLAiaxp0D+wZbWaJBmecn5c1zbBIfCZd5eAZugqqGGgforu8+ClO3wNdBhPMLC4k/z8aKaFzyafDF1Vu8d6+j1m928Nh7BpjEmBAkGVG3wrsdf2BFfpaLHAFMWUF9QWF24v3YQZAA0rw3b4nOVm6zDeAj3rheOVNGRVq+3SUWHhphZ72yf74C7cWwmqgwKeJZE9xfR5S3PC6G7jjtJvJfyRAxCIZydg5hbh7MEl5NgCV9Znn8Aevm15l6qHNt2ODmky3DZwCEXC7Mm4BKiZhusJ20ch+JlvuqGO0IFQqmxekGzzn7dwf+f/TObPaKWIPcwRXZbtR6k4RUz5cG/rHbtiX9YOwkSY4iyz4QqwlGIpN1gIQPoCGCU1BigsdI1y38rDvjjnhkDFYhgw+Ie4uc2/vxHysGq746NBPO8XwjoIvNP042iXuOAsRR3a/j0TP/ansdBg9qXaylJUp/0pNLrd77AqD2/jB1o2blBMcbI35wPtJNcA6ss6kCprM46mple94ksGnsmiBYR3n29KfpSuZZoG21SJyeowPzffApnY8HGLjwU/+Ajv39p+dLDrWwWWfEd+sk8HhHR6kYiZUK1Hu2BOlyslgjvOZk30Zm93uCOdZ32cYQnUEwJjJfLRpnI91woJLXSF6f0in4F0dUsk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm, swap: missing Fixes trailer for commit 2ec6ad932675
--

commit f6bae17ef21fa04416b7adc5001363bfb1e264fb
Author: Usama Arif <usama.arif@linux.dev>

> mm, swap: prefer nonfull clusters when zswap is enabled
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all of its slots are free, and the zswap
> xarray needs a node for every 64-slot range with an entry. Preferring
> free clusters spreads long-lived entries across the device, so the
> metadata grows with the device size rather than with the amount of
> swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap and
> memcg tables alone.
>
> Let's fill nonfull clusters first for folios that swapout is unlikely
> to write to the device: zswap is enabled and either writeback is
> disabled for the folio's cgroup, or the zswap pool isn't full and
> memory.zswap.max isn't 0 for the cgroup or an ancestor. Checking
> writeback alone would miss the host above, whose workload has writeback
> enabled but writes nothing to the device. Everything else keeps
> free-first, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects for other
> reasons, or writes back later, may merge less well.
>
> This is best effort: the current cluster is shared by all folios
> swapped out on that CPU, or on the device for rotational disks, so the
> check only decides where the next cluster comes from.
>
> zswap's state and the cgroup settings can change at runtime, so
> evaluate the policy once per allocation attempt. Otherwise, a change
> between the two checks in cluster_alloc_swap_entry() could skip the
> free list entirely.
>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

[Severity: Low]
Since this fixes the zswap metadata growth introduced by commit
2ec6ad932675 ("mm, swap: only prefer nonfull clusters on synchronous
devices"), which is tagged for stable, should this include:

  Fixes: 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on synchrono=
us devices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208214248.2212=
252-1-usama.arif@linux.dev?part=3D1

