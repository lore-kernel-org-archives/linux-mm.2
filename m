Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC7BF606A696
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 00:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsthDF8C
Received: by kanga.kvack.org (Postfix)
	id CFC156B05B0; Mon, 21 Dec 2026 19:26:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CACD46B05B1; Mon, 21 Dec 2026 19:26:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9BC56B05B2; Mon, 21 Dec 2026 19:26:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8FBFF6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:26:35 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 094081A16F2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:26:35 +0000 (UTC)
X-FDA: 85569727950.24.631995B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 461771C0018
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:26:33 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CsthDF8C;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797899193;
	b=rMqmbxwged0XKMUHjdOY6sOwEqv60VoggbJeH8kFKuKId8WHnnwHlSNJcxb0UT/cFny3vC
	Lm9vgDMqMpzTuKGeAevW2Pb9BUYeUdNe481DZ85aluCvsmRGNWbtrT0Jee/zCcBtHo5/F5
	7zhXDv/dKakR0o8spHafVpIeJhBnVy0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797899193;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vz8LhhMcBMBX6K16+Hda4S1RDY+wUvtf50R2wUlB+tk=;
	b=1C6kjrW0Q6uFl6iIGoJ68UdoFpmZiJRsMmtDOvhG5hxh76wB/zNaH2O5LrQjjF9f/IfvkS
	qKO+vaKo2/pwr21vGwI4ofxH1da0l94ThqUG+GZJqsndhSdEgRsS6fHTzRgfItr5GPbHOe
	HgpVbLISfTqL1G+z4CQ95UJUIu2hTQE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CsthDF8C;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0AB743C63;
	Tue, 22 Dec 2026 00:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C311F000DA;
	Tue, 22 Dec 2026 00:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899191;
	bh=vz8LhhMcBMBX6K16+Hda4S1RDY+wUvtf50R2wUlB+tk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CsthDF8CkNU0LjUV0EmCbePjohtU1bNeBwD2k96Rk6qOrjROrZtng8cysYEwbvUo7
	 dKUrB7E1bG4TjOFEcXO+pjCV+5YK+9WMXRlOIvXIOazjijXp6Iuk4fyIv/m/+v2rbu
	 rFXuuLPHE9tIKwiIRqOjApSJobUfxfAufDEr+17IzNm3qjz88TgbvVmcS/oxk/y+P2
	 6pRhY6ppHah/LjLiYq4YOr4oY+agrncJEpZxjDSa2uQEyQ5o3kWcicRoEok5yj/vVi
	 fYunpa2POiGPtscfRpe0wYj3jDYOvxaSNvDEhLVMrqV67fUMplnYmPdDsUgDbxf0A+
	 0YjGytjoA3Xcw==
Message-ID: <sashiko-outbox-283544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei-chung Hsu" <weihsu@google.com>, "Russell King" <linux@armlinux.org.uk>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Harry Yoo" <harry@kernel.org>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Hao
 Li" <hao.li@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
References: <20261222001419.2966196-1-weihsu@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 00:26:29 +0000
X-Stat-Signature: j6sqsxo84ywtnx9y5i6hm1jh54dk73ed
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 461771C0018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797899193-132872
X-HE-Meta: U2FsdGVkX1/ouW8GqlvzDAN1a4qqrDZ6qEmW2y+BeIgyeb2rWRN2xYaEJHnj27ZMzseoDJ/d+4012LF3du2R8AAdYD4+pTynanINZRt337qX8EU0mreiXfQitddK6x89h8WO0t14a4/ED1ESez0K5bArUzI+RWUnC49Imq5kahFqRIRNYlr8VMT/IJXrCV/FnbWSLFq7tdR8FvifsTRXxhBvc5LXyVOdiVMwzpL9mR1uLOtFkdE0iX4ACi5toy85SmzppkcFl/+aEawN0PVhUwYF6QxYxXlvbTRCVYB52NuFa0LJdQOfX05FZrS5Kb0CZebSvzGkhPHZVgZGKKJkL2ekxlYPRjn4cRy9KHELLzqIwW9ZxS5osOZ+Ss2sdUMkbNwanuBKAhFTXe+ppoyYZgP95lixEnrJLvpYwLaDp5Pusq2O7idYIu2WFNnHAXTqnS1QOst7FBdhnvyCJsxk4QFA6BgaiVklGrHDmM5KE/saLk8RuZpTvwWfL5llsudnFCMM5JyViv8KZDg22gwxNxqYuvUsN5wYQX6TKwiCrOnM2KSxqIJGxcv9CJ3WMaCyNN4JJIPvXJUGgChNBGqLaswU4Q4A0YTNg2T6uqzBxK/AZ1TqhmlBLEvnqIVEJ6rIqDANeQp4MZw4gAfcyh/GvFKSPfUi0q4hPeCgiuI0hJ5RUbpNaKKevacA/W7l7XmIfqBEMtBLsKvmpx6lNqFFx4MpUjv922Zb7X067YN8xBEsMjwSJU0TSR/K+L6m/qe8Pm8iwF39vtcUMPeipX5/pbr8gyT0UzO9PtgRLMtQ7rA6zjPTBlQZMqiJ08PbTrk1Sbdo0QYS609jPC7wVnff9KTYrZTep8D950MuPmaCgzAvDC1nS6k4Y+XRBI6F9Qidn8+Yw3hGH7wryM9Hd2sYREuRG6PO8f/4wB5cNhRRhwtXZkjrRLisn38WMDXghiGVlFpxdtztYx70yMmCr34
 ouf9Wirt
 PYktwfg9fSsNmHjQDwqgtRfBY1IxTH8xUQdzFktuU6gD0uT1nKXO1FsfCRsG1AV3Dv8WO5Ffr8G5NRxbTH7FF3gt3TT/MArjqsf8ZgvXS/EWjmlvpApsWHrbkfYM9oujGRvZ6MAR4nO578/unx4ODpjQ2QP9tf4iL8BXQl9hJlSGejraP8SxAZieIlOTXIxhYeKqVGlqGxy4PHxhSwIavRLFQCkQ+RRbHIdJs7Rye8oPfH+Jr5kEsAwMkjBGJYDWT6UsFuzAojk2rVxBH4jwa7bfdQ4XU3JwM73akUXv7PeySjZVa8q12x6+WANtI4dE51AI95xLqniUsW+pbWp2wo7HPwaT6rYyyeV7eZ7aLVkCdTt/X3QjbCV0Pk2IYrL4qDnw6WlijgVolcN5qaPl1a8YKMa0EjD8EtHurm2N96RDcTnEayCACTxyB8dbZslJ9a5Ci+Ycyr0Aou3x3277IG+Q+w9GerFTuuYBsiFF6p/XMdx+Rtkukb+uKTehRUnjPOPT84mfiZy1ZsW3h6BLw7AOTp/98+p/gsFuJcGe34LhlDl9fbUjcuGJwbC+4SOJ34rohdeKLYG2RL+i4x1frykZHWL3lUvPWvvbcpX4I57uq4rgQ9XBT5iOGwJUQ9YF79dMAqRtmhk2XvgiQhjLOAbHbQ6jZ6k/ebD3zUVEaY006QxwRAA3JhVVE5SZGnO/1D8ljmE6th7IWruy6A/vgkuRlmRJx4qFmJtiRTS663OfRMk5XZpsN9Kic4wSc2BoAukbnxP7CEVfOcXmdrzsXJQPItcH32DNAXPisSqaxb7Z79o0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: Fixes tag cites later BPF commit instead of kmalloc_nolock
  origin
--

commit b2e10e4db83d8c290fbf7e0117ac835cb77b78a7
Author: Wei-chung Hsu <weihsu@google.com>

> ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
>
> Commit 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local
> storage") switched all BPF local storage allocations (socket, inode,
> task, and cgroup storage) to kmalloc_nolock(), joining bpf_timer and
> bpf_wq allocations in kernel/bpf/helpers.c.
>
> On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
> both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
> enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
> unconditionally returns NULL on non-debug caches. That breaks
> kmalloc_nolock() callers (including BPF_MAP_TYPE_SK_STORAGE, bpf_timer,
> and bpf_wq) on 32-bit ARM.
>
> ARMv6K and ARMv7-A (CONFIG_CPU_32v6K && !CONFIG_CPU_V6 && CONFIG_AEABI)
> already provide lock-free hardware 64-bit ldrexd/strexd compare-exchange
> via arch_cmpxchg64_relaxed() in arch/arm/include/asm/cmpxchg.h and
> already select ARCH_HAVE_NMI_SAFE_CMPXCHG. Guarding with
> CPU_32v6K && !CPU_V6 && AEABI matches the exact inverse of
> CONFIG_GENERIC_ATOMIC64 in arch/arm/Kconfig.
>
> Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
> CPU_32v6K && !CPU_V6 && AEABI so SLUB enables __CMPXCHG_DOUBLE and
> native NMI-safe kmalloc_nolock().
>
> struct page size impact (measured on ARMv7 multi_v7_defconfig):
> - CONFIG_MEMCG=3Dn, CONFIG_SLAB_OBJ_EXT=3Dn: sizeof(struct page) stays
>   32 bytes (already 8-byte aligned; 0 bytes overhead).
> - CONFIG_MEMCG=3Dy or CONFIG_SLAB_OBJ_EXT=3Dy: sizeof(struct page) grows
>   from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).
>
> Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> CONFIG_SLUB_KUNIT_TEST=3Dy: slub_test passes (9 passed, 0 failed, 3
> skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
> kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
> Compile-tested mm/slub.o across ARMv7 (ARM, Thumb-2, UP, with/without
> CONFIG_MEMCG), ARMv5 (multi_v5_defconfig), and OABI (assabet_defconfig).
>
> Fixes: 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local stor=
age")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

[Severity: Low]
Should the Fixes tag point to af92793e52c3 ("slab: Introduce
kmalloc_nolock() and kfree_nolock().") instead of 5063e7758899 ("bpf: Use
kmalloc_nolock() universally in local storage")?

The __CMPXCHG_DOUBLE check that makes __kmalloc_nolock_noprof() return
NULL on 32-bit ARM came from that slab commit, and BPF callers first hit
it in 5fb750e8a9ae ("bpf: Replace bpf_map_kmalloc_node() with
kmalloc_nolock() to allocate bpf_async_cb structures.").

Citing the much later local-storage commit causes stable backport
tracking to skip earlier stable trees that already carry those commits,
leaving kmalloc_nolock() broken on 32-bit ARM there.

Also, the first paragraph credits that commit with switching all four
local storage types, whereas task and cgroup storage were already moved
in f484f4a3e058 ("bpf: Replace bpf memory allocator with kmalloc_nolock()
in local storage").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222001419.2966=
196-1-weihsu@google.com?part=3D1

