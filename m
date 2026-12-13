Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCCA4606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J61oJ6Io
Received: by kanga.kvack.org (Postfix)
	id E5E3E6B00EF; Sat, 12 Dec 2026 21:51:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E077C6B05B1; Sat, 12 Dec 2026 21:51:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF6266B05B2; Sat, 12 Dec 2026 21:51:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 56F8D6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:51:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D447A1A0253
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:51:00 +0000 (UTC)
X-FDA: 85537432680.29.6237555
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 33CB2C0002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:50:59 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J61oJ6Io;
	spf=pass (imf28.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797130259;
	b=3lpVheqjXtyh2pQAsXNbqQKJUhrGC9P3Yng7LCoUIM60pMJdR2GxjdjwtPO/iJWiSI2Lf9
	7zGKMCYg808G7xu/+2Qh0jvnXtP2vX2fUSelaiWBmC4ygC5EO6yA1kSx4ywQM3/+VrGXVy
	H/a47s/GfNRxR1imZ5LwYp+M5L41byE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797130259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=fbAr9Rb3ygsnfed6bypS8H4Iq1avK84hPrNoeTsDXq4=;
	b=bhKvIz3JpTsg/+sWUH96zbFcTplVitq8EADoQb6LYU0kfwb0xyz0Ml5XzF7KS8IFkWoEDx
	cVVDELSubVMxDD/zsj+FQQ89JdW/8hv3onDZl1V11WnpDWIXRbPfyw5SoWUFsOqeP2exHb
	KiO6fUhNMENHmz45JIlfxtTQS20Dqwk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J61oJ6Io;
	spf=pass (imf28.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso2835658eec.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130258; x=1797735058; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fbAr9Rb3ygsnfed6bypS8H4Iq1avK84hPrNoeTsDXq4=;
        b=J61oJ6Iouy5FJA6HyocvABGWd+K8lx30R2lK+vjMdrqhLPGp4UKiuuTf5H0aJzbZ8X
         mUP6ISAPxIGH1HQPzUq6JgYcTWeEBODv/xsClSL1kdqsbSwzyiurdBI2q1x1gONjTv3x
         DJLNiogmr1K1iwbXAFNIJDiTDIhWvEw7MRuQ7Drid281/oLQLNTne5VNDdD/DBJRGx/Y
         lcze3K6QRLP4iDJevKZzYQeWNn+AUzXkOxjrSBmiuoeee+E2XRYQwQmocjLwM6rZwwKv
         AddFvexoPU2AMTSgNtKL2wtVqO+tUUvNqO3OeHHOFEo8RL+IV2qvUCch83bqtumcmq2m
         6gfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130258; x=1797735058;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fbAr9Rb3ygsnfed6bypS8H4Iq1avK84hPrNoeTsDXq4=;
        b=H7HmQIlS8KKKbDuMliNGk/gv2/jGatM3TbQs1+cDktfTWQCK8j+5jmfFhg1OGpyBun
         zNtG3EZMyxIMo039K546xDzcB22nbcotMlMy+obw/YRF9N12/elzHJuwvIxGoCRsucAi
         R1roL9v1S95fWT5Jguj9fA39tFtijjZ1lQ45gWVtudmxIYcUqTUSsE1SMURgIYUzgx07
         H4jcf4VBqHnqd2NTiE7MGjPNuKXQybx+hLPO6K+QV09NQEuflprNShGKrXW5gPZf2pRZ
         /5739byvZndm/BjVjwlxJOo9e9sRgca4NUoVuUo0Em0JwYyypH8gStRam5s9VGPGG0lJ
         R7tg==
X-Forwarded-Encrypted: i=1; AL+hErEXYdsZsHlBhjjg/0d4A8Mrc74K/L5FpBCLnGEXjVF1zyNVeFiBcHgc4DG5jPqLoSxGWYvNpgUTFA==@kvack.org
X-Gm-Message-State: AB4q+uFYmCzq0Vq0XAcuFah3ZVE4PXa5KrYWEC3yLRpfim4FrXnvWdCK
	JSVRPw5qDzTa0NfiIYOcFppmcuKBl8rolQGDc6XC1DDZ2xifFvHBpxzn
X-Gm-Gg: AZFdTZfwCcbUL1dxJEEGT6Ruj0J0k8mBkLNiCOtmjDEfHd82ohbOOsDcNxQDbTVrcIl
	jBMm/l41yVpgDEz/S1qDiaJqS4WZ8AcqkAuwAV9qXzgHTcjHpGPwVW748H6aqX6xQtmnWf6IIvP
	T1GVHGI8zBttQGhbMnZVNSOh7DHSuSnZyY65AgUtKBmZPzTYbEPUjKZMNx1HD80XcN8+whlkeuL
	XPgGV3Y6jviwTPk5OR+8NonlwBU1bikLqkubK3dwy91d8NmJrDBWA6Hio9yXqNVPrbK9H1v0Vnr
	OIVJpzK69Z3e+6r9yIn9DZ9vSJrprqlPIlRakwdmoaqtfCGAGaDIGYLg2OKypnY0xc0SFO+ddEp
	gJJtzqcuQpt9vMPUx91SS6xdXJFlwq2+f4lsb4XuqC/BpSAEMXZNiOZUMxRlQdXQQXbXHv+4Fny
	JWYHzKwHuxOjzI0q6vgNt2tJMa7Tx7D5kk0AJ6RIT/8J8f6gJz4+SoacRjFpM8cf4exPMpntCZh
	d0ySTZbMK0bbJKEdoTNgzvTcFg4tdKTGILf2+lRX21d+YoPwBeg44S04Cw7W5/wDwvnUyb1bu4x
	5PxoZB+FVHb/b2L/Ag/7e6+vLAA=
X-Received: by 2002:a05:7301:1699:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389f63cfcdemr2830763eec.19.1797130257594;
        Sat, 12 Dec 2026 18:50:57 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm16218787eec.19.2026.12.12.18.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:50:56 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>, David
 Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>, Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
Date: Sun, 13 Dec 2026 07:58:32 +0530
Message-ID: <se01ud67.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 33CB2C0002
X-Stat-Signature: rijjr9rshgty6pkc7cid1jf7z3fziny1
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797130259-83676
X-HE-Meta: U2FsdGVkX19O2XoCGaC9zwgylBrez0RvfcKldaLuP3OMmjgO8HIFF4OKZVMme0Z2BPtMSFTNjYS6mNuG0rmbLZMcjN4rii7NM4jttJf+Vhq0yxh3m4hyyB+JcN0AM5AbvAyIkeeniRK8KNvoiOShwESWg+cBUmH7dhyEOUVdRpSiDmQgAPdUUbrtdmkY+z/kl38O5oOLr6CoenxEGpyOYdi9zcus71cPtk9khFwnGnT8qSDZRYjRrQLSRyqU9i2F42z86/6Id1vxXV+c1TRwDM/iKKQ/gM9XXgN+WrNKYyG4CM/l5X/waDhTCEmI7EcAV+y8QLfG7KWSoarPE3eGo8ZrQczGyVk/8VasAt3Lgu7X30iNb/3VnKR/fptlTJ8w7Ed4vKWxFOcMpR2AA0EJF/rItsoxDQM8o+gowSIn+4V8gh2eN+D4kCh2MvWmYneuPR0uL8X72H2vUm8mw+0fbZwq0L170Yg7Xa8kAqTaEzJIH8i3PZqoZuZ8iTWh4EjiHzMaceiWWX06khjEWCaiXuOH2M2wvq4RGt3IrFaYBJSl292r+RYyF6KBqKXLfCFs2DRCnvgmwJx7YyyqQXXDLbmLVYm6bC9TBPJgpHnPqdQ17uyKTrxFdMpNmT7oTR55Yxl0YcIlGGA6ZU7Tz8ZZBRDWacyeu/5K5oDBaVUNDP0hR7LuDHCeultowjsxA4UlSOknBWJlClq0qTBZ7AgwsiDLtXUUChVHb/K5An7Pd1LWwNmQkaoamll0vwktccStjDqdvh7b5hzidwQCMeBauLVObP1edZ5bXgJKkZVtIWs/4XrXQxtdbadkpfxjt380ARPT/KW/8o3YRr3o82ttqeItup8HmpOWTHOpqVpzH+q4KBKfb3Qq/OA6mnjtBPxTf9tTT5Yeeg67Kuttm/AjVHNIsUFDr/AbtMrnCkW+GkU5/zEadEFZMiWZGXzY4j7hjZBdswR7X7UUcTB8hSv
 SjNAJuJa
 QKoX6gCRpOcZJX6RWASPepCk2Rgp41qoblTlh2qHTLoMpSfEfVDUyHmoFGt1Jwxa/FWS+9ph5ZXhlU6u/ZpggJsTMQpPyY8afT85rPLc87m5v+jKsDHAjOp9Z3ZgWNqGSRg6ylahuzeBwugBFjl5iebuL4KF4YrucMmVo7+/ETaHz6SwG2RWV3v0vWiczi3vHTKelrr6WUAJCwRYt0WENf53UaR2SzOzLOaJgAyV6U8bgbgpJzB6MQiN4XvW7eK7HIEvLBiLT9VW5ZsjilRqwjDcTMec2HzKAtCBI5HChpqnox+qGHxYOwEJw2gqOHLE4IL2RNIz3DpN2fkqaQb7HI89YtEcqw6AHrjp3YByf/6VbpbszDEqBJAe2ZmjchMWnlfjRuGA13sA1ipG8IEVsiFwp2ySHB3VzxfjGLurDCND8PhkSFqqIYa/impj3FasIuUBdsJ38qELVgCpZ0nQ4DATFLMQyVf82CN72jPT9FtVdOVxaBzcQOuizqWJfrlobJ9Osy6ELYdr1OjYABbK6UW6wN0ddXJPYK89p1F8hKNI9Hdbeh+u0KHjkLDZYRrgBiwfZAuO2bREAjFjXVzNujL9UAsjPmTObJKoDcIjFHOEcds2F7Fc3+qFo33ZMwh1JJeHzXWO0vNCq/kkxfpoyWmKQBj8gSCRX88m0suYbgHmkd5ip+HDeGKcmsm8KgC5Hf4tJY6vk+YG37H5jbfQs7Kk7yxVOH/C9fqX0V+eZZohTR7zDa5CBplYoVpQCB61GKmCrYAm67Cvsysnqh/bukKFvbaRnScMwzKWhqW877JnPdJirjzaD77dJLRDUDdMkQ7/WZ4DXyGQjeCs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Andrew Morton <akpm@linux-foundation.org> writes:

> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:
>
>> PowerPC radix currently uses a private HVO vmemmap population path because
>> the generic path lacks several properties it requires. This duplicates the
>> generic sparse-vmemmap page-table walk even though the HVO layout itself
>> does not require architecture-specific handling.
>> 
>> First, PowerPC uses the regular page-table allocators for runtime vmemmap
>> tables, while the generic path uses vmemmap_alloc_block() for intermediate
>> tables, bypassing the normal page-table constructor and destructor
>> lifecycle.
>> 
>> Second, with 64 KiB base pages, multiple sparsemem sections can share one
>> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
>> the expected shared tail page.
>> 
>> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
>> HVO-capable section can therefore encounter an ordinary mapping created
>> for a neighboring section. The generic path rejects it instead of reusing
>> it and disabling HVO for the current section.
>> 
>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>> generic path now calls flush_cache_vmap() after population, which is a
>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>> 
>> This series removes these restrictions. Patches 1 and 2 address the first
>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>
> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>
> : Tested on x86_64 under KVM and emulated powerpc64le (radix, 64K and
> : 4K), base against base+series.  The [6/7] problem reproduces on the
> : base: a 1G-aligned device DAX namespace under an existing vmemmap PMD
> : gives the mm_init.c:600 warning, and in one layout O_DIRECT I/O on the
> : device fails with ENOMEM.  The NULL deref oops didn't show.  With the
> : series that is all gone.
> : 
> : Failing 10 of the 11 changed error paths unwound cleanly, populate and
> : remove serialize on mem_hotplug_lock, and mode changes and 1G hugetlb
> : boot pages are fine under KASAN, lockdep and DEBUG_VM.  No timing
> : difference in bind/unbind, hugetlb free/alloc or namespace creation.
>
>> Patch 6 is a standalone fix posted earlier but not yet merged:
>> 
>>   https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/
>
> Someone merge that patch!
>
> I kept on hitting oopses so I added your "dax/pmem: fix unaligned
> compound devmap initialization" which fixed them up.  That patch is in
> libnvdimm-for-next, presumably as a next-merge-window thing.
>
>
> Fault-injecting allocations triggered a WARN splat which Claude fixed
> like this:
>
>
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: powerpc/mm/radix: map only the requested vmemmap range with base pages
> Date: Wed, 09 Dec 2026 20:37:14 -0800
>
> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace was
> destroyed:
>
>   WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>
> If the PMD_SIZE allocation for a vmemmap block fails,

It is not necessary for this to be reproduced only when the vmemmap
block alloc fails. We can even hit this simply with ndctl commands for
e.g. with the following Qemu options:

    -m 3G,slots=2,maxmem=16G
    -object memory-backend-file,id=memnvdimm0,share=yes,mem-path=<file>,size=4352M
    -device nvdimm,label-size=256M,memdev=memnvdimm0,id=nvdimm0,slot=1,uuid=<uuid>,node=0

    ndctl create-namespace -r region0 -m raw              -s 1280M
    ndctl create-namespace -r region0 -m devdax -M dev -a 2M -s 256M
    ndctl create-namespace -r region0 -m devdax -M mem -a 2M -s 256M
    ndctl destroy-namespace -f namespace0.2
    ndctl destroy-namespace -f namespace0.1
    ndctl destroy-namespace -f namespace0.0
    ndctl create-namespace -r region0 -m devdax -M mem -a 1G

That last command then gives the following warning splat. This happens
because the non-altmap path can leave stale vmemmap PTEs behind and when
the last command maps an HVO-capable device over that range, it finds a
stale PTE where the shared tail page is expected hence the warning: 


[  491.354733][  T376] WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x458/0x770, CPU#0: ndctl/376
<...>
[  491.358240][  T376] NIP [c000000000720970] vmemmap_populate_basepages+0x458/0x770
[  491.358371][  T376] LR [c000000000720914] vmemmap_populate_basepages+0x3fc/0x770
[  491.358512][  T376] Call Trace:
[  491.358607][  T376] [c000000007d96be0] [c000000000720914] vmemmap_populate_basepages+0x3fc/0x770 (unreliable)
[  491.358816][  T376] [c000000007d96ca0] [c000000000720f94] vmemmap_populate_hugepages+0x22c/0x350
[  491.359000][  T376] [c000000007d96d50] [c0000000000a58e8] radix__vmemmap_populate+0x860/0xa80
[  491.359181][  T376] [c000000007d96e70] [c000000000090f80] vmemmap_populate+0x44/0x4e4
[  491.359365][  T376] [c000000007d96f50] [c000000000721170] __populate_section_memmap+0xb8/0x110
[  491.359520][  T376] [c000000007d96fa0] [c000000000721574] sparse_add_section+0x270/0x508
[  491.359671][  T376] [c000000007d97020] [c0000000006d6d28] __add_pages+0x158/0x264
[  491.359858][  T376] [c000000007d970d0] [c00000000008f454] add_pages+0x30/0xe4
[  491.360024][  T376] [c000000007d97100] [c00000000008f594] arch_add_memory+0x8c/0xcc
[  491.360179][  T376] [c000000007d97150] [c0000000007880d8] memremap_pages+0x334/0xa38
[  491.360352][  T376] [c000000007d97220] [c000000000788818] devm_memremap_pages+0x3c/0xa4
[  491.360518][  T376] [c000000007d97260] [c000000001404694] dev_dax_probe+0x264/0x3d0
[
 

> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then fails to
> probe.  Skip addresses below start in the base page loop.
>
> The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
> population", which makes the left-over entries fatal.
>
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")

should we cc:stable as well here?

> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Muchun Song <muchun.song@linux.dev>
>
>  arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>  1 file changed, 9 insertions(+)

The change LGTM. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


