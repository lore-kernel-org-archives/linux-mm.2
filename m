Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B090D606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v97r2OGx
Received: by kanga.kvack.org (Postfix)
	id C61936B05B6; Tue,  1 Dec 2026 09:17:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C394B6B05B7; Tue,  1 Dec 2026 09:17:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B280B6B05B8; Tue,  1 Dec 2026 09:17:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 833A56B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:17:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 009FE120EBC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:17:53 +0000 (UTC)
X-FDA: 85495618068.20.EDC5C3A
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0051A100011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:17:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v97r2OGx;
	spf=pass (imf14.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796134672;
	b=qqpMbYw5BZptLXmhZKVrNTy1OZipwZXgXA1Og+M3DeAbJipFvRjifdGkOovR+/kFqHg3YP
	ipd9GNALePW7EHGfmWsfXE8KilHwnRMemMRp6qUZLCKNXNc03GSVkWggBLFKYPXbTbQqoJ
	hZOcgNT0WjNMDMGs9l7NgXwbZWU6W9I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
	b=fUNcDTB3gIfJ4w7sMOtTVZIX55OgeImTZyUFAbt5YE8+suh1lrpQznY/VarcKQJcszTq+y
	y8/wv30bXOX3gOJk1SQYk8QZUzC2SwSeneskHvXVdiPRYq9ZE0aKbiMMNBuWiFE7CTjTbx
	QpZcbRmNFkLz2za7g3iqrZ0Kvcf8jHs=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v97r2OGx;
	spf=pass (imf14.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae0d0b9db2so111133981fa.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134670; cv=none;
        d=google.com; s=arc-20260327;
        b=czI7Hi4TqBe9jrhMld1C3JmG63LdmwWvEkyXU18jYXxFYx/dRxCJx1hWGbHEWzeKKl
         xi/SqlnIUEi7kMvmbsWHk7q3liPbhJyqGu73Nz7YOG6kuSC1phKA7lkZtw1hpoIm7nsm
         hXS27k9O4gPPeBWvELCB1ljIc2eXb3+f7CT8iUBQP8FUnT/CX4TycnX1ixYxlGY6hanB
         5zoTBEGXEzRD2qblo5OsIU+qXgvNPWPeOMin/XW2VhVdTmR/qozILv8vnXZkKS0E2VXo
         CPs35qA/HHfv+4t8EP5x7aVmLhnr+T66612R3ZXZ4yADBahAatbAiL95uOiZmCcjR99g
         6rzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
        fh=lpmx/08teC/abs6OAoWj2ET7+VJSQbViSfP6TZyfuAo=;
        b=jkFESuiNpx9//ZiuwVUc09E7SVOs5KhLKy/9pIyNjvtdlb0BZgo5OO9a2s+L2Xk/kM
         sidfgG71PI1XJbxO6tuSQMF0Yoz4evMi+ome50K23T9rUJxljTuzewLMHRM/xo43yk2Z
         eEJOAL3r1+BFAQ08QFO8jrq6SZp5uEqrW81KBG3H4mu9p3lTPtFgWr5LojcrR2ZmSo3G
         JQfgCxt1xq2CrgZYBYxPO3ZojjuHssXte9WecfxsBItVgQh6LJ3BXqjjosiCfCrdLkwU
         FqbxgROFDnI3Euqm/hrxF+AXL6syJ8aEchRJSBaz2zuZl4sRoe0e5rGRnevCDaVaSwXO
         LaAA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796134670; x=1796739470; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
        b=v97r2OGxa7m2/TCNibCnL2dtu/uHOCwKo8mQfBayjpY91w9jPL/SnYvVQpBGDPabeb
         FUaKDYN5jvmwxMtLiS7KXv2puaoqGtrNovtzUSqbCINfNQDlc710+d+0uOlUg7rTQxwB
         QBsy4/eGmmUTDiVKSr0HPcgmjKfxEksrdOkunxQOIgPjA47rR5Nka8L+txBOxonT0C4b
         ivj/FJ1ecsXwbLaVVOvr7S1nPHiwbMZdvdp6e00VJBlHTYTKD99/VH6IT83ziQJxkWr1
         GYRJeuTxc9JCtE5AeBUUK0soywqtxMipFOQZsMDMMH/sRy4z1OMoGLcK59cQMZRxCII6
         wWCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134670; x=1796739470;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CBBiHMRgtpIOMAH/HQTQ9ge7rQPU6BWv4frfP+RoseM=;
        b=yTHTPpeQugI8XzXvfpcD73on2XrNokuVSnNuUMgiJeoZjupQ4I/lt3YUIbbxRY3HD9
         RsgPophUWRXRdAbGZftBkb+4/iKeSx6EsI+THbSntSuyNloqm+hE9LN21wDa+eB60240
         C8PxxJFmmxcwpdrhO2OfjtchKmXw4UY4hCIbs/jNWM4NCGZ9cAHprdkvOf8Dg9HfmAcU
         LV2eWZeXfRdbx/KjxL6mn18u7V7pdsNSt1nvkHHeAW9v7ulOSfqm3u3iub1LaKnxI3W/
         NWfdpYzOkbQF0tI006eBJhd/PGmMIWPdNJoUnmgftvOOdNGxYOYyCUljmS85+oT6QeE1
         34sQ==
X-Forwarded-Encrypted: i=1; AL+hErFgIY5qCCPgRKaOILDS0NHNtQg/8HejKf5PKgAj7qPrHhVWUXXLofMbcS5O0Pzo17Jz4mHjs3amKQ==@kvack.org
X-Gm-Message-State: APuU4Z+uqlmMxO8qzt/LbPJe8gtPHBhuY+fIVxoTyTTcH95QKbmrMTyO
	N//6/lsUWJtxfF1ST1JSeW0QuzWJkf2v8wTSiltNhAa9BwTQ9Rx6VOTbyRVdO7ZHQFozvMrzt9r
	fuKymq3h/er9GV+JJfgYOF+TBsC0SO1M=
X-Gm-Gg: AZFdTZcaLcAjpwWO67ZRqG7kMPv2d+RJyZGcZLvydJtk1k10BOt2PGsd7Udqwx+XGQ/
	OYR5YaMAnzGp5WmJMe1wXfBV+CKXv5QzZck2AcMmXewEZ/Y3PBU1YoIaoKPXPzvUSbq0igGzn0h
	hiaNBDzB9t7RF+YcmBTQeC1t7XcBysBM3urvP2wCz23QWpjAtfoAY0n+WWnr8jhgCazuYRs3B/H
	vDil8FSvo9PDlVZ7XW9Y1QkT1svGuqMNyTQOwPipyojdIYNiOsS4V1d9Z1tQJZIME5ekz09hmRQ
	bYWrOY6UaiTXitRAwYmIaDNMyAud4AZOoqC7r89+BxLtkTGNvy/F/9ZrGVd9FdqfdsANfudNGRj
	5THFZzFOkf+CHUlpVQgnM7Z2H4c0v84FjNlglt9Ou3PnZk3vfV0i5aECqCmxlIieYuj0=
X-Received: by 2002:a05:6512:31ce:b0:5bf:ce20:57e8 with SMTP id
 2adb3069b0e04-5c1bc8978ccmr10514751e87.40.1796134670335; Tue, 01 Dec 2026
 06:17:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 09:17:49 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: lin2530632123@gmail.com
In-Reply-To: <946b0aef-643a-4751-90d2-15763b84258a@arm.com>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <946b0aef-643a-4751-90d2-15763b84258a@arm.com>
Date: Tue, 1 Dec 2026 09:17:49 -0500
X-Gm-Features: Aa3M54pCR7sS8D1Hk7cpyUYcfAj3C7seMcjOOXS0ePYElwFzsb6ZutVho3khYng
Message-ID: <CANGjgd=T-vswF=pJype7WirM60xofgD0KgJ8+ijQD9=hFYqTpw@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Dev Jain <dev.jain@arm.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 0051A100011
X-Stat-Signature: 3ezbqeymzqz8t5gya3np3bizhm4pz64s
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796134671-493063
X-HE-Meta: U2FsdGVkX1+TG9HN+ROvmtWvxRQ8Cowf/rXTbdY0QMGE7VFltJ2oyGOLCWOOhcUoq5/wELhdz+qOU/znNt4C+QBcBTVuDbLugcE32g5PRBL6lR7KEGg3Y4JHyB3BJoV7xbSPiaHAmypVOQJgWnAsZwThTq6sZ/+aUDaVKxz2N0DmAUGNJH+YeHxjX2/ex0ynb+RHnYot2GdHHrMrS+R0HK+nsJv8ns78+kpyHEhK01AFwHa38Ggsi9nvo6DERQl6xb2TCLgHpCoiIpNEHFQtA5i7Mp9XM3ggbokjb/EfR4QsJXka2a3Qrm/GlGRAF4qosyTr0e5x/X07NxAZQYN71zkXeMjo+3B8AEKEqcPlFN+5oZriVeUcbWc4aMEtLVCTMhNBjj8pmnu9LZbQ9zHoIBCjgz3wu94Ostr+ca6tcU+pTdfPMxwMIKHl6y0y8Wx1PSupqaIsC/ThgbIzSCUq+kw7kMWq9+PX4RyRsj69EznlXqJLjQm1L1kiANOZ2fNTU1TCOH7ILgJb743fQfz4Q80wpzCudjRvnJYdUdQcrccT+ljqt9g/nzOjiMDCveGYlOLMpyhACTHxtOVmt8dC5GPEDWGb1FMZ3ClUxHqbOOqWdRw/2JJTiwcBG/tdXXytXyA+7KxOhXtls7RrIn2ruJYDBIiSpnRMghAM3nGfTm3IMw0Yr647JI3oPQ/Zi72ZjpZI3lA30ISPGnNf1mHERiMI39nUAVpaUEtodx7LdGQtIxRstmWWWCj+D8nnUW/e4jmXLeBnSVRv6DhE3Ghv9G/rvSKZLlJFDAk/jPKTLs2MDvR4UV9fH8WfTEOrrLmHtPzlgVB68xmMtgP/0naXFGCopKKlCzTf+RAO5SDhuBmppf91T/ofNR2V4PF65aVmYyGcsJf4Z7wNCcS+IoJ1WreYL/ICL4ruHgod0BYA3gi2yWZoQ6Vu0YXt+oD6PqWhAoCN0yoOWtVUSamyNkE
 mPDgjm67
 J8TA6bYvND5KhHNbnsrEU7pLvlLeSRE35UIArTKCTvIzeWfZAS5bPW7qZ1uWdEVNMethlGDOnN7qfxT2e1hqEq1QW2hrWjBGKebsHq3ANvI8U5x7MEKgK6k3Pni0XfEdYV795ZycT7aePf4gEautbZKYrLbzPoTYuF9WZQc5zwWmmcCEiOm1r2NUAgqxdxcGy4NwPBWNFX/Zb81y1K0D+xV0ljqmYTpxoLOQjU/8yh3wnPdiEVRpTqnR1MpOyUq2uTEo6hdUuDysd73jbIFwjSHW0Gg5oHvs47/sFIpDImODHgB/PscNrne1raa+2pgEs3uSycsnQRdVwi4NrhGaQUnT2el7ZUTic9t7WnOTh6MYerd/ZfJDDs+FZPxOGg8QLnsJMqndAa0KnXuLy+H2xmxjRJWjlkkMsr3CRT3K6dtzO0xf1DErAVHeLfPAU8Wkxd+6XLHVszOgOoS5lso4CNupGt1C5J5mg+01+XCpSvqjKlDZg63n6ltQ3ZR4qxlmxTdXBKMOKg7qsYEK1SMujiHnTHIP22mz5ctLuOK8FXTo5wJS2sXc7CrhcmNTRU9IghnOH/vpBVMY/O+PDcJB231sK2sPMekyZj0o8UxuuaHkXnqsudHJ0WYojs7AcQ1v2WOJ7b+1fZztHyOZEc54V7CAwDNIrt5ekH2r5KxRAycVMMD9Gb6/ZGm1UAC3Fr+cZc2JSyYRb4kk2r1y/y/tX0lmejvFc0MAHWzj0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev,

Sorry I wasn't clear. The earlier reports were about the shared-dirty
PTE workload. This time I was trying to understand part of the slowdown
in libMicro, not report a new regression. I don't have evidence that
this slowdown affects an application workload. The zero-offset check
helped in that test, so I shared the result for discussion.

The same change slowed down a follow-up test with mostly nonzero
offsets. That's why I sent the follow-up, and I won't pursue the change.

Thanks,
Chengfeng


On Tue, 01 Dec 2026 10:14:09 +0530, Dev Jain <dev.jain@arm.com> wrote:
> On 30/11/26 2:51 pm, Chengfeng Lin wrote:
> > Hi Dev, Pedro and all,
> >
> > On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> > benchmark used by MMTests. Before timing, it writes to a private
> > /dev/zero mapping to populate its pages. It then changes permissions
> > between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> > In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> > took 8.1-8.3% longer on the commit than on either parent run. I saw this
> > both with and without reading each page before removing access.
> >
> > To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> > two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> > At offset zero the subrange starts at the first PTE, so neither the old
> > nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> > protection commits and TLB flush decisions are unchanged.
>
> I really don't understand what your objective here is, you have sent two
> reports in the past as well:
>
> https://lore.kernel.org/all/662955ba.f499.19e3b2cf478.Coremail.23020251154299@stu.xmu.edu.cn/
>
> https://lore.kernel.org/all/7c9eeb21.1c04f.19efaacbb2f.Coremail.chengfenglin@stu.xmu.edu.cn/
>
> If there is something we are genuinely missing and is a *real* problem,
> please explain in brief. It is really difficult to read walls upon walls of
> text, even more so with all the LLM stuff we are getting, and that I am
> busy with off-list work so haven't had the time to look at the list
> as much as I would want to.
>
>
> >
> > Means of nine uninstrumented runs per arm:
> >
> >                                    stock before   guard only   stock return
> >   libMicro with read-touch,
> >     us per 128 KiB request            2.462113     2.377241     2.456938
> >   Separate 16-PTE fixture,
> >     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> >
> > The first row averages libMicro's default usecs/call medians from all
> > nine runs per arm. libMicro filters batches within each run. With -w,
> > the pages are written before timing. With -t, reading each page before
> > removing access is part of the timed work. The result is time per
> > 128 KiB benchmark request, not syscall-only latency.
> >
> > Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> > baselines. In separate observations, all 8,192 batch queries returned one
> > page and all 16,384 PTE advances had offset zero.
> >
> > The second row uses another private 128 KiB anonymous mapping, with
> > 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> > the two calls. I separately verified 16-PTE batches in both directions.
> > Time per complete round trip fell by 2.91% / 3.18%. These reductions are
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
> >         addr += idx * PAGE_SIZE;
> >         ptep += idx;
> > -       oldpte = pte_advance_pfn(oldpte, idx);
> > -       ptent = pte_advance_pfn(ptent, idx);
> > +       if (idx) {
> > +               oldpte = pte_advance_pfn(oldpte, idx);
> > +               ptent = pte_advance_pfn(ptent, idx);
> > +       }
> >
> >         if (set_write)
> >                 ptent = pte_mkwrite(ptent, vma);
> >
> > I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> > unconditional. I haven't measured that revision. I'd appreciate your
> > thoughts on whether this small change looks useful.
> >
> > Thanks,
> > Chengfeng

