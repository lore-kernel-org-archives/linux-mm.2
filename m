Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4635A606A685
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cMi13sAl
Received: by kanga.kvack.org (Postfix)
	id 080FD6B00EF; Thu, 17 Dec 2026 11:02:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00A846B05B2; Thu, 17 Dec 2026 11:02:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC5CC6B05B3; Thu, 17 Dec 2026 11:02:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6D6DA6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:02:23 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F0B97A034D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:02:22 +0000 (UTC)
X-FDA: 85553942124.09.04D8A5C
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf15.hostedemail.com (Postfix) with ESMTP id DB099A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:02:20 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cMi13sAl;
	spf=pass (imf15.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797523341;
	b=Q/826ox66jXIsFXSgZmayW68ay0CDgWetA+TqTgQVRJL87CPReTrcA/07Dy8t+6O+cVHWO
	8XmDgFypcGoQ5iMHKl5o1sGi9BAg/C7NpLlhy7TBhfiBu53ZiGVtPGnJCzLbm4FRs4BZo4
	p6yHLGLsdazu7Z5Mg+adtAhoBJuJ+GU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lb9Z/LK2+94jewsZ/FoKHSv/2gEzuSDk54ngDS13M8U=;
	b=KNnWlLSUogOwELjrOwiODA3Fwr3K990RhdZVOG4Q+GbGM8yoQdt7h04p/X+L/MvA54qg8c
	tvdovMAN5Gi67bkrCowW2mSYzMSND2SGUhENoO5dsSFkQYZ1YSCoApmWtrTE5MmIIqsvAW
	LiEld3JlW85oe/FGBwSBawohkoUaEnE=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cMi13sAl;
	spf=pass (imf15.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56020306a65so8441cf.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:02:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523340; cv=none;
        d=google.com; s=arc-20260327;
        b=bziYNGSLjZXoUZ0m9roU/JIgDdm4AvpPgIeistctToFSso8kskYoREEvX90eH4N7dh
         UBeyxBHYMjMJ3LY7qUllE0vQbMFCM32Q8E+hOdAKMeoei3uNekiEnM2hRs4QEv2/9wje
         kGuRkb6LZrojNHzKSN9NxGcqUrMGSZxDZwEybaIZ8o230QFTMe0153chE78e1Q93lFDX
         tNXF93N2H5Zgj1C9NLC6cOfurB7Fesg7g5tQgIoLhU4KJUwSUzvAsA6UWMgusuw6G9Wf
         kHV3TQFA8XiM7Gf/pOfmI4zts/++bMHIG+pWU9Oh65C5hYgWtLxgwNBU3uCcwWVIc3vV
         aCOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lb9Z/LK2+94jewsZ/FoKHSv/2gEzuSDk54ngDS13M8U=;
        fh=rYBgMALFaAe21SY8COpFr6h0wPgGhOWXOnzF6EuO5w4=;
        b=SUz8/PXJGB+05IIWBRgwUCMih+i5rnztDYcUPXT9d0GJM0aQe2IQOZzhnooaETTqCv
         02Sh2aRIKKoec/TjAzsrsDeB/6lM9l+7S5Z8xHJ1XU+/DvaU46XYa9J4FT2nYLtNLo0D
         N/S4sAxYOGaFkYKRFP2hyAWwHyxW+4PZtIRvGUEPHmSr83tPE07XoylNdYQc6hex1+jH
         Z+kvAbYvldpIkKTtMZogBWvOrQbw70Kz0VnoUWLVtuHW9x+WnZhaZ7a1hxDNqjbu9+Nl
         1nvuI3trvLhS3V5L9B7p4eIkRl8YqlZzA2fKuyWtnhpGCdt1GflhoXqY27+v+paQ5NKr
         XQAQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523340; x=1798128140; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lb9Z/LK2+94jewsZ/FoKHSv/2gEzuSDk54ngDS13M8U=;
        b=cMi13sAlRSMIes00Q6QjOp6VJHFd2x+XwXnL6N+4UL2JJVJ8KItvxvDbo27pzEMbE/
         qQjCLHXfKLFKL+udGJcy5bwAeaeiZnkIl1YXuoMcboVw8mfUatv3xPsdAC/GIgILLywV
         EdXprLiBc8BnNuoTS7o1YWHHFMDK3IjGg62r1V59tzZFwptwdn2wgs1Kd7syxK5wMvA4
         mobNiVKVqDRpr7T4MNqGn0dFXJBc5aaacyN4Xa9c/GfIXibyZXB1P4xq1+3ap0udSy68
         QFY0uQfTIxexQqRLOMpO043QpHc3n77hIznsW4oISpnl3MDFsQVve+7niaZvosPihCqO
         8W0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523340; x=1798128140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lb9Z/LK2+94jewsZ/FoKHSv/2gEzuSDk54ngDS13M8U=;
        b=YC0uFkGxVlnZbu5hrjwpUmQ/9MJAFvSQjRguuxF5TNQp3AT7rCXKxBAtgBaqMJMAlx
         D9wshQUAtghX8jHSwAVzcbJFyg+mJT0EZxVNWRdM1Bi/hrL5BqnlRV8TksUXrjwyRPq2
         OZXIV6dBMzaOyaS4t2puQcsjCmjzpsxiJAHMI0I9S4OftzdlXQwY+fagZqODFIASRY6s
         +IJXoa1EBn/tWmLs9hOwpbR1rd67WEz0WWVoajgM2vOF79hYlYHvJoDH3cV6LfZccEfN
         QMSXNNn4DMxMONc9pnCbPVPe7Vuqi+2vvZY+bBofXMDYOH63b7dGarbXi+JNejEDq+Cz
         6jPw==
X-Forwarded-Encrypted: i=1; AL+hErEKlrC9eQSlyWL76axB78AwIlmgF+dg1Hw7b9fR9ZyJmEfDzm0d3vD0RTzegqpRYsLBCohVb+7K/w==@kvack.org
X-Gm-Message-State: AB4q+uGuQV/+RZnI/JVss+kjBgsjYVicjIVol4ovP3toO6bSXRUtmOhy
	CEzUAZykrZ3ZqnzQjFAeXLSEgnFNJEc7yehi1YpjTcLKyh2ZyyEo/AtciPh7rRV+Ip1lXjt1gaT
	d4wvyUM7K1t/8S46tG0FG1F9lBB2K9xef9394RGyj
X-Gm-Gg: AZFdTZeP9y2rgjVf7Id/kw7IFDaXgEIpSqUbHTnAhtEH/9gRQxHLsqmaKM58wj+66Tk
	Hirbv1uMJ6gYy1y4hZb/F/dyoymkB33DrnBLLOj5tCUb89AZuwEWVussOsJdue/rs/y4HebdBdS
	l9rZ01An68fUBoP77UVIldAWzd9BMBw6VjdgEdOOy3mdnwevRWgbw5fk/mhYgj2dYaU3YHNiX3W
	PzdiuMSRFIF1xEivNViWd4lxs6KwpyKNgR4bQ/xum5sqoJ/gv9YqJLXGMyiGXtnYgWEh2qFCqku
	BT/3sogxg9NsAqxuq9hIiCyTk0hNmXqI6PfqwrZUmzHnSPMQT2clZfHnJ2MuRn7ZMkTrXNNhn8r
	aLN7WgbKS97ObuIiGKDOnhun6RPgJAtKmLnHOtq6CxdFm1/hRP2omiRzecX9v9445aE0Xvt454H
	hoKKKh2CPLwKoaGcg1KNO/tg5WOjmjzkr+a7yhGwnt3MMC+/C5
X-Received: by 2002:a05:622a:4cc3:b0:55f:9c90:f80f with SMTP id
 d75a77b69052e-5605ab6d7a6mr27311cf.18.1797523338384; Thu, 17 Dec 2026
 08:02:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-5-surenb@google.com>
 <ax_nj1cPvx4MHd2E@gremlin> <CAJuCfpHqPZ=_XkEo0aovvNPHJ+MKnTL7R-rTiUze-UjrSBov3A@mail.gmail.com>
 <ayAkJw0BH3Z2ryUJ@gremlin>
In-Reply-To: <ayAkJw0BH3Z2ryUJ@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 17 Dec 2026 08:02:04 -0800
X-Gm-Features: Aa3M54q-Xr0JPInwushiLEBlxcBIo4OtxqgdbtgAtRROxPIMsRDFBSZ40uINOcc
Message-ID: <CAJuCfpFHeGPUDwihZN5_tSDdhWogoT1arZ-AdQJK=Wh-rEkmZA@mail.gmail.com>
Subject: Re: [PATCH 4/4] mm/vma: add struct vma_read_ctx for VMA lock or
 mmap_lock readers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: n86wttua4nfgdmm95xozm3sk5hhw4fb7
X-Rspam-User:
X-Rspamd-Queue-Id: DB099A000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797523340-409976
X-HE-Meta: U2FsdGVkX1/fop/6hJWcTvbjZ+nQT0k5XSLnyr2SB+xvH3sHkBrjvPhXhhF86i06mVDwcWZifzVieBiP7Nv8c2Sd8zkvvadI57anrIWSa6taKRBEuziauSi0lCSx63qtxFJTKgnhoCBaI9d6QFlUnc1OU3RyJBUk7JZgtBqWVJS7DAZNhx2Btg3BAs72b5LRZzXtRQ5koEwuubpN1p+8x3JS3jrm0uXFuqeiuRlz/LO3Cmgoh1aQ2aNH+Im++WVHOKL+Ajt7osvej8RKdSIsrqw0aCszKAkYm8pKwDBGnpNRQhKnM7eLj70hQZmrTZNsHmPQ+OuDZlIo6uOb2Db2PikJN+kKP2QX7/MCHcKjyA/sRyBCrC8BvECW1qk/Nj6DQOyH11B27R7rVYr16yp15qpBgXIhYhwVxnvqoXBW9pG6IgvkqpOoukKRjKeumKV3tiqCLgb2iSF/fowkXtJVUW34PSpJKIrQXdiscYjiqoHgNGxxb1NQAyNAgNI3sO/NXBJEjTtnFbJ019fpQUAp1J0bYZ9GLDcnyGYLCsR/IbxOz5medTJEiGliziJyrpM/dT+2ClHzRxXa3rYHUkp69UnBEXaxhIOOrzSpkTeiHNGx9J6VY2uQhkLm4g8VM6Y9oMNpoPJJf4DaLJ3+By0zaO5VhtsJrGUAxAZKuZ71cQGJuuO7HOAJvIfARAKXg0w4rqywv29OT4KVHUGUnYRJFnRlrioBDk5xkLs4mydq6NMI/SMyI+uddx43CugayPaM6qtYCuCtrNtHf9sG6KDfUDSL58WpEWNTPKr0Vy7zl/7K+TF7ZdoxbpM1Af4mwchz7frQceRS+M560uE3o1CRW5HeOkyvWfMt4DON9JjVFQ4lLQW2mt47mOwKRywvnZMxXo4TjltFfad/NK2hJkwfp0wEl+nUCHC+IppN72hD9S1+CleNM+SrQXmJc8je387WK6KnBq9Hwn/dwOVQeRO
 l6p3eSXN
 d0gWX8JcIzngx62z7ZKixienAe16E04zrBU6taF0aGnV/GDIUpI1jQTeiGZV1H2ratBIcmsvgcCw6Ia+dsoGeVlE49gBKwSu7AgQq462KBpxAScVkRZraqJoCT/18IUWY6G5CbBSKNp+IqPt+WxmFgd37fDreGSgO2TE9CDYzFyPN54g98BJQ08rYd2aQw3cLs4Dy6NIHT9yg/cGe9C8KePL0P+AXEmw0Kh9kUeZEaqB3ieCrsqD39qjCEivBumTDsE05U/RQ9LbeLi3a8dYHDX7W+5zClvl93mqd74JoO/ntPBL1R10aShhTbBFL3jTLD3edlN4JHK6cFmJ4/WeEATyVav34tcniY2G1tBE1oyUcYRktYSD+UMxPwu9iEu/2xQUcCnxjVvvrG16/VqAnp51fNM0fFANfhGGskeBwu3d9ASFI8+Q31FeY0oMxcfhEzD34iUsOzV9djSQHKPjJlq04kOmw9NcfpHHKkq897kEOQMngRf7JW2OOxZk/cTt+PfGwZ8H5JqvbY++k4TjMv038xFH+R/O74TeFrW2SOrlUjeD504ZhyxS9nZ4w0MupB4euIPyr4eRY2kY/Tf0jEkg0w0LQMKGntlQ7TVd3c3gs1y4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 9:43=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Mon, Dec 14, 2026 at 09:12:25AM -0800, Suren Baghdasaryan wrote:
> > On Mon, Dec 14, 2026 at 5:33=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kern=
el.org> wrote:
> > >
> > > On Sun, Dec 13, 2026 at 06:21:25PM -0800, Suren Baghdasaryan wrote:
> > > > Some readers prefer the VMA read lock but have to be able to operat=
e
> > > > under the mmap read lock instead, and so need to remember which of =
the
> > > > two they ended up with in order to release the right one. Each of t=
hem
> > > > has grown its own structure and helpers for that:
> > > >
> > > > - fs/proc/task_mmu.c has struct proc_maps_locking_ctx, consisting o=
f the
> > > >   mm, the read-locked VMA and a flag telling whether the mmap lock =
is
> > > >   held, along with unlock_ctx_vma() and unlock_ctx_mm() and four co=
pies
> > > >   of the if/else picking between them.
> > > >
> > > > - The BPF stack map build ID code has struct stack_map_vma_lock wit=
h
> > > >   stack_map_lock_vma() and stack_map_unlock_vma(), which open-code
> > > >   vma_start_read_unlocked() with the mmap lock trylocked rather tha=
n
> > > >   locked in the slow path, as the BPF program might be running in a
> > > >   context which already holds it.
> > > >
> > > > Add struct vma_read_ctx and new VMA locking APIs:
> > > >
> > > > - vma_read_ctx_trylock(), which finds the VMA at an address and
> > > >   read-locks it, using the mmap read lock to get past a writer only=
 if
> > > >   it can be taken without waiting. If the VMA cannot be read-locked=
 even
> > > >   then, because of !CONFIG_MMU or because it has too many readers, =
the
> > > >   mmap read lock is left held instead.
> > > >
> > > > - vma_read_ctx_unlock(), which releases whatever is held.
> > >
> > > Doesn't uffd also use this? Or does it do it in such a bizarre-o way =
that
> > > it couldn't be mapped on to?
> >
> > Oh, you are referring to uffd_lock_vma()/uffd_move_lock()?
> > I was focused on cases where we walk the VMA tree, so I didn't look
> > into these but they might be able to use this too... Let me look into
> > it.
> >
>
> Thanks!

Hi Lorenzo,
I looked into it and could not find a good way of reusing the APIs in
this patchset to simplify uffd locking. They are different enought
that it's not a drop-in replacement. I plan on deeper refactoring of
that code but it will be a separate patchset. In the meantime I posted
v2 of this patchset here:
https://lore.kernel.org/all/20261217155756.3506853-1-surenb@google.com/
Thanks,
Suren,


>
> > >
> > > >
> > > > Use the new API in both places. The stack map code loses its privat=
e
> > > > locking helpers. As a side effect it now resolves the build ID unde=
r
> > > > the mmap lock in the very unlikely case of vm_refcnt overflow, wher=
e
> > > > it used to give up. procfs keeps managing the context itself, as it
> > > > iterates rather than looks up single addresses, but shares the
> > > > structure and the unlock helper.
> > > >
> > > > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > >
> > > In general, nice, but some detail stuff below.
> >
> > Thanks!
> >
> > >
> > > > ---
> > > >  Documentation/mm/process_addrs.rst |  7 +++
> > > >  fs/proc/internal.h                 |  8 +--
> > > >  fs/proc/task_mmu.c                 | 68 ++++++++------------------
> > > >  include/linux/mmap_lock.h          | 41 ++++++++++++++++
> > > >  kernel/bpf/stackmap.c              | 78 +++++---------------------=
----
> > > >  mm/mmap_lock.c                     | 60 +++++++++++++++++++++++
> > > >  6 files changed, 142 insertions(+), 120 deletions(-)
> > > >
> > > > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/=
process_addrs.rst
> > > > index e2f00cf3f12c..66990eba66be 100644
> > > > --- a/Documentation/mm/process_addrs.rst
> > > > +++ b/Documentation/mm/process_addrs.rst
> > > > @@ -779,6 +779,13 @@ VMA read locks increment :c:member:`!vma.vm_re=
fcnt` reference counter for their
> > > >  duration and the caller of :c:func:`!lock_vma_under_rcu` must drop=
 it via
> > > >  :c:func:`!vma_end_read`.
> > > >
> > > > +Readers which have to be able to operate under the mmap read lock =
instead, for
> > > > +example because VMA locks are not available on the kernel configur=
ation at
> > > > +hand, can use a :c:struct:`!struct vma_read_ctx`.
> > > > +:c:func:`!vma_read_ctx_trylock` stabilises the VMA at an address w=
ith a VMA
> > > > +read lock if possible and with the mmap read lock otherwise, never=
 waiting for
> > > > +the latter, and :c:func:`!vma_read_ctx_unlock` releases whichever =
was taken.
> > > > +
> > > >  VMA **write** locks are acquired via :c:func:`!vma_start_write` in=
 instances where a
> > > >  VMA is about to be modified, unlike :c:func:`!vma_start_read` the =
lock is always
> > > >  acquired. An mmap write lock **must** be held for the duration of =
the VMA write
> > > > diff --git a/fs/proc/internal.h b/fs/proc/internal.h
> > > > index 9af1f63258b7..8d98166e3ae3 100644
> > > > --- a/fs/proc/internal.h
> > > > +++ b/fs/proc/internal.h
> > > > @@ -383,19 +383,13 @@ extern unsigned self_inum, thread_self_inum;
> > > >   */
> > > >  struct mem_size_stats;
> > > >
> > > > -struct proc_maps_locking_ctx {
> > > > -     struct mm_struct *mm;
> > > > -     bool mmap_locked;
> > > > -     struct vm_area_struct *locked_vma;
> > > > -};
> > > > -
> > > >  struct proc_maps_private {
> > > >       struct inode *inode;
> > > >       struct task_struct *task;
> > > >       struct vma_iterator iter;
> > > >       struct vma_rcu_iter rvmi;
> > > >       loff_t last_pos;
> > > > -     struct proc_maps_locking_ctx lock_ctx;
> > > > +     struct vma_read_ctx lock_ctx;
> > > >  #ifdef CONFIG_NUMA
> > > >       struct mempolicy *task_mempolicy;
> > > >  #endif
> > > > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > > > index c7394f80157e..c5c3e2e82fe0 100644
> > > > --- a/fs/proc/task_mmu.c
> > > > +++ b/fs/proc/task_mmu.c
> > > > @@ -135,39 +135,25 @@ static void release_task_mempolicy(struct pro=
c_maps_private *priv)
> > > >  }
> > > >  #endif
> > > >
> > > > -static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
> > > > +static void reset_lock_ctx(struct vma_read_ctx *lock_ctx)
> > > >  {
> > > > -     mmap_read_unlock(lock_ctx->mm);
> > > > -     lock_ctx->mmap_locked =3D false;
> > > > -}
> > > > -
> > > > -static void unlock_ctx_vma(struct proc_maps_locking_ctx *lock_ctx)
> > > > -{
> > > > -     if (lock_ctx->locked_vma) {
> > > > -             vma_end_read(lock_ctx->locked_vma);
> > > > -             lock_ctx->locked_vma =3D NULL;
> > > > -     }
> > > > -}
> > > > -
> > > > -static void reset_lock_ctx(struct proc_maps_locking_ctx *lock_ctx)
> > > > -{
> > > > -     lock_ctx->locked_vma =3D NULL;
> > > > +     lock_ctx->vma =3D NULL;
> > >
> > > Little nasty to be open-coding the reset like this, kind of introduci=
ng a
> > > data structure to abstract things, then fiddling about within it.
> > >
> > > Isn't it an invariant that if lock_ctx->vma then you have a read-lock=
ed
> > > VMA?
> > >
> > > It'd be better not to manually override that, and rather use helpers
> > > wrapping the new context type.
> >
> > Makes sense. IOW, you want this as part of API for the new
> > vma_read_ctx type, right?
>
> Yeah, exactly.
>
> >
> > >
> > > >       lock_ctx->mmap_locked =3D false;
> > > >  }
> > > >
> > > >  static struct vm_area_struct *get_next_vma(struct proc_maps_privat=
e *priv,
> > > >                                          loff_t last_pos)
> > > >  {
> > > > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > > > +     struct vma_read_ctx *lock_ctx =3D &priv->lock_ctx;
> > > >       struct vm_area_struct *vma;
> > > >
> > > >       if (lock_ctx->mmap_locked)
> > > >               return vma_next(&priv->iter);
> > > >
> > > > -     unlock_ctx_vma(lock_ctx);
> > > > +     vma_read_ctx_unlock(lock_ctx);
> > > >       vma =3D lock_next_vma(&priv->rvmi, last_pos);
> > > >       if (!IS_ERR_OR_NULL(vma))
> > > > -             lock_ctx->locked_vma =3D vma;
> > > > +             lock_ctx->vma =3D vma;
> > >
> > > Hmm would be nicer to have a lock_next_vma() equivalent wrapper for t=
he
> > > vma_read_c[on]t[e]x[t] rather than open-coding here still?
> >
> > Ok, should be a simple wrapper.
>
>
> Thanks!
>
> >
> > >
> > > >
> > > >       return vma;
> > > >  }
> > > > @@ -175,7 +161,7 @@ static struct vm_area_struct *get_next_vma(stru=
ct proc_maps_private *priv,
> > > >  static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
> > > >               loff_t pos)
> > > >  {
> > > > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > > > +     struct vma_read_ctx *lock_ctx =3D &priv->lock_ctx;
> > > >
> > > >       if (lock_ctx->mmap_locked)
> > > >               return false;
> > > > @@ -205,7 +191,7 @@ static void reacquire_rcu(struct proc_maps_priv=
ate *priv)
> > > >
> > > >       rcu_read_lock();
> > > >       /* Reinitialize the iterator. */
> > > > -     vma_iter_set(&priv->iter, priv->lock_ctx.locked_vma->vm_end);
> > > > +     vma_iter_set(&priv->iter, priv->lock_ctx.vma->vm_end);
> > > >  }
> > > >  #endif
> > > >
> > > > @@ -242,7 +228,7 @@ static struct vm_area_struct *proc_get_vma(stru=
ct seq_file *m, loff_t *ppos)
> > > >  static void *m_start(struct seq_file *m, loff_t *ppos)
> > > >  {
> > > >       struct proc_maps_private *priv =3D m->private;
> > > > -     struct proc_maps_locking_ctx *lock_ctx;
> > > > +     struct vma_read_ctx *lock_ctx;
> > > >       struct vm_area_struct *vma;
> > > >       loff_t last_addr =3D *ppos;
> > > >       struct mm_struct *mm;
> > > > @@ -317,12 +303,9 @@ static void m_stop(struct seq_file *m, void *v=
)
> > > >               return;
> > > >
> > > >       release_task_mempolicy(priv);
> > > > -     if (priv->lock_ctx.mmap_locked) {
> > > > -             unlock_ctx_mm(&priv->lock_ctx);
> > > > -     } else {
> > > > -             unlock_ctx_vma(&priv->lock_ctx);
> > > > +     if (!priv->lock_ctx.mmap_locked)
> > > >               rcu_read_unlock();
> > > > -     }
> > > > +     vma_read_ctx_unlock(&priv->lock_ctx);
> > > >       mmput(mm);
> > > >       put_task_struct(priv->task);
> > > >       priv->task =3D NULL;
> > > > @@ -515,7 +498,7 @@ static int pid_maps_open(struct inode *inode, s=
truct file *file)
> > > >               PROCMAP_QUERY_VMA_FLAGS                         \
> > > >  )
> > > >
> > > > -static struct vm_area_struct *query_vma_find_by_addr(struct proc_m=
aps_locking_ctx *lock_ctx,
> > > > +static struct vm_area_struct *query_vma_find_by_addr(struct vma_re=
ad_ctx *lock_ctx,
> > > >                                                    unsigned long ad=
dr)
> > > >  {
> > > >       struct mm_struct *mm =3D lock_ctx->mm;
> > > > @@ -527,7 +510,7 @@ static struct vm_area_struct *query_vma_find_by=
_addr(struct proc_maps_locking_ct
> > > >               return find_vma(mm, addr);
> > > >
> > > >       /* Unlock previously locked VMA and find the next one under R=
CU */
> > > > -     unlock_ctx_vma(lock_ctx);
> > > > +     vma_read_ctx_unlock(lock_ctx);
> > > >       rcu_read_lock();
> > > >       vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> > > >       vma =3D lock_next_vma(&rvmi, addr);
> > > > @@ -537,7 +520,7 @@ static struct vm_area_struct *query_vma_find_by=
_addr(struct proc_maps_locking_ct
> > > >               return NULL;
> > > >
> > > >       if (!IS_ERR(vma)) {
> > > > -             lock_ctx->locked_vma =3D vma;
> > > > +             lock_ctx->vma =3D vma;
> > > >               return vma;
> > > >       }
> > > >
> > > > @@ -551,7 +534,7 @@ static struct vm_area_struct *query_vma_find_by=
_addr(struct proc_maps_locking_ct
> > > >       return vma;
> > > >  }
> > > >
> > > > -static struct vm_area_struct *query_matching_vma(struct proc_maps_=
locking_ctx *lock_ctx,
> > > > +static struct vm_area_struct *query_matching_vma(struct vma_read_c=
tx *lock_ctx,
> > > >                                                unsigned long addr, =
u32 flags)
> > > >  {
> > > >       struct vm_area_struct *vma;
> > > > @@ -603,7 +586,7 @@ static struct vm_area_struct *query_matching_vm=
a(struct proc_maps_locking_ctx *l
> > > >
> > > >  static int do_procmap_query(struct mm_struct *mm, void __user *uar=
g)
> > > >  {
> > > > -     struct proc_maps_locking_ctx lock_ctx =3D { .mm =3D mm };
> > > > +     struct vma_read_ctx lock_ctx =3D { .mm =3D mm };
> > > >       struct procmap_query karg;
> > > >       struct vm_area_struct *vma;
> > > >       struct file *vm_file =3D NULL;
> > > > @@ -710,10 +693,7 @@ static int do_procmap_query(struct mm_struct *=
mm, void __user *uarg)
> > > >               vm_file =3D get_file(vma->vm_file);
> > > >
> > > >       /* unlock vma or mmap_lock, and put mm_struct before copying =
data to user */
> > > > -     if (lock_ctx.mmap_locked)
> > > > -             unlock_ctx_mm(&lock_ctx);
> > > > -     else
> > > > -             unlock_ctx_vma(&lock_ctx);
> > > > +     vma_read_ctx_unlock(&lock_ctx);
> > > >       mmput(mm);
> > > >
> > > >       if (karg.build_id_size) {
> > > > @@ -754,10 +734,7 @@ static int do_procmap_query(struct mm_struct *=
mm, void __user *uarg)
> > > >       return 0;
> > > >
> > > >  out:
> > > > -     if (lock_ctx.mmap_locked)
> > > > -             unlock_ctx_mm(&lock_ctx);
> > > > -     else
> > > > -             unlock_ctx_vma(&lock_ctx);
> > > > +     vma_read_ctx_unlock(&lock_ctx);
> > > >       mmput(mm);
> > > >  out_file:
> > > >       if (vm_file)
> > > > @@ -1408,7 +1385,7 @@ static int show_smap(struct seq_file *m, void=
 *v)
> > > >  static int show_smaps_rollup(struct seq_file *m, void *v)
> > > >  {
> > > >       struct proc_maps_private *priv =3D m->private;
> > > > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > > > +     struct vma_read_ctx *lock_ctx =3D &priv->lock_ctx;
> > > >       struct mm_struct *mm =3D lock_ctx->mm;
> > > >       struct mem_size_stats mss =3D {};
> > > >       unsigned long last_vma_end =3D 0;
> > > > @@ -1468,7 +1445,7 @@ static int show_smaps_rollup(struct seq_file =
*m, void *v)
> > > >                */
> > > >               if (lock_ctx->mmap_locked &&
> > > >                   mmap_lock_is_contended(lock_ctx->mm)) {
> > > > -                     unlock_ctx_mm(lock_ctx);
> > > > +                     vma_read_ctx_unlock(lock_ctx);
> > > >                       /*
> > > >                        * Even though we previously fell back to mma=
p lock,
> > > >                        * we try taking VMA lock for the next VMA, s=
ince it
> > > > @@ -1492,12 +1469,9 @@ static int show_smaps_rollup(struct seq_file=
 *m, void *v)
> > > >       __show_smap(m, &mss, true);
> > > >
> > > >  out_unlock:
> > > > -     if (lock_ctx->mmap_locked) {
> > > > -             unlock_ctx_mm(lock_ctx);
> > > > -     } else {
> > > > -             unlock_ctx_vma(lock_ctx);
> > > > +     if (!lock_ctx->mmap_locked)
> > > >               rcu_read_unlock();
> > > > -     }
> > > > +     vma_read_ctx_unlock(lock_ctx);
> > > >       release_task_mempolicy(priv);
> > > >       mmput(mm);
> > > >  out_put_task:
> > > > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > > > index cd5cf930c457..a59eabb9fcd8 100644
> > > > --- a/include/linux/mmap_lock.h
> > > > +++ b/include/linux/mmap_lock.h
> > > > @@ -276,6 +276,29 @@ static inline void vma_end_read(struct vm_area=
_struct *vma)
> > > >       vma_refcount_put(vma);
> > > >  }
> > > >
> > > > +/**
> > > > + * struct vma_read_ctx - A VMA stabilised by whichever lock could =
be obtained.
> > > > + * @mm: The address space the VMA belongs to. Set by the user.
> > > > + * @vma: The VMA which is read-locked, or NULL if no VMA read lock=
 is held.
> > > > + * @mmap_locked: Whether the mmap read lock is held.
> > > > + *
> > > > + * For readers which want to use the VMA read lock, but have to be=
 able to make
> > > > + * do with the mmap read lock: because VMA locks are not available
> > > > + * (!CONFIG_MMU), because the VMA could not be read-locked, or bec=
ause they
> > > > + * need to look at more than a single VMA at times.
> > >
> > > I really hate that we continue to have to think about nommu...
> >
> > Part of the package :)
> >
> > >
> > > > + *
> > > > + * A context is unlocked if @vma is NULL and @mmap_locked is false=
, which is
> > > > + * how it must start out. vma_read_ctx_unlock() releases whatever =
is held.
> > > > + */
> > > > +struct vma_read_ctx {
> > >
> > > I hate to be picky (actually, wait, it's the kernel, so maybe not :P)=
 but I
> > > don't love this abbreviation, 'context' is not that many more words :=
)
> > >
> > > So 'vma_read_context' I think is better here.
> >
> > Ack.
> >
> > >
> > > > +     struct mm_struct *mm;
> > > > +     struct vm_area_struct *vma;
> > >
> > > It'd be nice to call this something like locked_vma to indicate that,=
 if
> > > this field is populated, then that VMA is read-locked.
> >
> > Ack.
> >
> > >
> > > It'd be good to add a comment to locked_vma or mmap_locked to indicat=
e that
> > > they're mutually exclusive also.  non-NULL
> >
> > Ack.
> >
> > >
> > > > +     bool mmap_locked;
> > > > +};
> > > > +
> > > > +struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *c=
tx,
> > > > +                                         unsigned long address);
> > >
> > > Nitty again, but we are generally trying to use 2-tab continuation li=
nes in mm.
> >
> > Ack.
> >
> > >
> > > > +
> > > >  static inline unsigned int __vma_raw_mm_seqnum(const struct vm_are=
a_struct *vma)
> > > >  {
> > > >       const struct mm_struct *mm =3D vma->vm_mm;
> > > > @@ -672,6 +695,24 @@ static inline void mmap_read_unlock(struct mm_=
struct *mm)
> > > >       up_read(&mm->mmap_lock);
> > > >  }
> > > >
> > > > +/**
> > > > + * vma_read_ctx_unlock() - Release the lock held by a VMA read con=
text, if any.
> > > > + * @ctx: The context to unlock.
> > > > + *
> > > > + * The VMA must not be used afterwards.
> > > > + */
> > > > +static inline void vma_read_ctx_unlock(struct vma_read_ctx *ctx)
> > > > +{
> > > > +     if (ctx->vma) {
> > > > +             vma_end_read(ctx->vma);
> > > > +             ctx->vma =3D NULL;
> > > > +     }
> > > > +     if (ctx->mmap_locked) {
> > > > +             mmap_read_unlock(ctx->mm);
> > > > +             ctx->mmap_locked =3D false;
> > > > +     }
> > >
> > > Can it both be VMA locked _and_ mmap locked at the same time?
> > >
> > > From looking at vma_read_ctx_trylock() it doesn't seem so?
> >
> > Correct. We end up with either VMA or MM locked.
> >
> > >
> > >
> > > static inline void vma_read_context_unlock(struct vma_read_context *c=
ontext)
> > > {
> > >         if (vma_read_context_is_mmap_locked(context))
> >
> > Ok, are you suggesting:
> >
> > if (vma_read_context_is_mmap_locked(context)) {
> >              mmap_read_unlock(ctx->mm);
> >              ctx->mmap_locked =3D false;
> > } else {
> >              vma_end_read(ctx->vma);
> >              ctx->vma =3D NULL;
> > }
> >
> > ?
>
> Yeah :)
>
> >
> > >
> > > > +}
> > > > +
> > > >  DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
> > > >            mmap_read_lock(_T), mmap_read_unlock(_T))
> > > >  DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
> > > > diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
> > > > index f25f5585e578..15c8c31819ae 100644
> > > > --- a/kernel/bpf/stackmap.c
> > > > +++ b/kernel/bpf/stackmap.c
> > > > @@ -264,71 +264,10 @@ static void stack_map_build_id_cache_set_unre=
solved(struct stack_map_build_id_ca
> > > >       };
> > > >  }
> > > >
> > > > -struct stack_map_vma_lock {
> > > > -     struct vm_area_struct *vma;
> > > > -     struct mm_struct *mm;
> > > > -};
> > > > -
> > > > -/*
> > > > - * Acquire a stable read-side reference on the VMA covering @ip.
> > > > - *
> > > > - * On NOMMU configurations, returns with the mmap_lock held.  If t=
he MMU
> > > > - * is enabled, the per-VMA lock will be held instead.  The lock
> > > > - * should be released with stack_map_unlock_vma() which will relea=
se the
> > > > - * appropriate lock.  Once the lock is released, the VMA may be fr=
eed.
> > > > - *
> > > > - * Returns NULL on failure, in which case no lock is held.
> > > > - */
> > > > -static struct vm_area_struct *
> > > > -stack_map_lock_vma(struct stack_map_vma_lock *lock, unsigned long =
ip)
> > > > -{
> > > > -     struct mm_struct *mm =3D lock->mm;
> > > > -     struct vm_area_struct *vma;
> > > > -
> > > > -     vma =3D lock_vma_under_rcu(mm, ip);
> > > > -     if (vma) {
> > > > -             lock->vma =3D vma;
> > > > -             return vma;
> > > > -     }
> > > > -
> > > > -     /*
> > > > -      * Taking mmap_read_lock() is unsafe here, because the caller=
 BPF
> > > > -      * program might already hold it, causing a deadlock.
> > > > -      */
> > > > -     if (!mmap_read_trylock(mm))
> > > > -             return NULL;
> > > > -
> > > > -     vma =3D vma_lookup(mm, ip);
> > > > -     if (!vma) {
> > > > -             mmap_read_unlock(mm);
> > > > -             return NULL;
> > > > -     }
> > > > -
> > > > -#ifdef CONFIG_MMU
> > > > -     if (!vma_start_read_locked(vma)) {
> > > > -             mmap_read_unlock(mm);
> > > > -             return NULL;
> > > > -     }
> > > > -     mmap_read_unlock(mm);
> > > > -#endif
> > > > -     lock->vma =3D vma;
> > > > -     return vma;
> > > > -}
> > > > -
> > > > -static void stack_map_unlock_vma(struct stack_map_vma_lock *lock)
> > > > -{
> > > > -#ifdef CONFIG_MMU
> > > > -     vma_end_read(lock->vma);
> > > > -#else
> > > > -     mmap_read_unlock(lock->mm);
> > > > -#endif
> > > > -     lock->vma =3D NULL;
> > > > -}
> > > > -
> > >
> > > This amount of red is nice :)
> >
> > Indeed, heartwarming!
>
> :))
>
> >
> > >
> > > >  static void stack_map_get_build_id_offset_sleepable(struct bpf_sta=
ck_build_id *id_offs,
> > > >                                                   u32 trace_nr)
> > > >  {
> > > > -     struct stack_map_vma_lock lock =3D { .mm =3D current->mm };
> > > > +     struct vma_read_ctx lock =3D { .mm =3D current->mm };
> > > >       struct stack_map_build_id_cache cache =3D {};
> > > >       struct stack_map_cached_vma *res =3D &cache.resolved;
> > > >       unsigned long vm_pgoff, vm_start, vm_end;
> > > > @@ -343,7 +282,14 @@ static void stack_map_get_build_id_offset_slee=
pable(struct bpf_stack_build_id *i
> > > >               if (!stack_map_build_id_set_from_cache(&cache, &id_of=
fs[i], ip))
> > > >                       continue;
> > > >
> > > > -             vma =3D stack_map_lock_vma(&lock, ip);
> > > > +             /*
> > > > +              * Stabilise the VMA covering ip with the per-VMA loc=
k, or with
> > > > +              * the mmap lock if that is not possible. Waiting for=
 the mmap
> > > > +              * lock is unsafe here, because the caller BPF progra=
m might
> > > > +              * already hold it, causing a deadlock, so it is only=
 trylocked.
> > > > +              * Once the lock is released, the VMA may be freed.
> > > > +              */
> > > > +             vma =3D vma_read_ctx_trylock(&lock, ip);
> > > >               if (!vma) {
> > > >                       stack_map_build_id_set_ip(&id_offs[i]);
> > > >                       continue;
> > > > @@ -354,7 +300,7 @@ static void stack_map_get_build_id_offset_sleep=
able(struct bpf_stack_build_id *i
> > > >               vm_end =3D vma->vm_end;
> > > >
> > > >               if (vma_is_anonymous(vma) || !vma->vm_file) {
> > > > -                     stack_map_unlock_vma(&lock);
> > > > +                     vma_read_ctx_unlock(&lock);
> > > >                       stack_map_build_id_set_ip(&id_offs[i]);
> > > >                       stack_map_build_id_cache_set_unresolved(&cach=
e, vm_start, vm_end);
> > > >                       continue;
> > > > @@ -368,7 +314,7 @@ static void stack_map_get_build_id_offset_sleep=
able(struct bpf_stack_build_id *i
> > > >                * of the same ELF binary): reuse its build_id withou=
t re-parsing.
> > > >                */
> > > >               if (file =3D=3D res->file) {
> > > > -                     stack_map_unlock_vma(&lock);
> > > > +                     vma_read_ctx_unlock(&lock);
> > > >                       stack_map_build_id_set_valid(&id_offs[i], off=
set, res->build_id);
> > > >                       res->vm_start =3D vm_start;
> > > >                       res->vm_end =3D vm_end;
> > > > @@ -377,7 +323,7 @@ static void stack_map_get_build_id_offset_sleep=
able(struct bpf_stack_build_id *i
> > > >               }
> > > >
> > > >               file =3D get_file(file);
> > > > -             stack_map_unlock_vma(&lock);
> > > > +             vma_read_ctx_unlock(&lock);
> > > >
> > > >               /* build_id_parse_file() may block on filesystem read=
s */
> > > >               if (build_id_parse_file(file, id_offs[i].build_id, NU=
LL)) {
> > > > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > > > index 259fa11d96b0..373cd74b69dd 100644
> > > > --- a/mm/mmap_lock.c
> > > > +++ b/mm/mmap_lock.c
> > > > @@ -407,6 +407,66 @@ struct vm_area_struct *vma_start_read_unlocked=
(struct mm_struct *mm,
> > > >       return vma;
> > > >  }
> > > >
> > > > +/**
> > > > + * vma_read_ctx_trylock() - Find the VMA covering 'address' and st=
abilise it for
> > > > + * reading, without waiting for the mmap lock.
> > > > + * @ctx: An unlocked VMA read context with &vma_read_ctx.mm set.
> > > > + * @address: The address that the VMA should contain.
> > > > + *
> > > > + * Read-locks the VMA like vma_start_read_unlocked() does, except =
that:
> > > > + *
> > > > + * - If the VMA cannot be read-locked right away, the mmap read lo=
ck is only
> > > > + *   used if it can be taken without waiting. This is for callers =
which must not
> > > > + *   wait for the mmap lock, for example because they might be run=
ning in a
> > > > + *   context which already holds it.
> > > > + *
> > > > + * - If the VMA cannot be read-locked at all, because VMA locks ar=
e not
> > > > + *   available (!CONFIG_MMU) or because it has too many readers, t=
he mmap read
> > > > + *   lock is left held instead to keep the VMA stable.
> > > > + *
> > > > + * Return: The VMA spanning @address, to be released with vma_read=
_ctx_unlock(),
> > > > + * or NULL if there is none or it could not be locked, in which ca=
se no lock is
> > > > + * held.
> > > > + */
> > > > +struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *c=
tx,
> > > > +                                         unsigned long address)
> > >
> > > (2 tabs)
> >
> > Ack.
> >
> > >
> > > > +{
> > > > +     struct mm_struct *mm =3D ctx->mm;
> > > > +     struct vm_area_struct *vma;
> > > > +
> > > > +     VM_WARN_ON_ONCE(ctx->vma || ctx->mmap_locked);
> > > > +
> > > > +     /* Fast path: the VMA read lock, without touching the mmap lo=
ck. */
> > > > +     vma =3D lock_vma_under_rcu(mm, address);
> > > > +     if (vma) {
> > > > +             ctx->vma =3D vma;
> > > > +             return vma;
> > > > +     }
> > > > +
> > > > +     if (!mmap_read_trylock(mm))
> > > > +             return NULL;
> > > > +
> > > > +     vma =3D vma_lookup(mm, address);
> > > > +     if (!vma) {
> > > > +             mmap_read_unlock(mm);
> > > > +             return NULL;
> > > > +     }
> > > > +
> > > > +     /*
> > > > +      * Trade the mmap lock for the VMA read lock if we can. This =
cannot be
> > > > +      * done without VMA locks or if the VMA has too many readers,=
 in which
> > > > +      * case the mmap lock is what keeps the VMA stable for the ca=
ller.
> > > > +      */
> > > > +     if (IS_ENABLED(CONFIG_MMU) && vma_start_read_locked(vma)) {
> > >
> > > Do we really have to check for nommu here? What does
> > > vma_start_read_locked() do if the arch is nommu?
> >
> > Huh, it would increment the refcount which does nothing... That's a
> > problem. This CONFIG_MMU check should be incorporated into
> > vma_start_read_locked()/vma_start_read_locked_nested(). They should
> > return false if NOMMU and we won't have to check it here. I'll audit
> > other public VMA locking APIs to check if they handle NOMMU correctly.
>
> Thanks!
> >
> > Thanks for the review! I'll wait a day or so before sending the update.
>
> Sure. thanks for the series! :)
>
> >
> > >
> > > > +             mmap_read_unlock(mm);
> > > > +             ctx->vma =3D vma;
> > > > +     } else {
> > > > +             ctx->mmap_locked =3D true;
> > > > +     }
> > > > +
> > > > +     return vma;
> > > > +}
> > > > +
> > > >  static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct=
 mm_struct *mm,
> > > >                                                           struct vm=
a_iterator *vmi,
> > > >                                                           unsigned =
long from_addr)
> > > > --
> > > > 2.56.1.987.g2ec0ab4260-goog
> > > >
> > >
> > > --
> > > Cheers, Lorenzo
>
> --
> Cheers, Lorenzo

