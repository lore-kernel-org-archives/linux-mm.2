Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91BA2606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ULTk8I8h
Received: by kanga.kvack.org (Postfix)
	id AB06F6B05B0; Tue,  8 Dec 2026 15:08:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A607B6B05B1; Tue,  8 Dec 2026 15:08:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94EDA6B05B2; Tue,  8 Dec 2026 15:08:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5C0696B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:08:59 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C9EFB1201C6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:08:58 +0000 (UTC)
X-FDA: 85521904356.29.84915C3
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	by imf06.hostedemail.com (Postfix) with ESMTP id C5EDF180012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:08:56 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ULTk8I8h;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of jthoughton@google.com designates 209.85.208.52 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796760536;
	b=DqUnZqYvdwxOgCara1FtoTjJunxFtHj+lUncT0oTxPYYHFoicsmsyc0TD/TO3TdabRpwCL
	S+OxaWe5o+mIULp/ajfc0z8WLa8Q2ygX+LcCWVBUkCsRMssC2bisSXdI87+ReoN0OxTXu0
	+ybpEn6gMQlIkspGhj2mVELrqwbJOuc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796760536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
	b=MpXSyI3CpocqJ9OQQdXcR2J1wXEdeiVkUUIEgv4LvyFkSutgcgPU98NJoho0oRFlnCEdNj
	qbQF/S09yn0IRYLzCHbF+fh/uOhAVKe38P2j/QdshrXWKGovY8WmySXL2IImMJuj0rSyih
	zjM4tSK02LO694GjiY5xsfMypB7Razo=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ULTk8I8h;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of jthoughton@google.com designates 209.85.208.52 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so196006a12.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 12:08:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760535; cv=none;
        d=google.com; s=arc-20260327;
        b=ZK1n4OsXJLBfyIs4pK/3Aq9MSa85hgx1t7/g6jPskb+X9vE8EHaAJo95aYN4XK9UAg
         UY9WMkqLYJZ+zlT8cU3QqXAIn27IOf5KGD0Suqa8TjFMiYsat2DwOpVJRxL53dRPQWw9
         Uq2O3HRMR4sN1wRBDLpqVDP+LyaHsgXjuNXxOPeUUsXVOYYM0q5ToWMNKZ5kPTYhOqD5
         Bt2IBeeeoz/lCy2avHYoK8UPM5LlFPtCXGRjcT3UVIzqmJj8AKT+iWuNeyGv2ZMJjG9s
         qCEKK9Do/+xc/yNXrep1SOBtR0Q6B3DRgGfcwLbb3ieTBZ6gvRyb7yRWrwbHqQawqXmj
         QrUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        fh=gqeERHY4S30mGQm49RGbjfh6IQVzW3To4Bk+3lRSNTw=;
        b=Lw5qz0VvKCqcJcMQNcZBk8h4xu6D51FbQLXDczjII/Co6ht8mYIUXh3T6mXfeO0WA0
         O1gK2HEIP47KFyQWKJJUq80Czyoiar09WcBorox7lt5P0zL0anw9SR+GhehWQO12OIdR
         QUjVS6cJOmq+vtqfHuveLK0/O48k6lkQTFZLZYg5A7678Nm3ySA7wSXDff11gcd0BpdE
         5MR0gqCijjCxA8wCICK0o3uY0/CkOiuMWzSM8iGgBBSsWqgpV7gYQUK2PYoPacrC+Mr2
         TtOPWLWyC6+ydrhTmTeodJRd/LpDQMl/PjPsB+7Q1wGS8pK/iI3XZCMpEfjy4evHcQ2a
         7pjA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760535; x=1797365335; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        b=ULTk8I8hnc4wQ6Jr2YBXQT+6YThvWwjJennXARVNalYtY2S2kmAVqaGPmo6jEXvguB
         HVQXIEXk97BalTxYcjp8k3SbxONJs3XTW3TEiH2F8QnW5kF6fJm1YQTla1C1OHX8s5Q2
         bLIhbesVoFQBvvUREfb6Rk2ieV/Q9LAqvkQ3YW9kmft7ytOqZD/3GP+AINOzc/nhwVMM
         6JfARuSgmD1iNrdbEFJlNW7/iqnTzk+cvC3Ea+tp2M1wiFp8iE5aBX/YnqtfiBBO72Yr
         //qrixdD7prgAfYSonsLi2fwTN4yF3DTUZvr69T7AGAEv6JARe1nKa2fEMdI8J6C8QIJ
         w6yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760535; x=1797365335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        b=hhunh/WC+IlY9zZ1Z6wfIlpj8pwEfP7Byg09c6KrEDApSyBu7budy77KwkISJEQ7PI
         /DIRSk61I1FsYX2PO95e7mu5HLkv21V5JyJWcflSAXOK8EP6/RvIGcy4GK33Jd86KRcl
         fx2dQSx5qN9WwjiIy/XE0mzccq6cSts5+PG8ukfE1MYhto6hvkkJMwneAAY2hYLOG0go
         rXuE2akHZXJ65PcqBTj2e+1mfJa2c5twPI7l8V/xr7E6HJ4D48aT+7YtUZ9HCm8fNMxI
         OiwyDxv7v3tqMET1tAOoW1+1KYia5SvGfgvITd3LBiFt9AiHF/eXx17ako3/VRzLMWqF
         Kesw==
X-Forwarded-Encrypted: i=1; AL+hErGIq0ES4pjz8vgFzk77lC8vjwmPRxXQ2HPGwxsquLGc7pWR+Y/WVNWq6YS1U6GE/nSv1hGPWEmfAQ==@kvack.org
X-Gm-Message-State: AB4q+uGRYoDS/UtnXFKTAFvKS1vdmFNxbk5poKYB0WyGwatEN3nIjhLM
	4e2hxfMtx56qkCV67yGDeMGXbz6ysbKs6Gx665NdYUHY7dhdyuNkUbHnOMIxJepXEmCNYzqkczt
	zbRKL5iGKS6dDYDRtpMJmer0nEmW/Y83+L4xrbfZl
X-Gm-Gg: AZFdTZd8iq/s/vxm4dq9ifSliw+XP4kdwTKUPhYXrX07ay4yL8Vps7scYCKPpMduZve
	+U6MGTKjsrZN7jgo9ODMVifcWJVTEbqPM5abf7L6YbK6svny4xzYdDbJVSbKY0ZgHTDGR9J42pu
	6gjCoQX0/6rm4Iqk+FeI/rNfszZXyd0nMt/BJq1hDhZAoboAxXgwSJvVrSwJed1Aeh7sxIV5WzJ
	yRkSEwGa8aerVUwVlxznss0MIN9t8jXDZIw7+ZQoiJLdi+ZyGVpRQrxK9viNWDR3oa9gmIWKtbm
	cQ/OI/DIrpLO0p4fBVKKvcVtdBcTkKDEaGwD+XRFBm3xMiQRNyWdQoZCP2Ow/TnT1eEGgmQlXnO
	bCg9riSD7vXNPDmF4/OtX+GIWNR7/5o8X43CehipKigHWKGZhdID45UOLpF9K5Vt6kIQxewbt2Y
	QLSYQTsOnZp2e5pkSducvfnAjGleeFjxJSYBSZDl95WLwsLfuLE5uCt0Fg2W5mjEtopNr7aCfms
	LtjopuCYNtjYP1UuRY/zNSSpRdvVakJzAIORNLe7fjaDSYMasUQEw==
X-Received: by 2002:a05:6402:e08:b0:6b6:e808:9703 with SMTP id
 4fb4d7f45d1cf-6be5d67d763mr178874a12.4.1796760535013; Tue, 08 Dec 2026
 12:08:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com> <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
In-Reply-To: <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 15:08:17 -0500
X-Gm-Features: Aa3M54pTeZOfJvB5m9A3ao3zNFPEbRHhtmltB1YuLzfQEUdiCMWW6hu8V6I71HM
Message-ID: <CADrL8HUp_K1tS=HDr2u+MXWro-fc1+xuy5adGUfDSispOHUruw@mail.gmail.com>
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
To: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: C5EDF180012
X-Rspamd-Server: rspam03
X-Stat-Signature: z7wuh73x3qht7r1jzmwrhr5siyxde5g9
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796760536-54421
X-HE-Meta: U2FsdGVkX19hbWegPfbqaiSX5aL7vWphxqSLu7XOZcK4/y77IB609odxI7ab4gME+qR8KLeJk2O8FqagKn9yJqqm1VxXEv4Fh7gmawfKhNWap8Pf7VQZnvHBjftg5rA7tV+FmvzgWDmf7G97wEhOhx6rwN30vps+2aI5C8lJRlv/SGAF/q7LEgu6HRUobvgrLMHnBBfjrBJFRQlIDmg2Ix8y6gDOv7SNoSNhLoS4rWDb6gZRnR4VPKJZbsx1sDGhv2aKVyO7moDn4uwRh8pe3pEEqHTKfgRsDkgguOdm+vFfVurUs+XqjfnZIrBHaZAW079mfOhV7SwBYZKJ8t/n8JwkM+SNwaxY8TMN5ECl17IG9m+j/gvG5fL+c7TSD61akrtBOaSZBe+AfZNisUOyiO0FcynLItEQuAl3yJFlK7tG/oHhu3th3DdfX1809C52WZipi+sz+BBXXwkZcwpdTHpmLAyhx0A34utQFr22Js4kawZL/XCQMGWYrqvkwbti5GVlOdKkvpjRwtOQL6H8IT2QxUEwrmgLiyXoqEfW44H+Sx0Mh6br26wr43DAmu16V9oy7MrgDT8FDzMB60MqOnq68Fj1QSYraM2aU4D5JvCJtGytJmCrd8yzGrwg4hlQTv0efp0CCaCa4Ibo6kNPRY358zQJrNE5tJtx+znyoXHwgb+x+axKo4dwxPYOhhxwB5IODmLf2PaCc7U6NZK6+O5BUlBCx9t9P1gsWB7ZVrCtexzc7kblvbEq5X7ofyzGASfcyOW8eqfqmfqSkWrhhJY/nf8BTnUYqa6hpN/tpK8rXissCAsYd1Rn0jbIUgA/MW2iTWn4PQKXg1WrQttyio/uHX4Q/gyd02DUwxOa0pQbFie0nUChvmc2wF+WfMR4J220ARckwMPSOGhTch7J7+F+X82Zvze2UkoGV48blLmFHFTLrGp3/AOEkSqTmFCN84mxumqtRo1/O6JdUQU
 SNtLGrst
 BKm6dKwWjoBO6vlQ1Jtn6sRygJP7P319juhLEuZH31/zfAQIrn2bgH8ieO5nStLHa1rqPFxOhgklY9MGUQdq4T789ljg3urr7AmRW3Os+N8okQmqKTQRUM1Mrrj+Rb3NzODhWQRr1F5bAgyUdaUcaIvh4MoBI9dzWCEwp7Fwj9vgTy1/cfjxyG7BvhAV/GautFBD9QBjhhfbb1EtamXMiaLN1nxYURKRzc4lb53NrYOBDl7Wdh7bjTagPgTsCvectjax8OT+V9WKS1CYmvRVsCZUA+LrPS6tLuPHIQtsn5DuvHQD4vUrlQq8EhaDQaBr0694FUtnSYrQrnOl730Mveeu9RSp5Gcx+7GQXSsyQeW+t2665FZr8/Hx1YGF+/DCyasCE7KOzmaP62u5kcoE7egZdDPRM7ADSMqDvM22fUvyBzubHv7lGbdgD1thKRryTdbLP5eN3zjiBr3xf1kTPGH+erM4m4majcNCvFxhvcnX76LWtzPkOJZ1sEIZK9m4nQVn+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 8:47=E2=80=AFPM Kefeng Wang <wangkefeng.wang@huawei.=
com> wrote:
> On 12/1/2026 11:07 PM, James Houghton wrote:
> > Boot-time gigantic folios are expected to be pre-HVOed through the
> > section-based vmemmap optimization, so the bulk optimization pass for
> > bootmem folios was dropped.
> >
> > However, arch_supports_vmemmap_remap() may not yet
> > return true when bootmem folios are allocated (e.g. on arm64, where
> > support depends on a system-wide CPU capability), while it does return
> > true by the time the bootmem folios are gathered. Such architectures
> > disable the section-based vmemmap optimization in their vmemmap
> > population path (see section_vmemmap_optimization_disable()), so the
> > folios are not pre-HVOed and would never be optimized.
> >
> > Optimize such folios when gathering bootmem folios. Their tail struct
> > pages have all been initialized by memmap_init_compound_page(),
> > as they were not pre-HVOed. Pre-HVOed folios are skipped by
> > vmemmap_should_optimize_folio().
> >
> > Also restore the early return in hugetlb_vmemmap_optimize_folios() when
> > no folio needs to be optimized, so that systems where all bootmem
> > folios were optimized through the section-based optimization (or where
> > HVO is disabled) do not take vmemmap_remap_rwsem for write and flush th=
e
> > TLB twice for nothing.
> >
> > Signed-off-by: James Houghton <jthoughton@google.com>
> > ---
> >   mm/hugetlb.c         |  7 +++++++
> >   mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
> >   2 files changed, 21 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> > index 6a4af46ddded..54c1dd955a29 100644
> > --- a/mm/hugetlb.c
> > +++ b/mm/hugetlb.c
> > @@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(s=
truct hstate *h,
> >       unsigned long flags;
> >       struct folio *folio, *tmp_f;
> >
> > +     /*
> > +      * Some architectures do not support section-based vmemmap optimi=
zation,
> > +      * so their bootmem folios should be optimized here with folio-ba=
sed
> > +      * optimization.
> > +      */
> > +     hugetlb_vmemmap_optimize_folios(h, folio_list);
>
> This could lead to NULL pointer dereference of hstate if folio_list is
> empty, eg, without hugepages=3D or can't alloc bootmem huge page on some
> node.
>
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 08e278c398b3..acd82aa7a702 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -639,10 +639,10 @@ void hugetlb_vmemmap_optimize_folios(struct hstate
> *h, struct list_head *folio_l
>          if (!READ_ONCE(vmemmap_optimize_enabled))
>                  return;
>
> -       if (!hugetlb_vmemmap_optimizable(h))
> +       if (list_empty(folio_list))
>                  return;
>
> -       if (list_empty(folio_list))
> +       if (!hugetlb_vmemmap_optimizable(h))
>                  return;
>
>          down_write(&vmemmap_remap_rwsem);
>
>
>
>

Thanks for catching that! I'll go ahead and make the change you
suggested. It would probably be better not to call
hugetlb_vmemmap_optimize_folios() with a NULL hstate*, but I'll just
leave that for now. I'll send v5 today or tomorrow.

