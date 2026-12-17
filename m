Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4143F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdG/kQut
Received: by kanga.kvack.org (Postfix)
	id 1EEC06B05BC; Thu, 17 Dec 2026 12:53:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C5AD6B05BE; Thu, 17 Dec 2026 12:53:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 102EE6B05BF; Thu, 17 Dec 2026 12:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CFA2E6B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:53:01 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4E83816038D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:52:56 +0000 (UTC)
X-FDA: 85554220752.15.66AAC66
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id A2095A0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:52:54 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YdG/kQut";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797529974;
	b=RFov53xtIAOnP18CIeVwMpOumrGFJcgrMRvmulgHd8n5AG2zfDUtFTSj4zImln5SYdoHZR
	6ET5Wa1QuNHyeBzllbjn1Y3zVSeDU+Mf6U+eTNiI/13jB+LeNq6dySBY/XtcT+IpAD591s
	hmyibEQ9xSQ+HZYRN/bgjVOdPWxHTmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797529974;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7uq28dqejJCbCdQEMKiN7mEyYgRYfY2KRFZOyKVhO/0=;
	b=CaMcItBGBCjN+6PooiKeWeoZy7XOwRTbHi9xtWUE7uFik/k198rIpzmirVmy7SUQIuz7pq
	tJjUqYn53xSal0HHkpIHJSGtvZV0Fh0DYFnBU9jhzwyFIvJq9W8DjHv9Uku2qei5C0Q5vA
	oJvN28/EC8tHlzttnMkIwFf9DnpWu5M=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YdG/kQut";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCFDC6011D;
	Thu, 17 Dec 2026 17:52:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E881F000D9;
	Thu, 17 Dec 2026 17:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529973;
	bh=7uq28dqejJCbCdQEMKiN7mEyYgRYfY2KRFZOyKVhO/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YdG/kQutBKVTaJ187VRLH3KKANNEkQcC07jMwXU2lnsLqaNSBdd3vU1fWV5md27yU
	 yu92vbJR7UWltEHNSUhCUMHTtPty22oomDZyiqCdawqGMkvIMK+hobKSE0ZfOZmwRc
	 OiVOpZ5yBjcKja0txOiNeum02AJrzQLEEME4lCaiaJ/fsyJicv57zzoku9EpaCbZQT
	 qpn0jvSljQMC6loJYK9UzCE9v4baOvfw5KYMb5ifm8cp8b1hUzEHX32NLX2qmL/Eb4
	 KzO8aKX3naxsXDcW/ZppxWAlRX/tJWXH7oYgiSEuR8qjXsK1HmUhe3RVSebyX+d+66
	 +frlXRWXGp8Fg==
Message-ID: <sashiko-outbox-275830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] mm/madvise: don't hold zapped pages over a uffd
 wait
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, =?utf-8?b?SsOpcsO0bWUgR2xpc3Nl?= <jglisse@redhat.com>, "Felix
 Kuehling" <Felix.Kuehling@amd.com>, "Alex Sierra" <alex.sierra@amd.com>, "Alistair
 Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, "Josef
 Bacik" <josef@toxicpanda.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:52:52 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9fteie6egumuzgsk9k36qduci4i3oast
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A2095A0007
X-HE-Tag: 1797529974-371312
X-HE-Meta: U2FsdGVkX1+A8cFGyNPVwthmYX9I7tiVKivKjl9Xua2D2bGYVb61JjYpFad9OWCR3lIJI6byAIrbx3gKogYz+n8HC5zxQal8loZjtyycml3Vq3VSTbLbMziXHIgKdEZTvT7wf2kRz0+00GVQMxcIm3Be40cXgFJDpeUvopOaKOiQasbFfGF+xaJpAt5d9sWNHNopy3oRxomVX20gwqU8ZJC1DG5jDrRpbqo2hUbTP6cQBiTzWVc/Nby8PoSG+npAZ0Y5nvKm5+4LQVUiRnbSYYbiAmqnYGFVIYM9A0oq15IzJE0GUjY/4Rek8/dw7L9nRw8TaqAYQa706lUvv0otvHzcRAg3CDl57n8Zy5WD/3trpVjGk17Py5ztyLlSk7FOyALdYooZ2R7uJIROCwvBsIcrFVuXYKgvJycGpKBeJ/Pi/8iQmQ+bP/C3pQxXZJH/CLxZS9FhG239IOKCauns02lLwcjKP6z4bVMQ34a9Zo9eKb1MGdBNw7xmpM1xC53AREitwNxuSBcil4IYm3tPukydKfO5yyc5ZWhp/8SCwk1EC43/ap8vaD6lXosqSd7jao6ZLaW+28OxfXhr78CMP1fQPYNCMVlGrVL+NR4PrFRfQH4SXU+wbtA0iZkofJe6kuGTq1iile0gDIZvftcuVg401BWNOlF5vWwcRo6U8r1B2hzWevLblDfMHbkMaOUktaK5hNbzfWt+54+a2u0Yj/JKEFL5wBh+lbqMaCZW0rHX8GzyTQyFgoNWxotuf2ZsR7ed57Hw+MlolUJZTf9OUu8bmmyAuxR41hCZRDFbXJFIcQBI4Zy3CFfWqXWZBejn4tj5L5h9MD1kWoiOlKxM3jZfT1s2w93fYlTqw6YLEFz2hHMRWAY6lkPu1TleAVmEQReAYRVTyqW1oXn9YuVDBtpiCdjTUm8uJ5fvtBViZ4+2tQl90fvxWg8EPFPdEoTDtLgCxN5o1miWd56Rb8G
 9N0QD4qg
 WFwfJUOzfrqLTRSIqax64Rpa1Wzqjo3qGyiX1HEiLa/YhwWNUQAGQjttQ/dd8Mq6XtgeOtPMys2hVYydNA4J+OUTrLem9vhqFiJlpzqBfSLuYqpWF9Gs+nPCbqr3Bym3kAkrMO/U4OgguWVEwKFtEjnKUTVLtA033Z+ckg6HU1Dc88LNar9cnIZ8/adJ3oLBUjSZYLoNoqLhM3YIeh00iV3Kp9z7tx1R6f1LLKS4ZAOUvz2DtqsVH45yZMd6oe5DrHIdhfK0p/cDSBnUXiDWv7o+ZxpMvYjZbzqnvnZ1+GNdgBrMP74OHnD9q0HHUwcR8PL8azetmhCFQRu1HVvL4SzubYSgptucWNoepn+lm9bTx5P/YfadmXATWGfFsSzukfoxjEKor4sitV2GQg58VEnJ7/OboGRCqDTIUE0r8hLE02rtSsk5TG7NIPFnetmfqI58u+N77+AJ58DCB+D/q4Ka0sCx0P8w1X5bEbQ58v5SDbhmHpHH7TNBigLMsXddCMHxMyr56N1Aa+S/pct4IpeuSx7VBNrT4z8z3Bb3efMV2pk0jZ+bsnu9W5cQiX28zAJpWIzP/BdwFpsxq3fWVgvkJ6bMeAUXXld+678ZvunVF1ccKeYl4qSGEnF1pCpPYvnn1kNrzhnx2/zhVqEvSdySjfYvla1rSMAZ9HmNqte6gr0xxGbW4dOCq0/TlaN5X+V7K2KFbn4REEsPEWvxJyNTRLjsHK1BOOki8L5BOKPIAyFjp2D5PAfGlgSBR4kavAEWqF+wqGU2U8BE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/madvise: tlb_flush_mmu() leaves mmu_gather active over
  uffd wait
- [Medium] mm/madvise: userfaultfd_armed() flush defeats mmu_gather
  batching
--

commit 7976ceb78bf8c573058580afac9e68fba20d571c
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/madvise: don't hold zapped pages over a uffd wait

This commit flushes the batched mmu_gather in madvise_dontneed_free()
before calling userfaultfd_remove() on a userfaultfd-armed VMA so
previously zapped pages are freed before waiting on the monitor.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index ebb4ce7daf6cb..d59d1ef7581c4 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -929,6 +929,10 @@ static long madvise_dontneed_free(struct madvise_beh=
avior *madv_behavior)
>  	if (range->start =3D=3D range->end)
>  		return 0;
> =20
> +	/* Don't hold on to zapped pages while waiting on the uffd monitor. */
> +	if (userfaultfd_armed(madv_behavior->vma))

[Severity: Medium]
Should this check for UFFD_FEATURE_EVENT_REMOVE instead of
userfaultfd_armed()?

userfaultfd_armed() is true for any registered userfaultfd mode, even when
UFFD_FEATURE_EVENT_REMOVE is unset and userfaultfd_remove() returns
immediately without dropping mmap_lock or sleeping.

On a multi-VMA madvise() or multi-iovec process_madvise() over uffd-armed
VMAs without UFFD_FEATURE_EVENT_REMOVE (e.g., uffd-wp dirty tracking), this
forces a flush per VMA or iovec and regresses the batching from
43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]").

Checking that vma->vm_userfaultfd_ctx.ctx has UFFD_FEATURE_EVENT_REMOVE
set, matching userfaultfd_remove(), would preserve batching when no wait
can happen.

> +		tlb_flush_mmu(madv_behavior->tlb);
> +
>  	if (!userfaultfd_remove(madv_behavior->vma, range->start, range->end)) {

[Severity: Medium]
Can calling tlb_flush_mmu() here leave the mmu_gather active while sleeping
in userfaultfd_remove()?

Unlike tlb_finish_mmu(), tlb_flush_mmu() does not decrement
mm->tlb_flush_pending or free tlb->local.next batch pages.

While userfaultfd_remove() drops mmap_read_lock() and waits on the monitor,
concurrent tlb_finish_mmu() callers in the same mm see
mm_tlb_flush_nested() and escalate to full-mm TLB flushes, and concurrent
COW write faults in do_set_pte() issue extra flush_tlb_page() shootdowns.

Up to MAX_GATHER_BATCH_COUNT unaccounted GFP_NOWAIT batch pages (76 KB on
64-bit 4 KB kernels) also stay pinned per blocked thread across the wait.

Finishing the gather with madvise_finish_tlb() before userfaultfd_remove()
and re-initializing it with madvise_init_tlb() after reacquiring
mmap_read_lock(), as vector_madvise() does when dropping mmap_lock, would
avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-some-more-=
ai-fixes-v2-0-547e9a8dd805@kernel.org?part=3D3

