Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05279606A32E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ArB3bRqG
Received: by kanga.kvack.org (Postfix)
	id BBB246B05EC; Wed,  2 Dec 2026 11:35:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B91B26B0625; Wed,  2 Dec 2026 11:35:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA8F76B0627; Wed,  2 Dec 2026 11:35:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7DDFE6B05EC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:35:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 07B851C3ABE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:35:06 +0000 (UTC)
X-FDA: 85499592612.03.965EF96
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	by imf27.hostedemail.com (Postfix) with ESMTP id 07AC140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:35:03 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ArB3bRqG;
	spf=pass (imf27.hostedemail.com: domain of surenb@google.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796229304;
	b=S0tIXkzpG6OwE4XftMR5z4HuAhRndVASAHPJ8BR+3PoihViLRSKehmcQe1Bo/m2Nfv7eJR
	7Jqzy977+hL9gB1mWhKEnYe9QCR3UmNUSDc1Owj0IZ/0LxpHkN8THWBBeNNOzpD3FKXFXD
	pNfRaOryabDBqd86RioZiyeLa7nS+J0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229304;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
	b=vaFHe1/VV+857mgAXYS7KPWuBhM6FWDXdCuWFuXDVft8OqSktWHAkQCsm02aKRwGf3GVD+
	/8MdwpHJqj2x/fvaymI2eSuFp+Lp5IC+AtY3hXVA3c9du0/Y3dIZp6+pMOedhe/hJpXssu
	gIs7hgfDD53V1qxzxFCBhbu+9RCZZV4=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ArB3bRqG;
	spf=pass (imf27.hostedemail.com: domain of surenb@google.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c7445cf85so275131cf.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:35:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229303; cv=none;
        d=google.com; s=arc-20260327;
        b=LK6n773I1pN2R3WC9HlcRcQO9AzU3F9Uy7qo5yFiyNtWSD3qmtGoEPuCgNIyrmcw+v
         YJpWlCffD6P7z2iTzGCmSNy87Y3CZKLXYZTG+vaGPkaRp2EIVTtQgBXEEq15AdwVuyjL
         Wy9oE4YKj71Ear4baLBvnknCLGe9afgPFL7aFKoa/bmCtqSWCT94SrMFRHnCSiZNjh+f
         /V5zSk+0wo2pwcVONqwargNSzrwwvHAPXAl08HYyqDEhLkxGnsEfbBTHQLxjbI6BCrzo
         bgSyKomVw+2/XK6ySML99Pl5aMk2ivp5ZHtBfxkvKrtHizZzbwgE0jhPAfbhB+Mmerei
         QzbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        fh=LAoD//UnHEpy2KvExXCk7ASj3dAkun2n6efCd/VxM7c=;
        b=qARUl/JuDJ+QkqPY3ZtJSe7sB44LFk/XDepqFw4ILBr2UbLrxC0ZUsD08S7vp184oL
         /uC4+L7FTcnousOiWkuRmgBZYCvCsgZz4Byoe31oEvg+Fg1vYgsCj51JMxuUIFmLgyOF
         5m8qWPWOZqjvcseHK51eqQ4KZt28vU7nCjqzytz0ADyFqk3bdLN1Js2a5VkacGnvmCq2
         aEf6wCsxY0io7hrmNdJyEqhw6nwCrO5THxeFAIPYqcPtS5Vo/SQZ6xY06MxSYuaDkH17
         HtN0J18ykcfJKS0m3hsoGjMJ/TkPJNX65xJiVVbR4CrFkfWCNqX7VcH0oYT1IKjoiDgh
         F4wQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229303; x=1796834103; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        b=ArB3bRqG1ff+IvsW3vq79pySjVvBvUhXsxin/B8JxrKZ7TaK3kx3iCfILYSYAXePI6
         iJ9kFCSkeBD+qOYPFkz9RFrEn6ioSdXleGQlKmt0ZwC+D8/qwSBGU/HR1Kbt5FYmjhiG
         bEs1m1/KbbKRlvurKSNw6GiwngLsRlWcoJEBAiSYmFQeeVmLL19N3sHrDEGk19zgOzBc
         +mQbaBRwXMSkDQ/vvqxO5jS0ieDhoBPOnrbsQkXgugdAEbDpHpgFFSCO+S1IUmyEXPs9
         1eH0+O7LyGKAsPODqR6QFz6iRqo1BNNEOovJDg/HChgRaHYis2TY5rsplYGXibOKt/3b
         Y6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229303; x=1796834103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        b=iRzjonM9atE9Gl8rW8sTralArvPJZtk+uvZkn6l7LD5U4H41A34AyoO0pnh5ewZqpS
         BmJEOisZySiT7c84jQzvFoksMyEKvxqgHbKDsshvIALq+Qc4M3yxqWNXoQcQjcDJyFnL
         BtLFLJkggZJJ0veFEC2DhISUdiF91UurK+JTaPH0JRGTlVEGjmjdbyFPyB8YeosvflVJ
         w4RqHcz1L0Y0+GqOOTG3em9UEEOf+zQiIUIpygx7nr/QVBXF0yMaeYscgKnBhyFHiR6g
         sb7ru2RwSm3YJqm6M2OYKBCX+Ka42ow9sRDBnC1i/fvFs52ro+xaM3orpmRsyXbEf/fO
         Qr/g==
X-Forwarded-Encrypted: i=1; AL+hErHop6zHwxQ7xTnC6fouSUL73rhG4kXcrlHTicKVtZrzr0dW3eK6FIJi1Q4JigDxqy0eSz1bm2vPag==@kvack.org
X-Gm-Message-State: APuU4Z+rKjBZy8mpqdxQ5MVbq0wb+23Rx2TPZRSH+LWMluGHsMW2mf4U
	w946fF+rLD+qgJ5NCxgAiesu+3J4VkJ/cK/Z7JPyHTQ+LZ40H1U5jBKcIIw3u9EatTJ0tDE4UsC
	qsQfpGMzOUqe8gNCqPTk36/pHy6/vE1zblsP16XOf
X-Gm-Gg: AZFdTZfdkwj8AjKcje05mNhxs8nTMkOVCsLBp4zeP2Py0R9DicP/kXd7lIkgScl5zNu
	PCKsKxonuVb82bouDNnjpYQXMlPHTXY41dQY5Z2r2+kvSkaXbAqpYA3WbI8Gt9YWXArPbkxwYQc
	myWCpyi3GlqGTcDl2beNVfBHYEdBaKsDw0TcnqblXloUVg6/FG8U7HikG/Vf+oSAcJqTuKsGIDE
	mnOv1mBsN1nXg9wOzl4lMeQ1bP9UnhVVOx3JA5UZJ/o8ZYX9cqhhCO3GJvwARYkgRoFGTphgWtm
	RGXdBptisBfLCfNBNj2ehJ52sJ6ZcQhXLMFW3K1LcldNJEg8E+aFW8ZyMnzaKWV1o7zzHBdolUS
	b6TdZtBYQjPA/nZ0tueWN2dDHrtEfoXtMBZ0w4c59ODe3WNW8TX8FoFMLh5UH1oyCtj7+c8ZBMy
	5VGeFTfQ5l6LOpDlptPnaZOSIA6dGCYOdk/MfvxxXIcqXJIUMj
X-Received: by 2002:a05:622a:4111:b0:530:e335:4ef with SMTP id
 d75a77b69052e-55e16b02d8bmr20244811cf.2.1796229301873; Wed, 02 Dec 2026
 08:35:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116071325.263682-1-hao.ge@linux.dev> <20261116071325.263682-7-hao.ge@linux.dev>
 <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com> <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
In-Reply-To: <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 08:34:50 -0800
X-Gm-Features: Aa3M54p9vEDzI4XeeQofI5khjgDi7oVEs1Q2patjfgCd7M_l7q7XyT7f3mQaJx0
Message-ID: <CAJuCfpHt2SKhvRB--eT8-b4o+_dnqvGjgbrkDv6n+rscB0iacA@mail.gmail.com>
Subject: Re: [PATCH v5 06/11] mm/vmalloc: undo what vmap_page_range() mapped
 on failure
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Alexander Potapenko <glider@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 07AC140006
X-Stat-Signature: g61a3ydcdx14o643wd7kngo656z1g61z
X-Rspam-User:
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796229303-679063
X-HE-Meta: U2FsdGVkX1+/pEBrRZnoWEMLRTizrMfMIMQ9lpeCEkTiNH0FV6psGNb2c7d/V5tEDtgqc7qI8WpQeqJ5D8ztghZWBbvg6sfhu0Fkb0tLNR2XdIaIDFsahVW4/HTZ3OWfyaz+OAeA+h5MukN5nRMdH7obQxHHWPuH+mkRPEhsGoJQ0tfr/mR+X3keCtud6tQdacvgdDZFdXsHH1i8auBmd+rnbmwU/+sAbSPrhmJDyAjz799j1fmSbkRN06vF6SXvYz0zK/Cg6cSlfSx2Nkc4UXgHo8bTq4C78MiPZz62FJuEtcBhq5soe9qDl6kbNnxwUQ4zKJBAfAvhzZTL4uK9GGK+3VziLoKR4yfrIh9huyu8QM6QoE/DLTCdug3c8PsPmzHF6DlD1mKSqFcZMMJ8YSnkP9K4HqduQDhE0aukxGk66ahjc5Mubs+weAMFfUVmRim4lRfHR22PQuN6z+8LeblYajTEmJWhbQEzWP0krw8N6LYJn2SZR1cseDkmsjFNIbKFVhIca8MiszZruLjAD77RMRtbk+y1rhP7CzeTpgAfSufgyw9Mes7qEI8zdH4QzBrcWttn8HlQdhgGre9aRNTWm3UtwRCAkHjjrBc3EAd5lsjf54lWrFQDwfbY2AiIe3yipNkD21fbMbK4uQGe1BdYJ41O4tBfc/c6L6hI0z7MZVX9c14lE+TvpmeujnN4x7h56k7QrabAXj0sAQ7MInK7KRnDMaMWM1TUq0TOXyyOQWyP5gIHq2FpB7/QAdESQL6udWtod2fytgAmubzSuoebBSv7JkKrP6EIqi9Mw46tdj8zG1mVn2Sl0EyejX/zSBD/DqRBxuPbQEY4ZewiUFXhJMCaa4FMeLwUjD1enImRb1A8NWUlVE5Nq0bS7hemVV0eH3ixMViWVa9aNbRkX4aej5dLekPgoLLZdwH9j5I6H0Wq8Ju+UzHo/UaXJf5Q4Oiko20DdoG9wnD496z
 z7y4l3m8
 G6kLpYV2u9n1HEk4l6mgUqBTjdhku1ATI8xpGq9rDmmRJj29fpVv3bVdP/16P0Pzwz84oD0ru2Sjb1AL/9xMGhV1pkzb7ScRgkLJCIaofxrEHbRZT2ujKZruoTwOI0IV1oRE3XVZsU5bbXZSwGHNU4BBkIilsZnfRrDOlaoAWd/bfpQoKeZswZ244BBcTjcVFj4QaN+gfE4gvyMTKQsHJmQMSJ1LWHzZQIGZGZ1JqmKTWvN2bnczRXqyw5EjxVyCr3dinO+2wZzN1kZ7lbJsgySwJMU4m9ogxchvzRkjDSiw4qqGDzO/zAk9F+cHh11UyXl4xBVloSIda4Jgosu0KqmkTOwgUmti1Vk6Lup7HhLC/FS/0iglNkYNOn+P8pptRAbdjNVEkJNfY04DGH/s8KYWDYT5UG8LY/neaoILcYhD1FEnVh+za8tyMTho95ISI9uDZUmVFdlN6/A+mqQxcge+KgTOq3HmHJXhLaUhIju5uYGtNs+7Ea+iCCnSoedZ+Vev5YdDBegqKP3c5s6RQXs6vlQHfVjeK34RAS5306GF+A6Vm8VBariqNhZtjrZhxZ0Yu09SL+hhLCWQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 12:36=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/11/21 06:29, Suren Baghdasaryan wrote:
> > On Mon, Nov 16, 2026 at 7:14=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote=
:
> >>
> >> ioremap and arch setup code map their ranges with vmap_page_range().
> >> When the walk fails half way, or the KMSAN metadata fails after the
> >> walk, the ptes installed so far stay behind. The caller frees the
> >> vm_area on the error path, so the next mapping that lands on the same
> >> range trips the BUG() in vmap_pte_range().
> >>
> >> vmap_range_noflush() now takes a mapped_end argument that the walk
> >> levels advance as they install, and vmap_pte_range() BUG()s before
> >> it installs over a pte that is already set. The ptes below mapped_end
> >> are therefore all ours, while a pte above it can only have been put
> >> there by somebody else, for example when the caller's range overlaps
> >> an existing mapping. On a walk failure the undo is limited to
> >> [addr, mapped_end), going further would clear ptes that are not
> >> ours. If the walk completed and only the KMSAN metadata failed, the
> >> whole range was installed by this call and all of it is undone.
> >>
> >> All callers are sleepable, the teardown passes can_resched =3D true.
> >>
> >> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> >> ---
> >>  mm/vmalloc.c | 52 +++++++++++++++++++++++++++++++++++++++------------=
-
> >>  1 file changed, 39 insertions(+), 13 deletions(-)
> >>
> >> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> >> index d99d7710e1ba..5c1eacc2a0ac 100644
> >> --- a/mm/vmalloc.c
> >> +++ b/mm/vmalloc.c
> >> @@ -117,7 +117,8 @@ static __always_inline unsigned long vmap_set_ptes=
(pte_t *ptep,
> >>
> >>  static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pte_t *pte;
> >>         u64 pfn;
> >> @@ -143,6 +144,7 @@ static int vmap_pte_range(pmd_t *pmd, unsigned lon=
g addr, unsigned long end,
> >>
> >>                 size =3D vmap_set_ptes(pte, addr, end, pfn, prot, max_=
page_shift);
> >>                 nr_pages =3D PFN_DOWN(size);
> >> +               *mapped_end =3D addr + size;
> >>         } while (pte +=3D nr_pages, pfn +=3D nr_pages, addr +=3D size,=
 addr !=3D end);
> >>
> >>         lazy_mmu_mode_disable();
> >> @@ -188,7 +190,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pmd_t *pmd;
> >>         unsigned long next;
> >> @@ -203,10 +206,12 @@ static int vmap_pmd_range(pud_t *pud, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_PMD_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pte_range(pmd, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pte_range(pmd, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (pmd++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -245,7 +250,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pud_t *pud;
> >>         unsigned long next;
> >> @@ -260,10 +266,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_PUD_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pmd_range(pud, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pmd_range(pud, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (pud++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -302,7 +310,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         p4d_t *p4d;
> >>         unsigned long next;
> >> @@ -317,10 +326,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_P4D_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pud_range(p4d, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pud_range(p4d, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (p4d++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -329,7 +340,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned lon=
g addr, unsigned long end,
> >>
> >>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift)
> >> +                       unsigned int max_page_shift, unsigned long *ma=
pped_end)
> >>  {
> >>         pgd_t *pgd;
> >>         unsigned long start;
> >> @@ -346,11 +357,12 @@ static int vmap_range_noflush(unsigned long addr=
, unsigned long end,
> >>         BUG_ON(addr >=3D end);
> >>
> >>         start =3D addr;
> >> +       *mapped_end =3D addr;
> >>         pgd =3D pgd_offset_k(addr);
> >>         do {
> >>                 next =3D pgd_addr_end(addr, end);
> >>                 err =3D vmap_p4d_range(pgd, addr, next, phys_addr, pro=
t,
> >> -                                       max_page_shift, &mask);
> >> +                                       max_page_shift, &mask, mapped_=
end);
> >>                 if (err)
> >>                         break;
> >>         } while (pgd++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -364,18 +376,32 @@ static int vmap_range_noflush(unsigned long addr=
, unsigned long end,
> >>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>                     phys_addr_t phys_addr, pgprot_t prot)
> >>  {
> >> +       unsigned long mapped_end =3D addr;
> >>         int err;
> >>
> >>         if (WARN_ON_ONCE(!PAGE_ALIGNED(addr) || !PAGE_ALIGNED(end)))
> >>                 return -EINVAL;
> >>
> >>         err =3D vmap_range_noflush(addr, end, phys_addr, pgprot_nx(pro=
t),
> >> -                                ioremap_max_page_shift);
> >> -       if (!err)
> >> +                                ioremap_max_page_shift, &mapped_end);
> >> +       if (err) {
> >> +               /* Undo the part the walk installed before it failed. =
*/
> >> +               if (mapped_end > addr)
> >> +                       __vunmap_range_noflush(addr, mapped_end, true)=
;
> >> +       } else {
> >>                 err =3D kmsan_ioremap_page_range(addr, end, phys_addr,=
 prot,
> >>                                                ioremap_max_page_shift)=
;
> >> -       if (!err)
> >> -               flush_cache_vmap(addr, end);
> >> +               if (err) {
> >> +                       /*
> >> +                        * Only the KMSAN metadata failed, the walk ma=
pped
> >> +                        * the whole range. Undo it all. The callers a=
re
> >> +                        * ioremap and arch setup code, always sleepab=
le.
> >> +                        */
> >> +                       __vunmap_range_noflush(addr, end, true);
> >> +               } else {
> >> +                       flush_cache_vmap(addr, end);
> >
> > This again skips TLB flushing after __vunmap_range_noflush(). I'm not
> > sure that's ok even if there was no explicit access.
>
> I haven't forgotten this issue; I've been reviewing relevant materials re=
cently.
> I think I can answer this now.
>
> You're right, calling __vunmap_range_noflush() unconditionally like this =
is unsafe.
> A translation table entry may be cached in the TLB as the result of a spe=
culative
> access, so we cannot tell that the range is not in the TLB,
>
> I'm still polishing v6. Thanks for spotting this one, you saved me from p=
lanting another
> landmine!

My pleasure. Looking forward to v6.

>
> Thanks
> Best Regards
> Hao
>
> >
> >> +               }
> >> +       }
> >>
> >>         return err;
> >>  }
> >> --
> >> 2.25.1
> >>

