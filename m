Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95D42606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwen2Dd/
Received: by kanga.kvack.org (Postfix)
	id 704616B05B8; Tue,  8 Dec 2026 21:52:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68DA96B05B9; Tue,  8 Dec 2026 21:52:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A4116B05BA; Tue,  8 Dec 2026 21:52:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 365A86B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:52:27 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A855316029D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:25 +0000 (UTC)
X-FDA: 85522921050.19.0D7CFC1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 003AF1A000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:23 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gwen2Dd/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784744;
	b=GMdAhgn3zpcaYTmZ0hqqNAt/BMd3KNowqyfux1McqwHbnzvg9szzC0jsgRQZiZlDyyGoUU
	lGzdUu0WnrPvfZ0FHV6Esf21hub/ZG5gLwefm9os+cqPEKi0C43yvjUZ75cHB8peljB9vl
	1Wcqml1UXQQS40eM5krapI6FIuxFfrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784744;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9f8fHPfTof/ovUTziUUVrCAqgeWdWo/jQ1MWVFsgQY8=;
	b=MNWU65PIBK0gjj7fuys/UGc5i0OV2wAoApTauHlNibhHfsi9kT9f7Y5wanUKUrk/yzHZhW
	MthqWdrne5UqLm2wYhce94EY3P6XvHnLUbac6G16aM6jTHmbav6vvo8o3S0EyGaH27D8O1
	I9OlWJJt1mtf9xxCaEmP8BeoOE/gy0I=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gwen2Dd/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E4F540DDB;
	Wed,  9 Dec 2026 02:52:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E1D1F00936;
	Wed,  9 Dec 2026 02:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784743;
	bh=9f8fHPfTof/ovUTziUUVrCAqgeWdWo/jQ1MWVFsgQY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwen2Dd/2DrFaRU8MM5D+yuiH1zBz467DOntFBzdzZleR5Iz+jOayH98oWNWBpN1v
	 PzTfLCPArKygcFgirwzh3B4patkMK/qMMEs5+EmlKF9OKXrFIw9EDhMWQHraC8TyDB
	 gvqE5qhcbX4yzKEu5U69Ex/JabM4tPL43ank4RRlH2hliU2xdbfvtudjo/yT65zu5I
	 q/eTHeUA6Wb7KbqTa7Tl/oKYmRzCizMhrA0NtBsmtFjf2Svxtja4TUNUMdOz4i3+7Z
	 Aqlrr5sex11AcX0SHOMw2tj0YcE5KVHiss+4hPxkl0d1/tICNOzytgHr7uifq8dPW1
	 9vX11z8TvkHiQ==
Message-ID: <sashiko-outbox-257921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when
 building vmcore ELF header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-9-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-9-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:21 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 003AF1A000D
X-Stat-Signature: iexe36ya9tcwoy843nups74ubab3brh5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796784743-656427
X-HE-Meta: U2FsdGVkX1/Aq711viNltHv8bVs+ZM0pmlwc96/KLkXdw+Fb9nrRvZbThAgF4p/2prDF5pNmJw/tlzUQILD/A0Ao0IX9SNs+wFZ6SBEvOU74d3E/CHKc8wpSif180kh0Y6EKXmrN39sRw8tYz1B0Qv3momRYkWIW21jMG1e+YDhdrePnGQ+Yidwriieunj/ElESnhaNlayLMSKdWWQZr8tfnXErnrpCQs+JBPD7qM4hkj683fQOiBs3143xVQYWA0wYZBW92CAB72PV45AhK8sKTlS4vywTJ91OHsV+H6DusTeRqEkP2A+HM3OPJRGet0dlbEVxxTq7nr34VUSUs11w2tex93PEbJUKDLMQmwp5UnYMohGD2cuAG9LF/sSgujY4//1cqRo8SjonxX0fike9GfWwxU7zlupnw3/F2Fn08DtgpIj2GNdfHJV5WZ99fvHoGtPyYVF+B9mg1M6ZAjH78JP3AmvjoTFVo8Kd0shz/Nqt29mqhABEM4uvVUvy86bR3xIAO02qHgAEDcqvJ7yYbsJpI6qobBKBeqts4BbTxfPXb5uiMZOFhmZFTfqiEclDUMYgTuj4KVhL2YMrD8tg7vulBsypEg73RJRtTySdSmB59KBmdFblqjYqPuSYpIf1OA1vNCT9XPMetUm3KCGOhu3gCC3xuxcw0BMs0tFU0e2m8U3+hmZKmuXLyGgdFiAbg3SEyfuWHyyXVSqArJbGbiayaM1iorFXQ4lfWIFZKoOaSN4CppH+C9abPRz74wIy95UG4dDbN0aiKYWNzIYlfGuv/Lw7qU/f5mno7N/qJpge1rrwqmihealxihLlTE4FHmmAbEQdrdh9+8YXqhEQTdPSgTOh3u2lxAJFaGhAriDplklez2vGmTFNSEp/FispPCUtYUIYLo94mZHh6HwMgCYYVcG/Sm8eLUojUH33mKi48AfOPJTPR++x0SKaDdYipOWlGiN+A3u3VMUe
 rlix8N9H
 cTXZXxSwZuWZpoIaqxjEsLiVtF7jR/fJTVZDpaKgWLsIUPN2mUNDpj+ds02DQBz/m+s6pXatwPJbXmBuD7T4ISWoj9BX7jkBtUXeGfDoX0FHWq/9cH87eGNhOc0epKC6+KC8m7ZY0afilhEZAT6AydZnISCtRL/w+7mH0TRwC7nVCn7FANw8uiVeyqLMCtf/F7A8LBE6YHdDUvgrgsIlwrI+tdewJ2ZX+827Kko/oM3HCKMyoT93N/TEfd5u1Xrt00GJX4FvAlM/gGnOsDmDF6p18Z5S/H/1Uc32ak5bVXTdlPVmIh6mpnCwdsVqTfvU9JE3nToKqLAHEc3tkWxZk1yCqJ9eLR5uYHyzNuW+VMX5g5ROwqZ/b5WFWiJ79Ev6f/6vhVUSxt7n+lw8y0YPMU/wrhqZ9zqVp24Y1bal7sjvXib9WJbvid2ThH2Avyjl1smVY5BMD1RRAeBVkgvJP2YesXp3suJB0rXrCi5dVSqBQ0jYtyIOTrM3BbqFhh7uj6DF+cZj4zQRk3EYLJfDRof/9ST9YeFXQy3Cly+jVyK+Ui+b1nFT8je8+CLDNxCJn+lD6KsfCUXG4wvrAKjGimyGVHTS7A3cun+AsjJJpeJxQhgw7EeB7pCh2M3i9+V3wJT0BbJjnFLtpTe/sYzn+Lz2Yxp6EZXroZkn6M8RnPzhwzCmGkzISLBBM6ZJ+OFVeZ5l8NhkiIQJoAyh2eapXN3JxUQEuibHjabmPjvUlNdNrx7qzCkv4xuYjctXWwfDjSJvZTUTF7asQi0NNXSoIj21UhlutmaSWaBUfVm58r8wI0ijA7Qz/TJrBHdBvqqjXato4cl0AyLHgkwzSa6ahKoaMazVYEq48AwaarYJ9MA52ITVzTmt0DbFShiJ2uSTrm5MIaF4aRCTgHv/8xIP6uSy5WbkYSPrKt6TtVKxjvn2H2lUdnkKxJCWuc8WhuH+xlcubpRAsXqBwqzlA4lsioqfWUS6B
 52k01gOk
 V+Xl1s40fo8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] of: reserved_mem: undeclared reserved_mem_reserve_failed breaks
  build
- [Medium] crash_core: PowerPC vmcore header builders do not skip
  MEMBLOCK_NODUMP
--

commit 32968be8d45a90273c50affa99e51585da83b69a
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header

This commit updates crash_should_skip_region() to also exclude
MEMBLOCK_NODUMP memblock regions when building the vmcore ELF header.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index 394a0bbcd01e8..edb3947fc3138 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr=
_ranges)
>  }
> =20
>  #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
> -/* Exclude NOMAP regions from the vmcore. */
> +/* Exclude NOMAP and NODUMP regions from the vmcore. */
>  static bool crash_should_skip_region(struct memblock_region *reg)
>  {
> -	return memblock_is_nomap(reg);
> +	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
>  }

[Severity: High]
Does this series build with CONFIG_OF_RESERVED_MEM enabled?

In drivers/of/of_reserved_mem.c, fdt_mark_reserve_mem_nodump() from commit
"of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP"
checks reserved_mem_reserve_failed, which is never declared anywhere.

__reserved_mem_reserve_reg() only logs early_init_dt_reserve_memory()
failures, so removing the check without tracking them would let unreserved
static regions be marked MEMBLOCK_NODUMP and omitted from /proc/vmcore.

[Severity: Medium]
Should PowerPC's vmcore header builders also skip MEMBLOCK_NODUMP regions?

PowerPC selects ARCH_KEEP_MEMBLOCK and OF_RESERVED_MEM, so
fdt_mark_reserve_mem_nodump() splits memblock.memory with MEMBLOCK_NODUMP,
but PowerPC does not use crash_should_skip_region().

Instead, get_crash_memory_ranges() in arch/powerpc/kexec/ranges.c and
fadump_populate_elfcorehdr() in arch/powerpc/kernel/fadump.c iterate via
for_each_mem_range(), which skips MEMBLOCK_NOMAP but not MEMBLOCK_NODUMP.

Because add_mem_range() and sort_memory_ranges(*mem_ranges, false) do not
merge adjacent ranges, PowerPC still dumps MEMBLOCK_NODUMP regions while
emitting extra fragmented PT_LOAD headers for each split region.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D8

