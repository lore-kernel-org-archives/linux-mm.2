Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 887F0606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 03:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mh2cxPka
Received: by kanga.kvack.org (Postfix)
	id 9670B6B05B1; Wed, 30 Dec 2026 22:00:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 908D76B05B2; Wed, 30 Dec 2026 22:00:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 806F76B05B3; Wed, 30 Dec 2026 22:00:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5F7506B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 22:00:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CE68A1601FB
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:00:45 +0000 (UTC)
X-FDA: 85602775650.23.7A342D7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 37E7F14000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:00:44 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mh2cxPka;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798686044;
	b=mc6LDpjx2UkYqXSBbKau2n9oCLI+uxljDMrNn8LK+qE0R3AwhBBTfYbw1sqO1o6eih3sAe
	c4/Du6zVL3LZVFcj1DYmvnAsQj9LXGtGX9yTJVZti8LQqPHgVHW6hdsbRzoCPXddV8FOxL
	Ku0NkCy9jUt0krpmu9rPqxSPsJf9lvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798686044;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hFkF4NZRmJAxAhs7hiX5v0yXQEiXH/65RRy5KK3gKQA=;
	b=cVJyIWHGy0YgGbsj2y5R++Yv+Yq4M3m4sJVjXBXBD6NZ3LiGBdjWFEdZcILSkOPcD0EwbP
	iJtYJMGFxvGJT9uxxi5dY/5uTa0/ohGBsXLr+p+dTTn0fwb+2/DZjx4S/tSos96GXZ9bK8
	zJB3CpPMENXt1+fbLRbZlG+emJBc+rE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mh2cxPka;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A81E9600DC;
	Thu, 31 Dec 2026 03:00:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5F51F000DB;
	Thu, 31 Dec 2026 03:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686043;
	bh=hFkF4NZRmJAxAhs7hiX5v0yXQEiXH/65RRy5KK3gKQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mh2cxPkal/VE1AWVwf5CnC/Um336To3ckqnOz+OLNmoUkoF0aDretX1w9yNT9rTx7
	 3nvW2POYbBITqNXTIso/2jhNgNTbvDSmn6IlSsvuZnVbPOFdbe+fBxosBrUwyiVjus
	 akUw54z+Y2t6XYSUNC3v3paHiuT2U5fYYnG7av+3ji7/RaDTtHyNp2uMse0cyLfBnO
	 1Wc9go0wObTpORbCyPwnYzAtDKkkP+v2i7EUd2CZXvXsCuE5k2m5UI4SyNVkjuX/oQ
	 AUst7iKImUSIqoNaCBzGQs44WbVmS3B/B1+iwAyNSFID+5owzDzBTeAB/4ppsU0+I0
	 sMPns+D9/9hVw==
Message-ID: <sashiko-outbox-293511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Hassan" <victor@allwinnertech.com>, "Russell King" <linux@armlinux.org.uk>
Cc: "Will Deacon" <will@kernel.org>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Nick Piggin" <npiggin@gmail.com>, "Peter
 Zijlstra" <peterz@infradead.org>, linux-mm@kvack.org, allwinner-opensource-support <allwinner-opensource-support@allwinnertech.com>
In-Reply-To: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
References: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:00:42 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ne9k4oe4168usyzorjsm3rqjyaguoqkz
X-Rspamd-Queue-Id: 37E7F14000A
X-HE-Tag: 1798686044-35228
X-HE-Meta: U2FsdGVkX18Xr3Oax+gPT+AeBO20JdO/S/rIDtUSxhUopgMSHnO+GrNjl/9h7jqpdKjJDJz6UuGXG9LFHAfkSgeHVpslGcw/hL1y9HWHTZi4ZannZ187WyhYy4BkJ/6XB/mR8/WawosvI2rt5+tXdKmWiAAGw/jkBCWu/SEBWKMSuGWUPjZWSBaMjgzKOylZ6L9efGo2Srwei6d93jSHyxQk3BKcBtHfM8krpudtBLB1rT7Ab9IgK26CpsmFZQJyECH7C9p/waBqbPKZ8vvuDOHZXv0PtVA8jzjIsRrgt6ABbpbXTHxiwWVZ4pTkf1G+hDBi1ERhkogHh5m+24/9mRUX+hhp+2/TSnHZc+xtuStH0KGP3FAGL0/xMNZM73MK6POLm37fFVivyleIVKwUB5QX0ASXYsnuCzj1DFWxHqe53Vgn/zzhp9j72cKRdks4HnOoT1g+IbCT/T9T7xgldeHtpZ5dOiIk1FeHRuVLs1BfhICnM0WzXVYxqp6cWeCEY1XLJ/5pElHWBL5V3TN8AAXOCX8s/DqLhVgL7SXOAR6zxaPJiYY1h0P0xHpgqSjlTV2HGxRUXmi23rCZ5JR6tanS9VWyhb1rYJihRLKnpOEUoG/SmBMrAUttIB5vy+8AmkSehNikkQFN7WpNoisFqwj97d9Y8VOqz0tMZ53F7X+bRqzk2guwBbjSaSb5T1F2e+5HJ3O0jOZUDgvyTw2ZRegSg4/diqEGvcsWTslpcid0W3/iDcYKvpQj+M8k5XGIi4ztfyGOLpRRmFu1owDUkOVtqwVoSRAQjV67aNmF0sXVofZMnSnRE0A50K3p2IktVmD0SEdjVaQd075AMYVhNL8kd9z3MB6jc4wQV72Cz9Ef9FQlwQWt8iZFehQcyacAtrBpPYlUZclW+UMGKGQmmNove5SN91XgMsve7m5LEGm14a+dWH/yZqlrAw7krRFc7sV9G45M51JCSZOKJ5e
 ud+4E7YE
 juEPFYcSLtJhcNCEYXihp1Nwddp4UcHMg4kz56SkCcUw7LlDwGgmsR1di1F0IhX1hlBe1WGmmYb/a3vnQrAZ+g0OhhExQCOh8WqAQ0fos0jbUowoK2CF68LuqCQDjj792+vHLYUK+CtYPqiOxOcp2+XZfx28zDqnfS4xX79MciaTPfZWQAZPi0b86qQscrAOw7GEHd8mImhJzz9s9O4F2tQeDvBwtjQRmZO1nVBA9Rs5D2RqDijAa7NZHqijL7qUGomWyBC+yYEPK2clhuYfEJeMIftyEToh0yvW7l9sicowi6pl/oew3TfOBC0DxjVUXvOAYOWayrNGTNvdi3yunXr4/vHPdakZbBY8dgzQ8lAGycy8D0Lh/B9zCAwKsL2pHv395dcgJ31fIqMuzQzV+8+BAFUiDvFXJqFtAYTI27meNoZWvuQZm4EA+wcuybIFhAdk8iOD+NCsphkjAY9u1CocQME1gG1Ij4z7Hphf9hE9JvlaDFHPaJIX4O4enueIwwtgIvRg5jo+4F30OCShq6UnNiSHSq3Y5ohAAYpZzFsu5lXC/hL2u/KPukRMQnxK+zVuTKyHk7o0R9AwysM+RxV6eczmctzZaARZitu5fmengrJ1ZY7NRtQiN0aWmoTm2m22VVnVfTYT37XuQr8e+EJShDsBGO2eX/SnGQYPJWRNqDMB37g8Q0WxEfMsd5FTzjk8GUPzu6JwfeQ7QrKzAVPfCQUVE1scW8aXA5+6fSE57vEa+EfA3Uuph7QXzpD0XvgCR7n72/bfjp2PlazC0uh8w8Xiwe/u2KbNG1EbqcCBs9V65vBxqbXklXMO7fWWY8tg8A0PduCSXtv72nIzyn28CAd9LV7QiyrIQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: tlb: missing Fixes trailer for commit b78180b97dcf
--

commit ef0fca89685daa20e48bae4d13d9619f0ea98e5e
Author: Victor Hassan <victor@allwinnertech.com>

> ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
>
> With CONFIG_ARM_LPAE=3Dn, arch/arm uses the classic 2-level page tables:
> the PMD level is folded into the PGD (pgtable-2level.h defines
> __PAGETABLE_PMD_FOLDED), so there is no PMD page to free.
>
> free_pmd_range() still calls pmd_free_tlb() once for every fully
> covered 2 MiB range.  ARM defines its own pmd accessors and so cannot
> include asm-generic/pgtable-nopmd.h, whose pmd_free_tlb() is a no-op;
> instead the call resolves to the generic macro.  That macro marks a
> cleared PUD, sets tlb->freed_tables, and calls __pmd_free_tlb(), which
> is an empty function without LPAE.  As a result,
> tlb_flush_mmu_tlbonly() does not take its early return and tlb_flush()
> calls flush_tlb_range() across a range extended by every covered block,
> although no page table page was freed or cleared.  On ARMv7 this calls
> v7wbi_flush_user_tlb_range(), which issues one TLBIMVA per 4 KiB page.
>
> This was measured on an ARMv7 system (Cortex-A55 in 32-bit mode) running
> Linux 5.15 with CONFIG_ARM_LPAE=3Dn, using a populate=3D0 mmap()/munmap()
> microbenchmark: a 16 MiB anonymous mapping takes 79.6 us before the fix
> and 3.5-4.4 us after, while a 32 MiB mapping takes 162 us before and
> 5.6 us after.  A 1 MiB mapping, which covers no complete 2 MiB range,
> measures 4.8 us and is not affected.
>
> The affected code path is unchanged in v7.4-rc7, on which this patch is
> based: free_pmd_range() still calls pmd_free_tlb(), the generic macro
> still sets freed_tables and extends the invalidation range, and ARMv7
> still issues one TLBIMVA per page.
>
> Make pmd_free_tlb() a no-op when !CONFIG_ARM_LPAE, matching
> asm-generic/pgtable-nopmd.h.  The real page table freeing path still
> uses pte_free_tlb(), and the LPAE path is unchanged.
>
> Signed-off-by: Victor Hassan <victor@allwinnertech.com>

[Severity: Low]
This fixes a regression introduced when ARM was converted to the generic
mmu_gather implementation and dropped its own pmd_free_tlb() definition,
leaving non-LPAE builds using the generic macro.  Should this include:

  Fixes: b78180b97dcf ("arm/tlb: Convert to generic mmu_gather")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/9ce3a23c-6481-2b4b-=
afca-8502607ef1ea@allwinnertech.com?part=3D1

