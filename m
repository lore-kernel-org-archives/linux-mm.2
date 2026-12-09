Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C100D606A680
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdgStuLw
Received: by kanga.kvack.org (Postfix)
	id CC7036B05B0; Wed,  9 Dec 2026 04:07:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C51C06B05B2; Wed,  9 Dec 2026 04:07:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B18D36B05B3; Wed,  9 Dec 2026 04:07:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7F3D96B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:07:51 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C2A271C378E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:07:48 +0000 (UTC)
X-FDA: 85523867016.16.12FDD1A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 09C8014000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:07:46 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FdgStuLw;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807267;
	b=QgLunUz3Nhhy9yHuyjSoVoQHrgZ7q9tLxpcwHSKvoUnZ6wwRiqNoI+3Ck6Vx7tFiq3yRDa
	AQHXh1ex/3Aa3tfZuEr9sF83T7Vh22Ffyc+EvSkuL9jnIvkHt7+9iW6A5J3KX6eUlZhr13
	FnFwr+XKnh2cxuFP2Bkl+9JfDbhBkjc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807267;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Urnp8Vd4LVE5h9bM8pnnI9LfyTlyU+J7nsWE5zgRu1I=;
	b=sf1O5J7B9pt2rxV86Soubd5pdqkCnzQJsJG9BPuelMOXsMt9NSialOFLfYTnCSz4tEOw4m
	HxscYquKNHgVwWMdLYojFHGIPDYhj9aav//PqclMvv0ctVsCnYR8tHGAnDuD29AOYvmbuk
	Rc9Bo/xvDwV9NA6Ps/KRsvctbro2w50=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FdgStuLw;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3662041FFF;
	Wed,  9 Dec 2026 09:07:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF0071F0092B;
	Wed,  9 Dec 2026 09:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807266;
	bh=Urnp8Vd4LVE5h9bM8pnnI9LfyTlyU+J7nsWE5zgRu1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FdgStuLwmzr97rgpFQq+Em4Dtbo9BtvaBBgQMjvWGfgIxkXJzzKiJaLWDjZEwjdxR
	 1o7xr89rq75q+D/X+xp4bJ0DgiB3iIsQ9d2RmHKTSKKONAdAfBA5/o5vvsyXFJVZu6
	 tFnWUFczUTvDfU/gGR4F08miFw71tUI1BwML0J2tN1xGRYCuEHFZEyNLzNMcCx3oBu
	 JgBF77yWM1fyrUa9PdHot0dpQbPtFztkJQ1+7+ON5Osdo+XVwgquG3NPGG2BUPwteB
	 OvTB8qOk2Kv6sRroii6/M9g8WuzbZgdiPeN9adptLv9lR6vpiz1HA1khdNUXiXKC44
	 NcnAD4KLniO8Q==
Message-ID: <sashiko-outbox-258345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm: Don't over-/underflow lazy mmu mode counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juergen Gross" <jgross@suse.com>, linux-mm@kvack.org
Cc: m.v.b@runbox.com, "David Hildenbrand" <david@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>
In-Reply-To: <20261208090342.2546852-3-jgross@suse.com>
References: <20261208090342.2546852-1-jgross@suse.com>
 <20261208090342.2546852-3-jgross@suse.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:07:45 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 09C8014000B
X-Rspam-User:
X-Stat-Signature: g58pcf9o7o8uf9tnygpq85iic3p5zc6j
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796807266-87545
X-HE-Meta: U2FsdGVkX1+mAKcj+EnWWYUs5/D7xAJWbZNfmIoJpwMlRHrNCxZq+isnEQf+U6tdw+zA2vJJTRVcK1TNvcWHzBYYTeVIG9w+plSAOthgkZ//jhMz+4Oe4++7Gl4rUeGzRMl/umS4/oDREsp45Clsmx89w1nvjd4lgkfF8PscoW8Jna+IWKBDOpexJUlFRspGN0fpLfffI0zjuh6KLho9f+5EtMEd3Ytt9SZCfH6DvaIIELbwmN8iXcOTFMroJZphClhSav7Wuhx4X42wot05/GzGwV0hweillr3P+IyTOqid0AuSbwxERwjH3SVgnZQPJrzTqo0MOgfnIhx/PJ6xQH8BRN52goo67QKSLty53Hapc/wX5Y7zf0opbr5pOYxAjEIFS+D71LvXn8D17GNWfJcvqTegCrOt8c3NQFqY2xbmryBgZ1G+1iM4nntpEgTcBfchyd0A320SSoUzSLOcAChNU/jS+Qebd72YJrskc95BtZCvilyw5IwOiIBbPh4ukVLM8XFRmHxlL7+jj/OQmuw6cguSab1z7oHx9wYPXwS+e2HBtwAYrIWriFUqATsxykA5yOeCKc4qEy4yK1XdVRsn5NmPSJafdikKalOp+br/K1rcYm8Plu0jWo6Q8SEfVRblsR7yx1JXiGkit8d1P26Gw9S17jorpcUc6ETeHcjevZ887USdNvuK9+CcoHbSk5WeoOowjexLa/bDKv0OEKtTXGZXutyLqxrBjwYQwtjY7ZZ2Mk0Qwx5Kc3LxeMeuIaFtyzBSwxTPxn62lfxHHII3oME5gztZ0no7KFhA/uqeyeV2p9CKNVWg898LL37QSeNBFe3VzhSmhpciencYQg5Rct81WAzdB2lWD0NWp08htO7ei8HEZXdJjgSX5JZKdYuw0mBpM/i1Hm2lR16p0Rf5PC1IwXopRz/VoM1VPWmQyJ49NlRRnqFBFVA+LIuMqywhZLMfT4xjAuuctis
 PYybPXZQ
 qk/2wbYXh2eHMD8gIYuSq9VUz8zoS2MRL8zjpKmSltGa/ymmseCV+ykWCDyjwaWpjvMja4fGf0WBSDwNyBlm2J9Aaj3hoJ7/70XK5xdichUvGm3zvcjNXSE93cDqqY6tyC5h7Tkj4OucvoR2kF9MgCszKxzAK5lYIRSXJG+OKMfVAOjdD8MPEh3fd8VkIsjqJ4f0TA6DX1kBrCd/RmM2x/GVFjwSl+jKcyADaUX8URT7JFMNh3oaaR2Om/wC/ffxCn2UCSjG42DwQvCe2Yi2BWWwNssT8FRd6Y/ghLlpxZbRVfstG9vfve7JsKCZmGxXKCLZ8uVq5Ep9L/o48/veUnozYfPKRocttrYtzlB3NpweUXmSLM/XEUdxHw5+SmYvCPD4t0iUpTvbXboaQgXP850qaNGJ2Szy6DwPOCY40tudH+DS6vQCiILSpX2/FpQhU2rO2cbTWH2TELBsxj0azGxfWXAL2kHVF/j57l1opFuRf3fLLy4MxDwg4M+bepRkEOrGZl4OAFNf91a8R3EKIQkpMYYUUI5Mg98ZdsZ/BOHlPkeA/VpxfZzMkt5DqssqG/JQWpGquQEpoE6NvvCEo61JDsoktl/snDOnLHj3+AWPclt9gKTJuHTIaD47VKCzK7BOY1CUDGqAZ+wiT+ELea9af9H4O1SBHhvrOf4yC4PFGUiNxkGPUlRTYfNsCfhFf/3GmlE7iep0E8y+DFCoeQ6Cp0gtqjhhrQIVgsDj7UJd4DhrmVkBTrPvW6atlSZbxheCb94zsaGAjlZMEtn9xGP4OymgNv5iPthCQwMN6fXe3hY30WXq6W2zWUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: lazy_mmu_mode_disable() still flushes arch state when
  enable_count is zero
- [Medium] mm: unthrottled VM_WARN_ON(1) on saturated lazy_mmu counters
--

commit 4d8f34ce0dd4794c01da8ab269cabd8469cfddf6
Author: Juergen Gross <jgross@suse.com>

mm: Don't over-/underflow lazy mmu mode counters

This commit prevents the lazy MMU mode enable_count and pause_count counters
from overflowing past U8_MAX or underflowing below zero.

> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 8c093c119e5a8..f6086cfd45a5d 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -265,9 +265,9 @@ static inline void lazy_mmu_mode_enable(void)
>  	if (in_interrupt() || state->pause_count > 0)
>  		return;
> =20
> -	VM_WARN_ON_ONCE(state->enable_count =3D=3D U8_MAX);
> -
> -	if (state->enable_count++ =3D=3D 0)
> +	if (state->enable_count =3D=3D U8_MAX)
> +		VM_WARN_ON(1);
> +	else if (state->enable_count++ =3D=3D 0)
>  		arch_enter_lazy_mmu_mode();
>  }

[Severity: Medium]
Should this (and __task_lazy_mmu_mode_pause() below) use VM_WARN_ON_ONCE(1)
instead of VM_WARN_ON(1)?

Because the counter now stays pinned at U8_MAX once saturated, every
subsequent call emits a stack trace under CONFIG_DEBUG_VM.

On x86 Xen PV, xen_start_context_switch() calls __task_lazy_mmu_mode_pause()
on every context switch with preemption disabled and rq->lock held, which c=
an
flood the console and trigger soft lockups.

> @@ -293,7 +293,7 @@ static inline void lazy_mmu_mode_disable(void)
> =20
>  	VM_WARN_ON_ONCE(state->enable_count =3D=3D 0);
> =20
> -	if (--state->enable_count =3D=3D 0)
> +	if (state->enable_count && --state->enable_count =3D=3D 0)
>  		arch_leave_lazy_mmu_mode();
>  	else /* Exiting a nested section */
>  		arch_flush_lazy_mmu_mode();

[Severity: Medium]
When state->enable_count is 0, does this fall into the else branch and call
arch_flush_lazy_mmu_mode() while lazy MMU mode is inactive?

On PowerPC64 hash MMU and SPARC64, arch_flush_lazy_mmu_mode() accesses the
per-CPU TLB batch via this_cpu_ptr() and relies on preemption being disabled
by arch_enter_lazy_mmu_mode().  Calling it from preemptible context triggers
a CONFIG_DEBUG_PREEMPT warning and can race on the per-CPU batch if migrate=
d.

Returning early when state->enable_count is 0 would avoid calling any arch
callback on underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208090342.2546=
852-1-jgross@suse.com?part=3D2

