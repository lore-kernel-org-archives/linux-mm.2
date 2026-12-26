Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38337606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 13:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfK6gei/
Received: by kanga.kvack.org (Postfix)
	id E25C76B00EF; Sat, 26 Dec 2026 08:39:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD6B66B05B0; Sat, 26 Dec 2026 08:39:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC62A6B05B2; Sat, 26 Dec 2026 08:39:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A40246B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 08:39:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 241A9120294
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 13:39:21 +0000 (UTC)
X-FDA: 85586240922.22.66F51EA
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3C66040008
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 13:39:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="RfK6gei/";
	spf=pass (imf01.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798292359;
	b=0/lJqsFTUeRmoM/9K4EpVe+4P4de20r1m9aOCZUgBV8goN2Cvs1AZf0xB77Es82hDwb8d/
	+gR31oOWsriV8wFKNobYr2Zmam4DOM+Hng8PP+lmrrVYcI4tRdG/0FNPwH7S9DR7e32psm
	LQMXQ4DNZzxsx234jknmFvb7j66GQ4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798292359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9nybe9Nu0KC0hyyOAmRspEiuiqZ6HExkwUJEfTBqmn4=;
	b=mDaLLaNVMFd2QCNUcfSrPF4EHd1qRlf242fa08PyaAgauryjJ70OBEYHTFuCXfKkGGZFFr
	vODdCDeN5TgRsCc+uvl+iKRJrLxIUhdSxWHFIxiqePeuaLRr5Khj2b7vUIn3kV8zI9d1sG
	ilTgJ4FKOTOlDzKJqOW+YwiQdFIU9/A=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="RfK6gei/";
	spf=pass (imf01.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so3670978a12.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 05:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292358; x=1798897158; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nybe9Nu0KC0hyyOAmRspEiuiqZ6HExkwUJEfTBqmn4=;
        b=RfK6gei/0gP7lfS8AcaqeAlxG7fdM0fpQ5s0MTTjhFAIC7r5qoiOtLKUhWikuPgITs
         T9gF8L0TkAWMGufh7PaLbge1Lo0GWkr0FLgGqMOefRYn9fDh3JR7FbcO12fXbxEWimA7
         p4+6+AcSFCki7U/mUwZF6AYZwDRSr+iowxUiz+yVUNG0+t/c9W6edRZtQZZBtls1qxdp
         e6cUu59rVBegdedZ3wkv9y9QbeJ5qdrncT34rFZbBtR3B7BoM5LYiVnyGK2fDMjsHfKi
         lxfCEhNp3BV6cdOb0iJ3SxyQzYwFkfooToJhG8OQ/47jEPPdlf0SL2clh0l6COfcK/CW
         3C+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292358; x=1798897158;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9nybe9Nu0KC0hyyOAmRspEiuiqZ6HExkwUJEfTBqmn4=;
        b=zWmYyjj1R/FhRkQhuhuNdLEein0pSWwJTY/XBmdiv7zlVLDuJXcn2TOfSI8HHtd9RF
         2q3qHU4bGcTGC+nZN4BFoafPwCAUGlGiep3ytyscNRTBcc6CcDqehd0K/+31QVUQ/jto
         2Bc1SwMkbbdiu0hS0TMwKCW1G7nUVJtm6jqDNHk65tOMVb4waHFRiT3bReKQo0kPPcv4
         wwHuA0la+EkUtIigQ0C+BJn7MkHFYqRATBvEEu7reKh7vLFlGxpRC6jHBdlpLF6yULWA
         gApweQRBqMgTdE6Y0jqVEfj4ylmrQNDJjI+6UKW8IxUUPxGWrURJEH1tGe4DBwt7OcSs
         9kRw==
X-Forwarded-Encrypted: i=1; AL+hErHLzRZSs/p7fvVpuEbz+PorU7v8vbJmFnlnZ28ntOYOw56fWS0ZlkWNXHYT0vWndBKsTyzglvau/g==@kvack.org
X-Gm-Message-State: AB4q+uGaxxXIS8HNqNXpWSPKWg7EXOv9Fa8+S32cGRHMYpR9t0q+OMut
	d2SKfy6H0KIqmdhaXlyN1tI5sfTYheqAliu9ag55oD5EN5cWQ42rFZho
X-Gm-Gg: AZFdTZdtIfpwqqaOCXXBaX3tZscKGOMLtawzrf7UciSNQOCwaXqtPCrb3xteqwqnaqi
	c9eB43IMky1WtO31LtafwJcWeeWaWXlZt6UGYITep2Aa2t07Rp/D4l6qCPrIxpxFVnF6LNz8Voz
	AOV8dsOIJvN4/3hGxVcJ2KTOMBqEmeM9t5FkT6GRwRMiLsv5n5tYz7w1vHYBRG7TUnrgMHfUZv5
	HLSq70bzjUSRCC6cMB8SrOZfDNQbXuFSZRgLJp313cG+XCTnr71eNl4wG/9Frxo/n2z9ogvosTy
	3zrx+ylxG7gTgOgMD1kRUiJXb9e6PoCVw9Jx2F1LN01Pyn+X7PJqEyNZCaDZlZdlqEkR0xKwTbQ
	08AzBa0SXGowLHoa7V/RiRfHndH6jW+UhD2ls9bM4zOLh5fLky9XfyfNPx6EXobyDPRBvJNYJQ3
	aKuZRd9mp+77UMn9ZsAYBHWZjaVfgYk0pkD1B2o8bMZazI4VYLGgOukt+4CyfqhmEe8zAGN4Mfq
	FmXa44tkm7DTCypzR+aWCvbrQUGyuCogZ6ODJSmIi2H1fNCdDGYlt1UThnmxDq/jpM8F7yZUHGU
	8X06JliAg9FytnqdhjCovg5trjewkhZrwb8hMQBk7WH1u+31PP0UPhtZFTNYF8/D/g==
X-Received: by 2002:a05:6a20:3c9f:b0:425:9818:60a9 with SMTP id adf61e73a8af0-430dcc3fab3mr13920623637.14.1798292357808;
        Sat, 26 Dec 2026 05:39:17 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce476c7079bsm1288783a12.2.2026.12.26.05.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:39:17 -0800 (PST)
Date: Sat, 26 Dec 2026 21:39:09 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org, 
	kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, 
	oleksandr@natalenko.name, linux-mm@kvack.org, Vernon Yang <yanglincheng@kylinos.cn>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around
Message-ID: <eae7391a-adcb-4ac1-aabb-415a69786a7a@gmail.com>
References: <20261224063133.2723749-1-vernon2gm@gmail.com>
 <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
 <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
 <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3C66040008
X-Rspam-User:
X-Stat-Signature: wubdy4ya5stmcecg4sx6jfzh1ra1qr6u
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798292359-905229
X-HE-Meta: U2FsdGVkX182QgZOU0xxc4czmPZSavHC1Ud3URVyTpBuI+HpeVeleTdj4OALb+eMcfDtD2DMXcD13dSRoCuwZyz4LENhI1dM7NuoJpuRzrDtTZegH0tfryJPxlFBX9xYMGTGJ3iP6VmPhNAmEMB00zDkBsaMRlzBawIXFJlqG/NU98ts59xC1Zi5Hy3X5Y3wn4LRg0/LWIi4GC554v4ELzWBAqK/rzauimUzAMDsmZpda3056WAIdgpay4uj2eoPWfVzf+FQqR0aK2yx3yoj5r/n1FUr6m6GBlXYLJFhdOYyTAp1b6a6mXLsa1Y696qslIb7rIVmZcTzOw/0PHahBHQJAhhuyKXUqUrc8Pj8s7ayPBxW9BdrqV591MI3bBIN4vDOTGR6ulGJ0fJZOBPZVL2Dx8cR2esoFANNtExDSwVNHKKo8O5HvkM2INNbLPqPDU+vbjqEPaUucuVxItGUVqz/Sxyt5DkSYatzLhzNyTAVNqp4YTqNA9DAnezKo/dt/kWk92d7B46FkLnLFR7Drt9gomoVLRz6sDA4h0AI1B6sjuCTcU+b+6PCz+dR8S3I8xfqkVw6cX5EOXeQUFZtDK0KdQY4th5e2t5CFZ+hyniq88FpzEY5otTJMxfZMyjgyv7Xqbn9pWeHqRSUE0n/Z7TGPHq3tkt/bxNlJfr1MhpxdiIqPM4CjtSd4HNxDJDIRxTAE26kUqXBxFHEYA1oBErRMU5UtY/hyy9twmyIJifoorNp9heK9XVYGrm5HfsAAtdpPUom2wX6pzRs/apflU3/iko4wpDLvyRHD8uSoLlcjKv2/smNCFhIxDGFSK5H39kAMDDvhHUYfQ2fFvyNdIGPeZRPK1twev24nZ5l/CfDMeLo1c/mYf42WMn6YlaHhvZrkXl9ipMFktlRwHZqjd8u7rGi3i5xvv5mqL5UXQVKBN7QRDmekwj2U+FApFm1liZH9RdLtdpBDdWWfFm
 Lh8h2SyS
 maPsS/RpaZDcH3o6Tbu7o47w+0sV21ahnggoRPe5hBSA8uLd34vHa6JYrMsGZ4FkpODByg0Pum56AmXBW2w0PHzeCGieD26lbFX+YI0cY3fOURgL6Vge4peu43ZABUVOpz3nBHuMohQVJAkUn+STY7d3nxvS+GM1UZAuY5jjVWtpcABzfZxgJt/LCQ+EnB+cgJwkq3kmQXnNAtqVGOeQ/S9ZYR0My5KnCwyWfNnK9RcilHcZ3C5KwqiZZ6cuHWZBL3hbsnBUBcIZBKKb9jfHU02n9C9kkscOdr98RdZBi4/5KeCBBwHBZS2nr8yhVLo8SoZ7IxAT1IbrPe7rpfsnseQ6kmu2cHOm6Dk14EnNR3AzFkkiAPylNfSWDEqPH0oqujiYZ2XNj54RnaRCLWkLfH8gZP2U9d+uTe0S6QGz1EK6/58Jf5E+znuX3JqPJtqUvCxOYqSOl7uUi/MfamqKH1J7ut5E4ne/qc0Z4YjubWF7caHlJI9DIJf9QW5lKQBEsy+jYQabwMJN/qk3E2A2qt3d788noTSzw2JjkgV4T0yBdJwtquwpAEzdNDvtUwvzf3AFDaHxcEFtwH97bu+KJc9ZljKJo0XPyFAAm5U5+MiugqjERHmHNFWaae/Zplw8Kn3AkP5jgTkaiTvRJpjGm12pg+UXv4oGEnI5ZCibdhzDZvjLxk5duVx2X2WO1MziJ3SuxgCmGbWcM2d5nwX3E0r34yUPXuGBfooU26ij34+n5u/Nn/P+LrNdC2gcg8l3jqgJm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 07:51:01PM +0800, Barry Song wrote:
> On Sat, Dec 26, 2026 at 7:27 PM Vernon Yang <vernon2gm@gmail.com> wrote:
> [...]
> >
> > If we also want to fix the pre-existing pollution the folio's memcg (on
> > a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
> > simply send the following fix, so that it will also be easy to backport
> > this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
> > aging series. Do we want this?
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index ca2b39ccb1f3..6a89fa7975ea 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4693,9 +4693,11 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
> >         lazy_mmu_mode_disable();
> >
> >         /* feedback from rmap walkers to page table walkers */
> > -       if (mm_state && suitable_to_scan(i, young))
> > +       if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
> > +           suitable_to_scan(i, young)) {
> >                 update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
> >                                     pvmw->pmd);
> > +       }
>
> I don't think this fixes the problem. We need an exact match
> (`task_memcg == memcg`), rather than a descendant check
> (`mem_cgroup_is_descendant(task_memcg, memcg)`).
>

OK, since we cannot simply use mm_match_cgroup() to fix this, I do not
recommend fixing this issue in v6.1~v7.5, because it is not a serious
issue (The folio's memcg will scan this PMD once during the next aging,
where young == 0, and then it will be automatically removed from the
filter in the next generation), and at the same time, when adding the
cross-memcg aging series, this part would also need to be removed.

So let's directly integrate this patch into the cross-memcg aging
series. Thanks!

--
Cheers,
Vernon

