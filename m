Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32ABF606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oktKGwn0
Received: by kanga.kvack.org (Postfix)
	id 0F1CC6B00EF; Tue,  1 Dec 2026 07:52:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A3E86B05B1; Tue,  1 Dec 2026 07:52:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EADF56B05B2; Tue,  1 Dec 2026 07:52:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BF8EB6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:52:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B1C11A0D58
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:52:52 +0000 (UTC)
X-FDA: 85495403784.16.16E5547
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8E43714000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:52:50 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oktKGwn0;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796129570;
	b=BzVZq9kZzx68PbuCihnPfShcBNfwHPUPUL8ThQOvM01gz8WihcRrfhy9oFSmHNCOeQSVxc
	M6GSeOXViDtB2Cp/jkNcu0D5NRdOetW2e1sHvXYP7VC+mlfjoWgQE1oQ3RtlOkQfxQ768a
	y43gx1nTna4jbNQwwS8LBpDoAOxPMKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796129570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NE4rqwt0aDwH+miD/xpzeVPCHRv52Q9cjifTSo6F1Xo=;
	b=BvqNRfIb5jgy1Bt+nrY03Jh8n5EkW1FcUjj15tCgJnigZqsoEkDslPXalY4XP31VvL8paR
	gKgMFTqtoH8GBgOXVn55Rn7wzvW/kTRH3RnFwi2oWUOki+WHI+L1gQMhix0zGhTfNeZF04
	gFAtE5FGv3taBfkmxDBQ+TimQ8VV494=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oktKGwn0;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC22441591;
	Tue,  1 Dec 2026 12:52:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209641F0092C;
	Tue,  1 Dec 2026 12:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129569;
	bh=NE4rqwt0aDwH+miD/xpzeVPCHRv52Q9cjifTSo6F1Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oktKGwn0vdh9E9lCSYAoaP7X76atmPx2RgkCy+WW4FhhWCRqDDdAtUb1D3wXBUnum
	 DqlT5Pqgg03UUvO7RH/S05yxnv/x+J7ywseyfy+7DlcTahQJ5Y+sRFz/4mbk1m4/fX
	 ca6jdEK3eyb/nBbqRDKnHRFgauV1UL8mEeTVwr+SrpN7BhmjDpH4psIMtkkTseIBUk
	 8BxMEdI2yBZ0Vn3sbQfKtBNbrhulPlv3bGY92aWJfdf+Mg4lZ817MUNErjzPLvPfJf
	 hv1FE3kRb2gmCZL5MYY7UMkt6k+w0zzs5sE2JjLnUa3pPzVnmeEeoVXi8P5jQXRRSI
	 VBxzymvlZ2lpA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-mm@kvack.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org,
	stable@vger.kernel.org,
	Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in compile-time folded pgtable
Date: Tue,  1 Dec 2026 13:52:22 +0100
Message-ID: <179612937612.21767.14588433831450071031.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8E43714000F
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yewhmscrdth694q3y33d9mjzc3f65rjn
X-HE-Tag: 1796129570-517764
X-HE-Meta: U2FsdGVkX18/FW04UyaU5UX3XrRx26d6IMo6Ad/KQQISHhBTD7mIjcCuVe6z+OdPzPufATx+OINAOLurTKCZOp+XcqJGCyl5pdd9kvGX0JQCcVUP6mY1jsqJeCb9b9k/eEtGHCrGHkUskULsWmHUkMJZTbdXZeo0RU11UNuPckwyjNl6yTVKoOMmOJMJ8huXKiPx4HKnQKQtTpiSOnFIqlc6F1AiN9UxdpuIVIPtkR3SIESk+Mp4bjLWcb9b82s7Vnk5OBXjGIipopaKcJzwzRXUyKir0YY/KexUyJJP+AQ24/9l3DmvjeyfA2MyDjczUldPRHWbG9Cs8rmVbniypMRpjho95mMbjYn7lC8Zu6lemGZHhbQBBc72o4iB2ZfQ0nlgf2H9WS9xrHPFdyK4NLlm+uCEjFM2wmwEt4CpzHHKCYIRaUtWwCIaoBlCG/YLCYfDkgWwatN/T7nvC1P7LYUzBfSL+hQIrDmaw+atTdFUrBp3hyiM2hc6WTtvAooERwfQ/kpMAOGTdu59UeHUeyyW4S3fFCl+vT2uReVMwKepSrCe8tc5CzwEdms1gkqKPlxIT3X674SAmEJ+QVbBFuC1MUMbJ/2IX9/JBXMIeFnBCpg/1Id0CRJ7Fwas64B4c1lHnDsSvzp5MZ5p80aofm8f6Yi6hiycEBO/WE/x624shoSQUcNp5P+FVlFpQfwcBAPDh5H4HQp71FEumAVsHwgDsapWEBhyos6a25j5ICqfL6dijSs4nsRfI3ITXhcExxnGT5c/tSjltM6gNsFZrutyUvq5dn3BlvcIAsZafIk7RhWaSR739DIuE6ZsttRZ9usnfwzdusyZVilMfbJ2+0LIFmpxHH7kJEXL3aTPCDZQ+W6qAVgOQ/YYHCfHHNEf9fWY2MQESq9faID6wQnRo5U8G/AsmlaNtgkEEVnwGnESEKc2RfashoIZ6YwjiIVhvMDsdl3M0JWLHl7opXK
 1rLO4Ipk
 dtUyeC66PxKpmB+EOVPqbWvZvTyIbNyr790KAu0k9E6bll6Nzb0f7E9q05mq1PCyfQcAb85KyBfIOiCooQOMrm5vdkwF4zlp4hfDZG9HRrduoy2B5ZReXNfQRfjI+hNuWy7fk7RqyDvaPcvGyOXJHepNtPl7pCmVb8zP40gVrTO8fMW00V+SqzRgtqbJj9y6+1NICjzaOl27Wh90iOlCLcapXDHW0m4E24pY3/sMjDlzsjRWtOUzsG59SKt/JhKhwBDhDc47vwJKAiwtEnqU2BNEhTlcQ5tytJz3dUO2BUN6xrpmsABQhKyuwitXRnRrDBbU3iSeRvF8HhBJAQXPuiQkX/eVz+OpgL7+sulqnCy2iOu8fLuow3HwHAHIXopsIvPRigSv8UVDWdqp99eUpgRlg8XySOo/SK0HGSDKiahxxW4+xFcrOPNEX+yCgEc6Ph/xfYiVCK+umU4kreZDd0SWbUHMuQEpvesprgOBkg1mV8SWEspuXB2ZruHEtPGiUV0iugdgiMHQpexE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 17:18:33 +0000, Yeoreum Yun wrote:
> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expands to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 
> This issue was recently reported by Christophe Leroy [1] for ppc32
> preventing futher code conversion to ptep_get()/pmdp_get()/... helper
> and the same behavior can also be observed on arm64 when built with
> 2- or 3-level page tables
> 
> [...]

I fixed up all things I reported (commit messages, cover letter in merge
commit, smaller fixups) and pushed it to a topic branch to give it
some exposure in -next.

Levi, it would be good to send an official v4. You can see all the fixed
up commits on the branch below.

tree: mm/core.git
branch: core-7.5.folded

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[01/20] mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
        https://git.kernel.org/mm/core/c/6564cc97
[02/20] ARM: mm: make nommu pgd_t a scalar
        https://git.kernel.org/mm/core/c/28d66222
[03/20] ARM: mm: make 2-level pgd_t a scalar
        https://git.kernel.org/mm/core/c/4a240a55
[04/20] ARM: mm: remove custom pgdp_get()
        https://git.kernel.org/mm/core/c/e84a1737
[05/20] LoongArch: mm: define pud_leaf() only when PUD exists
        https://git.kernel.org/mm/core/c/6f717fc7
[06/20] MIPS: mm: define pud_leaf() only when PUD exists
        https://git.kernel.org/mm/core/c/e20c807c
[07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
        https://git.kernel.org/mm/core/c/296a08f0
[08/20] loongarch: kvm: remove stack copy address of pXd in pXd_offset()
        https://git.kernel.org/mm/core/c/bfa25acc
[09/20] riscv: kvm: remove stack copy address of pXd in pXd_offset()
        https://git.kernel.org/mm/core/c/f9d6060a
[10/20] riscv: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
        https://git.kernel.org/mm/core/c/616c8b83
[11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with ascend order from PGD
        https://git.kernel.org/mm/core/c/6097176c
[12/20] x86/mm: Introduce helper for checking direct map 1G page support
        https://git.kernel.org/mm/core/c/bc54d4d3
[13/20] x86: mm: use pgtable_level enum in effective_prot_pXd()
        https://git.kernel.org/mm/core/c/c7fbc5e3
[14/20] x86: mm: carve out the generic compile-time folded pgtable case in effective_prot()
        https://git.kernel.org/mm/core/c/a330dee4
[15/20] openrisc/pgtable: drop __pmd_offset()
        https://git.kernel.org/mm/core/c/0a90b8ae
[16/20] mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
        https://git.kernel.org/mm/core/c/cb108376
[17/20] mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
        https://git.kernel.org/mm/core/c/3410e8df
[18/20] mm/pgtable: disallow calling (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
        https://git.kernel.org/mm/core/c/c0611c1d
[19/20] mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
        https://git.kernel.org/mm/core/c/2276a877
[20/20] Documentation: mm: clarify behaviour of compile-time folded page tables
        https://git.kernel.org/mm/core/c/20280c60

-- 
Cheers,

David

