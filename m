Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FF92606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejcdLemK
Received: by kanga.kvack.org (Postfix)
	id 0BB366B05BF; Thu, 10 Dec 2026 22:26:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 045626B05C0; Thu, 10 Dec 2026 22:26:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC3B46B05C1; Thu, 10 Dec 2026 22:26:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 231E26B05BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:38 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EC64C40902
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:36 +0000 (UTC)
X-FDA: 85530264792.13.B162AEC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 48D0C40007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:35 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ejcdLemK;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959595;
	b=otGDKR+TBjvmXUUCXfg5CzYmXz5e27USwitD3D+XF/SMdFtwsCBS73ffWNgULVEo34Dm9H
	xffKl4I2iRFjA+ZIvzVU2v9HEQBOal81RJKZhynJIx3FqL8xcGo3P7PJxEU7rLs7Y066Z/
	rEXD4KFPJ+FlGeFb8e379SdAvsZrI74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959595;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cfe5lkjA0+3RBuWxmd+68HmRoiJ0aCBHYEQncke3Ibs=;
	b=69JQqaoj9cSGxoQYKXJxo26YrCiHlNa33BBwxoFmXcWDO42ae09aVE6Typj3H44LrhycYS
	x3HuwvMiXtLMRyifYuDRnexhrjP0AV28s1cbEJhZjrXYS1mMHtMP1dUfxdWDzZJ9BmgsXP
	OMojtBO3vE5uYS2J77/Dv2yfVkICWaU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ejcdLemK;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE2CF6242D;
	Fri, 11 Dec 2026 03:26:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530D91F0092B;
	Fri, 11 Dec 2026 03:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959594;
	bh=cfe5lkjA0+3RBuWxmd+68HmRoiJ0aCBHYEQncke3Ibs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ejcdLemKRYQn8UNGXdgsJS+UcgHfENC/NGNQJfdeS/M6UdXQIHJtVLrzraCo53HXI
	 lyP9vjJVTVnsXPIegt//uLXCvq0NnU84YTnajxXUSNuoTPSXKVx2OGsWHFzpyzfOnO
	 pN8IQ2Fa1Y9EZJjWMN6QLkr4A7APedOWXBGM2NPy3YW5Cp6RYJnZ7WLErkwmlVSL+z
	 CzkP+vYlo+58UzJVLD15zIvHDX+9+8553wwN4xaeti0rvUnhxQTlVqDh+ZdP1j+C7q
	 CutkRL8UfrisaHYJ7wj2l8FKTf6En98f2LdkdQh/JcSYgw7OsSjIJW2vkwlVRLPhKt
	 gL9vkMHbGGtcQ==
Message-ID: <sashiko-outbox-262503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent
 faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qi Wu" <shijing.wuqi@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, linux-mm@kvack.org
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "David Hildenbrand" <david@kernel.org>
In-Reply-To: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
References: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:33 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 48D0C40007
X-Rspam-User:
X-Stat-Signature: pfnrxxhy6tz8wzyfs9xoef1czs8o7fje
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959595-407839
X-HE-Meta: U2FsdGVkX1/S6dw0kQPzqoKtCq057cZewoQbaoZ2UVidGjtVOiM+0zi4eNkT2a403uReV6RLbg47xARBgts8esgidCMkZn7nRJHicEv2hlYpPE6H+ArZUrZIpktHqZPtw2cr+Z24f948F9XCB8dt+SNIrD4iRNavSYMeYqApqDBgYgf8seTxeM+owdCnsDL9H7CgAg3Dy2q6pdiG15z3v6THLVU+hkaX6SgdInGdnNCpwsfq70hDUqf6bOUsOfhji9ppzKaJgIZ0hdnGLgdGP7rVAbuR4B90wjlJAFX/g6t/TdvvV7tSxRzAY/saMz3Sa0znjMtWQwRb084ZPlWPo3As8N0aB6PqopiLZmhHlWl5sT/+ctnq72pNNjhY26haP0IUmil25aRrEbrzcXFoo0MT1l6YF5Rpy+4XL718VU1jcxZ2iTO+LMrTKmgzFgEovsrtTyBH3K3FMF/cz+k2mEzpdgXtfUZyI8jaqM3mODRXIz0vyT6BI3aTGVrS/pjxZqAdgBakWyiquD0evM7lXSjFRWdAXtPNv0c7ZbCLciyeJAf15Hx2jvm5+OYas1qyEqcJufxJMOXqdUrfCHees0jarSoqs2+aVsFR85qwtb31E+Tr1V6PoruRM+mGhejh86YtvKchUuYXcnn4Ot4Ds7k3dDkRIPMIJssaJnrPMDbwAQScai0j6x77u5wlok2wXQ+7mVK3VaWnLjMOy+MlFo7IPhx5dE2MUD/DdcVdh8fX6U5bS2bhRUSRKyxMlOs/SmDYnz5kuYfX4TjyMGe4sQ1TGDK6hloRdMssup9DfyzEmZl85Z8zZlLvapD5cDGjz8EuHDhvYXjKn3LhRhlE4betP+wxkaB3AbyTmr2koXhbPrL6wf6D2069Ee5DKN2HXJJMSSytfVxPV2ydmhmPc/fbXPO2FKIVlW097z1+074OsXCCOz3w2ZWCKpjPYq6w0rbup84D/GaostPqCnE
 /cvULEkZ
 Iv3miohrsd9OtucjKi8GsxCPv1yzcRINndz7vbUXvsRVdgyqigWpFppbY0t34w+1RALIjFAmvJwZa4qLQfNnIRHU7YuUsak1wFVz8MRR9My9xPmR2gFc1OvuaNvPK0OdWgnkDcqHXI4kJjSKi5AWRxkHLCo2CJSyoFYNnntZh+HhICx13Fewiw6q1QVF+hANxS8C7LNv2Pds0/zDgZ0XOk1o9RoM17ek18Q/FnBjFzJmB9ra+fPreagtOV2nBTjQQob3GzhTG86BbAq8c4mv7RDNF/sk5ID5+jjwzGukGk+Fy7tZgWWA8NslB7OQw103FOa/cxyH1pqUx10LBdmYwCF7crLiuMxMq3B4ZwYawAPU/fNTTFqP0gmbWdp4mcXzuvcBUr/B0UjYvrYc4SkQ0UiDRnLoCpE2XLjkEbK1G8dxTZkDcSUc3L+ODD0AezHOTAaf3kX1+vdJVPkmFxSF4+mXj+z6MjkLRSqJa7kULLnIqHnbNcaIV+HGtQ33pu5Hm+VpIeqYtFQ2z7qj8NhhOyB2a2P6Q20Bml4Hhgl4oewz6726FVIOXNzuRwYnZQlmnEQtebo1ymif8VJr0P0H9nKRkfkkVYVxy7ndqg+LXFmceaDVpsYBKUK13P59VphxV6T0dEr18BEdD4lM0oG1IsQp5RvsLmeUoEEgF60/KU2ZJGlPEIwcOymF67lRFzPmwn6Q391Ez6itQBaDVtc/RfJWs/pAPEcucmAZVY9Y0NoZB/XhXVIWDlrcwDC++AFSsvirvHlpFOW8nFp4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/secretmem: alloc_lock serializes faults across distinct
  offsets and IPIs
- [Medium] mm: unkillable mutex_lock() across GFP_USER allocs in
  secretmem_fault()
- [Low] mm/secretmem: unreachable retry label and -EEXIST path in
  secretmem_fault()
--

commit 70dd9647cde2f2a0b22fa19044bcf4c5ce6aaef6
Author: Qi Wu <shijing.wuqi@linux.alibaba.com>

mm/secretmem: avoid spurious SIGBUS on concurrent faults

This commit adds a per-inode mutex to secretmem_inode_state to serialize
folio allocation, RLIMIT_MEMLOCK accounting, and page cache insertion in
secretmem_fault(), preventing concurrent faults on the same offset from
charging twice and failing with a spurious SIGBUS.

> diff --git a/mm/secretmem.c b/mm/secretmem.c
> index b3f79ad56790a..d977db890ba7f 100644
> --- a/mm/secretmem.c
> +++ b/mm/secretmem.c

[ ... ]

> @@ -127,14 +130,41 @@ static vm_fault_t secretmem_fault(struct vm_fault *=
vmf)
>  retry:
>  	folio =3D filemap_lock_folio(mapping, offset);
>  	if (IS_ERR(folio)) {

[ ... ]

> +		mutex_lock(&state->alloc_lock);

[Severity: Medium]
Can mutex_lock(&state->alloc_lock) block unkillably while the holder is in
reclaim or OOM handling?

Since secretmem_vm_ops has no map_pages, waiters enter this mutex holding
mm->mmap_lock for reading and mapping->invalidate_lock shared.  The holder
runs GFP_USER allocations in folio_alloc(), direct-map splitting, and
mem_cgroup_charge(), which can block in reclaim, memory.high, or OOM.

If a waiter is chosen as an OOM victim, it ignores SIGKILL and cannot exit
to drop its secretmem fd.  Since __oom_reap_task_mm() skips VM_SHARED file
mappings, the OOM reaper sets MMF_OOM_SKIP and the OOM killer must kill
additional processes.

Honoring FAULT_FLAG_KILLABLE with mutex_lock_killable(), and unlocking
mapping->invalidate_lock plus release_fault_lock(vmf) before returning
VM_FAULT_RETRY on -EINTR, avoids unkillable waits.

[ ... ]

> +		folio =3D filemap_lock_folio(mapping, offset);
> +		if (!IS_ERR(folio)) {
> +			mutex_unlock(&state->alloc_lock);
> +			goto mapped;
> +		}
> +
>  		folio =3D folio_alloc(gfp | __GFP_ZERO, 0);

[ ... ]

>  			folio_put(folio);
> +			mutex_unlock(&state->alloc_lock);
>  			if (err =3D=3D -EEXIST)
>  				goto retry;

[Severity: Low]
Is the -EEXIST retry path still reachable now that state->alloc_lock
serializes insertions?

secretmem_fault() is the only path that inserts into a secretmem mapping,
and it re-checks filemap_lock_folio() under state->alloc_lock.  If
alloc_lock is kept, filemap_add_folio() can never return -EEXIST, leaving
this branch and the retry label dead code.

[ ... ]

>  		addr =3D (unsigned long)folio_address(folio);
>  		flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
> +		mutex_unlock(&state->alloc_lock);
>  	}

[Severity: Medium]
Does holding state->alloc_lock across the entire miss path unnecessarily
serialize first-time faults on distinct offsets?

Concurrent threads faulting unrelated pages of a shared memfd_secret
mapping now serialize behind one mutex held across folio_alloc(),
direct-map splitting, mem_cgroup_charge(), and flush_tlb_kernel_range()
(a synchronous all-CPU IPI on x86 without INVLPGB).

Holding alloc_lock across flush_tlb_kernel_range() is unnecessary because
filemap_add_folio() has already inserted and locked the folio.  Waiters on
the same offset also call filemap_lock_folio() while holding alloc_lock,
sleeping on folio_lock() during finish_fault() and stalling other offsets.

Calling filemap_add_folio() before secretmem_account_folio() and
set_direct_map_invalid_noflush() would serialize same-offset faults via
the page cache and folio_lock() without an inode-wide mutex, removing the
folio on error and guarding secretmem_free_folio() with folio_test_uptodate=
().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032522.2762=
8-1-shijing.wuqi@linux.alibaba.com?part=3D1

