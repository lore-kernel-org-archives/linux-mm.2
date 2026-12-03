Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17CB8606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8BxUcNn
Received: by kanga.kvack.org (Postfix)
	id 9243B6B05B5; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AC376B05B6; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E8FA6B05B7; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D9416B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C055914011B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:50 +0000 (UTC)
X-FDA: 85503699540.23.A4172A1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 06AAB80005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:48 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b8BxUcNn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327089;
	b=m7TxqfUZOl6KG9u79xbfxMiIKY8s2M8ABjCRwCDzpNyo4nAPmLlcg+OyZ5LNLzCixst3ze
	5OA5dDnzBbPgCqhO6fM7cADbdM1+a/XZ3n17vFDiKi5PM7MH2pIktfb5qM3p3Yrl0OQOCe
	d42O/8HFMlJhWcEDxL8ov2GG40ptVbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327089;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5BgUDUo0EN5nJiVogU5S0OwnKDvPscQq9rV8pZoKlu0=;
	b=MqDX1br9grPqBB58AJ8oDe5Q6vjL10y+gjx328tnyjSwblxGiIZ+r8wxdeFb5T1s8E6fs7
	fW6Z2K1rs08lBO6tgx1dtyoTZBEHVtczheq1hyIhU0oWXS5daedBFHJW8vTiSvOo9XtCH2
	DLvJ0TwSWChWJnWGjn6k8JFYyvvUgxg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b8BxUcNn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48E8F413E7;
	Thu,  3 Dec 2026 19:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4B181F0092B;
	Thu,  3 Dec 2026 19:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327088;
	bh=5BgUDUo0EN5nJiVogU5S0OwnKDvPscQq9rV8pZoKlu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8BxUcNnaG5rxteDECIdVGjEtdCxJrWtNvKunWw2uhlJEgfd9pcbk23bsmJfF3F4E
	 aJCzsuBU9P92VhnnENCxtqY3PblX0bSXDoVoNOBsXkXbkO5YB01u4bdn09cniEBkZq
	 mAIZ2W2/TXeoNXrC1jqTA+keuIAcIGtyYluQHewIwU9gUeAvfqL4pbk60+sP4/4Uuf
	 sEhOHB9218WTyCFPtnEGV7qaB964SjcEVBhiNopRcRR7ia1UZW6LGE/XpYqS7VHWTu
	 L/A4+HRCS9acDe1G32cndV36bb9gWsg81x4gxaZAi7tFS5EiqaKXIYxNwjhJ82frA2
	 Yh4bPJQdRgqBQ==
Message-ID: <sashiko-outbox-248544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed
 vmap_page_range() installed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Ge" <hao.ge@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Potapenko" <glider@google.com>, "Marco Elver" <elver@google.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Christoph
 Lameter" <cl@gentwo.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261203092728.157806-8-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:44:45 +0000
X-Rspamd-Queue-Id: 06AAB80005
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: rzqies3k1gq16rwq6688s59qskmg4j8w
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796327088-308881
X-HE-Meta: U2FsdGVkX194EgZs16UEKA773WSQfyTHxbS5kK19kYIFKvkjlwIUQytFNw5hlAGQ92GXrqyeOqZR6zKAF3EjNAMXORuT37dtpoVdADScDxh2mf+FldR1xweSMXKoHTCSNCNQHrfWOzMMrEowlh5rNLZ45lQUW4ByFoukE62pOML0MCzWUWHWjIBDEgCy+OlO+SM6IdVqfibJk/Aebufnz5qXZLfCOr8QAJAJhucjMtDDIR7P91QWBEP1l5mWh31/Yj7ILIftjulKkEwnZsQ7te3IViRGvypg5V4FIWL0Cpfe1pvRC0B2hmHbv0h0tdZWLDnw3i6DF1QO5p/Bf4MVnyE4fgz6W74zqWq983f34jo7oKWRSiyyQJxnIWdcJ3gahe3hYNlci7k6TTdyR4JwSnurkkwZctdgPe+QvJ+umQJU288on88w3YdSoCB3qtxE7V8gSGKXyut3e+O7i/GvWs1gA+FqhOp4UUZa+PGLjdvRF28PphrsnM1Kho9gV40VlChQkKWqeO2c2rSQPdNpeHE6GK9M4EscQwTpU9sEdPK3WjqjjMZFu26GLCdkHgo2soPfERTIvup11qrsUpKeo1iUgbsBcciVcHAm0/clgtj9kz+hiD5wfsG/N0ic/CfjqoZjxAFJNzcihzLpNbTMCi4sIPMD6qJhbRuE3yylDXoW4jH9G/VzFDKmscloOS8StYiGyHbQG/gn83JcD80uGzD5m2suegcXxmDkrABWox+pMSIxRO1gq49653NyXGM1ywlwJ9tl/3B6Rn4NuEcJPlVP1o3ueCAS5xlqvX7Of7P+afKc7LarQxYiGFQW34NSrqWjRfFWQiIfrH5fTCXOEpycf+/AwsXsdFOtBjug6Lx+BWlavz1wzcAZeDQLyq1IyLScbIte3c79ZOi5+ytfsb3b30LtDddmiL1AMXi87xyCond4YJIt4yiU6q6+3J0qjbnHiqSj6yAX4x2dOJe
 WoCI6kac
 4Y8QADnyvPJApZqWbrA7HDX4CPpZCKHXc+eZhmmc4YVIxMGbIOwBs+gmrEzNRjjLzaqs6JpOovWrjyMpVTt0qh1vEdkiqo7QMpVzDJGrdItX85LycJUjYMSd/vimLpuoQPycenUO9TxPtJopdfy3MKk160YsbPkVQtLScltMcEELAwt8kaUmyoDDjJOil8NzKuGxp1ApvXCGjo/1A498SDwqoWEDLiAj2a17WrEMirGy9ttTLZZN3l5KVLT3x8ojiLpHoiCPYM9n+0T6vjvOH4q2DxpgyznewIuKzOelwPSOyWD0EXURDIXHGRctfyc6UkrezYPiwDix67UfIVjq1DyHeevHGQKaKwVbVLiNU9OXZq+DY16y9wVt3e4Ik+3PqchHIjNij6i7limrwrRn9OCvf1p5ZQvj6i4geMoHMkQT+a1D4/r7VJ42VFwRQGvWmW2Ar5OvblBuFQ2BzxZk+6aTz0CQHYLHYQvJbxTZP2APVGR46aTEGH0TrNpP0LGiF341vAw7/NlZBnyXIlUw8WsC+ZVnQ07M1pi0bVRafxGEBXNoj6IxcPzaBnIWMgzoPAFwU9iRvxGGFgO6EgbTOrmed/4RMmH5FBm0//Eut/RMDRKKyMlqf7vGTpOPfdYe9Vk3jOGrrEFPp1vBWeY8I0EKTgkDlGufKMEmtvRTqLMPUC1/W+MiQ27c4/smYtmucbtFcHZsd+UckbG8e1aUkM4n0tP0cqtFY0H8RQJYNMUpbDSlg/jrBCPzwrLXtZaa0hXwFHoZXLUY9cSXNbbpwZJBqU1ubVzBoQb7paLYlwN94PtR/2ndVe9EoRAwYM4U3MiaZb+Uxznzd8OLd3G1DDtRKhOpW7+wEsM0I+JV5lyeUs4dAgbRhYrBN5cc1hpIybdSq/2Ycew7YeksqkpB1FlWU99IOeFAxqP7Aqxt4ED+K64m7s0zkHzEC/ltpg0m+PprW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: vunmap_range_nokmsan() sends SMP IPIs despite
  atomic-context contract
--

commit a6c5a3931affbc3848f78bee8cb75dc56e46f428
Author: Hao Ge <hao.ge@linux.dev>

mm/vmalloc: undo what a failed vmap_page_range() installed

This commit tracks how far vmap_range_noflush() walked and introduces
vunmap_range_nokmsan() so vmap_page_range() can unmap partially
installed PTEs on walk or KMSAN failures.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 8540f20eb9b6b..7ac74a866408b 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c

[ ... ]

> @@ -552,6 +579,29 @@ void vunmap_range_noflush(unsigned long start, unsig=
ned long end)
>  	__vunmap_range_noflush(start, end, true);
>  }
> =20
> +/**
> + * vunmap_range_nokmsan - unmap kernel virtual addresses without the
> + * KMSAN part
> + * @addr: start of the VM area to unmap
> + * @end: end of the VM area to unmap (non-inclusive)
> + * @can_resched: whether the unmap walk may call cond_resched(); pass
> + * false from atomic context.
> + *
> + * Clears any present PTEs in the virtual address range, flushes TLBs and
> + * caches, but leaves the KMSAN metadata to the caller. The undo paths
> + * use this for a range that is not going back to vmalloc, which would
> + * flush the TLB lazily, so nobody else flushes it.
> + *
> + * This is an internal function only. Do not use outside mm/.
> + */
> +void vunmap_range_nokmsan(unsigned long addr, unsigned long end,
> +			  bool can_resched)
> +{
> +	flush_cache_vunmap(addr, end);
> +	__vunmap_range_noflush(addr, end, can_resched);
> +	flush_tlb_kernel_range(addr, end);
> +}

[Severity: Medium]
Is vunmap_range_nokmsan() actually safe to call from atomic context when
can_resched is false?

flush_tlb_kernel_range() (and flush_cache_vunmap() on PA-RISC) sends
synchronous IPIs via smp_call_function_many_cond() when there is no
hardware broadcast TLB invalidation.  That asserts IRQs are enabled and
in_task(), and can deadlock if two CPUs wait with IRQs disabled.

This commit only passes can_resched =3D true, but commit "mm/vmalloc: undo
what a failed __vmap_pages_range_noflush() installed" calls
vunmap_range_nokmsan(..., false) on GFP_ATOMIC vmalloc failures.

__get_vm_area_node() only rejects NMI, hardirq and softirq contexts, so
an IRQ-disabled task (e.g. a kprobe BPF program in
rhtab_map_update_elem() -> rhashtable_insert_rehash() falling back to
vmalloc) can reach this on a mid-walk page-table allocation failure.

Either defer cleanup for non-blocking contexts instead of issuing
synchronous IPI flushes, or reject IRQ-disabled contexts and document
that IRQs must be enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203092728.1578=
06-1-hao.ge@linux.dev?part=3D7

