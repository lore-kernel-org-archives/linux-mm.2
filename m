Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D609606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nDROMCMz
Received: by kanga.kvack.org (Postfix)
	id 147E36B00EF; Mon, 14 Dec 2026 11:35:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F8EB6B05B4; Mon, 14 Dec 2026 11:35:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F01F66B05B8; Mon, 14 Dec 2026 11:35:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 805546B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:35:47 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1D11D40E78
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:35:47 +0000 (UTC)
X-FDA: 85543139934.05.54C8B61
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0CD351C0017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:35:44 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nDROMCMz;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797266145;
	b=YqrQeuiUn6rlzzyEnQTWSuY4n8keyxWU0xJwYH6e2u4Bpjx8xZDVPbiyagTKExN5XAmvrw
	GgBfkovvWKH6cXYiQUWXgfyH4RJM5he74qJqxCocOfuWy6n2MnEX9O+3Ebvwg4vyTKDsJn
	wQKNKWGF9IlrU87JJLV3uBX4Y8L5/KQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266145;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
	b=U+E2RBFByAYbNvDMOkEvSoySLq+nNqN9/qNpGVKgUop8EM8FpQLKdRVraKNYf/GJGo8MY8
	s90NWaC7bTbCAyz9Ms9FRT+ypziOqrEbhQkFzuNFH0uxqhsK/eSJkveLfnQbsmd9oATHR4
	b+BLAGY2ykDKboCuvWtTA7I3AVRX87U=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nDROMCMz;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c7445cf85so22571cf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:35:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266144; cv=none;
        d=google.com; s=arc-20260327;
        b=JY+dbrZOgeLzxy2gAGSpCdlpFg7GlfubLhIDzJggkF1ugdsj43P1QsgCVuwYUkHGXm
         hAGpd4ayzieEipEcxsTHmjAj21C/9SA9km2L+550AxTHbpMH64nhUJcdFuESBnjeJP2m
         RueZ0hUaAa8jsuSESiapjZE28+42xFEeyWl4E1dIQldFH59yoqbzQB1w3F0VrkmMnUjG
         VjxT/hyfEj38jiRvindyH3uhWU8DY55BAOaEKg44JPsNg9sfBS/RQ9Q1sxIfUPUvewC4
         FMigakV+ltU6TjUeKO3I54iPNWZABQfxtbxEwCPvdAk8U4hzvnJMKFvnKSV7zkTYPjh8
         4yjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        fh=VeSDwwjtKmtmYcGw8MAV5a3nO/2c3qJhG6/Lu/UH69k=;
        b=JF5rO601Th7tXqH61dioPyyPYJjkRZl29a6vGql12ZLS5+yyzemT7+iu5BwfsyTpm5
         ByNHgAbpFQ52iK358Mn1ZeN9Qw8Ewj6n5tZ4Twx6rV3e1ICjgLjWBTm5MRjlQhRgg6MA
         W1Ag50TNnAWFpnAOXOUnmMtE+ArOroppCQl+Iu46Ciaobwks2aTLphr96Xk6GhZLPiJ7
         R1XJwjCOIICBJAyIdoanKWusxokLbtrGdCmnvesZHL3LW9Mnwt6iOm5gaXcd50oy5Jbl
         QzVKEsXNhf/BAd6xanr0kmFLOBpoHlgY3yneVeU7JYGSsf+g1jsLurHTsCxXdSOrUKYV
         Z41g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266144; x=1797870944; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        b=nDROMCMzT/jpG3mzjawjyMQ6qxw8AEbv8H5sreR5tXmpMaDXw2CaYNJZGYKkQbr1gk
         y2ZPr29rXRaq0t2bYy1XmOCDCVvgfXWl+JU3YcK43cy8wLuFzMt+8L3tq9tK/RRVCqzx
         AiDBEAoV13tw0kx6o+MOubYYAbYkDToIHQ0WqMQk9QS87tICZjvqEJ7Sk9AWhU6xHub7
         Fa0ZjtW+LDt1JfEhFcmi0TdTQU74J5SPd0BKItu+bP2XNzCD8OhR0Szt/bDyMJDtWGH+
         iepl/lNu06QANpMeUFYeWywQC8YzAoACuqKlbux1mmHGsOBHBf+tmPA9sP+2dfVn/lnK
         BvMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266144; x=1797870944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        b=zXa74Gx62vGy7fRIjWUiPe8EHjrSvpwxSBRhDTLdLvygvBmphKOVjhQqH3fx3xzseW
         WX8VmYM3D7gN2DX1EdOop+zLhRMSG9k/ct1I35029G6zzsx/Uxwu+68UwCfbwUNwdxcX
         CcX9k2riQcHd2NSNQKo9UlVcGPRmo0S2CJyP28Oc52/7JdAQOgu0Z8b5lLlXM+weJb9j
         9djJDCYCYrTIuQIf0en3eh3y3oMYei52TOozD5MYmIm40vR0LXt8WSK4Ko86HSJWikx/
         4owDOidFZT87zYUk6DqxR2xPoBfaK32u0z9ZA9OLvJkRo/pVWMguS0vCIj1WDgcToHzP
         QhaQ==
X-Forwarded-Encrypted: i=1; AL+hErGQMIVb9A1hDv/xCaW1A3PAwh8kKCQQywJ72BqddqB8ervoffOaQZp1KgPPfh0zAPtZYKSevheuJw==@kvack.org
X-Gm-Message-State: APuU4Z8FFx1hqhpLHap+UlxokuesuyLFOdkasxfC7FJyvDLft7Li33TN
	BO/7NEKFb1iRxYLhdm7Lj+ami2+8RDRvc5HmdD/5uNo/XMl7ETo+gMEDh+p069SoufHiliSaDio
	NcRsDL+G2z47KaWfwXDLA0QTP7Hf7lU26mCN3RiZ5
X-Gm-Gg: AZFdTZdu7UpHZLrUxliUDdprPU9wdsfyvl/+0yWaBtprJGJEvGRR83hsZGecT4U9q/T
	ipx/nxJj4jA+iqxJdWzJ8vmYYBMS/oCStGbFwiIMo7RafX8wU9quY8lELZSx1aCB5Z16/6HaLUf
	pIcGsmu+NeJMC+8UUA70d2PLv+FnRh9CbNRL0eCKYKd2w4yDq2VTNs1cQ2kdMwg3hvhV/RcFvah
	1XzassQAEanIF8EOcXyQ14lVJ60cds5Dm6SInJL3srHaSeLEOdA5K7X8q25QmaBRx3WKKs8kuuf
	f6C03tCFw11z6zz00jl0aDH0jzurIUtopDG81xgCdhNwybDA1AFztgbuvJp9bAqPvMtoK2ywVjJ
	RDSZxqk4rWgdK6PpzJKBTwkQw2hpyYAQ+JM83I6mwsbWachzoEmprHXJwTi9TbQGZn6EnWW/06P
	C07Xw92Y89wgxp1oxE
X-Received: by 2002:a05:622a:7915:10b0:560:2907:1a61 with SMTP id
 d75a77b69052e-56029071e6amr5649081cf.31.1797266143414; Mon, 14 Dec 2026
 08:35:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-3-surenb@google.com>
 <ax_kE5jcHZkROhBt@gremlin>
In-Reply-To: <ax_kE5jcHZkROhBt@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 08:35:24 -0800
X-Gm-Features: Aa3M54p8_I4TvMysYbcjfPDLjEwnEHm5AwHgEn2sOLOqt8Aw214DixSTjzFPDdU
Message-ID: <CAJuCfpF488U4hoA9oG=GOA_qi7H0iudXE--VFAba=Ni6=kqx6A@mail.gmail.com>
Subject: Re: [PATCH 2/4] mm/vma: return distinct error codes from vma_start_read()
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
X-Stat-Signature: nw5ztxpfzm764rcn6jrmdw8htfz1rfr4
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0CD351C0017
X-HE-Tag: 1797266144-864663
X-HE-Meta: U2FsdGVkX18SRCzEfQM7zZRNoVI0/ook3TWhwoFMxI2VizRqJ+pyvQbPC21zWsK7K1wecLrgUmUr//v5ji9HB29o3322mJFfMQ4fAuRhxFEj7npkyieW9A68fRNdmJuW9Kx0r7+IQnzs0SkHN6G3ULkeZtZe7JpkaymriRapWB5RlXs6S5qMbHdKBfCAPPAfc34srmLxq6r+nUDsAEQAlDq6jSlbaGeE9UHkb0xrIXbYsQrnqedCc/QagZn5rDb+gz7nx6E3yWlTej7fCSG0/NuTz7gFgP3+B1bzOWmQdRccTgxf9yrWJ+G+9p9TFTQBtI3rPwFxNhY00jXvGeIy1ucy6sii61NHS01rTg+53W/cguK6ZkuhFji7S1TktHyBVzUTnYWIIU3xu8+MtxOZp5ToP4DDr/JtRT0t46EPmPFOtxlu9qrzyOeJScDuOXGoa6/VPRxlhPWXe6n8mjZKSwq6gpaS5Nu/KvpP78hrmzcG/T/C+Iku2afv+VYIqptU+qvDtvlWarexErvKi+oCFiuUsm9LNX3wavXxKG6jVDt6wUKBgnkRASt7Lld67dOpsx0AqezKupT5DmMB5/BJ+Aeo1rxph5W2lENj3R+k5bq7ODnayNLjhdeXKAizUENet+Y+9XAzpxW/DZTs/IT6tzXQBHdqkI8u70y2FAGdLejMFd79ZXUcQ5zYeJHDrWLFRHShdZNGDWk0q9Y9EOLl2p5dregdBKWPlWGu3U15UiE2qyn9t+9bgeATdyNxrURCvrLP19lDi87PP00sCgBH17sUYFBerKvEP6G/T+Oukw2eWpRS9pjnpCpyRcqqYLocN/I2P5FCSqgM2ofKRM+Da4IVFMtF/SP5lmRqz8gvrJ7esepgeYurDAVxaxw3DztltBOvKjXg/TV+pn6uCrKd29sLq3jeAn3EbUlIJ1Ajphx9YH9OsbOtGYk73ClOKVluzkNTU7i8xaQWAQmXVRL
 QDwM/eCE
 G212dCDsJvoKRQAZe2lGlIJrexo80zWqcP9Tk7zmaUm57dRo9cX7ZIhEm8QOVdo7Hr9p6uYBMsRnTQeL7mevTZq0fL2rPNOf4m6pMC9jtB2dt52hgZBlnSmjLVldpJsLcM0soFhGqkC3DsSBDJLbBHHlKDgR71Z8QEZIOvL/H3pYHaI3Axgd9PhL1aWdTtli0Tsq9MU/AOWj08ID+2FrcjLU/+xs8uR3BpDqyhSb/TLvk9dKRH26Ov7ykYHeIZUxPVDZF0Um2HCGSg/gJhSQi5oKQ78QXMOPWBj8X9dgxWdQXUCU+ecIPPwWe01mj/fKW/Bj7cnBhuOrml06KwCRntw/yXicXRFCEigNWIp4W3GA8vqZ0167nrBU12WRXrXvxG1OYszHtOWri5TVEGLu+NdtVJI8hKFozq0DwAycewVBAcU4zE3k5LB6SOcV6MypHMOiXot+ishRo7jQqT7z45CzLG1W/pxED9CVYnoFx1ZGT0vorONk5b9q6yhMXAEu23d1OYHn+q8iY5xL+BGZBfctMc+9fG7JCgvysGJHEpgKSW2XZ64mM25sFSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 4:43=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Sun, Dec 13, 2026 at 06:21:23PM -0800, Suren Baghdasaryan wrote:
> > vma_start_read() reports failure in two ways: ERR_PTR(-EAGAIN) if the V=
MA
> > got detached, in which case the lookup should be repeated, and NULL for
> > everything else. The latter lumps together a write-locked VMA, which is
> > worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> > which is not going to go away by retrying.
> >
> > Give each failure its own error code and stop returning NULL from
> > vma_start_read():
> >
> >   -EAGAIN     the VMA got detached, repeat the lookup;
> >   -EBUSY      the VMA is, or appears to be, write-locked;
> >   -EOVERFLOW  the VMA has too many readers.
> >
> > Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() t=
oo
> > and update its users in fs/proc/task_mmu.c accordingly.
>
> OK this is good but it doesn't go far enough :))
>
> ERR_PTR() is a code smell IMO, it's really easy to screw up and dereferen=
ce
> these things, and since we're eliminating a NULL VMA return, can we pleas=
e just
> change the function signature to return an error code?

That's a good idea, especially since vma_start_read() takes the VMA as
an input, so the caller already knows which VMA we are locking. Will
make the change. Thanks!

>
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  Documentation/mm/process_addrs.rst |  8 +++++---
> >  fs/proc/task_mmu.c                 |  4 ++--
> >  include/linux/mmap_lock.h          | 19 ++++++------------
> >  mm/mmap_lock.c                     | 32 +++++++++++++++++++++---------
> >  4 files changed, 36 insertions(+), 27 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index 04b649818cc1..e2f00cf3f12c 100644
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
> > +operation, i.e. it tries to acquire a read lock but returns an error p=
ointer if
> > +it is unable to do so: ``-EAGAIN`` if the VMA got detached and the loo=
kup should
> > +be repeated, ``-EBUSY`` if the VMA is write-locked, or ``-EOVERFLOW`` =
if there
> > +are too many readers. At the end of the read operation, :c:func:`!vma_=
end_read`
> > +is called to release the VMA read lock.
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
> > index e2651ebfd689..83dda71b59c4 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -217,8 +217,16 @@ static bool vma_seqcount_is_write_locked(unsigned =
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
> > + * Returns the read-locked vma on success, otherwise one of:
> > + *
> > + * ERR_PTR(-EAGAIN)    - The vma got detached from under us. The calle=
r should
> > + *                       repeat the lookup, it will find a different v=
ma or
> > + *                       none at all.
> > + * ERR_PTR(-EBUSY)     - The vma is write-locked. The caller may wait =
for the
> > + *                       writer by taking the mmap lock.
> > + * ERR_PTR(-EOVERFLOW) - There are too many readers. The caller may us=
e the
> > + *                       mmap lock instead.
> >   *
> >   * The RCU read lock must be held by the caller.
> >   */
> > @@ -241,7 +249,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_seq =3D READ_ONCE(vma->vm_lock_seq);
> >       mm_seq =3D READ_ONCE(mm->mm_lock_seq.sequence);
> >       if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> > -             return NULL;
> > +             return ERR_PTR(-EBUSY);
> >
> >       /*
> >        * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> > @@ -253,8 +261,14 @@ static struct vm_area_struct *vma_start_read(struc=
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
> > +                     return ERR_PTR(-EAGAIN);
> > +             /* A writer is excluding readers. */
> > +             if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> > +                     return ERR_PTR(-EBUSY);
> > +             /* Too many readers. */
> > +             return ERR_PTR(-EOVERFLOW);
> >       }
> >
> >       __vma_lockdep_acquire_read(vma);
> > @@ -284,7 +298,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       mm_seq =3D raw_read_seqcount(&mm->mm_lock_seq);
> >       if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
> >               vma_refcount_put(vma);
> > -             return NULL;
> > +             return ERR_PTR(-EBUSY);
> >       }
> >
> >       return vma;
> > @@ -301,7 +315,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_refcount_put(vma);
> >       mmdrop_async(other_mm);
> >
> > -     return NULL;
> > +     return ERR_PTR(-EBUSY);
> >  }
> >
> >  /*
> > @@ -410,7 +424,7 @@ static struct vm_area_struct *lock_next_vma_under_m=
map_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EAGAIN);
> > +                     vma =3D ERR_PTR(-EOVERFLOW);
> >       }
> >
> >       mmap_read_unlock(mm);
> > @@ -466,7 +480,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       }
> >
> >       vma =3D vma_start_read(mm, vma);
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     if (IS_ERR(vma)) {
> >               /*
> >                * Retry immediately if the vma gets detached from under =
us.
> >                * Infinite loop should not happen because the vma we fin=
d will
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> --
> Cheers, Lorenzo

