Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEB42606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb1ftYWn
Received: by kanga.kvack.org (Postfix)
	id CCCED6B05E4; Fri, 18 Dec 2026 11:49:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA43E6B05E5; Fri, 18 Dec 2026 11:49:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBCE96B05E6; Fri, 18 Dec 2026 11:49:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E610B6B05E4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:49:26 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5C4AC1C3D8B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:49:26 +0000 (UTC)
X-FDA: 85557689532.06.B239643
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A7B23A0012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:49:24 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tb1ftYWn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797612564;
	b=SYvX8T78hInpQLSgWlvD4uGi6JTAebqrRWMqD7nL716HKIhj2Rasdw2gjYb1aZkkDdCzs1
	Wqsia3p4+rpWopnTuXuv5kcHc8AsxTCvaQ8BgVEayBx5o/zj7yfjw4cXQcbALg6Hvs+MmU
	yhwA3wDZYljrNoX2E46mhWGm5KRKD4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797612564;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sMgbBsR/zeIKFN8EUbApE/yQV7jFVfsYSKqNlv6Fnr8=;
	b=gjUeIF42VJGw5/Uca/zJmx3kOamDjKpbp2I/c/pU0qLkgvsqAw8DEzNIkoCT+dKMhsD89o
	U1Topo4AX8DNjLtdN4jHRkv/f+kM72428cE43fqftQRO4iXuaTM1XaigunX349cBwpCtal
	vxE4kwf16S+sZZwKbF/q/a0F9tBy3ys=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tb1ftYWn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 860A5457E1;
	Fri, 18 Dec 2026 16:49:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41731F000DB;
	Fri, 18 Dec 2026 16:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612563;
	bh=sMgbBsR/zeIKFN8EUbApE/yQV7jFVfsYSKqNlv6Fnr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tb1ftYWnUKRirhZa9AZoVBDKKwAf8AR1WQpiFPY1JBxY91HEhEs4HnUiXlCARGj6M
	 SOPQFmRrKsfbYfm87EgK++rsZSkfeMdjMOkP/yFFmrN9e1DBwQh9/BpifackxIARRF
	 CICZtVmXLs2lrfi4RkJ9uBtXC/aWTcc1e2DAr7uJRw+W6c2kkQaEgmTHk1cMlmawjm
	 U2aBCkChbZ4QQVFERLxvPl46uGJAGhFCYK9FSU7c4uHqRTuj4kr9q5fQhrPtPtLe6N
	 a6O4wC6bHUHuv6r3kM5Os2tkHXBfLY0gO67FCUdeeG/tijjHp23YQtnnr0mYUWqDh8
	 3Nw2PzZf0xhoA==
Message-ID: <sashiko-outbox-278205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory
 profiling is supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suren Baghdasaryan" <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:49:22 +0000
X-Stat-Signature: rhs6mpetq56w9kjokzzjqh844p7htyqm
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A7B23A0012
X-HE-Tag: 1797612564-195598
X-HE-Meta: U2FsdGVkX1/v2zhzqU807rU3tCP6C4T/BmWpi5uTNZgJNZem99UEOZVXgWuaqIXf+J3uMBpoO4l0M6bXirb1O9MisB51ffNQ1vSsfzPkBpYMWHHkVdIqR70+CH7YeXsKWhYHJH+H+iIHC0rKu9J1CXSVB8LuBgRO1pS6tAXwLV3m25Eu4AqrzRSb9A3mqPrsqT/U/Iu/QTRt9BycWRgeRxJCAVNRbn+nFFo3Q4mFp8f72nLBgjTY+3nyIcAALwtq/7cSeHV1XkvP0Ar3GkLOhz9PWSDdp7zmhGozW+BiaYOB1myUzPNhKpKjWXbAcxmsJjOvmWACmCPhjMXnLa+i62ez0fPCmod/agmoAsqNVi6X/eat5/LjWw8y2pCT3MBnQbMm9v2fBgx+0dsyjonfM78rK5BILWoDUO5Lk5laCmGSXCeYBVF/hQdHL7CHWdmRsge9mQWY+oW640CmIFkP2d3Zfzt0ijHEmCR5oYtNRDcwZf6FZTMZb2W6qh19cAcpnITCYq0Cfoe/XeKAUQqpdBK+iB6ygi3i38XeZx0oRXmXFMotiXa3EYBoevgD4LB7hWr8biB6TqvKSeA3n1pcQNrBy39/t28lvVzLAtmiC7eEtTJeDlg5+f9sv8gxrerU6TlyIjvZGQoySfHZo5P41JtYuOPPawHXAtm33YUcztCXGxmPt1qjrozSaUE/f9AHRCT4DcJfAKkDqXsznUcjq+aUpC6MpZdegdF5fzA39HN8JEX/y22kbdfZ+YUTgzaEK0nbm9uwycftkIhPiLMrTXI1a+LZAHYFH9XN0/iPNu5FweXHe/4gKK5ppVQ6fEPvzj/244kGho6kj42mNlLgfr3oneNagRuyKV46SgIH5WGoLBilK+tz2nFgq9dMEMY20M/tmtehKrrEda4zaye+aBvayZeXG/ASxNnPSoGiCEF1OWcIbjC30bQurmiJawt+0sdjdj+2TcCyjHzRHmD
 Mi+YRIcj
 2pOuf4jYjn24FY+Tmir5WxFXODUV0+Ay4K65b2fe0ZtovpsaueCF6Ozb5NMxWlyM7yMKgGESwVFPNa3KpbeXrQA+u0e66LdgvrZRd8VhviefSqUwrFqE9I9o6mgwuPy+dTQnU/eNj2qfDKOTjOxc3VxNF91nNL/7EBmMMJ+7BQnX9RKMeuN7E4EAlG/1a+KVxxv8ZRzU4zgOQCsWJY6OJJ1nRodOrZb9ObbFZUsdG7nbHH/THqinlSDPZg7hpMHkn0wNcPbDtn2iUGeDn15VgTzgcPY+AVcbB2mGN12ze5uVDS4RPJbNd0WhRe0HBkuHvakfEyvMl1wBXBr0OYQYdPnEwgYxyRZT4ptngRrNKZjDSMJtKUwA5rnO72pHmGXxwH6bLLl6Lur2HLC5Qgx2m8HlkqLt61Vfm7qdLaeaVmgLjYd8MinkWnJ9BG9FnxGhuhXddNTCCk7kezoYFdPBV42/qZP7lW7grwvEjPgO93uMYfDLKA7qlcW397Qb85IZBj3dFxiyfmGeVmCke7JIBRRzcfKWy4W3va5eV2Qq2lOuD9bTNFeLNVnU4ZCb82ZRnSR4fN/9+H72FfpEtKsm11A8F6L5DrldIBwxQEedxymfQaFoCQxmFu9xJn4bp0Bilidm8DD/M4n3FuE6+HcYjnnFEL05KmHGODef2E35f9j/gUh4umxZBhEEUbO+wa3HiRfq06lkgnPtpGWmxXJJE4umgrnzEmJPE0ffYPj+NDRqqS1CFzPT0pY/e8PWXpF1wP7ubLnHqBCMCz/8IM68/Z+aPwH6nGAeiWzzARqsPPhDzKLqg1hQu+ayAx0OEIoQM76By
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/percpu: data race on mem_profiling_support in
  need_pcpuobj_ext()
--

commit e6cddb07f70d8d08c3d8575cc499903ddc0b7b0c
Author: Suren Baghdasaryan <surenb@google.com>

mm/percpu: allocate obj_exts only if memory profiling is supported

This commit updates need_pcpuobj_ext() to check
!mem_alloc_profiling_permanently_disabled() instead of
IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING) so percpu chunks skip allocating
obj_exts when memory allocation profiling is permanently disabled.

> diff --git a/mm/percpu.c b/mm/percpu.c
> index 3a42265a79bfc..60439d34040a4 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c

[ ... ]

> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *=
chunk)
>  #ifdef NEED_PCPUOBJ_EXT
>  static inline bool need_pcpuobj_ext(void)
>  {
> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +	if (!mem_alloc_profiling_permanently_disabled())
>  		return true;
>  	if (!mem_cgroup_kmem_disabled())
>  		return true;

[Severity: Low]
Can this introduce a data race on mem_profiling_support?

mem_alloc_profiling_permanently_disabled() does a plain read of
mem_profiling_support without shared locking.  At runtime, percpu chunk
allocation holds pcpu_alloc_mutex and can race with a failing module load
clearing mem_profiling_support under codetag_lock and cttype->mod_lock:

CPU0                              CPU1
pcpu_alloc_noprof()               codetag_alloc_module_section()
  pcpu_create_chunk()               reserve_module_tags()
    pcpu_alloc_chunk()                shutdown_mem_profiling()
      need_pcpuobj_ext()                mem_profiling_support =3D false;
        !mem_profiling_support  <-- data race

This triggers a KCSAN data-race report.  Using READ_ONCE() in
mem_alloc_profiling_permanently_disabled() and WRITE_ONCE() in
shutdown_mem_profiling() would prevent it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217164853.3671=
152-1-surenb@google.com?part=3D2

