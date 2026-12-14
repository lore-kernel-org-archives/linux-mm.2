Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C928A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVRlLcVa
Received: by kanga.kvack.org (Postfix)
	id F2D246B05B7; Mon, 14 Dec 2026 04:06:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB6526B05B8; Mon, 14 Dec 2026 04:06:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA61B6B05B9; Mon, 14 Dec 2026 04:06:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B2DCC6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:06:07 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4181340308
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:06:07 +0000 (UTC)
X-FDA: 85542006774.16.7C69864
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	by imf23.hostedemail.com (Postfix) with ESMTP id 64574140010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:06:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nVRlLcVa;
	spf=pass (imf23.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.48 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797239165;
	b=i/uRyH7VPH9YptptBi0tq7jO1PHUF3yGiz2fLNi7O2IysE6uO/hwD5WS+wdfAcKDHYsL3u
	g/MD5kuYHwNqo3R1KgBMNVS9dCZx28bFYlMjRepnI36cS17Y3AMSCHvMVEgiK8iltNGK1/
	yuPQ9Hugy+6/1MEEfW86H0nIrvUNs0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797239165;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3kuRewjSYYwqur7wEQiOjlhZn44LUm+zMz3WOmkrcPI=;
	b=J841BdHSpfPkhaO9wprt1SDPay81XjRG4327GOpdP97ppcJVms268+TgXh8zs4oKBtpxld
	GrktwRAaURSH3alB52jhwmsBADdVnOBoWTexCL5J3qoNAiZf92U9HEiWabhHuF/bJ/u2zX
	QX/F2nAV6nNZnyhOA4vSI5ZVphYuDI4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nVRlLcVa;
	spf=pass (imf23.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.48 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3796783a12.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239164; x=1797843964; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3kuRewjSYYwqur7wEQiOjlhZn44LUm+zMz3WOmkrcPI=;
        b=nVRlLcVa1l8RMjXjz1mHnaagAnLuG1sGqMY4q26vKar0dA0px7cXylIWly9Mlaqcae
         gBLZxtj66rb0BePv+XJ4o+VfWU6ndYsC6/FcXBfRTxA5ZVrkAAAAbUUO/KCQ/Es4akZa
         y7DEATTyjqoMwgTicjr6rPVl6U1b5DM82oVGr4iU0EPib8ef2auaLLYBxUhc02wBGgnH
         /cVFTa/nEb4t51nY6YUTiem0hWUbARD+WQ5EKYuty8iETd5jIKluuwus5/86QAYWghLI
         t0bjcwul+FsGdCCQhdnFEsAFADiffCk57kJ59K135v6kfNn3Q7bm1ooP7D+kf+xKdwqp
         K1mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239164; x=1797843964;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kuRewjSYYwqur7wEQiOjlhZn44LUm+zMz3WOmkrcPI=;
        b=HylzYdfreHWoVexwUfajXMtTwGacUdLHErdL+1dCRQo28TAOMTk5l5bleOyP970nZl
         /SpjiHfeEJD5YMfVytO50r6pAe87tVpY02oxRLVe0/lV8ko32Avwn4qOOkxYRhYynCcd
         zgu45j0oCoyR0FG+x2chICxKHAcXcvE5+nkrR862ONZPydbbzKpYB7ueWRVvCCZO2PTw
         inQbbqN3wft6JT148shQXlQ7j73Ffr27NG0QqhDLYuECukKOwm5yzRpcQZyLkO64oMQ0
         k/7P5EX3W8TJIxLg1YvD3CCw9L89W6FfFgX6O5/Njc625VSfu4xPsryehpdV8bOgNkc7
         zlfg==
X-Forwarded-Encrypted: i=1; AL+hErGcAMaQ5NUMPMDiFD4Vhdgzjso5xKW9B4eLQpxluPMvNPrdBFfiPDpV/SoVI/E55X2/a8HhR4SCuQ==@kvack.org
X-Gm-Message-State: AB4q+uF9mHtM5/swEDbCW1ikAw//76xTImlguudQQfq48lDKirN1x3aM
	/niT5od4hGfNDMAYXVVPAMI7rfK+p1TLfs98XcV6X/6PIfhdaep1qdmd
X-Gm-Gg: AZFdTZfyDAYzQtIQLtY99jeRol2j3XlipFH+RxLn+AiVAFlbOeSiqLj7a724dDFTBCX
	rFvOBVZpQKN2qKJICRKITday6VvZHXAyb+rDCAqj/qr/6fyPcGYZ+EVZUf05KGg4cCt8rVwDIyZ
	L6VEk5Z0LreQng1ZKRfG0/Tx1zWgxOTasmXpOUejOwk4VEPVwyyR2lV+rKw/cnOrRieBWCEMA3r
	CBKrXOiJyX5LZR4j2fdY6131FPfIzdb5K6YGMOo3PYlE+lCE/whbd1XAcS77u0bCpHPtl7mcbZO
	PCBhxDJK3WXLtqovwaVi+eJnLwbjygljcyn3cQMnpLzWP0RbG3+QoRYR0KI+KrsoQR2xiIM96rD
	do0+Qw4b6Ly0xB7AOSg6nPnb3wH9lqGhxEl5JF+qb3nKx8RZn4Ss+E79482SL1i4HkWjaO8zQgo
	BRlOOtHWSWFrh6JhBUsd2jyKUeD4HovLE6xc40y9KWRloecWosYvjXsBIafR98NHJ2WwPyVo/sZ
	iNCBJLo/+sdVD++3h/DX/eBzxsie9vL7xVp3FEMg4WEm3d/taAslahxWTGP7rAB6Tz2tg==
X-Received: by 2002:a05:6402:2753:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6c36bea92f2mr2952728a12.15.1797239163670;
        Mon, 14 Dec 2026 01:06:03 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1924237a12.1.2026.12.14.01.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:06:03 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 14 Dec 2026 10:06:01 +0100
To: sashiko-reviews@lists.linux.dev
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax-xeXV4iji5BvIJ@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <sashiko-outbox-267152@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-267152@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 64574140010
X-Stat-Signature: 3xt4x3jiuyncsan5fqp7kmk9z7c46mfd
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797239165-394266
X-HE-Meta: U2FsdGVkX1/4vJ+R6UkNO33VU0/uPjyvB+LqcvuDy5jwS2BVkkx0ZMaYHQgDSC2nTXLlYvJTjLYBh0HofQQsHULJjHHmMgKXpyWIHSGzbuHNdcDFESXTDKqb/QirrusDswx+gmBqhQKhxh1UO/3i6n3W7Sv7nSSkAKCCpzl+mSjSNkFYCSg7/3tvAnSf4quxEvczUbuNcphol4j/Pj+LTyOzK3OKG5cUP/H//PJNB9WoLOVh5sZ02tEcyOsg23dwmmazHlT4ST+FP+AI6on1c5p+R57ZpF0DUhL8CdLVUWGL8LUA/RW3xWZn9pTTlmjo8fCUXvs0/Kf+NUcyRouWjGEdE5AoNUGGZfmZ3XR8Nwgxb20Y0Gdp6Gw+sPvK5f6e68pqNWhYzLKgpdyldhsY3mLfaF509JIXWdGGJ/JTuT3lsLyG20ieGdc0Z4/e1+d3VoJZEtlZf099OzgDeXlXxH4/CC5tY4Ef7RCaK/hSTOsQoBSK6PaFM9uyh+DaH9LNBZhTcQhYUnim+BPxCyTGHlap/YF52ahRZS4lXJT896hGTC8zYz5CuPa+UmPYB9DBOhppfKGorFM/6MIcJ0mz1RgVtXI4v1MH80FI2sSQv1/vYdQk1L/8Bc14yYJDbfaOXVQk/HGefOhOcHkTEcV1LA7skY2TsFLGeCUKGcmZvzlnRKKgmcBa38mi/mOBoeYLzpb9BRESA+nFL0RdmLGyq9JXMdaOeOb/XLX/f8pjFnoHLr4zgwmHmn+hQxCJdx6iUTEj7hAk/ffSB+P6SmU41vQoz4GB5x353a7qknDT0jSPZrRON0zUg9N0YSc/pRPUCbQ96WbUvqn/PZkoHz8z12a7Ye34EIkFKqVu5cg6cB6Pc9HD2O9kE/P9UCE7Fwo5SnnjwFvzMvp4X8oUYcqgv3M4P02pkLDcatISzknh7oFr5kRpN373pXXv9sHLUMJsH1xHTpWbI6/YnSJCnQq
 IlUhTx9u
 Npz9fTrg4G7kXs19Gjn+6sjcibSdFUuhZWyRmmN5RczZEWWUpy1chg5Qb+dDtajgK17DOgovyFQ4FmX/NgomjB7fdIvDoHobuuDbZ7Q1l7vaO+Oy4RRsGF8FaF40QEHSzA3g26v9+oxK/5oOzC60IdzzUJs0NufGNY2N6ar7qOdX3CP+W3w+DSTP/RyzU71B+tbD3KRTgo55zzr6L/HGikD13VwWSpdfCpkF49r6J/mEFHSI4Kk22CljXBkuhCj1iGp+2pHi2sqWIC+2XGSQhHMa/iLGLl3q8HLAKbvS+hi3zBZdqaYVpLvRsuPtmamX39I5X3lRAFv5aQUpIQW1FhVUMUZZC5nITl/6NnSAp6vsFnHWR6hG3WyakN7ng5yChs2+l2Xp0puyTwtn8t9sXehbNoGiHw8MaLrOZBrDljn2fntlZ2ViIQ2bKs5bBpXapqJ2NxBlpBaJNI5JSrs2C1tFgeAaSAD8niQbnCP0XYOikJ2wkkDxGgck3g4vndeiUkUnS7lVOScpda6u9M3KJQH4wuuZDRv4Ttanuj3baP8tEAX7yXkGWthqz//ZnPtCV2zG8c4JNaclIJUui8yUk3yQA7VwpeI5vWHhGmtmlNf66QpkkWX6vxdSm4RY6EyRiQhMQF+JA/wDF6uGZEkiGk8pSl+/WQvJ0Jgd4hZgDtyFpU7BSGlvgwIX5IYzZLDNdS5wxp2Vgq7JRcy96bwVJjytBS44V0qaEyt/zVMU4O6ovtJB4NvmUcjlVDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:55:24PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: unconditional vunmap_range() on __GFP_NOFAIL retry causes
>   TLB IPI storms
> --
> 
> commit b9d1603083b337bbcc7556648ddc86e8b6a6847c
> Author: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
> 
> This commit adds a vunmap_range() call in __vmalloc_area_node() before
> retrying __vmap_pages_range() on __GFP_NOFAIL allocations so partially
> installed PTEs are cleared before the next attempt.
> 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index ad519419664b4..03ebac479ce77 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
> >  	do {
> >  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
> >  				page_shift, nested_gfp);
> > -		if (nofail && (ret < 0))
> > +		if (nofail && (ret < 0)) {
> > +			/* Remove PTEs before next repeat. */
> > +			vunmap_range(addr, addr + size);
> >  			schedule_timeout_uninterruptible(1);
> > +		}
> >  	} while (nofail && (ret < 0));
> 
> [Severity: Medium]
> Can this unconditional vunmap_range() on every 1-jiffy retry cause TLB
> shootdown IPI storms under memory pressure?
> 
> For GFP_NOFS | __GFP_NOFAIL or GFP_NOIO | __GFP_NOFAIL callers, page-table
> allocations in __vmap_pages_range() can repeatedly return -ENOMEM while
> reclaim is in progress, even before any PTE is installed.  vunmap_range()
> still walks the full range and calls flush_tlb_kernel_range().
> 
> On x86 without INVLPGB, flush_tlb_kernel_range() sends a synchronous IPI to
> all CPUs (escalating to kernel_tlb_flush_all() above 132 KiB) up to HZ times
> per second per retrying task.  When mapping fails partway through a large
> allocation, clearing all installed PTEs also forces every retry to redo them.
> 
> Tracking mapping progress to resume from the failed address, or skipping
> vunmap_range() when nothing was mapped and unmapping only the mapped prefix,
> would avoid these TLB shootdowns and repeated rework.
> 
This is the plan. As of now it has to be fixed first.

--
Uladzislau Rezki

