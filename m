Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFA13606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMOOWPYq
Received: by kanga.kvack.org (Postfix)
	id 1BECE6B05B2; Tue,  8 Dec 2026 21:43:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 195F16B05B3; Tue,  8 Dec 2026 21:43:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AF496B05B4; Tue,  8 Dec 2026 21:43:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C4BC26B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:43:15 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D336140197
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:43:15 +0000 (UTC)
X-FDA: 85522897950.26.627FF94
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8220BA000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:43:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FMOOWPYq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784193;
	b=APe3un9k90ycZb9fmpEOm5r8tt3poEaTKkogSlWYDaoSNhBpYX0zWtFHp1jxDh/Nv8CG8y
	s5Bm9Oryd5KADzISZSIGltLMMoIYUlImsqMz1mFp+6mBP1Hfe+kzQuhzYhPnr1oKhOqgi/
	Yb7xQ9OJFwni053229/TLM0EDHi7tfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784193;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I96j+YMcHu2JM7hKAnEg/++nu/rYbbbhYGJx12tXYRc=;
	b=UMitR2Zp8SspLAqEjRd11br9xic3wFDbnABHphxJPgmgisvNHEExwRZjpBBGxGfZczVhW6
	MczSr7XTvGB/9hdroFnG32J0wzQ/AKVoMqX8uuU0UDVdAh1kmKKLWm+LR13qeuceXCKrVq
	9FKlxjlsP1uBtEVW4d7D0VmYu4eFOuI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FMOOWPYq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9279D605D6;
	Wed,  9 Dec 2026 02:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A931F0092B;
	Wed,  9 Dec 2026 02:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784192;
	bh=I96j+YMcHu2JM7hKAnEg/++nu/rYbbbhYGJx12tXYRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMOOWPYq09PYUc7CyEuIadxzgGR+TCB/N8kbMgfx3YlqMsEQth+/OdLt+GLH2qtit
	 8ImvEoQ/xt/0cdof6mUEGzfziiix/Qui+uj1dxnm95W70gDu/WhxebhYdkHgEV0YD1
	 hLWBo36Vccdw7lOheiwpvaGWs4rRRIuwfXVViFV9dBw2RId+NbyuRlHQIQAvdPwStf
	 qeJ6owPif5djV75sydj44haxWYTrLWQUOMKWJQ2QJ4Kh0v/Zkn6YIxZMmyAFEe2O8d
	 iJHESsF4cWjIUSemKGD5rXXkFZdseG/Ooy08oFVgNyoNUtSad+RUEZ9ZDCAEl6XY2z
	 sRbAmCk6ee81w==
Message-ID: <sashiko-outbox-257902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suren Baghdasaryan" <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209020219.509452-4-surenb@google.com>
References: <20261209020219.509452-1-surenb@google.com>
 <20261209020219.509452-4-surenb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:43:10 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3iqqs4yi64qyh1dkg4acfwu3qznqn4h5
X-Rspamd-Queue-Id: 8220BA000B
X-HE-Tag: 1796784193-664897
X-HE-Meta: U2FsdGVkX18TmJfrRRbTY82sD1Dt1MtY9WUVDVkQxJNLkeI+nLni9qcMILhpgvviLSzd98/ZiCdCikvGRAg3SX+0NI6n2o7VEDg63GlnKkXachkUhRcqizXSKMQCEEJySySjfF+4uK1hhqjXRbVSFI53eb3nzdQrC3mZgW0EsXsTEUoPqWo3OAEO4QMpEZ+mcqcYViOMjweHXSPlZ6xMlShjXF9wBep6xC8nM6Seta2WKZLl6jXb5ezY8coqaEVi1NJOUtZvtzo3wi/ehFdYDesSNHgxtt0yuLDmd7QrtfZF6bayeNkkxcx3rwTAM1lYw0OgykDNHN2QnB55CevpYusj9XxY1Fat0h7ucO6mYmBmM0HKYUCwd0JwsfK2pepp8uvjpfvTMNSjIHhAOxbprMdW0KoorDeAmIuO+4ziqbMoGY4aRpY9ZTHZGfAOBiBqs2O/ITJCGWGtwh+Jqz1ySfrNBohImby9C+9AgwO3a/eIM7YRAJrHlml3qNGRi2n2R/ByeMlDuDBOEMuYhRvlmgRo17zjevdiYHqWzunH9S4UCU3t9kUP+WRV0na/WX/cyxDQKhgZ05JXiND2lrxdtVLO4t/NwGnlwM/Hgc5EwRKUJa5g/fHn45gLsEp50UbAIEBdoqdhqJl3PL3BeIb+Pn+lZUmoohFtp9G29hmbpg92nJZjrqGRgR3kvwfMN6VBVSNTmqM9JTA0V95SmumCpBvvLIanUJHINTscijFB9iXIVT/i8PJJoX78EirGzHO7TaYoMYjF0uTcZD9lZLnDxyxhBV/qMUFm13AWX0bIA5BL3jFa6SbUFjiZJy2CXhcNqL2rmZsWlNtb/ufNBJwEec/KBaZXTofJF2OhMH3acIWJ6bhEslPzkVC9jfvQYxlIz8giSq6AphL8z3tRwssONsllMAkQW1Wsb2B+rvpONcjSY05tdoGkwgJXd3RwiASK1tF2lme9vkwr0pKc/Sr
 g7fJdg1b
 l86sq532jk7Mbhu+2IsJ3fpmA+C9l0A+7HlyjHEPM7jnn1Zz+Wd/Ntscb7tf4kXSJdPfuDopKiy/iAxGCgVOojphnR3WAUhvAm0gZLLU77f9JM3E2Gx1enWSlcu2o8sLs5s378RLVCfFEn4zq2cZdDqKgPEdb1R9wOxgNH/+qn/vUzC9JRmrDv0cB1kCEWfuE/GOK6rhhwiGAiAa6JzAWTKU8hDL0vLbQOGEcGTPwBKU1EMJ9i4n5zwiT7odRnJe7Zb74saQJXtSs92cjRIMhx7NHXkSxozgYUvx8pmzKFwxRPP9GrIvrsKr67fnX3VfW/tBisEIEFMnzYkpe9pUw5Ori06mRFP2UUjVeqT1QpOmEgV1EUbmcaGPkOFI3RGFUyZG5V08b0jn/T4kru+zJY49Mniw9nv3r272oos2nYTrvqUBneYfBG1d25S9Ta1wArELepX95/Ktm7Tsen0oEkn1DBsH9QnzItlTLOsSd3L6zymd7N5z0xdYai/6hd70iIQh+BOg38Z7lOtX1PP+3LUeBfjMzCBjD+myo1f54CKhsc5nlhkJ3pzKQFY9sXPVxoc9kxhwwwwxLTAo+bIiu2qmfg5z5ZUeI5tqLm3tYNFiuv2yGztUbwXFKSC8AziDNPyFaydkbRHr83Q/Ycysm3rSaVnRBMNwjZcJI5Uop/LsE48lHXt4ZUg6nnZRgDfvu8s9CXIS/ilU0BxSTvlzDKoC69leuiXq75H0iHtBmGC/15u5WemS12zZPb7+Kv48LHmpDt2UCRs+24TjSvI/l3uY4NcdpB7owgMobKl1R8aid5vjE7apBB5URe4smml8nE8dg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
  module strings
--

commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
Author: Suren Baghdasaryan <surenb@google.com>

mm/show_mem: avoid unsafe locking when reporting allocation profiling

This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
where unlocking the rwsem is unsafe.

> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a1..503c94faa0c00 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_=
t *nodemask,
>  	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
>  #endif
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> -	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> +	/*
> +	 * Prevents concurrent reports from interleaving. Use an atomic instead
> +	 * of a lock to keep it valid in any context, including hardirq, NMI,
> +	 * and on PREEMPT_RT.
> +	 */
> +	static atomic_t mem_alloc_profiling_busy;
> =20
> -	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> +	if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
>  		struct codetag_bytes tags[10];
>  		size_t i, nr;
> =20
> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t=
 *nodemask,
>  						  ct->lineno, ct->function);
>  			}
>  		}
> -		spin_unlock(&mem_alloc_profiling_spinlock);
> +		atomic_set_release(&mem_alloc_profiling_busy, 0);
>  	}
>  #endif
>  }

[Severity: Medium]
Can replacing spin_trylock() with atomic_cmpxchg() here cause a
use-after-free of module codetag strings (ct->modname, ct->filename,
ct->function)?

Previously, spin_trylock() held an RCU read-side critical section across
alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()'s
synchronize_rcu() until printing finished.

With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
dump_header() has no RCU read-side protection once alloc_tag_top_users()
drops alloc_tag_cttype->mod_lock:

CPU0 (OOM dump_header)            CPU1 (delete_module)
__show_mem()
  atomic_cmpxchg(..., 0, 1)
  alloc_tag_top_users()
    codetag_trylock_module_list()
    ... collect module ct ...
    codetag_unlock_module_list()
                                  free_module(mod)
                                    codetag_unload_module(mod)
                                    synchronize_rcu()
                                    free_mod_mem(mod)
  pr_notice(..., ct->filename,
            ct->modname,
            ct->function)         <-- use-after-free

Because those pointers reference string literals in the module's
MOD_RODATA section, free_mod_mem() unmaps them even if the module had
leaked allocations, causing a kernel paging fault when pr_notice() reads
them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219.5094=
52-1-surenb@google.com?part=3D3

