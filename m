Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5ED72606A690
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Op7d6MUB
Received: by kanga.kvack.org (Postfix)
	id 6B9EE6B063C; Tue,  1 Dec 2026 11:52:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669FD6B063D; Tue,  1 Dec 2026 11:52:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55A176B063E; Tue,  1 Dec 2026 11:52:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 31DAA6B063C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:52:42 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A8DBC40F4E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:52:41 +0000 (UTC)
X-FDA: 85496008122.23.2DF066D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 95C1B12000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:52:39 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Op7d6MUB;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143960;
	b=2IveokY47At47988wC53usPUNGqJNlLUIX3e3WJu1MWswK6plhtbuZFwRKWM/JYo5eLJzp
	+LGf/T4DsO5GLVhx3g/qMWVw2MZlJGPViIPaSUae/kh0ERVEFD6sNfJA1AWI+hnVMkNsjM
	G9IxScEalxWnpR/dsXOYpcFEhPvjypU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6zbzMn6tEP9uH5mqIa+UrPeiZ3PPtUBC4Jy76iOANow=;
	b=5dhd6pQgUCMabZ6X7oINbvrS7/uCyZeR1CcKGBfNHDFTp0BTbmYPHsRU/9n9szbjDQYoGv
	w63Grt6KaIWg2qJw3xslTuwtJY/YQxu790u9YlW5uGDRZ7XrJI0jrF/n0TUKWiFZkjzzm2
	kckTDA8QLu86pqhlOXxp94evw2fXkyA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Op7d6MUB;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B2EAB497;
	Tue,  1 Dec 2026 08:52:35 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1CCB83F86F;
	Tue,  1 Dec 2026 08:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143948; bh=ZQ8CMaf7E2WUVrxmKgyTZSri60VWUJpdhpYZwB6abeE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Op7d6MUBQoYn6YDSPy2EXeHtYf07WjCAdraoGuXsu3xI/i4SD7LRe/6+HTjGcb4x5
	 vr9uH0gKIz+Ysxsptj33d/Uf/m0WUZYY0HwfuWyK/a3HUjO7IYx0zS6CjoSt5epit7
	 tQ+5eo4+2Xsh2imczA5I2CHmDjLDOr4/sa07KjLU=
Date: Tue, 1 Dec 2026 16:52:19 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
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
	linux-openrisc@vger.kernel.org
Subject: Re: [PATCH v3 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
Message-ID: <aw77Q1xg8YYTs33J@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
 <5466bb7e-d6d0-4a87-8b3e-e5532117a983@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5466bb7e-d6d0-4a87-8b3e-e5532117a983@kernel.org>
X-Stat-Signature: hduf6oaoo7t1e7yq44qn77g5bhqzwt39
X-Rspam-User:
X-Rspamd-Queue-Id: 95C1B12000C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796143959-469881
X-HE-Meta: U2FsdGVkX18GywASdiJ5FkK/szS19K6ZPvNLnu7xslfIBwiP0YkSIr3UwUeWppxW1GrYr+0S4m3SPLWcaXP1+Iks1XPBaq/m7EM//VyvdQxszuRZ/8Q1xX6b4p4abbtFmXqDbKZYUn8Om/A0fYZ+IuPI1D2fPeIjYuCoWo1wjpqGrCIwBDRdNFXQvRShIy5btLukDAg/9yX18e5e584BCSRv160kq7JRHEX7kixhh57mbMZR7tIG+qz2RhshnbOsmO2GuDJc19h/5ACKXtTsSZDU5hxEH28SYcVuRlALuZ0G60I4cYYNMM7kKen8l65Eme2B3rV99Dp3VaqUxhOtZd03xhMtArjndLzUHtKAwI+6UzBN4Ai5KDXpfeeq48Ztv88Aj4J7waxkptl/KBMZC1RrAK8fpSh64aerpIU3cWfm0ZtHy2iQY4MTdZ93S5pKgz6MgmFq2CwYvQc4e0sAnOgTqmN8LnHahk+PafdKdthXZWsSYCscIKpC6df6W1PQcFab3nQ3m8qMPsmHdhkRnBmeTLyQOROnVQEDQHjK7aLaecOcFJXHR6hKw6dWg5uAI2MCWNqx7fUsIPucSEWbhShs2eowU7YM8W94mif8rwXKLzjjCYl1Wu6FOdj3uZHzuhyJdvvqFzu/rtIRCyVxzOmHYvx7fIvYXYA9NlBd/FR9FJTjofmJkN0mkygDNchH7Gz0HxGBaEisbOyrq4B4mDeEce3jUg8uPNwHzpp1zz6chDxikFuMLQvfZu5TdlOyAiKsmxgwf95xJOPLsKX6LsnfDELCXf41FuvW0MJppZD7yczKef/YxxONC3je+rYgKEHyU+9B51hbSyiK5g7yP7sdg5dg8I0Xmq28imUwYeEDuYhN8g0E0eNikgyzlWGmBN+fq5YwNMjh4rlAFdRBggIwcfbV6XVvBKPO8Goifeg3D/pV/2o5Yc3iVENRBZhYaGyQ7g646cHWWMCZBYu
 4EoaiFoz
 gEI9B7T7hIw3S3PO7TCHvhuqzilO+FTq7ZA+y5JynIVmwGCHNd3w5bhXdhuRNn2LYFYFvAYFut/89UZgO95E6ZNkmsU/Zlv+UDI84ToT1XN07boP0lRd8XK5fhJOHCAPZQO5p/jEpfNpQhdISTPf5EpF7zK2/+V2atrLNvtLyaFUBgHFG68Inb5VDIjYPh3W7Zdoyhcy7ZdP2iaAGgf+vNlhpsrGj1Woq5xyButwoMR26qdd0X7AWHnrxXb7UIWmE2uxAV5L7cMpcmzYIm1/Da0U1oKq313lnljvY5p4zF6ZH9xHAcx9iZWr/3xmIL+/VusL23eFxnHMInoQOFmzps1U9aBl0l/bnHgvlqfMQ4DN6EzNDthCbgPEZtrjQfEB2inNmfnGsKWW1imDRoMAso+hCw1xlXS533xh7cXC9EvQ9EUQ9WFuEFzm8wOtDmtvV0AR7+RG+jTwQiZltVUy8UC7p9t6Iv4rOT6mo/6C7+OW0pWjSy2AunE0F9WIvzLGNCliHwsWU8AvxjE1OPxn6iBNevQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:03:49PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
> > that it's missed to define pud_leaf() before, allowing architectures to
> > unknowingly overwrite it.
> > 
> > Still use static inline functions (type checking), and while at it, just
> > use "bool" as a return value.
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 3 +++
> >  include/asm-generic/pgtable-nopmd.h | 3 ++-
> >  include/asm-generic/pgtable-nopud.h | 3 +++
> >  3 files changed, 8 insertions(+), 1 deletion(-)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 9a912545a7b92..019c3f074b771 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -22,6 +22,9 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
> >  static inline int pgd_bad(pgd_t pgd)		{ return 0; }
> >  static inline int pgd_present(pgd_t pgd)	{ return 1; }
> >  static inline void pgd_clear(pgd_t *pgd)	{ }
> > +static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> > +#define pgd_leaf pgd_leaf
> > +#define p4d_ERROR(p4d)				(pgd_ERROR((p4d).pgd))
> 
> I think p4d_ERROR etc is gone now, so we should drop all of them in this patch.

Thanks. I'll drop them.

-- 
Sincerely,
Yeoreum Yun

