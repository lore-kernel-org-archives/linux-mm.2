Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61648606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uli7Su1s
Received: by kanga.kvack.org (Postfix)
	id 78F146B05B1; Mon, 30 Nov 2026 11:44:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 766E86B05B2; Mon, 30 Nov 2026 11:44:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67C8D6B05B3; Mon, 30 Nov 2026 11:44:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 40F756B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:44:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D0560A8907
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:44:51 +0000 (UTC)
X-FDA: 85492359582.17.9248C4E
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	by imf15.hostedemail.com (Postfix) with ESMTP id BE6DCA0013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:44:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uli7Su1s;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf15.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796057089;
	b=LIV1ceht4jL0YN7nFieC0q9W2QCNrbN4Qs+7Tth/qo6GigIIodXLwTng69RPgEFfCOQ4XZ
	rCxUAsxZiZvq8So4vrbtJlCnVbKfWA/K9Gl+hb2sQo0gk0+xzr7gu6+Nh+Q99H5yijuNEl
	ZkMxXBRQX2TTIY88cF9qUfXB/Y3k92M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
	b=HVq4f/LNooYzsIjeRYLzpGpkYP/jvIJKdFgde6eOTkyhZ+2IQUOYaQZrv+C6yKo72BcwHA
	FaiaNzDZvmoPw220d5AfaVBT0GUA7NZOKwB4fi+aBv/bROyK9Kp0wGtWC2GdkeXO8q0EBV
	5yJkM9dlHWKMVeukT+k/2VUFlhSHAJg=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uli7Su1s;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf15.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c10dc41270so11041155e87.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057088; cv=none;
        d=google.com; s=arc-20260327;
        b=QL+xjkSzEpSJFxe6p1myKewc4ctcIXtwRwfoplZ+JfBgmscaecdX+kqKF5rud4c56/
         5gZbQ4uMgx0fxMqMVWlPx7yy4YWf3U0WAG1BhEPddyJIZwDE4a7vC6koB6bHu3wAD2cR
         LHL7Vu95Pr88VAC0SkMdVWunajqOdObchP5SA//loSlj4/PHuVU040bZfnjF8F7Lrx9N
         q/WNqGhqZqNLiX9hXVT8rdrmP6wsJo09HMJ1J5dnv8/Qr6gqf5G+AIQMQThNlbhaBhN3
         zdzAf7JWY5HMK6bblS5CgL/b4Ugk+sRc5xQt/S+PF1Lq7y+Snt2gpTxAT9k8kZEnfUQF
         DPZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
        fh=F8CbiweMFSFg5Q5QWg1zmRXAyT770BGhDCXUVtqFbt0=;
        b=KDsfecvDQCL8/ZFUKGi4GA2SHhqJBWnSjtYfikkgoMUo8ft3QrtUphhl3zo5okWWcc
         NQQgUCjd2Jrjom1WmXo/cUt8YDDuNN5HPtNzjNcR1xtQU32oBpCXYSCpg6vqgK5rEiFG
         QeGJ1Ow00fMT8wSbU61nNs/SjeD3PMP/h//o9l+x48kUOlViamnsYFAFeXwaniF8Hfml
         YvCqtmB38jI8wdyP/4z/AemWgXwhoptmcP0eIqj3YjaD6Bgy2hdQpG4MdaUSOkg6mi2N
         rhmWIUTktPxHI1brtmitSnyUuxktc9Zn1nSKmnW83i/v78G4aFRsCN8POlA0DdVY8JQQ
         rlag==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057088; x=1796661888; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
        b=uli7Su1ste83Ci5fRCAx3+jhR2APxJN/M5CZ5DdzRwpUGy9P9F6OfYb+kKSiYQTaEk
         8AGkEY0Kvw28IUMtT++FVkSFJZycqgeWkCVucXgyrSmLgaXapAOhUwjOg7flBDj0gQIG
         I3S8WYpwd7YnaUUmWDu3FzSh48fafTGxDIo77GXvebDBMFHaJV02F/JCJ0SRZbQSiPJZ
         xhe9ohAH6wAiUAHWi4l6X4SweAS9nuTYpflEO0ARhRBw6yrKN6l4UT+Hc5Bzl0KHMpOS
         K3pRwLCzcnMcJRcVOaWKpOskIM/Xp8LaiLxsXTTLWEW50cxFONW1GCHRgfVNmw8GiEFZ
         boEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057088; x=1796661888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpP8fU9LBPtNIQeyLzmvjh2DgKsVhjxdsJF/fGo/gg4=;
        b=BB8lo8tmsb8RLs1RfLm/+Cr3M/zPZbbtht9pr5B+r7YyUZpfvoWjI7mN2fUSp+Jumu
         P0B1iItT9g+EM+uLjQBjoD1KRlCHbOtGOrgFH4mDTHhpUHqvE5ggRG8tdzSp+k1AoR9z
         4J16lqBCoGYoGQi1ecazFq0UL1fac56IzQBUy/7z108v1YQl4Z+43QslI0uUFvIIVWnB
         I3jp7pIUE8tvHm78niNq2xkYO/TQDAd4OwSu/WvyDPbYot6F8fQRhkZyxs6ldpxcdbwJ
         0CBAPQEhFi+BvJJRPV0TidXqH1vnNBudDQcQUpLsqdBofw1RHPh0N7koOL3ouOiGyZns
         isfg==
X-Forwarded-Encrypted: i=1; AL+hErEM73I9uqmbnR8Y1kSRnGHHUKyotBkMwJFhf98CkA2UMzM1yXavUrxrZfu/VvgG8DgdFjP96Nid2g==@kvack.org
X-Gm-Message-State: APuU4Z+i72DQ5mP6zST1746OHWdDtCiX36I7IvENJo4ftmrbcQ4Ue3fl
	AufNbAeJO9avUTx7lEkIY39kGOdVNLU9fUQC0fOhJ2Nol4FGT1TIcOWDl4gIwRzBGEX/kfTVBMt
	6UHuGYgscpUD4HrIzJMhiO20Z8VHL7jo=
X-Gm-Gg: AZFdTZehtCzbWqvVRNDsGwG6kCdfkEnotDWuA0/YjxRBowbvYve+SE/m9CxCyN/gIcw
	ABBchrsZj2AUuLeDDEOaPNfRofBvcF85n8xVHSbIEO8VTOODVsCESkHgP5RIJk5kkBWlb5UmyqU
	LWPHWw13qeD7mgTmww0vEHb9XKukkJ3C1k4cP1ije2o+jA6rwqkGlhUzTQCsvWj2eObhpEb6HHZ
	irrFuqkkwN+nSc4bLUFYBzspkWZ9DW8IzXMMTrttvP6ZL2yrj3A9cu6CeMgf4QOorXv6M4Fy9vL
	js7dDfIeNNX0jGF7fyrRwCVbMKZEIJ42uuT82CTCz3fGGdxdQxRXx3oQxEssf+1AphFUJjL6/9Y
	0jrPqsCQxZHtErKUGUYR7jz/uU5mAT6sC0beBG7W93DL5FSejnOpFC0TwaTVA8cuRWrxug07qPo
	ZdJrKZQIyfriI=
X-Received: by 2002:a05:6512:b91:b0:5bf:ce1f:674d with SMTP id
 2adb3069b0e04-5c1bc7b5b0amr10450995e87.15.1796057086264; Mon, 30 Nov 2026
 08:44:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:44:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <aw2fLfCw1k7_SUUV@gremlin>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw2fLfCw1k7_SUUV@gremlin>
From: Chengfeng Lin <lin2530632123@gmail.com>
Date: Mon, 30 Nov 2026 08:44:45 -0800
X-Gm-Features: Aa3M54oKXPrLPDhY0QJmX18ONGzDd8dyA1VjLWSO3QUSCGlh1c3SO5SQ3rvmNzQ
Message-ID: <CANGjgdkxcEXQY5ssDB6x9_VFFtYreUJYRz3T1wL63UAiUCMkgA@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ygdmjtm77bsr9gwi8a4rxpz7qq9qhe15
X-Rspamd-Queue-Id: BE6DCA0013
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796057089-843672
X-HE-Meta: U2FsdGVkX1/nTBkZHOQoarIVz59sfd9GmFe9rW5V25R/KekWudQpK8ZVGz7/9pjvn5ese8ZKr4o7n/0uiVis47teM/b2Jd+VfSqPsOACWTKQ5aQpjJy96+e6+siNN5SLPUxmvMRrVExIDCYH7mu0HPgWW9FPrqpwxV0SgVYmOxKm3QhxBg0qdjdzn3mXfVFwDQeEueWHED7ZnESQwmrqxO5E8XNf3vRSjYD57wVMhSlgA+hfNSfVeoSPK0MHViLdEZUzb6P2tX1uVxF0SAYjJTQp6QPjDuBZ76qITEUAQZYVDNyQ+UYiY4eVdP+jM+hMudy7+LOZXyPgj1jI+EjPsmaM1QA3GLjZZLPPu+5RHWzvqIm4tftg4GSC5uBLYzHod+xPZwDzDI7pRzi+HfBM/nDndZv6+gS8XrYhGKeJVqsXbF+oS6/1YczBrqKzIIBgdVgZ6B7pp598mdCpQN49hEt8wLg9GjSSlulpymQhEfBZbPz7jeqqgOoknLgAdDf36TbQQA+Lo/Hgt+Ups0m0BfQ6lWRsVQIDcUNCwk6b6MaliWNzxzQAa83Na1NwiteA3Xgq6Cf2dhlMr2N21PHchbHI/N4TsLDHBEunfakOVaCvAJlQmXQve5vADjc9M+dEM+yi0UnXKq0NddDFQ8xMCfaXUcntgCX6RRt1yHtgiMeV8yEd8KxarbcB/Zw1aeba0QpklyejYvYDhAfXry5LBInTaRqWHrVBWlOuwmMa5J8navmjLuf5IdQaPohTucda4hyDpy0XXflwY1UERBnhDZWh9vA5Pva4/Nqm4gmS/a2sz6X9hdRa3PsPXBq0hMKlFzEZr1CUSYiNtus18TSANq9M9u5lZAVJKJr9ToggugeBLG75WKBq9wniGEU/ZI26kkWR4v3ZOMuob7i0R6acW38tfF861etKa+pGojOTr5580+hg1Zfcihm2U+Bz79WClu0GRlPRnoRCTlRW9DK
 nisvtEjN
 /Maf30Sfjhqev6OBKByQKNVJKjQ+hdXnBRQzzBC92rmHDBPnrTo2kCvo36jjGmaf2WLNXqT6GI9couVCtY3r/67NSYg1qE1HOK2EVrdaaVfMcmyssZpGt+ffo07wzVuBgmgQ6nzKyrAqDZdQihqPmxIR+QUx2BYrM1qIaPdfB8X1Mp1PGqXdLLu8K7fJ+nsT74oLzHXVy3vyhNtgwdfdpt1o1FiK3+w2ZPst+fgADlc8g6UVkJsWClOn0lCwGdMbHVWcmE1f8bNpREA1C4SeN4JCqR5TY+KA+otm4Z4A8iK/urIR2pZANFJ7ZZDaKJpHkvifiaiE0hD/lB3cykfPXFLD1lF5vEkjt1y8aK9Yt80qquy8DNK+Bl490OncGXqyaicny+we7IwVnzBf+O38kCy/lU+CUl9BpBjbgTSOO1+0cE/ve2OkVbI3XR5PWqYyKaA7MDMbsGVGVfMLL/ytpzNWJTcHI2nTHvWpP1w+eXVfvwIpDxIyLcC8/udJsTrw/oogAVUjHeNopoFVR2gnLYsMNLbgPpP8U3x6GTZGdE9LBG3MKQYFHPxKMiWedTaw/cEU6aiPnp0JX9/pFdmi4p/6KXk23M9JYDFjFJFlCI/myY1drgJ6XvSvP0SOarUK0EgdViwu26GKcIwooU8Zw3PufapmtFX2A4UUk6weGKQyhO8jMlv7LQbIhypWOsAU4RcBRrReCHEFFkpY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

Thanks for taking a look. I meant to share a microbenchmark result,
not submit an RFC or patch. Sorry I didn=E2=80=99t make that clear.

I don=E2=80=99t have evidence that this matters in an application workload,
and the follow-up test actually showed a slowdown when most offsets
were nonzero. I agree that these results don=E2=80=99t justify adding the
branch, so I won=E2=80=99t pursue the change.

Best,
Chengfeng

On Mon, 30 Nov 2026 16:08:46 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
> On Mon, Nov 30, 2026 at 05:21:47PM +0800, Chengfeng Lin wrote:
> > Hi Dev, Pedro and all,
> >
> > On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> > benchmark used by MMTests. Before timing, it writes to a private
> > /dev/zero mapping to populate its pages. It then changes permissions
> > between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> > In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> > took 8.1-8.3% longer on the commit than on either parent run. I saw thi=
s
> > both with and without reading each page before removing access.
> >
> > To isolate one cost, I kept batching enabled on v7.3 and skipped just t=
he
> > two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zer=
o.
> > At offset zero the subrange starts at the first PTE, so neither the old
> > nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> > protection commits and TLB flush decisions are unchanged.
> >
> > Means of nine uninstrumented runs per arm:
> >
> >                                    stock before   guard only   stock re=
turn
> >   libMicro with read-touch,
> >     us per 128 KiB request            2.462113     2.377241     2.45693=
8
> >   Separate 16-PTE fixture,
> >     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> >
> > The first row averages libMicro's default usecs/call medians from all
> > nine runs per arm. libMicro filters batches within each run. With -w,
> > the pages are written before timing. With -t, reading each page before
> > removing access is part of the timed work. The result is time per
> > 128 KiB benchmark request, not syscall-only latency.
> >
> > Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/r=
eturn
> > baselines. In separate observations, all 8,192 batch queries returned o=
ne
> > page and all 16,384 PTE advances had offset zero.
> >
> > The second row uses another private 128 KiB anonymous mapping, with
> > 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> > the two calls. I separately verified 16-PTE batches in both directions.
> > Time per complete round trip fell by 2.91% / 3.18%. These reductions ar=
e
> > for the two tested workloads on v7.3.
> >
> > For the native workload I used gormanm/libMicro at
> > 976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
> > to run on CPUs 0-19:
> >
> >   taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
> >       -N mprot_tw128k -l 128k -w -t -f /dev/zero
> >
> > The v7.3 comparison used this diff:
> >
> > --- a/mm/mprotect.c
> > +++ b/mm/mprotect.c
> > @@ -127,8 +127,10 @@ static __always_inline void
> > prot_commit_flush_ptes(struct vm_area_struct *vma,
> >          */
> >         addr +=3D idx * PAGE_SIZE;
> >         ptep +=3D idx;
> > -       oldpte =3D pte_advance_pfn(oldpte, idx);
> > -       ptent =3D pte_advance_pfn(ptent, idx);
> > +       if (idx) {
> > +               oldpte =3D pte_advance_pfn(oldpte, idx);
> > +               ptent =3D pte_advance_pfn(ptent, idx);
> > +       }
> >
> >         if (set_write)
> >                 ptent =3D pte_mkwrite(ptent, vma);
> >
> > I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> > unconditional. I haven't measured that revision. I'd appreciate your
> > thoughts on whether this small change looks useful.
>
> Is this an RFC or a proposed patch or what is it?
>
> I'm a little confused as to what real-world this impacts, and why we woul=
d want
> it? It seems like a microbenchmark-based thing that just adds complexity =
no?
>
> >
> > Thanks,
> > Chengfeng
>
> --
> Cheers, Lorenzo

