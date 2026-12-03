Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6090606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQEiP1N2
Received: by kanga.kvack.org (Postfix)
	id A52876B05B1; Wed,  2 Dec 2026 21:36:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A03F16B05B2; Wed,  2 Dec 2026 21:36:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F1AC6B05B4; Wed,  2 Dec 2026 21:36:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 60FAF6B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:36:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DB23D1C3D89
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:36:20 +0000 (UTC)
X-FDA: 85501107720.24.C340A5B
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf03.hostedemail.com (Postfix) with ESMTP id F092820011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:36:18 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cQEiP1N2;
	spf=pass (imf03.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796265379;
	b=GRxOTabwElebjP6QSnOMECdv7+BqdmcCM3zYYFukzj8MXtp7B/0OaZgWjgejliWg/bIpeG
	BoKGVWygNoH5PWOnz0MbxUxwQdTGh7SJWUiEc6qMX850HMFj9Vq0XnN0R1FT4Jq9ZTSUMC
	+PBLFGe0tGYF5RhDuQHIyq4N0TO5sAk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796265379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
	b=KIhGKx/fQ1I/JwDLuWalCG9vgG7URKhtW7k19Tbq+5enb95Fv9KB4eE0wuBXGRKZIQFVyI
	FcddnrYL+EFSBViycuo1lADP/xU1l0TYL+qI2EGv3o5z18GkpbMOs1nQDi8T2yp4414Mik
	EGD7HwZFVmmNzEyVoGtT4hgYynREov0=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cQEiP1N2;
	spf=pass (imf03.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso12067908f8f.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:36:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265377; cv=none;
        d=google.com; s=arc-20260327;
        b=asmJKn13HBsqZ3e6+5AyZdwjoL5GLO5V3eFXsW0Kz8u1Lg/JADPm0pQTRiuedsAlGd
         dR5suKMCNIAYBbuNkhY08+u/W3lMhEhpRrTqk1RoiJT8rKdT012mO94mzOfZ8ChvLHF6
         0E7QFnHeNgp2Ms5a5RDPsWatNb8lYw0TDIxDHq8O9TuWdzEjmZkIjSBcXyE98PmD/q6P
         98UcamIFvdrBGmGowG9kWyZ3YutK8OFUDVbfY7zRPPlyEZGjhPhrhvU5RWevdPHlWr0r
         sAtiXkjBuwuYLDVNFlV6JT+pCT0EC9EI1xiky+wSrdsKZ2hEHsEYpk6NI2heZ1KtlQOk
         RhrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        fh=1vRkp6I9VS2GWi9/PEk8AfMZyS/5r/iwRfHpQ88GF28=;
        b=YE7KpVrgrOIYd/V3s8Wf0BQqskhVJtTtTIaWZy56Wj7/cURP5GskL+nq5LxaS52uOl
         BiDAsY5MwHelGMyLPa14/z805ovVdBOM+hRTbI5cHO997mlBUsXJgcdteLxk19xGjhZi
         Naor89qqkdW+b7TFk0X1XwVaIG2V5ZTCrMp672RQ0a0lORmLZQvy+/wYhGFi9ZR4+xuJ
         ptIP1iKizTStwPMeHA2PG0FTs5MVbWRF6Wl8kufYvnPxQIMrzYSaS7s+kV6oo/M5iBus
         cyXkDR4NxNVAIy+j1U3JAx8ammZ+Rv1YrKuqifMGFb0UrarV2gghPgi0JzQ+OYRtyKyT
         iwZQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265377; x=1796870177; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        b=cQEiP1N2iospegpFnQZHQMSoD28DqHHtbxsM/kGaLfA5kmR9U2OjgY5XRVq1HxD63K
         54vJ1PmdPZCbVnH7//NPsDbC+DqUoHclVOGtzMKMWBXSGD9iukz9DBI/q21gRM4JVtBr
         vkruHPiEy3PCQWNb9xg8OMXu4akFQh8fp1vLj4j5NB1tf4BsK642NXzfuS3+byapcM1d
         0J9RPUvd8abyyqVGDt7PT0/hwP6qJCsK5y5ptgnWV8eqJe+Ybt4AQrPmHhWyzu0g14hS
         131Q66Z8UlEx1Jz0SW66/oNKd8AKVPHV0lEJQDcFGiXF1We9pJsjoqPVmKHV3GkK3xZe
         B56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265377; x=1796870177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        b=jrr0nDhVGPLDBRozs5wV29AxXXGAkj1dmvqgvDlgQMVK95bXm0WnytzVyQDcBBm+RL
         uxEo09/h6kyKTl39Tj4SYuYoxfSKWtT4ar6t+NHIEAbiMATs3KcPmpvZ1q+yz/7RQt3U
         qTjAHy+Y5DUy4UW6UIBTcV994e47IAwVkNHrZmxeGFnKN4JdRfcXJ27OH77n5quHH+Gi
         a0xzBpl3oTwE8xmmTQGJL2ZCsjiYlxQLxeZPzxZDHtxoutm0vHKmu/Q2JkRbw1Msz9Bu
         AV1XWtsKw8munPiwzOWi/aOxS/Hd0RSsmuz6vdW5Dh34XhxSdbCofwzVCrUwogKBmI+0
         w3lw==
X-Forwarded-Encrypted: i=1; AL+hErFrEGBjyxCXsyQXi3gZlzij/gF3I63h04Fd2kSSfC+Up2Ymf5yClu02jNw8Zkkk7eHSVk/22LRqAg==@kvack.org
X-Gm-Message-State: APuU4Z840xXfXxEhW27w+M6TW4BJmuJTPZIeLIiAIFuWdBqU9OQF3q+c
	RJPB0cTdFkMzIbMluXTq5hvYUzZy2DJxpBy1IEz/DzAm/CfGxCz6hXrmVspZYkHODCs3SX6NCBm
	0WUq3HsKXRiVPl2oaFh2wUTps0lBtpCs=
X-Gm-Gg: AZFdTZf6Nf9qMyolav6Mt8dgK7NipF1qgj9o4DsraSeU1atGH2ZcUhlglXaTf6aAmR2
	nCBI5ajLaxvpbb1APYg1PCszWJuLQV29PBfGwNDbTk9+nBlvvRd+BegcQo6Bm6tgssSjFWztDva
	x485VmCFp4h3fMRvkupYNANIdEcXO36EfMqPXD9StZl/oC51ST87qSzCIsZjVow+5h/C7Kz0iAN
	bq5B3Md8pdgYS7DYgebmS/sZB0NEwzr4WJayzQi3WKzfEGpEJSsw3NZ5/e2XZobu6fdJ2OTTaLC
	YTfJL1RGAe74ZTMbN/Q1aHnPaGqkfNnw3tdxKvg0zP1p5pmsQMXtQZH56C2QezQ8GMwDXRq7kFE
	sldMgbai/RigaPR2xrisG5SEdjmmqaLb3vCgOFA==
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr809276495e9.24.1796265377288; Wed, 02 Dec 2026
 18:36:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com> <634c3d35-857c-455a-b0aa-3bc14239dff2@arm.com>
In-Reply-To: <634c3d35-857c-455a-b0aa-3bc14239dff2@arm.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Thu, 3 Dec 2026 10:36:05 +0800
X-Gm-Features: Aa3M54pQ78yAGzdVb4jAp9qvV1dhLdy_0rWQsmzjlJczaoUr72JbVBBYZGaoaLE
Message-ID: <CAHKocdH1ff59HfGs++agfd9hY-qzE+YAGiMRhAvVYuhwxo+sTA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/vmalloc: Reduce memory usage and speed up huge vmalloc
To: Dev Jain <dev.jain@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org, 
	Barry Song <baohua@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wen Jiang <jiangwen6@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: qash9ansctoc6fo6akjofwytscycmo5f
X-Rspamd-Queue-Id: F092820011
X-HE-Tag: 1796265378-715436
X-HE-Meta: U2FsdGVkX18ZHqYrMTH5+C6Z5y+tk1YaVIWp/K9aQUW3Q1LLnfwlkCJOi3DMVfYkwv8uuIjKXWF+nEGCcBgltI3cMFx5HAk7QUwTTnfK8RAR0HyMRRGjUkqBbv7U/C4G82pwk9e+xS2Vg6ks7qEZWtINRjex+QpJ07ixy0EhmtZaG5+lfAl5a04vJcNnwMQsZ9HuiiYs1oOxR1nFOrUw8OFPwMI2lRwx4FyhPJGCVGH46M7voDY8Q0Jo+DR5TqoEEcBmhnQb3I2tMpsW7OwhiqNGw2lJEq5nW9uD0lDoJsQJXtpFvDEkyVlHLCDfhmgDG8a16mdyjeCwsQrAqN2mya27/qKaG/msT7YZYOzI8pPR0THHEgUI4GXz0k/mHcqHozcNz06atA/qNCbr0Kl50LSX45bL5M3gV6Cs2VrSnDGluEz174aorU4pWqK1g5SbbfejYgf0bQz1e+WL63sHHShE8E3Na35IrNLxIfoLlwcN+LD+42Ka8rds+QI7TL9P/RcSTSF8zKJjJ7Ymu0GN5ZDhgRb9cSXHbGTa+5jYd51pMso8OeZbEvyc+G4sKJh5r/4JseHOf1Q/SK8AWP0P37HM8U+EkG9C3QoGU5BNcVZqENV3tsvXvv7OIgE6tyjwTT5AMDLCWfF1N1k90Iahi9akT4yXSRbDirBfZe5DihNkbe+MkGm9yc8RGG+ui2ylOACOtRRbhevzdGVn8JNGU7VlxirEv+i1o7SEtlpCECrs6U1ej9O+c4spiB8Dhy6jpO6vHnrGN1VE+X7glyqfqQ9wgB9IeOI7NCYaK8vu4jZeQxjxu2gap3iat8UDBMZdZyXthZ8ppDPSqty3emHpChAMSfnrE49e4Vv54eGdlPbP490TUCprFk0DPJTimVZSuV10Ltdk0rXBzIF7zSkGMJDLPSIs/rt8gmzb/8DHOgBrN4P8J7hUHtucdtitdzUGl+0H1JRtUAaJUhUgY2D
 hJsrwSks
 NCnRlysFL6a/0D9I2YtdJhEyLSCT+lbvvRCj2okT1UHcj0KYH4gnAJkXtlxHUQKG9vc8g+DQ5oJD798+wq3YJ82IXJch18H9pnGQk6PZ/S0+KvXPHExqmSsZBuEqOscE1M3kS7yaz5jRZm+33bFpXyNRZtPf2kQcFVHv3E8IqY7AanBrIKPhEuNktdnQrPn3QE1KWxKaLjDym7gN4I4QSoU4kNDQsysWHJXhNZJE47M7WWXeS9piTdRr10d7XFJ+yOYToERYicmjUc/fYSnS7HTMqlhfUDWWn+nEb2M/vpGMRPYIFuqlnMPW15s4vgjkZWeP66sgSutQH8Wb7nFPi3JLYF6AHSbES0M8sSlhaBykNxCj7gZM7WMzWmKJwW873cjbes7t6UaGyZfvRMf+Kg+RVZM3nNNopMT6FxjURdQVohryq68jD66cu62S8gDVW5MKmRAQpTPS0gTrM/iTAynOkTJere9BGAKiyH3a1lJiyN0MVNpeaYmvkyxnxKtZCPogEq2BT35xBa1VeEOLM7WyaXQCdndP5wzGr5JV5quP62koQ2MdBycu34Mg8xUsljVRZyJH4Awk5bTcLzjLbnSrD4fTqsWCScypMJWyH0r/F/W79Un67uAXDpQs3mjWM2tQvXexTSaqBqAOE3wx8kSyAqhg6aEtR6t+kRgIu2FQ94yHdDgf/Ra4uQFimiEwInhcPjkiIJS4gvOSt0GL9mpjBdA9ddAY4DWzYK+fWg/gHMCBtxMkqjl8diFTAydPOS5ScwQ7a0A4vR3nbT+RXyUSAo1mDgTH6jAn2Cuk8yDr7RoE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 20:10, Dev Jain <dev.jain@arm.com> wrote:
>
>
>
> On 02/12/26 2:42 pm, Wen Jiang wrote:
> > From: Wen Jiang <jiangwen6@xiaomi.com>
> >
> > Huge vmalloc (VM_ALLOW_HUGE_VMAP, used by kvmalloc() and vmalloc_huge())
> > has two problems:
> >
> > 1. The size is rounded up to the mapping size. On arm64 a 2.1MB
> >    kvmalloc() backs 4MB, and an 8.1MB one backs 10MB. Besides the wasted
> >    memory, every extra page has to be zeroed on allocation (with
> >    init_on_alloc or __GFP_ZERO) and freed again by vfree(), so
> >    allocation and vfree() are also slower.
> >
> > 2. If a huge page allocation fails halfway, e.g. the first 2MB block
> >    succeeds but the second does not, everything obtained so far is
> >    freed and the whole area is allocated again with base pages. The
> >    time spent on the first block is wasted, and smaller block sizes
> >    such as arm64 CONT_PTE are never tried.
> >
> > This series allocates and maps an area level by level, e.g.
> > PMD -> CONT_PTE -> PAGE on arm64, keeping what was already obtained,
> > and stops rounding the size up, so an area can mix block sizes:
> >
> >   2.1MB area on arm64 (not to scale):
> >
> >   baseline, 2MB blocks available: 4MB used, 2 TLB entries
> >   +--------------------------+--------------------------+
> >   |         2MB PMD          |  2MB PMD, 1.9MB unused   |
> >   +--------------------------+--------------------------+
> >
> >   baseline, 2MB blocks not available: 537 TLB entries
> >   +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
> >   | | | | | | | | | | | | | | | | | | | | | | | | | | |
> >   +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
> >                     537 x 4KB PTE
> >
> >   this series: 2.1MB used, 11 TLB entries
> >   +--------------------------+------+-+-+-+-+-+-+-+-+-+
> >   |         2MB PMD          | 64KB | | | | | | | | | |
> >   +--------------------------+------+-+-+-+-+-+-+-+-+-+
> >                               CONT_PTE  9 x 4KB PTE
> >
> > Patch 1 extracts the mapping into vmalloc_area_map_range(), so that
> > an area can be mapped in several runs.
> >
> > Patch 2 adds an internal VM_HAS_HUGE_VMAP flag. A mixed area has a
> > page_order of 0, so vrealloc() and is_vm_area_hugepages() use the flag
> > to tell whether the area has any block mappings.
> >
> > Patch 3 falls back level by level. Each level takes as many whole
> > blocks as fit the remainder, and since the level only goes down, every
> > run stays aligned for its shift. It builds on the vmalloc batched
> > mapping series [1].
> >
> > Patch 4 stops rounding the size up, except for VM_REQUIRE_HUGE_VMAP.
>
> Just for your note, I had tried this, but with a different motivation:
>
> https://lore.kernel.org/all/20251112110807.69958-2-dev.jain@arm.com/
>

Thanks for your pointer, I wasn't aware of it. I'll add a link to your
patch in the next version.

> Now that you are doing this, and with some vmalloc-vfree optimizations
> done in the past months, we may actually revisit "vmalloc-huge by default".
>

That would be good. When an order-9 allocation fails, this series keeps
the PMD and CONT_PTE mappings it already got, and the size is no longer
rounded up, so enabling it by default should be less risky than before.

Thanks,
Wen

