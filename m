Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF2A6606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 06:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dz.ax header.i=@dz.ax header.a=rsa-sha256 header.s=google header.b=fYPj02Kx
Received: by kanga.kvack.org (Postfix)
	id F0C606B05B0; Wed, 30 Dec 2026 01:49:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE3676B05B1; Wed, 30 Dec 2026 01:49:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD1826B05B2; Wed, 30 Dec 2026 01:49:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A559C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:49:58 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 19DEF80AF8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:49:58 +0000 (UTC)
X-FDA: 85599724476.17.BFB737B
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf04.hostedemail.com (Postfix) with ESMTP id E81B940008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:49:55 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=dz.ax header.s=google header.b=fYPj02Kx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of i@dz.ax designates 209.85.215.182 as permitted sender) smtp.mailfrom=i@dz.ax;
	dmarc=pass (policy=none) header.from=dz.ax
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798613396;
	b=uR17SBKGCQorvJa37k8nsiJ3PmuwOce9xZtx8sEYig+FDhCA9cZrdq7vXBBM6GSYDyymAD
	T1Fv/D7ws/b55DdLxnCV6tIKZU+hvrnIZZhjYIBJkBZtqhWRLXXDs8yLJUPkWfVslzcMGm
	kB36fI1Lta0Ovbkc/arOIECn8hxxwII=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798613396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
	b=eyqWzps4FlNr2z9M36qDJKisiNmkXz4sSiroSWgk/yCICUw4Nh3f/rn8SBJb6q0RCSq56M
	jY7ncBZvMnClh6w3nd/ItlrYTLsPIxpaXVx2IMJL5tfSUvCsIaXgLQcvvItirJZ3qLyQb+
	S0UztrcGFxlBfM8dzj1R2lP9EC4zaN4=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=dz.ax header.s=google header.b=fYPj02Kx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of i@dz.ax designates 209.85.215.182 as permitted sender) smtp.mailfrom=i@dz.ax;
	dmarc=pass (policy=none) header.from=dz.ax
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so5811726a12.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798613395; cv=none;
        d=google.com; s=arc-20260327;
        b=XhLsgjAuuJmjW9yFN/KIUfdQXVk0sne7zxeGlDZvjdXh3333QnrCBEVfj7lBpdzWo/
         3AgN/GEna76Wn0DJExHJmj8wUsgUW0Lwo1PdauakhGrrjfIKPXUcmrVTrXQMDPLuuBWy
         xbDSXPSbfzT3Q/N5l1EWbI4mfqixVIwxzzisg21MOkvysECUnecUTGVdxOPbAipThgIY
         kUeWXJ9BLpfeD48VKFXZCdNos0FVgJaNqeOKEFnCdYOTVgb6e4HBFfYaFpy3+XY5+M66
         bkpJrdhRYg4GzUp5rmmpAvjURcPRbbydKB1L7MBLpmrrfPIqmDR0ds35rdOCWhLBI9F3
         ta0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
        fh=MBNuV8NstXvNmOgscJUiFI+tEXrQiZ9lki3Zl/wna68=;
        b=XR6tmyUeiJPGqa89o4h5izw516T1PY+Gq/BSP02EfrTzOWgNx4j7gg/aA4vt5oj6t6
         KD5l4T+i1phmV/ofFPXQwvnDYFoyRTLypNtsAbecM+uyG6k2JsAepB1Zix6Osc4cJ+d1
         jWMNJFgK2kjU4uCAHQe5WIum/4qerTi5wiKfTsNCDKIeVK38aOBbwGghbZgEDJR0EWET
         vBWH8kN4K8A25I4wxJdYH8lKbRvO61Sx4vb7d6bc8ZLdYuin9l0O25TYH83dqKPTVDv6
         nNvbJFh5yI52K2ufk4SwR7k25NPI4l87gXllcMhE4jmjFJyc4fjX2DUJLgmcgHwdN0PX
         rOKQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dz.ax; s=google; t=1798613395; x=1799218195; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
        b=fYPj02KxXWUQHHqIZ8uQXoB5TW5JUM+O1+PpZXrvjC/xy+Jwywy+4lZXqUEfGjRRXk
         qEpRGuSW8tnMvs5w7zyuMNTkdD9YSpBECNDW4wNWrkREcVSsqE+hv3YfJ2ORxOnUzGnJ
         OO2+xTUQL8ZY7zsrqGQe/hfxA+3VOP0e6VnUKSPTglt5iBdHoObxmW8uEzjBbptllRti
         hUD8P//N7ST40u8Im4ixZs1a+Az1hLeD2nzRQZrWHUhUnnhnV/3pKRLLOKLpmeYpcC32
         UKMALhvh84AR8/WlITA/vk56vKWoeKSO/e93FJeovDbrVZOm+mrSR5wzxiSzsQJDEvYG
         GgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613395; x=1799218195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
        b=0mUscl7+HiOLSxUzVNkgHlj8aUuGNqkX/NgpHHjVM2j2kTaDChpkbQouUlj+sd3ugC
         cp6l3iwuqzKtD1BCrcJ52Tfpa4FwzjOjoMNVSa4PMI6J/DNYm2oUIQ55Z/JYMCAmIFtm
         wiyDGx0Qc34CXzUmqL/bTkBfr9FZXOvs33CviKZ9ihzoniL7yjb8TgvNMKD691RXfZtm
         KEMtfD3jDt5h4h8WMhBYSrdfirXeNY+eaF7tcc2dpsDcsVU5f1yhKeAUCR2u2udIkB73
         wFTCTdwjD4kOqaM9XaDxe27eC9pHVUN2emEKL6I1vNp89OJbsB6wc2NHfGliLkTnIvvb
         lwTQ==
X-Forwarded-Encrypted: i=1; AL+hErHVqq43qabDPaGGL487ajCDXWGAx+JZ0giFK1H6Z1mB80MooM/XgiH60u6gW8H5ijdtssLXNtrRsQ==@kvack.org
X-Gm-Message-State: AB4q+uEX9UfrykqNbNniCf+O+kVLJr66Ns3OIeeg77HYV9aWwPIStNpx
	Za4LKBcv0vdMigiSQADk48LhygXLjf6ADshGgqH1Y8xZsuQryE1aAde1XKvOEbwy/rhb8gLjqQj
	hph7TS4BK+mJ/AY/z4oI+dMGMoqLkS1DqVGDFIwFAIr4=
X-Gm-Gg: AZFdTZd8T2QCUxcAdGLt1uwV8FHckNN0TEn1JkFjITQHGLebOF20c1Lp9mpsMvtn1Fq
	V4kYPYt3HwbvFEIwCcR3t9hlH/BFxywWDzn/DcDLHcFxbmlnjhQwUW92B5badagUycLNn7q7Zgi
	3KnfN96uIil59DW+KxerjoATDN2REIryP4HI8M1CZZ4JxzvZya/fvkts/ohzU3Gkw+bZxj3zoE1
	7gShZzpmglF32XWAH8FnZf58TIhblgndq9Vqla3tRGFmHuGMQbVIFs73Qw6Njc+cEJXt9kTdtpR
	HzJjJmot0wEV9x03JHRCtBh8mmX/3BqAtjwgwbSuRyQtfPE44UhdP5d2YY0z38so/fwbQ22699V
	lGZH4zn27cm/vKpJ/WeWqxmwZN+hs6jhRsdG5uigFmDlYdKvMUDkXqcdPfg4B0Qu8+JmeCXD9Fn
	9vuaqhPhqPI0bQ3kJx5MVjOcrenmV6FSOjO7tMzJEAlnP1
X-Received: by 2002:a17:90b:4f44:b0:3b9:4b07:8b2c with SMTP id
 98e67ed59e1d1-3bbbb48d982mr19024036a91.17.1798613394570; Tue, 29 Dec 2026
 22:49:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
 <20261228-mremap-softdirty-v1-1-3c73d5dfbedc@dz.ax> <sashiko-outbox-292318@kernel.org>
In-Reply-To: <sashiko-outbox-292318@kernel.org>
From: David Zhuang <i@dz.ax>
Date: Tue, 29 Dec 2026 23:49:43 -0700
X-Gm-Features: Aa3M54od9jeZXjIZ-YBjkj1g5-K6Rg3IkUwc5itFkUcRVr7yHsugU96AH6W8JIw
Message-ID: <CAKK0itdmaHA-rzuHXwr1C2HGM2k38yt_cvTKexCnuuVm-wzdiQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mremap: mark the VMA soft-dirty when moving whole
 page tables
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: igupgou6ksp3tub1qh57xrh15jh6uyzo
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E81B940008
X-Rspamd-Server: rspam01
X-HE-Tag: 1798613395-520483
X-HE-Meta: U2FsdGVkX19B9vWCjkpafL2swbI0BW+/PqOFiW27ILZXmRis/809neZ+8bDMLBhbD2AmnZz/8YDaZFcFc8dkDU/O4Fq8CtXKxm+i76b9+6ZOK1LVzVWN6WftF3xyFJOsQwGRTBdzvApqP816Hvi8hp1BfkKM376qLLHXPgIbxDNFAzuvIX7LyFu1Lg80i+0UYBX9sopLJ9roJBrhIX9tPhB8fKvvX2fsQyYJt7T9AhFnfGD95dVA1cBU2CmuzIJuOpdGLMX6zBrhXuctGxYLSIzUPZU01HR5F6YfOLauUSLZ1JAFWR+9rShf0l7zESQuekLr6rcjyRzK0LmBIftfBtVz+rS2ZtR861eTnkcn9FcuvHDsIwezi3YgqMSgZMxwOJKK3AE3U1VqUD8YRu06Ie783Tiddlc9PQxjysCm5vEAzdTLPY4ptSJQw5A6JYz10OJ099yRey2nwduTbActWY9uS9TSyHa/LWByqHB3esxjVtvzuVuSNuf+WhJtXtN+7oKFK3vh2elgfB3PK0ipqP/ouMrWb9GFdz8Z3jdM6OZp1ZPJzk6LSOiZE7vhaz4asGdtVBU27/vMaDRKT9/+ZXgePX5joHZV14mopfkePd5nTf1B8jFgzduoCSlEuzql4HfPE1C2lsjnq+rNj1dt3mEIunLe8sp2nycvtizqy2o+nq8NofmlRNt4augOjlrtqEfAdExenc0HCDDqmBP2M5cKYfmCVHRTYilywfONsbHak89zdiRY6OJSW4eBWW9dqcZoRCA4N0WTOYe+SR1L9VEihrUtMfORgkevZ/a5GpOwPyAUWrxmklI2p607KrQcu9sfGG9uwK72Q0BEVWlCYgM8FWG+nEnMHT9qdgFkk5MxgbvE1pfg3u6Ss+QUAOtPfc1fZoMWvCxnG+r2P5VWKE6W1LhiXlgg2eJX+t/ZfnGbDVhiZLhW5B3mvEBw+f9PUnHL5CX1W0ZG7/ZYLBa
 FcjBEZqk
 FtGseJHy0XcFLD9gPCYE/bmZWZFbfwLlSKnciu2VMOyBkl/QGqMaWwz95c33woGXSXCOUuMZEzdVBb/N7PdbGGNaegUt+ZcDlF3OxWB/Gl+OD5DtiokDKuv6WjyE1LeHUrdVHR1oa1FKLbgGG/ZbChyw+01HweF8W21L8hJ/nRS1rEOKCH0DMQ+KnE5mo4EQnjLQo/bag37cYmQwaO0SHYD+dq+9Wl3CUYzoISS4nTmzaZrbbNDQj82dr142ZrBbWZRBFN1ze6cEipZ+MmAiost60QCz5G2pLquW+5WN1jmx3UjxjmBI014XY/lGFfVhUm+HPwiBoeP3hIDzRG6Z4e/WNx7QDn35QMt873ln2orQtDS03sOw+90JLzdUFfORajQDjH5sLaVaJKsYoE9WGvDtDAVjP2HR+WxHnIKRGAn9qe/n6UQ2FORdY4BEUQAW+fr/0CEqxFIfXWPl3AKWNxI1ky/rELNGlfdbGHvij57x2Roj3713A1LMDBhFMbaangPYmv2UqaDJO1As=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Good catch, thanks.

Calling vma_set_page_prot(new_vma) right after setting VMA_SOFTDIRTY_BIT
is safe here (mmap write lock and the VMA write lock are both held) and
keeps vm_page_prot in sync for writable shared mappings without
page_mkwrite/writeback such as MAP_SHARED shmem.

I'll fold this in, along with a skip reason string for pmd_psize() =3D=3D 0
in patch 2, and wait a few days for any other review feedback before
sending v2.

Thanks,
David


On Tue, Dec 29, 2026 at 10:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: missing vma_set_page_prot() in copy_vma_and_data()
> --
>
> commit da170c99d58978ca2028bef9d068eaeadb6510f0
> Author: David Zhuang <i@dz.ax>
>
> mm/mremap: mark the VMA soft-dirty when moving whole page tables
>
> This patch tracks when move_normal_pmd() or move_normal_pud() relinks a w=
hole
> page table during mremap() and sets VMA_SOFTDIRTY_BIT on the destination =
VMA
> in copy_vma_and_data() once the move succeeds.
>
> > diff --git a/mm/mremap.c b/mm/mremap.c
> > index a06cbf63c1bad..5ab2e48bfe4c1 100644
> > --- a/mm/mremap.c
> > +++ b/mm/mremap.c
>
> [ ... ]
>
> > @@ -1305,6 +1307,15 @@ static int copy_vma_and_data(struct vma_remap_st=
ruct *vrm,
> >               vrm->old_len =3D vrm->new_len;
> >               vrm->addr =3D vrm->new_addr;
> >       } else {
> > +             /*
> > +              * Moving a whole page table leaves its leaf entries unto=
uched.
> > +              * Mark the destination VMA soft-dirty only after success=
 so
> > +              * rollback leaves any merged neighbour clean.  The flag =
covers
> > +              * the entire VMA and survives subsequent merges.  See
> > +              * commit 6707915e030a ("mm: propagate VM_SOFTDIRTY on me=
rge").
> > +              */
> > +             if (pmc.moved_pgtable && pgtable_supports_soft_dirty())
> > +                     vma_set_flags(new_vma, VMA_SOFTDIRTY_BIT);
>
> [Severity: Medium]
> Should this also call vma_set_page_prot(new_vma) after setting
> VMA_SOFTDIRTY_BIT?
>
> On a shared writable mapping without writeback or page_mkwrite (such as
> MAP_SHARED shmem), clear_refs_write() clears VMA_SOFTDIRTY_BIT and calls
> vma_set_page_prot(), downgrading vm_page_prot to read-only because
> vma_wants_writenotify() returns true while VMA_SOFTDIRTY_BIT is clear.
>
> After a PMD- or PUD-aligned mremap(), new_vma inherits that read-only
> vm_page_prot.  Setting VMA_SOFTDIRTY_BIT without vma_set_page_prot() leav=
es
> vm_page_prot out of sync with new_vma->flags, unlike __mmap_complete() an=
d
> clear_refs_write().
>
> As a result, subsequent read faults install read-only PTEs and trigger
> unnecessary write-protect faults, and do_numa_page() downgrades writable =
PTEs
> to read-only because vma_wants_manual_pte_write_upgrade() now returns fal=
se.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mremap-s=
oftdirty-v1-0-3c73d5dfbedc@dz.ax?part=3D1

