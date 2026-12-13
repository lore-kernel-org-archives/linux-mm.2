Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5468B606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egNOOLs/
Received: by kanga.kvack.org (Postfix)
	id 2BB566B00EF; Sun, 13 Dec 2026 18:40:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26C126B05B1; Sun, 13 Dec 2026 18:40:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A9686B05B2; Sun, 13 Dec 2026 18:40:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 82CCF6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:40:44 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DBADBA01B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:40:43 +0000 (UTC)
X-FDA: 85540581966.16.10AE6DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 40AB3C0004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:40:42 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="egNOOLs/";
	spf=pass (imf22.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797205242;
	b=jM6gKDCH2IOAZ5/g7Vrg8AbXTX4OoJ40AoKu/mrt6uMugj1OChuAQ3dB5qBynd+aHtucbI
	RIWm7a+aOTcmd+aTVkRz77Lj1Bn+x1q2u6ln4L32bIO2Y/MIoWiMHwogTtbhm/M8+JsWw6
	Vc6mmRcT3vBdINxgvjPz27dipd1bJc4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797205242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5DetWRRsP3oRpAH3HSQIdhxF0PrmSejjFw0yceVPxvc=;
	b=cy3Ye9jvZlpU8qDBFUXFRUveZxkdiYlRn2bhdrnQrZwU2jlWh1zk2uPh65QFiRQ0FkZonw
	H+wtthTtJVen05273lT63acZlRne8oZPb3SKsVD6WVtJXZ9Ug8usmG0m6TMhpvqk2ZoM/I
	KMFMdrA/OqQh1CesrJpaG1xmZkdCXfg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="egNOOLs/";
	spf=pass (imf22.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 642F64333A;
	Sun, 13 Dec 2026 23:40:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F411F00936;
	Sun, 13 Dec 2026 23:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205241;
	bh=5DetWRRsP3oRpAH3HSQIdhxF0PrmSejjFw0yceVPxvc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=egNOOLs/B8l6hAOGPGD8J0JPL0dI0+QtJtduP/lwExi2DkaiO6XHXAbPFJ1ikenJy
	 rbVVOgh3Wb1vtc5I+c9bDw5uu1W5wJYtq7F5ZdpGOKhS9idAkdDrcrWH4yLpE9LGJA
	 Wlf+d6maYnHq4/O0s5XY6zRS0LtK+EnRGkD4THgQueRriaVqyfOoE9vjaXO1MLeSGL
	 p7eF8P2YMnAhPOcX/E13tOupDNG93RvHa+b+c9Kw2cw+J3C7LTZC3Ie1yghUia2bl+
	 WKLPLrwlPqv4IJ4XM3LqsGZ2L8mXJ9lCJ0EHHoLdJFH0ZtURwmN+aifK1gccYJZ8oD
	 SuaTnTYUCpkrQ==
Content-Type: multipart/mixed; boundary="===============3353697960469347247=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <4d6a390eb5e98eaceea808c1e968a369c843fb39a8907cb1a04fae4ca0e2e1e1@mail.kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
Subject: Re: [PATCH 2/4] mm/vmalloc: use shared shadow for sparse areas
From: bot+bpf-ci@kernel.org
To: rx@enzoventuri.com,ryabinin.a.a@gmail.com,glider@google.com,andreyknvl@gmail.com,dvyukov@google.com,vincenzo.frascino@arm.com,akpm@linux-foundation.org,corbet@lwn.net,rdunlap@infradead.org,urezki@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: kasan-dev@googlegroups.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,rx@enzoventuri.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:40:37 +0000 (UTC)
X-Stat-Signature: u7hyo9uzum5dht1sqxex8itx69qzc8wt
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 40AB3C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797205242-822187
X-HE-Meta: U2FsdGVkX19pWAlEBkZncdoFVF+HrVKTFfZ/+c2SLktDQDQ/1dbTtRac++iuDWNnoPuH2NLe4/TBjpmPKsGNQGQ8Kw/XL7tzsUL4gLiKw1bgMcczfHyUV3SJCIh0wUpPhvP/OOCEXsqG/fYWeOxdYTXgRUa0r+SpFSvjwCJCgIYHLM/RviMIqRIlqAHobQ3Gs4Tdsz7D8OlKfsaJyPr2/1jy/PI4NNcYnHo39l4xjRfzCdFj3KBPyZ7CQmpyri2n38evTrSuccFEiqRjB91VG1CnuOKiimdXbcjEUJawAH5RM9YM38ARKo5PFGy8LfsL08jNPSum3g9kChYgNnyt8KQ0FqTTHaMfetB3G5IgMTWeYk4q+VZa1XB+/HPpV/75uXmeshGQ15Kz4I9uAZy8TGJhS8FPfoayymgfF4WoqjSdePJeLzJdx+LipJaL5Y6N7fSL/v6PvDhqLnEZNKVP7EeYQXL1HKSMxwR0TFqP3POcE67G1q4m5lYqf2L6/Hr/vWiW5PDAiQpZzmYVGhw09Y4hUKqF5ceFHCG/aJJAha3vnjp8tKGCFfHYqXOh0rBC397nzYqZ6lT6x9UX5P+hlm4BpIvbjjBJXZRVVWR1XPiJQyUtHSNxUIQtDzI0VpcqPcy3B5fiUP1nQis+hLfwS4b7ZAzjG0wnn2rNzu9wTzbuCjGCNpxZuEbLNWUZbv6cMJ9qe6osRgTyF3IdIe5gND9h724KbEAHS562CG6dGp4FLQI4svAvJFpM7ft7lfeqhnvtOVj3qZdR/P19O0sEapMi6PF6HT9a8i4A8YRYFOiUKMZ0gM7W4AuYSu2r7v3UbPXZHYxmvXaWqB4CpMwUYqg14TWKAkM9rKIKAjD+mzyobuBh51sJ3/IYuexo/fHf9LiZY/11OCPwgzXWw+QQV+c8mExZmWLDxle8C3yK9rbDuPhdOgZ7odvCxcCnSriFZNIWZI8WNNK4hVtFqKG
 BSKfqXwW
 4FMzOzWQehJ1MYM58iVK1vDqx2x5DNMjtMWGaps95ZdIg3cen1+gNo/YkwHBOi62OirCoSzjfHJVnFqVADpksqz8eUjax9aoRRGRafmzl31TS43jtGLNwbr2A6/tGvP8ZeZUBrqQZ8OdjJC0D7UC03SzXT0oriFvsgszdvmr/0ncl/iO97gQRCtmnQvseDGFc3/TCpJDPofcR01rga2Onuh5PUjYLagroTig5Hg/KkLWDuVXzTx1tyox57dM62GpfhslyFaQXpSkah8vqybeECXy5KyaRSIm1ELdlEbX3OaCiBrjHrdU1Ps+oxSgVNuln6ga+chD7CYa47IYjGG9v2Ox8SxuSTY0tS6BVAPdMrfcFHVDAd7ZgScKaJXizZ47KMp1alxCUxBClJ+TrjVdwneqRaDWbjtQwqiYIyhVe4n8/HO0Xx22L8iBfj2whctamwJ0HGEmvh/HA6lQk0RIo72lTFeogHNWpSK4idB1eRoychPDqDT5BITPmaZSfioQkRyzDSiuqWzoYduKUnEqFqYofi/qNPS/eDRljGwZD4/5XnPILAPOfy1qpAiAThStkzsZ8Kj59tK2kdmKezEOy2nkvdTrWfbRZNmpMHftLQzhEajmkHtce+fJRhHKIQk1/WU3uw2K5fwDBQZijypU1uqWiIsMliYBg1kztHGXWcEossaKvFtqAtTZhs6lEzktR9wH4dH8C0sUJt2pO8MW2RQrlagedRRDlp0ha4O0MoGoO7/kmqrZCdXhGbi0hLG+LqJ6XTzc+yUq12Djvk3Imja+U7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3353697960469347247==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vmalloc: use shared shadow for sparse areas

TL;DR: Commit message only: it should open with the problem (large sparse
reservations' KASAN shadow cost), drop the function-by-function walkthrough,
and explain the eligibility mask and why the shared page is read-only.

> mm/vmalloc: use shared shadow for sparse areas
>
> Use reservation-private shared KASAN shadow pages for externally backed
> VM_SPARSE reservations without adding a public vmalloc flag or modifying
> existing sparse callers (BPF arenas and s390 ultravisor variable
> storage).
> Restrict eligibility to VM_SPARSE reservations that exclude VM_ALLOC,
> VM_MAP, VM_IOREMAP, VM_DMA_COHERENT, VM_KASAN, VM_FLUSH_RESET_PERMS, and
> VM_MAP_PUT_PAGES. Reservations that require per-subrange shadow updates
> (such as VM_SPARSE | VM_ALLOC) retain ordinary writable shadow.
> Track installed shared backing with an internal VMAP_KASAN_SHARED bit
> (0x4) in vmap_area->flags, outside VMAP_FLAGS_MASK and below the encoded
> vmap_node ID, published under vn->busy.lock so fallback to ordinary
> shadow remains unambiguous across activation, removal, and purge. Reuse
> struct vmap_area's state-dependent union without growing the object
> (72 B object_size, 104 B slab_size, 39 objs_per_slab): subtree_max_size
> in the free tree, vm in the busy tree, and kasan_shared_shadow on the
> lazy and purge lists.
> In remove_vm_area(), after unlinking va from the busy tree, store the
> page returned by kasan_poison_vmalloc_shared() in
> va->kasan_shared_shadow. In purge_vmap_node(), release that owner
> reference inside the existing purge_list loop after
> kasan_release_vmalloc_node() clears the alias PTEs and flushes shadow
> TLBs.
> On x86-64 Generic KASAN (page_owner=on), private leaf shadow per 4 GiB
> BPF arena drops from 131,106 pages (512.1 MiB) to 2 pages (8 KiB).
>
> Signed-off-by: Enzo Venturi <rx@enzoventuri.com>

this isn't a bug, but could the changelog open with the problem being
solved?

The cost for large VM_SPARSE reservations only shows up as a measurement in
the last paragraph:

> On x86-64 Generic KASAN (page_owner=on), private leaf shadow per 4 GiB
> BPF arena drops from 131,106 pages (512.1 MiB) to 2 pages (8 KiB).

while the middle of the message walks through which function stores and
releases the page:

> In remove_vm_area(), after unlinking va from the busy tree, store the
> page returned by kasan_poison_vmalloc_shared() in
> va->kasan_shared_shadow. In purge_vmap_node(), release that owner
> reference inside the existing purge_list loop after
> kasan_release_vmalloc_node() clears the alias PTEs and flushes shadow
> TLBs.

Could the remove_vm_area()/purge_vmap_node() walk-through be replaced with
the reasons behind the eligibility mask?

For example, the message never says why the shared page has to be
read-only, or why VM_FLUSH_RESET_PERMS and VM_MAP_PUT_PAGES make a
reservation ineligible.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49177752880
--===============3353697960469347247==--

