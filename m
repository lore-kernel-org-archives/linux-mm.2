Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8D10606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOoclMp8
Received: by kanga.kvack.org (Postfix)
	id 914696B05B4; Mon, 14 Dec 2026 11:20:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8EC1F6B05B5; Mon, 14 Dec 2026 11:20:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 801E16B05B7; Mon, 14 Dec 2026 11:20:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5478D6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:20:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DEAFA14024F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:20:57 +0000 (UTC)
X-FDA: 85543102554.05.505CA6A
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf19.hostedemail.com (Postfix) with ESMTP id E38691A001A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:20:55 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tOoclMp8;
	spf=pass (imf19.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797265256;
	b=q4qp9VnlSjhUyvIqMUvF1dNMYBgedEs397c7cErK/bYB/3uTYZOTnUuTYUgKk5SUbZWhzB
	vRiGowxvwuslDvMM7vzJOJZ8Cnp/qbUelml7arIVJE+r95lxXuj61jsonwyxUz7SwgSl1+
	6Oaz6oEwtTfn0AkIFmZX1402lEpQUQ0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797265256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bAU42g02SJz0nk28FmrzTxRCmZOXE3CxyM6X4fTU6IU=;
	b=e33lMDCN/NtJ7dchR/P6IlBtZF7LnX8PdgRIufIkQ8Kgf+fQf6XWbpj5qNM7Vmn8VEridu
	6pQ3Ra3oPZL1+WiKxntASCjREK00TcVZ/qxLEb5UoeaNyGb74fRH7+0IITe/2Oe0P+ABY1
	d5aT1zRmp6cqs0XMrGAH3Qdw4obYJn8=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tOoclMp8;
	spf=pass (imf19.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so2352201fa.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265254; cv=none;
        d=google.com; s=arc-20260327;
        b=m4AVQ6RMA/nVFoKJJO8zDHcwaeUDS8tKVddnmPF+iQGTD5OV7BK8ryt1iexk9prQ3S
         eVn4nWNaLFTBRerwN78RMyCvTrP2/kCgXZPqh2HM6PY2SYjvfF2h6h4Z762JjAjmlSW/
         TzVGTjm7WOSVTFKwMaRGJ1r4qF+3De1WDhjUI/yUeVAqtn+c1urEoPxW2lr0mHMvH0U4
         tXmVVOpUQQTzzOgrHjlCWBzyqCKd67t4G/aswxxfFpklBxShXFVddXJNDU67tIK2pwBD
         4hodkGQAdGH89JpRWZlH7mIvTkymXFistsIYnHFpx1BpdY6G36zY3JOjsXzthZ8N5aUY
         ZOiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bAU42g02SJz0nk28FmrzTxRCmZOXE3CxyM6X4fTU6IU=;
        fh=VVTD+oYb6TBlT9xc+d6pdRu2aU7vd9w0FLLKN0L4PuQ=;
        b=T3giqItzEAbtKgueO6fk+HbZFLkD2alg4o5b08To9fvPNdmoCx3/KVxZDx/aGKaI9C
         E3+1C1e+naUQxEk+9SGlbZDgjNPc3TSKWcdDyCl0gfAgA0U1deXu38QNWKONeziqRE7F
         zSTpfaWmmJ5d9oEiRFkWsfo38f4M68iB5xJx6y+pkahE/CuFGKnSsTsOZ4LKqvD8VDjR
         shE1rVqJzF0Wj5BL0P/jurIsxr1plOmpzGBMo+qsB207dZfjJxGqsSwtnJrKOX+BncZK
         mUXNypWdaxQNym0Q2GO7T71va5GhlGJx+UvU6HLBGplhwACxEfu26YhT6OmMdhLkHuUy
         dOUA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265254; x=1797870054; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAU42g02SJz0nk28FmrzTxRCmZOXE3CxyM6X4fTU6IU=;
        b=tOoclMp8z/IjJ6RRaE3aWBmXxjHAFIO4r550kON95++3xn49BvJyKOrVbcppaSIs3i
         Q6PTS4Gh/9p5222ie515959bbuq1cptsQnPXjNEYHWgBdq+q6JRNZ3TNkut6LO73p3tn
         HJJqSJddDc4hY92DikQKaeijjqUapRSLS3Ht1AMLGDTfc2XRItesuODB4wtBN/vtuYF5
         V/40sk4d9dkkJn7AQOmlY937JKt+qOvwoumyCbtmzFjczAAWWq4sxqLPy4sUpiV1LUkN
         oth1H0mNnTiRSUObKh8GOnA/RLb2JbPV1qbnCYPAAHtTbnDsOl40dj27lOpp8s7Y7CKa
         Rc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265254; x=1797870054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bAU42g02SJz0nk28FmrzTxRCmZOXE3CxyM6X4fTU6IU=;
        b=ZNtl/MVFM4juD5vpXtc+dUQV84u5k/iSKZAqjiqj03zt+gzRV4OQx3Xn24XN3zi63Y
         ocqvpngF1hqgBcZFfHMmMPcuiUfz9y64oX4KjPJ0jZp1uA6no6ydBDyf0H8HHR95+mtR
         WtmoQThb4Eejd3WSrqbd2oxk+1rmofTiCUjcVtAaiS2ZC/N34v0rG69P5lhuOcMnDeCR
         QaWD9Q8zb/SU8EptUTqbbQNLcnkQ0jbCDPbzZKk/JV9eq8SvfLsoWZ7Q+WiKp/079jJD
         mn7fd2DdjRslWm2Q41gt0Xig50adhaDQ5/DWEfFxPFGz/FobDUSYzfE4WL9lPhsYPUfw
         Iaww==
X-Forwarded-Encrypted: i=1; AL+hErHkoPYP5dY4LIu1R+EkS3/iv1l53TIlxbroCIIPsGp/GW26igGmgM6hc83q93bqzoAY5JGmIWrvsQ==@kvack.org
X-Gm-Message-State: AB4q+uFzLNYJhYpM9Bx4Fo5ayQQujlW2jwzLmAQwteqGduyodHQ3zqM8
	jQCkQKTtIo7iFKS+jAL7ZBVXIJWxog5bwfi/KHt42i90vdRGzhoayot1sAmch13vuUHvEfxXkbi
	jy0V7UoQ4k9ZYI8R9iVehHiNOWbU2kNc=
X-Gm-Gg: AZFdTZd0xzmvIq5/dxQA1ecuCP//cjhUFvKgHs1ZP2abPJef1OmSQC1QfQQyy2dqEMx
	hefLcEnwTC0hT424lYg4JAkCupl4Y0Y6Pst7ahwXZKB6Djel0y8PDoU5X7akdR5zPCf1oqYwbfM
	FptdvqFeXjMXV2fg8UOWayNIv4AvNH6LvBclhYkGxKKOOHVXEzDeT6myI77gTZgjZnhwsc2Pfdk
	BHIHVeEo2JZiMyXXTqxlSVE1UPhd7Bns++I7lbdBcI6zHYCpM9UdyP3ur2nbArG4BWzb8PRBXhe
	GqdPZP10yFS6WRrgv812f2OB42iTbSRWGxSECPyhCY1rg7PF23N5jbIu3QokM93FuNrWL5Qc/zX
	pXz9ArtyC2MvqCCQsms4fUdwgGxQF0p2edSoetg==
X-Received: by 2002:a05:651c:984:b0:3ad:fc9d:3b94 with SMTP id
 38308e7fff4ca-3b81e8254cdmr1788231fa.2.1797265253795; Mon, 14 Dec 2026
 08:20:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214160709.347134-1-gserdar734@gmail.com> <ayAUugSWiKD7eD8Y@gremlin>
In-Reply-To: <ayAUugSWiKD7eD8Y@gremlin>
From: Serdar Gultekin <gserdar734@gmail.com>
Date: Mon, 14 Dec 2026 19:20:41 +0300
X-Gm-Features: Aa3M54q1SBRWTO7KJ2Ss8Z5uvdtL2KfvpUNQIVaPEGMy__-zSh1nLZ7iVROl_j8
Message-ID: <CAE6xtyqKdi1wtseZR6M-AXWDS=Ye0y5G3g=ySyhCJzOmyDj8pA@mail.gmail.com>
Subject: Re: [PATCH] mm: vma: split only the boundary huge leaf in __split_vma()
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Suren Baghdasaryan <surenb@google.com>, linux-mm@kvack.org, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>
Content-Type: multipart/alternative; boundary="0000000000000510fa06629a6d37"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E38691A001A
X-Rspam-User:
X-Stat-Signature: xj5rzttiqnsi4ppqgo7xayusxzt5ebgz
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797265255-760220
X-HE-Meta: U2FsdGVkX1/xdMgSnx6YbR29iuLm2RkqXVGqBTsU6y70Dlrwg2p4Mw5zEdinpu/l2Pi537QUkkyHNJtEpo4BGgDHKhtzy8mlNzaMr9Xf7Y+XCYtG6oQWm15+50UdHts4MQ0Ze9V1zgSOfaKh/3AOyzfpEHreDDL4cEt0h/dPphTqHTcWxzQJJJQxPfZokEqh91b8xaNeQnUi1yCu4jq/Z7E24/OyHwAYeTkohFjgnmby+wAZKegtTWTd/tbvcjtlC3mvQPM1xSOMWg2bUvsnlonX7ePBqswDBhHztiYMgV/HcwEsx0kafF/DBMihG5194UjFSwI1TZYm2Xz5bPrmA5W/QYffNZU3DH/2s0J+C+BuzHHAZOtKf9LICMUX67uEUrJ3mDCdlEYhElVGATQs9EMv7EDofkeBEW4+3hfhjEleJhGYFAXF1QKTCoWAygUeCTlyeuKoPoHhTkvkDaWn3QBDB51sVnleopWu2jp9/z6iXParu+V1jdi460W69szTCw7AeZPglP5Jc9I8OFXYcOfdKiwqmjUFaIzbgsJ9FtNxo92kIc8MhhRuV21rg6Q6OYJZhsKR4NMw0V+7FSx+0BCSN6sbkY7VBvhw6JiJAx97tpQrim/LNBWrLaP2X9ELoQS9oKz/sPqBSH9CumK2ILHgcVPAIN/OgrxqK5GD/jbIAYtYjyGzuA1BzwOqpjokewzNXptthaCIArIwuF7nf5mVGqutXnQAz+XcagKOGs7J1ohUkei4gUcHon74vTa+csaPaAIDxO7D68hnrg/U6nbma09febtaS0btU9GZCddZWPueCdyPGa+GOybN1ubZkaNSGAotQPHtcYwyhJdbNdRQste+NbRfnztH+ns3ovSsqNcwwDAd7RElNvom/gvloA/53qC+3c9D0VHvOosyokvFEDTuZUdz1snFkPCz0s2vunjKhRHzt0rKCFOI3JJ1/tw73gX2EnBMEIFBtKZ
 kn0wofZ+
 OlBqLePpF1iMdfGb+W8nvcGmPZxjF3OAY3hILQQoRUDwAN9uKlIoWRceuP2MeksS/4HG6Bvka9u0apUJbWtLoueeGEnN+Sw6HzdMug9T2wupYJ1/8vNsT/vK0gFvO1MAhE59ktNKcYER21UTAU8vrA6S+iGHO54v4WPNN/bwHehd3cIGdoygHzm3GiU9/lETa2kogCZa9xHLhzvOD782CuKvIoPlJJlTN5dV3lr3uJR2IrdoU98rxRfIcLPIOZmJCxbBh3qzwQsp/5Exyd7rcQGDGnSBwmDNklWR8jnCligKXJUueOvi7B4t0b8O3KVXXsiiyPS31tuihxBIvaspGbP4ML1CbVH47mCOI7YCYPuQXZQpivmVheBQLWnKwoOoRktV1vsptPEasdv7e4a7egrlyLzDepIAeaWjfhr3GHQET7SyqHswQ1rBhFtnHLMzQXJS29C9OYVzpir9QvIdZoDQ18fyW88uj8jvZO3UX63U0xJIO1wDXEYD1zFQRwB9eQuzCelvSFTuz0LpcLutg1SH3+sf+PthhLz06CS1EWOi7XCTSfNuVspP07HyuR9sipAaWxMMrkks/6u0U5kABGM0ouRdPgImp4WgZDcgmKsaqQDwAH/xrCoHQiH1Q660y8HrV4+Nh1wkIOY8qK0os5N5oYjCVQWiBFPK6CRNmxYnuz6iOwA2FiPvfY5NtvL0icjiRROmKdbPsq89WMGfJhDOqGGe0D3twLxPAq9HanyhB9tJgoUpO98nqVpExOgZvew8pUDegW974z+P+mt6Iq12bylEcBJImJqY2iZHq306CC+AWXm+cCZ3Q+kc646i8BZ8W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000510fa06629a6d37
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo,

Makes sense =E2=80=94 I didn't have a real workload hitting this, and I mis=
sed
the rule about mm/vma.h only declaring symbols from mm/vma*.c.

Thanks for taking the time to review and explain. Please drop this patch.

Best,
Yusuf

Lorenzo Stoakes (ARM) <ljs@kernel.org>, 14 Ara 2026 Pzt, 19:16 tarihinde
=C5=9Funu yazd=C4=B1:

> On Mon, Dec 14, 2026 at 07:07:09PM +0300, Yusuf G=C3=B6deo=C4=9Flu wrote:
> > __split_vma() only splits at addr, so calling vma_adjust_trans_huge()
> > unnecessarily checks vma->vm_start as well. Rename split_huge_leaf() to
> > vma_split_huge_leaf() and call it directly for addr.
>
> What workload made this an issue?
>
> This does a very basic check in [pmd,pud]_split_required(), and it doesn'=
t
> really make sense to export complexity to route around this?
>
> >
> > Signed-off-by: Yusuf G=C3=B6deo=C4=9Flu <gserdar734@gmail.com>
> > ---
> >  mm/huge_memory.c | 9 ++++-----
> >  mm/vma.c         | 2 +-
> >  mm/vma.h         | 9 +++++++++
> >  3 files changed, 14 insertions(+), 6 deletions(-)
> >
> > diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> > index d065b26a9..01dc8ca88 100644
> > --- a/mm/huge_memory.c
> > +++ b/mm/huge_memory.c
> > @@ -3567,8 +3567,7 @@ static bool pmd_split_required(const struct
> vm_area_struct *vma,
> >                           ALIGN(address, HPAGE_PMD_SIZE));
> >  }
> >
> > -static void split_huge_leaf(struct vm_area_struct *vma,
> > -             unsigned long address)
> > +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long
> address)
>
> This now exports an internal function... (I also don't understand the
> rename).
>
> I don't think it's worth it.
>
> >  {
> >       const bool split_pud =3D pud_split_required(vma, address);
> >       const bool split_pmd =3D pmd_split_required(vma, address);
> > @@ -3608,14 +3607,14 @@ void vma_adjust_trans_huge(struct vm_area_struc=
t
> *vma,
> >                          struct vm_area_struct *next)
> >  {
> >       /* Check if we need to split start first. */
> > -     split_huge_leaf(vma, start);
> > +     vma_split_huge_leaf(vma, start);
> >
> >       /* Check if we need to split end next. */
> > -     split_huge_leaf(vma, end);
> > +     vma_split_huge_leaf(vma, end);
> >
> >       /* If we're incrementing next->vm_start, we might need to split
> it. */
> >       if (next)
> > -             split_huge_leaf(next, end);
> > +             vma_split_huge_leaf(next, end);
> >  }
> >
> >  /*
> > diff --git a/mm/vma.c b/mm/vma.c
> > index c82e9306b..eca95238a 100644
> > --- a/mm/vma.c
> > +++ b/mm/vma.c
> > @@ -588,7 +588,7 @@ __split_vma(struct vma_iterator *vmi, struct
> vm_area_struct *vma,
> >        * Get rid of huge pages and shared page tables straddling the
> split
> >        * boundary.
> >        */
> > -     vma_adjust_trans_huge(vma, vma->vm_start, addr, NULL);
> > +     vma_split_huge_leaf(vma, addr);
> >       if (vma_is_hugetlb(vma))
> >               hugetlb_split(vma, addr);
> >
> > diff --git a/mm/vma.h b/mm/vma.h
> > index 3fc3b47a9..1cfce0760 100644
> > --- a/mm/vma.h
> > +++ b/mm/vma.h
> > @@ -589,6 +589,15 @@ int split_vma(struct vma_iterator *vmi, struct
> vm_area_struct *vma,
> >             unsigned long addr, int new_below);
> >  #endif
> >
> > +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
> > +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long
> address);
>
> You don't put stuff in vma.h that's defined anywhere but vma*.c :) The
> comment at
> the top (maybe not entirely clearly) basically says this.
>
> > +#else
> > +static inline void vma_split_huge_leaf(struct vm_area_struct *vma,
> > +                                   unsigned long address)
> > +{
> > +}
> > +#endif
> > +
> >  static inline bool vma_wants_manual_pte_write_upgrade(struct
> vm_area_struct *vma)
> >  {
> >       /*
> > --
> > 2.56.1
> >
>
> --
> Cheers, Lorenzo
>

--0000000000000510fa06629a6d37
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Lorenzo,<br><br>Makes sense =E2=80=94 I didn&#39;t have=
 a real workload hitting this, and I missed<br>the rule about mm/vma.h only=
 declaring symbols from mm/vma*.c.<br><br>Thanks for taking the time to rev=
iew and explain. Please drop this patch.<br><br>Best,<br>Yusuf</div><br><di=
v class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gma=
il_attr">Lorenzo Stoakes (ARM) &lt;<a href=3D"mailto:ljs@kernel.org">ljs@ke=
rnel.org</a>&gt;, 14 Ara 2026 Pzt, 19:16 tarihinde =C5=9Funu yazd=C4=B1:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left:1px solid rgb(204,204,204);padding-left:1ex">On Mon, Dec 14, 20=
26 at 07:07:09PM +0300, Yusuf G=C3=B6deo=C4=9Flu wrote:<br>
&gt; __split_vma() only splits at addr, so calling vma_adjust_trans_huge()<=
br>
&gt; unnecessarily checks vma-&gt;vm_start as well. Rename split_huge_leaf(=
) to<br>
&gt; vma_split_huge_leaf() and call it directly for addr.<br>
<br>
What workload made this an issue?<br>
<br>
This does a very basic check in [pmd,pud]_split_required(), and it doesn&#3=
9;t<br>
really make sense to export complexity to route around this?<br>
<br>
&gt;<br>
&gt; Signed-off-by: Yusuf G=C3=B6deo=C4=9Flu &lt;<a href=3D"mailto:gserdar7=
34@gmail.com" target=3D"_blank">gserdar734@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 mm/huge_memory.c | 9 ++++-----<br>
&gt;=C2=A0 mm/vma.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 2 +-<br>
&gt;=C2=A0 mm/vma.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 9 +++++++++<br>
&gt;=C2=A0 3 files changed, 14 insertions(+), 6 deletions(-)<br>
&gt;<br>
&gt; diff --git a/mm/huge_memory.c b/mm/huge_memory.c<br>
&gt; index d065b26a9..01dc8ca88 100644<br>
&gt; --- a/mm/huge_memory.c<br>
&gt; +++ b/mm/huge_memory.c<br>
&gt; @@ -3567,8 +3567,7 @@ static bool pmd_split_required(const struct vm_a=
rea_struct *vma,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0ALIGN(address, HPAGE_PMD_SIZE));<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt; -static void split_huge_leaf(struct vm_area_struct *vma,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long address=
)<br>
&gt; +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long ad=
dress)<br>
<br>
This now exports an internal function... (I also don&#39;t understand the r=
ename).<br>
<br>
I don&#39;t think it&#39;s worth it.<br>
<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0const bool split_pud =3D pud_split_required(=
vma, address);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0const bool split_pmd =3D pmd_split_required(=
vma, address);<br>
&gt; @@ -3608,14 +3607,14 @@ void vma_adjust_trans_huge(struct vm_area_stru=
ct *vma,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 struct vm_area_struct *next)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check if we need to split start first. */=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0split_huge_leaf(vma, start);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vma_split_huge_leaf(vma, start);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check if we need to split end next. */<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0split_huge_leaf(vma, end);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vma_split_huge_leaf(vma, end);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* If we&#39;re incrementing next-&gt;vm_sta=
rt, we might need to split it. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (next)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0split_huge_leaf(next,=
 end);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vma_split_huge_leaf(n=
ext, end);<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 /*<br>
&gt; diff --git a/mm/vma.c b/mm/vma.c<br>
&gt; index c82e9306b..eca95238a 100644<br>
&gt; --- a/mm/vma.c<br>
&gt; +++ b/mm/vma.c<br>
&gt; @@ -588,7 +588,7 @@ __split_vma(struct vma_iterator *vmi, struct vm_ar=
ea_struct *vma,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Get rid of huge pages and shared page tab=
les straddling the split<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * boundary.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; -=C2=A0 =C2=A0 =C2=A0vma_adjust_trans_huge(vma, vma-&gt;vm_start, addr=
, NULL);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vma_split_huge_leaf(vma, addr);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (vma_is_hugetlb(vma))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hugetlb_split(vm=
a, addr);<br>
&gt;<br>
&gt; diff --git a/mm/vma.h b/mm/vma.h<br>
&gt; index 3fc3b47a9..1cfce0760 100644<br>
&gt; --- a/mm/vma.h<br>
&gt; +++ b/mm/vma.h<br>
&gt; @@ -589,6 +589,15 @@ int split_vma(struct vma_iterator *vmi, struct vm=
_area_struct *vma,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long addr, int=
 new_below);<br>
&gt;=C2=A0 #endif<br>
&gt;<br>
&gt; +#ifdef CONFIG_TRANSPARENT_HUGEPAGE<br>
&gt; +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long ad=
dress);<br>
<br>
You don&#39;t put stuff in vma.h that&#39;s defined anywhere but vma*.c :) =
The comment at<br>
the top (maybe not entirely clearly) basically says this.<br>
<br>
&gt; +#else<br>
&gt; +static inline void vma_split_huge_leaf(struct vm_area_struct *vma,<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long addre=
ss)<br>
&gt; +{<br>
&gt; +}<br>
&gt; +#endif<br>
&gt; +<br>
&gt;=C2=A0 static inline bool vma_wants_manual_pte_write_upgrade(struct vm_=
area_struct *vma)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
&gt; --<br>
&gt; 2.56.1<br>
&gt;<br>
<br>
--<br>
Cheers, Lorenzo<br>
</blockquote></div>

--0000000000000510fa06629a6d37--

