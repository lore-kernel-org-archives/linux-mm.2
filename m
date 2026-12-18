Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E190606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D2aq78hu
Received: by kanga.kvack.org (Postfix)
	id EC99E6B05D8; Fri, 18 Dec 2026 11:32:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7A626B05D9; Fri, 18 Dec 2026 11:32:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D693E6B05DA; Fri, 18 Dec 2026 11:32:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A91AA6B05D8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:32:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7626D1A08A6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:32:17 +0000 (UTC)
X-FDA: 85557646314.30.4D888AA
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf07.hostedemail.com (Postfix) with ESMTP id 645F940014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:32:15 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=D2aq78hu;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of surenb@google.com designates 209.85.160.180 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797611535;
	b=m70kQZ/J4SEOXJHaw9nntGZMKi1elZUTOMY+h5TtpwFnv9qKVEi6WQS3dmaeVoy7l229gT
	r+gmXHfkH2U+qwiP/RyjLvgWvcJuuYp4utUbCH7aFeuMEQrmRSnb1ZTYE3Qyf1k8ezAJx3
	7f0beybpnBcVkZ8GI7HIIkVbq5NaMMg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797611535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
	b=Cgl7XJBZAM8TLgkdwk2L/CcWUSOmkIv84rpfS/LmX9sT2CihoHvAQkxSo3F+SpBuIIFhPn
	iEgnIjP2Zq2XdH4Pw0LK+i8MWjMlQwSImaq/Hb8LO+NfyTnSI5vptIsrffesFY1mk2jNWo
	jsfyfIVLLpmmmUgSZi7o78OwNvmvV+4=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=D2aq78hu;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of surenb@google.com designates 209.85.160.180 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5605ae666fcso20151cf.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611534; cv=none;
        d=google.com; s=arc-20260327;
        b=fQNSvKFoDUWXmCD/2JzQPWrGHiTtPaFSdLY8B32+KDPYnkOUKu11Ts2a4w0xUGYzJM
         Lmu4mbp1DfBm3LqrXHJOGiFN6SbFvR+AY9+R/hMzRou2zkvMqUixUIMonoE800KDV2Id
         vpeETTjVhU28/X86vpZpKfauEhhLjdcpx1hXuz9nbUpWRcaILQVk63aS44vx6FyEUXxT
         JdoQKiyfsN3neESWBQ5qlHptFng1a0LB0gIR8Iysft6R0TFf03T2QBP9wONoM/G/PaR1
         e+iIzwjC/y84p+zTnPlRYqVvFwQTWRD8Ifku0JOhmbQeAh9Wcts6dH+JXo1zzhAJnfob
         qEjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
        fh=0n3NbkHR5JCihGfHYlsBNLFRVxKUIDrfNY2eSMAQ2E0=;
        b=nW7Urj/YvVDJwBnrVAmtvKsjghiKYUyA4YFTLw2UE3V/0zYl3pwlIeqHCxpKCm+PZQ
         texp3Rw1XmAJ5nEdN+enA1jKiEb0VA+6v22V10gZVSvdObbzK14nnHJrIadXQjawCYco
         XwsOmE7vZqA8PWQagwRGcLuvEYe0O8vIq9Yr/xoLTnlUbScuEFndka0fSVAdH4kDhPvU
         Vr4jTaOmqsY+s039i4fs+Ql0Y0XHc/aW44NGkxiCMdJo/XXM0odBSQJZy62AuLkFVJQc
         9JoolcqLk9VUPAx7uflD3XvrTx6vaRvvdGa+1dnAH/RwKf5boGn2gRAywc3DIQP9/DDS
         AUGQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797611534; x=1798216334; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
        b=D2aq78hugwL8Smj8rztMamOOClSsZaejyQJolrgX3YaBQjxQLdYoU7ZQ1Q1fA2oszj
         xKBpTDk+76NZist6DPTZalDBTOSHFD+0YpFMf1RzVpmA9L9Sj29E7sn/3iICkSw1Y6df
         pR0R0qn5YmalBDZPPYFbnm4Dq8Ka3Tle8ID5DDV4gcDJWZcYNtQpy0TVeFvaNSnpYleH
         iL4Cpws96DXed4S9pP2ta+pLTns7aIeGTyLYNnzsJMFZZidq2FlAmIhcMkY1ejWYAMo5
         Xcn1LpHa7WH0L/tbnvQQkkiJL1GcA28/B5TuEFa7zI4KUYPaVd71LsiWGdcVJeVvyscC
         5zTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611534; x=1798216334;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
        b=U6ty03c/QQyAiEbLtJG7HbUWI+z1kSsqUlKBSbhJsx+X+ihCZ/d1iR8FuWrRGIYOPq
         YoeU3Y7GpgWqDvtxs0EPsXtXwlrd4Fgbe3uAU/Ce7UKWpUWESeyJcRYo2+iaojbMkpvB
         RH3K3Y5WhyDSdM5WRScnUGRU5HXrGClIdV4bYMXwSsZ85Zk99sjXTbZ6bCrPH76f55hR
         KA0b+kGXp03S+0VKAoHNII1KxP3X6MFuMN9r0Y0PFje/anXLjBKHyuofbpMPtYpPQi40
         qVE4uG/E3JVLFnG+QkJDTU5itv8bt3UPqmQigKtxG08r8snnCXlu+hSpPjzXfvLgEghT
         QFJw==
X-Forwarded-Encrypted: i=1; AL+hErFQZRuXyNLdjhSyxE0yJEXMlAFFUwvZc+6+M6+7uKu8EkwFyV556FIBBMqjFgtML1Srt7Ipm/VOSA==@kvack.org
X-Gm-Message-State: AB4q+uF5TeFVzbWWdYnTeof9h8ti4a32pqroo4TGdaC2QniBg3aOYWIF
	7XUxAgMMD6BXIT/ntOFkA5lcsgoMKUz2FQ+sJFO7iE4DQJvQT08rjLalCqkCPf/yNiqBIVP0fGF
	HfDmDHdPvgrQEKclycPUDU2F8MX65u/nt4QoegFLE
X-Gm-Gg: AZFdTZeg4a1bF7xECsJym+65K4Bs8MHu1CeKXRDz0sJbloWTelImTLp7dJ0RrKINAQS
	xXMtmAKeJIM+hVCJGPy8/b08qFqqG3mW7r6emoYr7x18gGbkHD5MW6N6b++fMKCVmB+FL3oqZtr
	SorWp3SGeICP9yxyD8JGI1V96x/x0reJanUIDiyjsYDc2rG+37b+wqEI59I2iZOiCp+UTMkOQCx
	l05teXox97OECfs+5DWTg4uxqOKPmlNbf07qqoZArk+yqfkpJTiyqp0mOkAUBXUHamRLeSFEHa0
	8Nq8/KxzLrxiC/ifCDj2GpoFkZuJYVbpyRSp45jRAcC09TTYRRP8dr7BQeTM2EjlwOQulkvPQsI
	TWqvpB55dGJnFUzabz0VNRJZ4bmW2A8Wn3BG5cfRFjrPTY4iWIvLQI6/vrpai4pQoikWGYsfrqN
	6SmgB0fY7uITkJKaMc9+ukZAH2rEWC2F7cF0lf3w==
X-Received: by 2002:a05:622a:6f18:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-56067102d95mr396781cf.14.1797611533678; Fri, 18 Dec 2026
 08:32:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-3-surenb@google.com>
 <ayVAhBV89BlkkKf1@gremlin>
In-Reply-To: <ayVAhBV89BlkkKf1@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:32:01 -0800
X-Gm-Features: Aa3M54qYcShsAI89dLRdiWhH6zPAqS_pMiB_8IqnvSk8FK0X-fbtsMTlpybBzzc
Message-ID: <CAJuCfpGox0bP6R1WjnwShGpqtYB+bg-xNeRfMfZzL-LLFWDj9Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] mm/vma: return distinct error codes from vma_start_read()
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 7c3duezmxpcek8dpinkad5y85yiqnqpi
X-Rspamd-Queue-Id: 645F940014
X-HE-Tag: 1797611535-605419
X-HE-Meta: U2FsdGVkX1/XKF5T5xk1EdDVCtBy6DdU7V7S73KgrP5wbBUNPgJ/Kcw7ATBy+NZ6b/RpvrVtc6Mv6kLA1c64GvYzzys/QWKq2rdVrtNIITZG8QBS2fpvTSyeV42vtDvqjLYwgkndTI4jBRv7FPqGT7tO2Nj7YIImbYV1NI3Qu7Hr/65InBWHc/8tYaTrjTrq9Dd+6AskTP4/4YRdMl0Zrb+T98JRQO3DOo85mTC9caz6VFfC7H1QHzEdRvzw3n1/TQYRJo1rsWOMm4/DmUM3ZfBwQuslqVm2hBLEZbfsNAWjbKG1zla2wSbooxMp8E4RDjwBhmCVoHv65cmPyCJCR9fVH7zGksNpFBtUyAhRE9t63Y6GfWhoniPmnZtAj/DGu1ZuKoZWwCDyWusLoqJR/6K4R1sg+ehv2ETDS6MXVTiKYj4TmWwVQ4ydiSDys74ixtooA0mO20ND0pVT9i+BaLyvv4CQPeCV72H1onDKLynMbqunRIK5uhLQ/VKJw0rOatKpqYkTDqK74loYq31WuqEexbv+dEnG9jdktz7aY6JtL5CRBSd6w17XTGeJzrfRijPn9Rzouho6rwnfR+HJ6VoY4txzpyb2Q4wClPYJNF8+FkOa+6zET3u4trYYU+vIi5TqzphcKS/wLLgOcH56hYj0I8EnoDNhbPnPc7SlPRXzVJrWJ8FMGOHE90rNX+NEXUIEMBRA+TRMC8uOHBj/TU8JlJXx6neqbQwxs9FdzPHDPIFZpd4KSrh+FusCPYDhROMoEw6Kls28EplBo6n2AH6d2IcW5oDFA7mY5rQ6g6NXh48DollQI0X8yUexETXoflxadCSOCHY859BOLMcLSVDe2v8BTkJRIt/kZE+sN5JnJcbz0YbRrKHDFa9s6x+u4tdAsw3KC3vSjd9uNRccokn1Zq21vDzYwNFJUC3rEJdCDUhO9AspyUVLbgZyLKU+E537oHr6zDAjS6wodGz
 RRumKKWm
 0M9CFDh8Zuq6n5dBsSVXDxYArOzwgiFcxMT2PbJ/Q2zxUU2l7SaU+dGy7DTxkG13jfcVuMQ/kFXJdaDubsXfvt2DQKVx62M/Y/nc8tdZBikoKgNRqBKSC9Q5ONtql15FFApyymPKrbRq+wCkhVa2qzt6a4Jluqpae2BqpUwUDfZatajgMq5Sqit5PjsgEVYoktlU3c3ZGAoKMiZ5K3T/iUIzRNtmHGNm2Cm571L7IQrmSywUK/Bd4DgU79jQBVNQmpR0jxCOz9wz0TrLPl2rp3Ox84ek3YwRF1d9RYeYULbPak+lLFBKlLi9wuqB3WBrQLB8XJyGWc0+3Iu4QwtUQOEmAO805dWzcrKw/JyrwCs6AynvAfvVwsqUD5P57RCTuCcvzjigg8eo4kxyZ66BhC9B3DMRZlktKthoqfnOxneNGq8tmk3xMYKBURu7AFY3DXOwAxJG09LVdYyyQpOObHTK2IzbZnuTSuJDl4ZXhfmAvrJilVSLP8Xry0oDrEakLj+M/8+wPv1yYAA4RUAs6Ru1of4j7nSph83t9P5sEjTC0C5Wl+hdg5r3KfQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 6:34=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:53AM -0800, Suren Baghdasaryan wrote:
> > vma_start_read() takes a VMA pointer and returns that same pointer on
> > success, while reporting failure in two ways: ERR_PTR(-EAGAIN) if the V=
MA
> > got detached, in which case the lookup should be repeated, and NULL for
> > everything else. The latter lumps together a write-locked VMA, which is
> > worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> > which is not going to go away by retrying.
> >
> > Change vma_start_read() to return an int instead of a VMA pointer: 0 on
> > success and a distinct negative error code for each failure:
> >
> >   -EAGAIN     the VMA got detached, repeat the lookup;
> >   -EBUSY      the VMA is, or appears to be, write-locked;
> >   -EOVERFLOW  the VMA has too many readers.
> >
> > Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() t=
oo
> > and update its users in fs/proc/task_mmu.c accordingly.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> Very nice and LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> > ---
> >  Documentation/mm/process_addrs.rst |  8 +++--
> >  fs/proc/task_mmu.c                 |  4 +--
> >  include/linux/mmap_lock.h          | 19 ++++------
> >  mm/mmap_lock.c                     | 56 ++++++++++++++++++++----------
> >  4 files changed, 50 insertions(+), 37 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index 04b649818cc1..e62924d0d437 100644
> > --- a/Documentation/mm/process_addrs.rst
> > +++ b/Documentation/mm/process_addrs.rst
> > @@ -801,9 +801,11 @@ reference counter and sequence numbers belonging t=
o the containing
> >  :c:struct:`!struct mm_struct` and the VMA.
> >
> >  Read locks are acquired via :c:func:`!vma_start_read`, which is an opt=
imistic
> > -operation, i.e. it tries to acquire a read lock but returns false if i=
t is
> > -unable to do so. At the end of the read operation, :c:func:`!vma_end_r=
ead` is
> > -called to release the VMA read lock.
> > +operation, i.e. it tries to acquire a read lock, returning 0 on succes=
s or a
> > +negative error code if it is unable to do so: ``-EAGAIN`` if the VMA g=
ot
> > +detached and the lookup should be repeated, ``-EBUSY`` if the VMA is
> > +write-locked, or ``-EOVERFLOW`` if there are too many readers. At the =
end of the
> > +read operation, :c:func:`!vma_end_read` is called to release the VMA r=
ead lock.
> >
> >  Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lo=
ck` has
> >  been called first, establishing that we are in an RCU critical section=
 upon VMA
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index 1a3e04c4fd78..c7394f80157e 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct s=
eq_file *m, loff_t *ppos)
> >       /* Store previous position to be able to restart if needed */
> >       priv->last_pos =3D *ppos;
> >       if (IS_ERR(vma)) {
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN && fallback_to_mmap_lock(=
priv, *ppos))
> > +             if (PTR_ERR(vma) =3D=3D -EOVERFLOW && fallback_to_mmap_lo=
ck(priv, *ppos))
> >                       goto retry;
> >
> >               /* Advance to avoid spurious buggy seq warning in dmesg *=
/
> > @@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >               return vma;
> >       }
> >
> > -     if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +     if (PTR_ERR(vma) =3D=3D -EOVERFLOW) {
> >               /* Fallback to mmap_lock on vma->vm_refcnt overflow */
> >               mmap_read_lock(mm);
> >               vma =3D find_vma(mm, addr);
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index bada7a03ddf4..e42f391a8ab7 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_=
struct *vma)
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> >   * function can fail only when there are so many readers that vm_refcn=
t overflows.
> >   * The failure case is very unlikely and is already annotated as such =
internally.
> > + *
> > + * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> > @@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(st=
ruct vm_area_struct *vma, int
> >       return true;
> >  }
> >
> > -/*
> > - * Use only while holding mmap read lock which guarantees that vma loc=
k is not
> > - * contended (nobody can concurrently write-lock the vma). vma_start_r=
ead() need
> > - * not be used in such cases, as the mmap lock already excludes VMA wr=
iters so
> > - * its sequence number checks are redundant.
> > - * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> > - *
> > - * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > - */
> > +/* See vma_start_read_locked_nested(). */
> >  static inline bool vma_start_read_locked(struct vm_area_struct *vma)
> >  {
> >       return vma_start_read_locked_nested(vma, 0);
> > @@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu=
_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR i=
f the
> > - * process was interrupted.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > + * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > + * which case the caller may fall back to using the mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index e2651ebfd689..785ebd909c18 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -217,13 +217,19 @@ static bool vma_seqcount_is_write_locked(unsigned=
 int vma_seq, unsigned int mm_s
> >   * using mmap_lock. The function should never yield false unlocked res=
ult.
> >   * False locked result is possible if vma gets reused and attached to =
a
> >   * different mm before we lock it.
> > - * Returns the vma on success, NULL on failure to lock and EAGAIN if v=
ma got
> > - * detached.
> > + *
> > + * Returns 0 on success (the vma is now read-locked), otherwise one of=
:
> > + *
> > + * -EAGAIN    - The vma got detached from under us. The caller should =
repeat
> > + *              the lookup, it will find a different vma or none at al=
l.
> > + * -EBUSY     - The vma is write-locked. The caller may wait for the w=
riter
> > + *              by taking the mmap lock.
> > + * -EOVERFLOW - There are too many readers. The caller may use the mma=
p lock
> > + *              instead.
> >   *
> >   * The RCU read lock must be held by the caller.
> >   */
> > -static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
> > -                                          struct vm_area_struct *vma)
> > +static int vma_start_read(struct mm_struct *mm, struct vm_area_struct =
*vma)
>
> Nice :)
>
> >  {
> >       unsigned int vma_seq;
> >       unsigned int mm_seq;
> > @@ -241,7 +247,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_seq =3D READ_ONCE(vma->vm_lock_seq);
> >       mm_seq =3D READ_ONCE(mm->mm_lock_seq.sequence);
> >       if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> > -             return NULL;
> > +             return -EBUSY;
> >
> >       /*
> >        * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> > @@ -253,8 +259,14 @@ static struct vm_area_struct *vma_start_read(struc=
t mm_struct *mm,
> >        */
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT))) {
> > -             /* return EAGAIN if vma got detached from under us */
> > -             return oldcnt ? NULL : ERR_PTR(-EAGAIN);
> > +             /* The vma got detached from under us. */
> > +             if (!oldcnt)
> > +                     return -EAGAIN;
> > +             /* A writer is excluding readers. */
> > +             if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> > +                     return -EBUSY;
> > +             /* Too many readers. */
> > +             return -EOVERFLOW;
> >       }
> >
> >       __vma_lockdep_acquire_read(vma);
> > @@ -284,10 +296,10 @@ static struct vm_area_struct *vma_start_read(stru=
ct mm_struct *mm,
> >       mm_seq =3D raw_read_seqcount(&mm->mm_lock_seq);
> >       if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
> >               vma_refcount_put(vma);
> > -             return NULL;
> > +             return -EBUSY;
> >       }
> >
> > -     return vma;
> > +     return 0;
> >  err_unstable:
> >       /*
> >        * If vma got attached to another mm from under us, that mm is no=
t
> > @@ -301,7 +313,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_refcount_put(vma);
> >       mmdrop_async(other_mm);
> >
> > -     return NULL;
> > +     return -EBUSY;
> >  }
> >
> >  /*
> > @@ -314,6 +326,7 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm=
_struct *mm,
> >  {
> >       MA_STATE(mas, &mm->mm_mt, address, address);
> >       struct vm_area_struct *vma;
> > +     int err;
> >
> >       if (!IS_ENABLED(CONFIG_MMU))
> >               return NULL;
> > @@ -322,19 +335,22 @@ struct vm_area_struct *lock_vma_under_rcu(struct =
mm_struct *mm,
> >       rcu_read_lock();
> >       vma =3D mas_walk(&mas);
> >       if (vma)
> > -             vma =3D vma_start_read(mm, vma);
> > +             err =3D vma_start_read(mm, vma);
> >       rcu_read_unlock();
> >
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     if (!vma)
> > +             goto inval;
> > +
> > +     if (err) {
> >               /* Check if the VMA got isolated after we found it */
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +             if (err =3D=3D -EAGAIN) {
>
> So much nicer :)
>
> >                       count_vm_vma_lock_event(VMA_LOCK_MISS);
> >                       /* The area was replaced with another one */
> >                       mas_set(&mas, address);
> >                       goto retry;
> >               }
> >
> > -             /* No VMA at this address, or we failed to lock it */
> > +             /* Failed to lock the VMA */
> >               goto inval;
> >       }
> >
> > @@ -410,7 +426,7 @@ static struct vm_area_struct *lock_next_vma_under_m=
map_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EAGAIN);
> > +                     vma =3D ERR_PTR(-EOVERFLOW);
>
> It's be nice to fix up this function too but maybe can be a follow-up.

Ok, I'll look into it after this cleanup is complete.

>
> >       }
> >
> >       mmap_read_unlock(mm);
> > @@ -448,6 +464,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       struct mm_struct *mm =3D rvmi->mm;
> >       struct vma_iterator *vmi =3D rvmi->vmi;
> >       struct vm_area_struct *vma;
> > +     int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> >  retry:
> > @@ -465,19 +482,20 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >               goto fallback;
> >       }
> >
> > -     vma =3D vma_start_read(mm, vma);
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     err =3D vma_start_read(mm, vma);
> > +     if (err) {
> >               /*
> >                * Retry immediately if the vma gets detached from under =
us.
> >                * Infinite loop should not happen because the vma we fin=
d will
> >                * have to be constantly knocked out from under us.
> >                */
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +             if (err =3D=3D -EAGAIN) {
> >                       /* reset to search from the last address */
> >                       vma_iter_set(vmi, from_addr);
> >                       goto retry;
> >               }
> >
> > +             vma =3D NULL;
> >               goto fallback;
> >       }
> >
> > @@ -499,7 +517,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >
> >  fallback:
> >       rcu_read_unlock();
> > -     if (!IS_ERR_OR_NULL(vma))
> > +     if (vma)
> >               vma_end_read(vma);
>
> All very nice :)
>
> >       vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> >       rcu_read_lock();
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo

