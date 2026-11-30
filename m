Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B1F5606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VomwTzKO
Received: by kanga.kvack.org (Postfix)
	id 221396B05B0; Mon, 30 Nov 2026 06:19:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D17A6B05B6; Mon, 30 Nov 2026 06:19:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C2836B05B9; Mon, 30 Nov 2026 06:19:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D6BB26B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:19:38 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 697F31C4341
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:19:38 +0000 (UTC)
X-FDA: 85491540036.26.4F22DCF
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 93F3F180012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:19:36 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VomwTzKO;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf24.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796037576;
	b=BQ2K5k69/bVURyccr6qgP5nwhGOc52lFZWwx06sZ5pchenttBat+RC8Hc6ulpUq4S3xOi1
	HaCqzGrY+hOLCYU4SsWFMC2iBVKc/KpteVUnYne9FLB2BJH8CpwVP5GqXCSlkh8k9Rtf8/
	LAesU0Wap9lf8VAuuH65aq0hs3i4qEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796037576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p7Y1DyV/kqbUizIYGmYMaLKFuXDHQS8eT4F2KcCSr2Q=;
	b=lfF+e50Pvx0p7F4BqMpct9cWsK8DjkuiA0z/wQdbV2PErEn2PUlwHurSsBj2Bu3G/8SnWb
	RQGU7nbcHrb+XgeGyiZvc4FqIyGV6y8iATAUWBqm3u0QjMwn5An0BySi6KU1XZ9vK0nMmF
	rUiQw5mxNGRiF8q46zLKVyE032MFRZY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VomwTzKO;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf24.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CA2711691;
	Mon, 30 Nov 2026 03:19:32 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3766A3F86F;
	Mon, 30 Nov 2026 03:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796037575; bh=FHz9TzexS7b1JesroGotDL2fwEiG/DgFhwJzUINF25o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VomwTzKOlLNr87M+zHTd2j8tR780i09lFu6fZDR9+QSiS3NiBwOSUyxZuZly4udBM
	 iN2HnPVUFaRWZxFAEsi3THSIbwdx/nIF4PqM7vOeTdAdF8+AKQNGX6GsNOxkHd15Er
	 hRW516ochssZeju7Ill66Da8jZ6J6IY9YjTZZJWY=
Date: Mon, 30 Nov 2026 11:19:25 +0000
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
Subject: Re: [PATCH RESEND v2 07/21] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw1bvZVSJ9qoXNdM@e129823.arm.com>
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-7-78840b2ec73c@arm.com>
 <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
 <aw1AzFgKKoBU6X2u@e129823.arm.com>
 <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
 <aw1Vnpe8pS_KqwxJ@e129823.arm.com>
 <5941e418-db7a-4dc8-b154-a7b33a2a0fc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5941e418-db7a-4dc8-b154-a7b33a2a0fc6@kernel.org>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 93F3F180012
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wbr94w4so4jw99gzgqet5a565ojohcop
X-HE-Tag: 1796037576-761844
X-HE-Meta: U2FsdGVkX1/+wHI5VAA93poMcN9BV5rkD9/rGAgOAd74L4dhkxswmk6TM4sDRyhcxejy/qg+8+VtRLbFklFML8MC//5iXHgJO45eoO43z9pGMQxlr0eETH3LvcZhUo6u2nr+NuWFnsrwDrS4/6LTbrxmsm5qS2l3ngDjBPJD5ZdVsRwDnWZ0o57Hr9GXZ09uFrigDB4xCawfqFir7Im8BUbDW8Z+4wHPc/rDtxx7A0HX/8NbMGgFbdAvab2grsn/vbgQokYKw+xZ3EpFNlX5V0oWX8Qwn5F+JvPmhh53GpLLxaW3We3uLYQpXLZ6kVCBcJDjJ4lWwz5AEwtIbJpL5co315yD6AVNgArZiBsSDDRcaKiqAeyXjArulaZXVpzCxU1dCrUfUfJ/6CL4wuJ3pApd0BVv/Ozgn3Chh2ClPZlZQ6jFPLGnzp6DDk8ojnkGsftmCNcoJtL2KlgC1f/VoiUtcamEYIGBaVUulKFIrI826sXIZfyfTzRAe8gNosDMZQYLfjxxgJkPXJdy8MdokaLFULcTrVb4TaAOJVeksUU1EM0CPmNX3NZPgYuYDjuQ/sVWj8dlN5FhGQk+SbPeHteXMizNKLIm+G8At/5j4Wk/zgqjQzMckFGx/D/xUiruEwqAo9UYVM1qmEyQWOOHkGNqLyxSDFqwctKwQtOIxIQtWt7xTmDr5niGzteuZ7Ntv9lknZ6OhqYfV4La8CLRibGw1bApAZgbJ/OgfEhvhO/mNTIJlYBqctCP007qOjtEJHCZLaoGSk0uHM9oVoX0Mib7aZjr+bU6130V1KuFcWlJ3881bI44eFGYx04iqoOCOuAN6Jzp1WBW6OBc/U39gaasrpFbZj24sN7+nj2BKeyXRBDnaudEyQ/5wHinvf7blSmviRkKNizeniGp4j5lKxq3cVTqveWZcpdnorTXxdWHhrMwD+wqOC8XzQZL8X8iue7nM59BcWedv8oEcsS
 U5Fa8edy
 sGaDQ8dUrDNyLrsqynGKtm4uBc9gTEidOgdl7/C8OEy4ojHYU1zOffKZ23+tGt0l+2JBjIjj+cbriGxcgizsY/mHu0Npg8SSk9VD9O1lo8HBM5F0SW2eqJrk9SpOREo2rqyn4tbfmz4UpZAWRn8IGk1IfISRJHL5fJk7Eq6pUFxY5a2I4i85VlhnQyCBG9plDucvhnAUP+zgLySknUYaGkmbT1xUSNYLbk5GOelVK2SyatwNgWMaAik4AOk7adGN4jpqRgd8AbA+axjb7SKh29dlwkZKn0vrEvvMQOdac36AFsSlPcI7WF4yJ+TUdDCZH5RI4m0fd3nve+WkjdpFL3JqBkbkPNQUhjhVPLtpHYS1Tovg+rgbLproNMRabWhRzNBfPMD/1nnIgYWghaGc7r0ydsAZbx8SW2RulYHs+LIaNsYTWpIYH6anZDaUD65hMqI0iA33tuBnlgg0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:07:17PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 11:53, Yeoreum Yun wrote:
> > On Mon, Nov 30, 2026 at 11:40:18AM +0100, David Hildenbrand (Arm) wrote:
> >> On 11/30/26 10:24, Yeoreum Yun wrote:
> >>> Hi David,
> >>>
> >>>
> >>> Thanks. I'll add with
> >>>
> >>>   Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> >>>
> >>> where applied pXd_offset_lockless() with stack value in the generic implemenation.
> >>
> >> Is this something we want to CC stable and merge early?
> > 
> > Agree. But I'm testing build on the latest mm-unstable again.
> 
> Please send against mm-core/for-next :)
> 
> > After above. I'd like to send the v3 series with below commit message
> > for this patch:
> > 
> >   mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
> > 
> >   The default helpers fallback to pud_offset(), passing a pointer to the
> >   stack value.
> > 
> >   Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> >   but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> >   pointer to the stack value like the default handlers would.
> > 
> >   With this patch, Drop the arm64 custom variant that did that. As it documents:
> > 
> >           Note: reusing the original pointer means that it may be
> >           dereferenced the same (live) page-table entry multiple times.
> >           This is safe because it is still only loaded once in the
> >           context of each level and the CPU guarantees same-address
> >           read-after-read ordering.
> > 
> >   Do not document this, as the double read will be removed in the next patch.
> > 
> >   Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
> >   entry rather than a stack copy, ensuring that concurrent mapping changes
> >   are detected when the pXd level is folded.
> > 
> >   Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> >   Cc: <stable@vger.kernel.org>
> >   Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > 
> > Or, do you want to post this patch separately first?
> 
> Is it possible to move this fix to #1 in the series? then we can easily decide
> what to do.

Okay. once checked based on mm-core/for-next, I'll post v3 with above.

Thanks ;)

-- 
Sincerely,
Yeoreum Yun

