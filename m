Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24E7F606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNI82TOJ
Received: by kanga.kvack.org (Postfix)
	id 4776C6B05CD; Tue, 22 Dec 2026 22:22:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4007A6B05CE; Tue, 22 Dec 2026 22:22:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C8BC6B05CF; Tue, 22 Dec 2026 22:22:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E536E6B05CD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:29 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D78338056D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:13 +0000 (UTC)
X-FDA: 85573799346.16.2C9E9E6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id EAA7F4000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:11 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GNI82TOJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996132;
	b=lH+CdsyF7mXZLeK3TZm9g/9asQHK7QDk0R1WA+iDfyMTMgVSKL73PUeCbe8m6Hfh7mHSZB
	x4jILbrepo44xhXMAKtNoarmGYOT+RDvcPzvSG0q6xUhc5V7sAgM+wWj5Y2Jd+A68ZV6M1
	Sj2iSuz3mssLzotdZ5U5VbU7zASuKqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996132;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z36oF7OKSLbqodnu1hpIZR+he4j31tFtKCaYV5NoQqo=;
	b=rNL6isxVtOHgaLZyeZt3HnJn7QdZVMbZS8QqeKFE/XSLuJubPD7ZWryPwQi8+FFYI7w6w4
	gRYubGJNDJdYcP5uK524NpNBAAkyRL3JIdvAckppShVhHLW9vPqqEDMBwIeSalEf1fRkjq
	TkiqfRJxtzPS8wSxi10oqUaAUDtnWf0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GNI82TOJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8955A60098;
	Wed, 23 Dec 2026 03:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09B91F000D9;
	Wed, 23 Dec 2026 03:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996131;
	bh=z36oF7OKSLbqodnu1hpIZR+he4j31tFtKCaYV5NoQqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNI82TOJva//Rdyh9acmPoilIQqq48iDiA+urosyLRbyE7gea/HtXY8hKrXYIscMK
	 h67o+fFCQF4YVsp8zkTrERWcBxAy4t2PiOi6KIREV8fP+8G7nqFmp5b84+A/hL/PTi
	 c7fH/Ava3lWgJ91ZWl70Tt6d1uyNYV7IKBmBJok1PxhIM8Oyf38fdMtK4oCxKuCdY/
	 RDloxIsF28ZKlKro20/6WdZKzgbv1ocfOIoPDOpa4b6oUsYJLXSSG+C60udI/tN/C5
	 NAtq+JEqt3ytOSF40zJGo/ZpYyMOgVxBqqSnU4CE1Hqa1OQECajxt3d8yyUJe4ksr4
	 7BJRRbbQxs6aA==
Message-ID: <sashiko-outbox-285381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 43/45] mm: use vma_lookup() in lock_vma_under_rcu()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "David Hildenbrand" <david@kernel.org>
In-Reply-To: <20261222031645.121343-44-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-44-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:10 +0000
X-Stat-Signature: ar35zfp8htmth4q9tgp44wkad4rgdcpi
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EAA7F4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797996131-685520
X-HE-Meta: U2FsdGVkX198Irubi/U5nHPKrsMp+dPbmUR8OPXMAVS1le48e7QqYf1MUaHSkpSXxrUrhJj0TiPKEDW04LCyZG3qAg0JlFjrV9rDYr2qCc90SLrQg8XIf2HM7tOYfbT/XvJ6kJNwclEfg/Cfdm0L6fB7c4XlYlp/Wp7sKa4VLDHP8Q3ThDw7DXgdP0nt00/saFDFwjSll4YINO7+H141F0qlmAtLuiyVQZEM2ZEF13XgTzx+2ykEEXKqg/bZy1BqO89Vzzq3lL7cGqQxRBrY4N/lkNGRWMUSpZbyEdCD1fSzqKbPLoJYChEE51BEQXOLYLBfu+Cep1e3xt6Vy7lPKcgwcDn1GcSABYA9iOBaDHFEXRR3OCakcfauXTPtPd7As9GygJyFUytyBBikkOw1sVxHpoR+d0tIHVpk4a0SYN4NXeKSNADTYIpDmw7vUo7FqfVfU1l2riGdBQltv4K9suUpNwl+yR1TNXpItmGGxiRLuVXgbR0vGvYB/m9P20OssBHl3T043iSEc/qgZ8gOpv1DFQ0A/HNsBBJautsRCFlBfe+26+oVOcil9VGshfPiqno7YB52qcka+DtnlW8qm5VZLUMHTnw1SQTZWOvSuK3lkO3f9UEVMl7vtJyJRYRCY5LOvLdWBWmdQo149b6IGdFW1kkkR7eTiWeFtyE5eT0ncMmcHyGzRY4X/vFxn6GDSQrxCXjPAbrTU4JpM+BQnFR/3sa/3GfuXIlpMSKhDy1u/zW0NpTeU57VxnaZVpKpEP0icTGg03TL+FMXFtzPL7J+pTrZm64I6iwGyf21usOyCbg8CFc0emZIj/bO0hp+IUhRJA1xc5XlIpWEHOAjLEPcysOpvdzUsm0I93mYO9z0y20ciRzECfKkGik8RKYeJhCOoQI92FcTBzNq3OTnFHtuyZw1NcihU3VsqfagQ30BkiXSyW/DgLv5Aq0FrJNsMB5c9JYaeLnBWIshoVo
 hlja61ue
 O20p1BP1gDdyRN4EjkPolz0iIt788zbkzNSRJ8Es0T3xaAj6iLmKFHbDs42fQOkoCJm2l1Vcyv1R24pH6hAATVttAxzF2AD10WUvmwDUy6KEKgpW2e8hrD9TeTnJqU7FUy7kTRU3X/4uSxWO0oaTQbf59oJxz5yOKKiceMziXwXz5g4EiizrRxzHfamRoehNK3EeWCMrKsBq3shKXWv3Ax2aym2rQgT6qyzgTLbkJJoKnLxFqg+Zp6w45FCX15Ze6rboFQ1mt4BJg82pfKpGLnLn/BBSlXCPWstqydts4PzHhLyEAP1i5ofVSycz+knIf7/dxDVxCxypCi5irDOshq2KqZxWTH1yXJWCWUk+nPe/m1KMZkKNfadnLz42FV4jzMMXTFlDCrUT4CirX/BPRAMlukU15gowLRsdaAuY6vV6mUBvBaotTOKGEg5jxgfbVJg4vo/c1WG7tIMpCFkxCNg7XjO5joHDLL2wnyKA8pEr5eIENmrFiOogQr+gu9BXJsDXBA0dix/TZb5uMge3mW69rZYb02dMnkH3QPqWlFh2YOSL4llApkDAscLkAnnsZJ0M578aOgd7V+JcH0/V95wKp00Be4w0SsYHc8Xnt7xltYS5vO0RzdJLWwEE8185HyE2ECxzOD2dmEOJA+1e7HSWMCqx69eP1cGELT4Yl8+yJB6cWMbEe1zBpr+3llfQqJu5TrLqISXNJ6CmE7V35dTRpSPJ1dZzntqo6hcFbuxjAk4PqDdXwzH14c2EGYUaq/FN8ECSAn/2t/1ow73r6GizbtB9bRhvKXUNbNn5pUFa2RkMSfHdEpaudfxYK+kJhcN5wjUu4DxNV+GxEJVFtbkDNJ8AOqc8MT3UEo/W3BOoo9eL0hnaIzllr9QEYScd30stM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: redundant nested rcu_read_lock() in lock_vma_under_rcu()
  via vma_lookup()
--

commit 9f6fc7ff41ca37a4a2dea7637e72ff5a83892eeb
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm: use vma_lookup() in lock_vma_under_rcu()

This commit replaces the local maple state and mas_walk() in
lock_vma_under_rcu() with vma_lookup().

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index cadd85b304eaa..f989c5aa49dd2 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -322,14 +322,13 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
>  struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  					  unsigned long address)
>  {
> -	MA_STATE(mas, &mm->mm_mt, address, address);
>  	struct vm_area_struct *vma;
> =20
>  	if (!IS_ENABLED(CONFIG_MMU))
>  		return NULL;
>  retry:
>  	rcu_read_lock();
> -	vma =3D mas_walk(&mas);
> +	vma =3D vma_lookup(mm, address);

[Severity: Medium]
Does calling vma_lookup() here add a redundant nested rcu_read_lock() and
rcu_read_unlock() pair on every VMA-locked user page fault?

lock_vma_under_rcu() already holds the RCU read lock, while vma_lookup()
calls mtree_load(), which unconditionally enters and exits its own RCU
read-side critical section.

Under CONFIG_PREEMPT_RCU (default on PREEMPT, PREEMPT_RT, and
PREEMPT_DYNAMIC kernels), __rcu_read_lock() and __rcu_read_unlock() are
out-of-line calls, adding two extra function calls with
rcu_read_lock_nesting updates to the page-fault fast path.

An RCU-held lookup helper (such as mtree_load_rcu() asserting
rcu_read_lock_held()) would avoid the nested RCU overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D43

