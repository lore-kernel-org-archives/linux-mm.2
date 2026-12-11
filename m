Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABCA4606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpDNpJ6B
Received: by kanga.kvack.org (Postfix)
	id A98C06B05E5; Fri, 11 Dec 2026 11:15:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A46F06B05E7; Fri, 11 Dec 2026 11:15:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 936EE6B05E8; Fri, 11 Dec 2026 11:15:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D1DB16B05E5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:15:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5CB43160AA3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:15:58 +0000 (UTC)
X-FDA: 85532203596.16.580845B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id AA787140014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:15:56 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TpDNpJ6B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005756;
	b=jlQAIF+fqL8utRhapeomO5KFzQRa/9owJWvL39jKPhdN2vRxgunBJBlcuCOMvNjS/1jgAr
	/GFAdP120191uQmZYRKkWHSqASCj2CP0RlIKwrOf3ypu1LacfEopySegCf1R4r+Vrr8vmT
	Qk3k0PhzUOP7696LecOfpbahVdxiKCA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SqH7mWubPn0gLCj2cvhZJBkEWEZ8TiSY5I+P3iedMhU=;
	b=oIqf5kbCn2f1G/MEMeF4sS/Avs3S1zirEhR1y9Q8QHsm+xEPSgb9Lf6X8kZnhDDCz8eGQ9
	LTbmvLF/KN205hAT4lnhdC8fy7lpZkFYKag8V0VZrDIMCT90Kxg2KomjhNvBq3l/m+ToQg
	jBDZ8BzTaAmJE34dIZ9ZN12DzRqe+ZA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TpDNpJ6B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0140C415F2;
	Fri, 11 Dec 2026 16:15:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42801F01563;
	Fri, 11 Dec 2026 16:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005755;
	bh=SqH7mWubPn0gLCj2cvhZJBkEWEZ8TiSY5I+P3iedMhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TpDNpJ6BTbb1HNxP2ZMA+sdwF+uHZPARNbeYezVYIHNet6zAeCHcYR+pbH4SSa9kD
	 8zrpaeyhQXjCoGHzelDEBAKivTvE9H+zA4ypQjKL8CDhB4Jr3mTih7sRTLKodvGSQX
	 GJtDs5OXUwM/QN2FiburlqHe7T/+hQM6qN+vL1gwYstBkOqCZKKkkntQ2PNIVww1Rw
	 WAw/EQ7NMbqTaYBKGyqJJubOiY2ctXoydGGxLqHF98StE7x5fXfBUaoFJI5qzDBaaK
	 MjWPpukBj8e3etLv+DtfDSVXXsYv2AlfX3CcJtnKJGxUd+aTYHFatp4+zyfKqnpKQJ
	 rPIIeZYZkMNqQ==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 08:15:48 -0800
Message-ID: <20261211161549.95682-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211072250.206907-1-bxrrosbusiness@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AA787140014
X-Stat-Signature: ym3mq6ndddj3du6udzkhumi7jyggqimm
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797005756-589317
X-HE-Meta: U2FsdGVkX18UuORwrtTED3J3/ieS31NcmTJ8i/A6Tem+kHeN13uClsHyK2fhBv1WMaKiTQDhawpZuyB9v5AS+S/M1AQkChfxTZ6wdLd+m4iMS+yslbRf8QTNME5k/saX7KCaEcY54V6DmGy2bSx6SWBbTVl1OmsA/4xju8XSaAsdVfUdbbAhx0i4VuNat6SB6QQrJ84CECL4QIz1fn7IDNtY+elBBLPDUJG+CaDFSNJXGZHvk3xHkkX7JIiF21U9KfUvahDxQRBxJ0x1e/uzfBt9kMjUXGoxIXSFikKPl5xtM2Y7vek1WM+wZoSsR8CUEjAoc4aPvImB9Bd8BdBcQ+cBy65onxTjs69f1yWe9YtvU5cWm+2EpKEo1QSvL3u99KGkQ60RM+IUWIf3Vn1URQ4s8h9cHnpB+g59SuBjCj6V+nMFpswEgPG0fp/z8Vahq4/6wvceOssaybY1wgTDT3XQI64SSBvJ/IsZ9Nva+yCyUuGNBYXm8nzzdEj8TvbdPjLNrQNVvp4I+vurQLsG0tGu+xgVQvTEE/R+Q29Kolg8Lqqc/nNGpZfaqfS1BxCGfEsLOjCWpqul+6tv9BH/LZzjLKh0vMIoe9ZPy+88eALpKpHZwkusbF64TOI8tONbQA8ef3DnnOQ43a33Qg8u8pCiFBNp391iOWhu60ivbJL1CP1iYelyBi2NJTvLXAC9s9kTWxgIAs4c7qCNxh/kOrn21PulKynGvvwWuSJYn4j0kkLy+smeuTBr/m1DHgpotqd7kXlatOf4ff1BcMbjHUZQchWIRC6nCCFHuEyWweFzxTwxSExrucbxgozh1incnLXK6588S3iSxt+C90aSkSNv2pgyWl+nKqXaYqEJc2f5kcUBI4cNQil4VKDPrFFQ2ZSWdi+jvZASpNEUMi9ELkVOv7gXKjkjzP5oc0qlofxiwOK1VxOZ3lAHg2wVIpeejerrIWYn4lk0rUjZGDD
 2VGB/SuM
 GPiGm2b56WJuqVwpwEOznJ5xm7ZQzascI66WZMhRNnhdeQemBt1c+NR0Gj7bZMcMFoiyNqNylv8/Sd8Zr70q2u3Nl0tquZI8JDbaxv/XJY3pgoUmE+4O1JrVZ3BEGUpp1OYJzguF1muGznpsla6amwVQSMew4vXrLvLD6KlY4xnx0+YTL8Tk48gqPaM4tLaSgCbKO1O6nVP0jGPcB3DiurjjGePA83of4HfvLZ3bFQhpbUx1QYJUP+SOORC+X9CrxAMrampSQ+T+6msMeQ71qBQwwxYFcB5mpuMb1n9ueFkoD103LrMbx6HsIIkxf8srk8Kzs+BSRCRXdsEG228zvVbsIrdgWf9AzS/JsdD+/IXzNlIP/1S38A4vA322HuFWIvdzyHs3AICnfCtrNogoQUISgjoxbaLVmhsL/i9nm/Qt0QJIIogCm8qE7WIBKVugRVpLuSg40mZmO3FBUpW09v7sNLC7bbaak5BjI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 07:22:48 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> On Thu, 10 Dec 2026 17:49:18 -0800 SJ Park <sj@kernel.org> wrote:
> 
> [...]
> > So increasing masim's working set size in proportion to the system memory or
> > STLB could be one of options to make the tes more reliable.
> 
> The STLB is probably the better guide: even on this CPU the reach is
> 2 GiB on P-cores and 4 GiB on E-cores (per CPUID).
> 
> [...]
> > Could you elaborate what exactly you are trying to do about it, and why?
> 
> For vaddr i would clear the accessed bits as
> set_pgidle does, then call flush_tlb_mm() once per target mm per
> sampling interval, outside the page table locks.  Like any prep, it
> would only run when the user asks for it.
> 
> Without a flush, a hot set that fits in the STLB looks idle: THP up
> to ~2 GiB here, and 4 KiB too, since x86 ptep_clear_flush_young()
> does not flush.
> 
> Flushing per region would be costly.  On x86 a 2 MiB flush exceeds
> tlb_single_page_flush_ceiling and flushes the whole mm (my first mail
> wrongly said "the range").  In a worst-case test (6 threads, 1000
> regions, 8 vCPU VM) per-region flushing cost ~10 points of
> throughput, and one flush per mm per sample ~2 (n=2).
> 
> I have a prototype on damon/next.  With it, 16 MiB of THP goes from
> 0/20 to 20/20 and 4 MiB of 4 KiB pages from 0/20 to 19.9/20, with
> about one flush per sampling interval.
> 
> Is this what you had in mind for DAMON_PREP_SET_FLUSH_PGIDLE?  If so,
> I can send it as an RFC.

Sounds good.  But, could you share more high level "why"?  It is a question
similar to what I asked to people previously suggested this kind of change.
What is the real problem that you want to fix?  Just DAMON selftest reliance?
Or, do you have some real issues?


Thanks,
SJ

[...]

