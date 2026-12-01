Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00C23606A681
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sp6WFv5d
Received: by kanga.kvack.org (Postfix)
	id D831D6B05B2; Tue,  1 Dec 2026 04:48:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0D906B05B3; Tue,  1 Dec 2026 04:48:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD4F66B05B5; Tue,  1 Dec 2026 04:48:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9008A6B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:48:35 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1083A1A0CCC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:48:35 +0000 (UTC)
X-FDA: 85494939390.11.F6C1496
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1028140002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:48:32 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=sp6WFv5d;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118513;
	b=aU06jI5vmUGVHtE8OknE/1XlTjsukUsGzqj0g1/VglfJKnR+YpZhAkPqwAOR6lk1YBKv4s
	qpz9gamxPpuRixY2HtAFqrzP0V42SP6NqbzdsMipnfgcyv1FmHFjadp4MtjAEvoLgmm7cb
	yRLaKupbeLrBUhDPeMoeCbl5HT5LQIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118513;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ny7QRAdHvygVfN4Wj/IWABOLFxK8eyFAbrtRmg+wRQ=;
	b=Nrx7+vB54Y/0eZpe0Cbsk/BXqTK2/szdZpDW4ZI6B4Za+CttHbNgTedkEb6YD/qAHN5Zpc
	6nwQavVdZwVcZ2sIiXmd52lmH2CxT9wezr9rubXVJu7CqhiEUJ40Ddlubeh7Eo03R12ZMZ
	mf713vooZ2LYM2tSCY3X9vakPym5w0g=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=sp6WFv5d;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0558D14BF;
	Tue,  1 Dec 2026 01:48:29 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6409B3F7D8;
	Tue,  1 Dec 2026 01:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796118511; bh=gi7tNZ4VdyEcfq2jlO7BNf9xmGHJFup8YLVRu1tfifs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sp6WFv5dwtp8D20ZnB2y/btL6gkPrB+PBsUez9gYEkzKT5jaP4tM6aMIVcpg6Lc83
	 6TreTlYDmg5vxm3CUTZZ+IDtU89MokDfDj0jMHBWEBqo4TTuLukHiBsQ6/sul+FQNY
	 TOburUHJngwcQYSvq2OUxRhKM3PKU9O4pxoBuaTg=
Date: Tue, 1 Dec 2026 09:48:20 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org, stable@vger.kernel.org,
	Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
Message-ID: <aw6X5Jf90_bV6KJ8@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130160513.b6c6fc2c27f764dc2dd96ee0@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130160513.b6c6fc2c27f764dc2dd96ee0@linux-foundation.org>
X-Stat-Signature: 4mjkj1kq6jdkq6sa8dzfo7hhnssdp4rm
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1028140002
X-HE-Tag: 1796118512-614092
X-HE-Meta: U2FsdGVkX1/ce911Ut0xT5A1+jHA+UvpRhJvM21n7WPYDdsBVDXU9vU9y+dE2ie9frMOMFCcNCxDIz1Ao2q6Ywm8Ir2c+Sh5CHtrtYnR8WBnAB5CGa6kIsar1ZkZS71oCbD8Hv1mhDKbPa1DmU0qARfFPKIGUx05XWycvie6hmowet9JLr2jy8qgdJatZaZMEAOlphw4LyyCtzLho8NXZi+V7ExHlw7PL/74F4hGZ1kWu6IUQ8zOnpIOTxCuJUwT9PdGwiwBLt3JfkndonTujIAE27Pz2aEg6fYHloxb3E8CRhgKNHwuUW/y7+6AZAT0b2PrVbk7O3i0d06D0ZfMIYypmqUVvG1yFR7OZ1/968oPjA2TRyZmiZvrYZL+olw/ZAY30WA60fmxcy0RXbETrF5VoNK0+2ZlU6mKB7SkgGNLRgMD7nHNvPg7p1opL40JNRCKQ8gqCraXRggifr2Pqlpazsj+e5+7D6kbpCE/jr2cbDlT7ibf+mZH7+cVaVUFRWVQIyxTjZ5fRThaBHtReWY2N0PnI4OrxZgigc6ZmoE3ZnCr7LHJAQwrbTLYQAUCMD7e4AZCdc4jWzyEGVQqADL0hCtVxg1V3DHe50GmPeeBBkS94gNdpg1o7hEaxn+lqvTnTMxMNMxQD+lbftcR3Q92z1+7P84LPrZZMNh5sTF0oGrAj8bwW0iXgHAP+MqwooynahG5tqFx1/A5pqTTszCZhz/MBFaFuRML9JNxmeFNYTWi2b/ZfTeDUZf5TO+5YHCi8NoWvs+d+FpkYxjVMlQ0i5eB4aVjKNU1b4ZeUoocfHUFvCIX76Yzoq5tOwyq+ChozRbbzOtsyqZItLxEYcszptOEOgdz8vGQlbFVoGjUlgOpcwtulPZiQZb//LKwbGel94EwMUSRrN/nOLLYeyYVoo4EiJk9+kUJgjbtRzKO2fTH82UTp6Sr5bZ3lid/dSaZVAewX+xv2JycacZ
 /wM8Lefy
 dghnLC7PTL5rZgI7p3OyXbXovo9bpsZc2x/m0YEcDarWSjuuJq5ArvX24AaH9RUWjgopcXKd3jLCE3XX+03zPjSRe1E+NAiqFVrW7SLidebTr1YJH1dh1+qOz5w9hynYvz1vQKTTXPfaTYiln/A6fWJtNvxDGU7t8fZU2pf6IkrAdKcOBep3drZjPN7UvCTjiBQ6pDftwgh/VlUgcbpsoeha6JOuvK1G386sNXPV/eg3ZE5pm2dYUEjyONW4cRIbXeIAEgQP+pTrMLBF5Kyq1Usfg+AYcMC+iw20Tc/2hoo58khDP6qZgS2KJgHkKPFKvPBa161cjo3EqqEAHnzyOX1upY4AAmVAxRHb4vjyl/sW8uLnciBuSW0DDgFqPfoeHqu32QC0Xt8zXVq6+anR8rOtZr1mY0ZjxLIDR8tHdNbonQ/jwme1eNXIcFzkCSJiyNCCwS+iYXDNZV0D0Pk9SJraKMj1p1ZWfVQINDu6I3ZwSafzDX3TLsCnGDCR7t/Nuvfo5JPnaSgdcURtLo6suWIsQAqUPPjt1jIbWtXlD4wbnq4EUQCHMg+Bq2WkILdSwH2p12y6w9pJqLz1+01FghKdrmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:05:13PM -0800, Andrew Morton wrote:
> On Mon, 30 Nov 2026 17:18:33 +0000 Yeoreum Yun <yeoreum.yun@arm.com> wrote:
> 
> > Using ptep_get() and its counterparts in common code is suboptimal on
> > kernel configurations with generic compile-time folded page tables.
> > By default, ptep_get() and its friends expands to READ_ONCE(),
> > forcing the compiler to emit a load even when the value is not used afterwards.
> > 
> 
> lazy drive-by comment:
> 
> >  Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
> >  arch/arm/include/asm/page-nommu.h           |  4 +-
> >  arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
> >  arch/arm/include/asm/pgtable.h              |  2 -
> >  arch/arm64/include/asm/pgtable.h            | 23 --------
> >  arch/loongarch/include/asm/pgtable.h        |  2 +
> >  arch/loongarch/kvm/mmu.c                    | 20 ++++---
> >  arch/mips/include/asm/pgtable.h             |  2 +
> >  arch/openrisc/include/asm/pgtable.h         |  3 --
> >  arch/riscv/kvm/mmu.c                        | 20 ++++---
> >  arch/riscv/mm/fault.c                       | 52 +++++++++++-------
> >  arch/x86/include/asm/pgtable.h              | 14 +++++
> >  arch/x86/kernel/cpu/common.c                |  2 +-
> >  arch/x86/kernel/machine_kexec_64.c          |  2 +-
> >  arch/x86/mm/dump_pagetables.c               | 18 ++++---
> >  arch/x86/mm/init.c                          |  2 +-
> >  arch/x86/mm/pat/set_memory.c                |  6 +--
> >  include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
> >  include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
> >  include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
> >  include/linux/pgtable.h                     | 69 +++++++++++++++++-------
> >  21 files changed, 369 insertions(+), 140 deletions(-)
> 
> afaict, this series is an unquantified speed/.text improvement?  That's
> a lot of churn!  What actual benefit are we getting from it?

Actually, this patch series is not expected to bring significant
improvements in overall performance or .text size.
Rather, it is a preparatory step towards replacing direct page table
accesses, such as direct dereferences or READ_ONCE(), with
the standard accessor pXdp_get() [1].

Therefore, while there are no significant overall improvements or
regressions, individual functions benefit from the removal of suboptimal code.

For example, on arm64 with CONFIG_PGTABLE_LEVELS=3, I measured
the performance 10 times using perf after applying this series,
comparing the results against mm-core/for-next:

+----------------------------+-------------+------------------+
| function                   | size change | exec time change |
+----------------------------+-------------+------------------+
| perf_get_page_size         |      -3.00% |          -2.10%  |
| walk_pgd_range             |      -1.37% |          -1.70%  |
| __apply_to_page_range      |      -1.23% |          -0.23%  |
+----------------------------+-------------+------------------+

Thanks! 

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/

-- 
Sincerely,
Yeoreum Yun

