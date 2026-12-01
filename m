Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00B07606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R/xGwC8E
Received: by kanga.kvack.org (Postfix)
	id 2A05B6B05DE; Tue,  1 Dec 2026 11:02:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 250E96B05DF; Tue,  1 Dec 2026 11:02:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1401D6B05EC; Tue,  1 Dec 2026 11:02:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9B576B05DE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:02:24 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 43CAC80F20
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:02:24 +0000 (UTC)
X-FDA: 85495881408.05.4C6B190
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0394812001F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:02:21 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="R/xGwC8E";
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140942;
	b=PuL2gEzKBnecV/VEKTzaIRbL9E+l9p8FjvvMy9Zf1WgZuLCFma+LPqVFO2xQIIs3eaq0kw
	S+6se1zoHmpxAxFYG4Pjgt4lXCmJO18gZigh2ZOVen5DpAWpW6tQrFxYVqDi+LnqqqpaHF
	UrDSa+Lf+jBorSs7ADC0TVstnDfeOWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7ude6lmNse0MaIZbQav85CIwQlfTQUxH3V5HMVHJmv4=;
	b=iIRtPlzcFeqxxwf4r/Iq1Y+dfziYtHLcqEl40CQcP9LCFNLP6ltvpu5xPCQ8V92EUjODer
	qRRHOVYse37Kw5faIoZKPD2nQItdzi3kwt6KkHwrQTBboR2wcAZ1rIFkUDymz3BfdY1ext
	6TgiZXMha8e6KtWMHCeYtt1GKijX0JY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="R/xGwC8E";
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CB7741516;
	Tue,  1 Dec 2026 08:02:17 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EE02C3F7D8;
	Tue,  1 Dec 2026 08:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796140940; bh=bbp7sskDUjNg3C9jHp5jh/aQ+dDhf8tOZPdPZRi/8Ak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=R/xGwC8E8eJM2y7Y8w4+r9nTY7pxGrqRzMNFsEp88VyGat3mCs1DAPMslacXVhm+Z
	 DqM24cQmP92ObT//LJzdruzWLmDfKuzKoEmNlH7MCjhClBxIOKkQ7svxLAfoKzSZpG
	 UFlrYqKBd7wbeQ7QEwnr8gS3jcWkd4DJkDv5VPn4=
Date: Tue, 1 Dec 2026 16:02:10 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>,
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
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org, stable@vger.kernel.org,
	Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
Message-ID: <aw7vglplVBXCCZ6b@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <179612937612.21767.14588433831450071031.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179612937612.21767.14588433831450071031.b4-ty@b4>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0394812001F
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 7o5knnmethhw1ot4sds6p79c31p6zza1
X-HE-Tag: 1796140941-202910
X-HE-Meta: U2FsdGVkX1+MphmBtyxCLYRKM68vEOSC9Htc8fd2X8JSqJ6CH02UId4vq5EC1xZ9kh5Ob3db0thqWi5YBNtFTNIbRFHsI0RMP+rpsM+w52G84aeErbvLirbxq+N2zWi4yWSq8uYw00qaKTbzBC1NMNvg74HV6n3KjmZ6C922Lg0BEG0LcP7fjL6RodCrhxoOwx5fo4HLWmlFJmhfI0WpANlW6mdsAPoWkjddMzpKc1YJx7S6029hTh45sdLp58WhZykWiNpQ3etoPGDmCU9Tqxdl4pqq2b1BuTvoCIr6BESkEgLG5/LVjl2HH2U6pnY/214n6XhBG7WquXclpjKZxJdL/oDbnXoNuuvULnt6/JGbtV1oGuO6dFmzXvICYtgGetxKagJ1vJYQJRLWxzgynFNbuO9fGYURbzOqTJ3tu9oxD0wLctW9f839m6lSUV4b8Lj9nzU3gPujR48kjbYL9rvq42VuSb3OAu22yOjtMmytMkmADhU82WsWpZNyWq59xugxyZENbf0FvhKMjhYCoYPQiS548Y7/vpX6Tzvp2NHTC/XGRuaN+qCj0VPSUiyrlM72HsyOZOQsEK6tn5B52QRugSZKb5/xWQP+mR32pHDY4VkiHm0S9rbFiq4hMIpKLlu+grmSKnOLg+KCG5x1lW3/s+IJvJ6qp6U5oNNXGyHFxOSpGQ0sEyRNEeJa7S/Q1lfqFjER5iXavQzJNeZEk/re4rm9810IaotzGuA/ySUfJCuYXWWdJTHG6KB/xrHKEFbrFZExhvkejWfud/fI1nME5A0cZJ2wCOAxm9IKrMl20aXoipPi5y6xx1l3QpZEn89AF7LU/kA0jYdkLIbovs87ye0YPJEjI5pD70Kx6ch0CzuOKQWtBwcn35Ms+ouB7Y0pPZ0+ZeYxw0YrIdXia1KMsBylz9rUVsG3SYLLvKg3P1ckunn9Nv2wLQQSaWWV94H8uUH0sAIysKtFpOa
 HEYyl6hp
 z+RLMkN7iTB0X6dS7AzzlEeHu9UbMW+cHV/EEaMnpEt4BmPYuiigiCRVKRMgSpT0zO6KDk7bFGO/j6ZCI56kRHC+hr5CK+8UxdC3BoNlK/eDAI2L0e1E3YYGM0XiDLEh/ZcSxsRdeqytHnTeXBL+NHadpos153A/p5PKxMkgZyHKHsp8ABwhb4zLizSQYZlMrct6KMzQ18Lt4detnOPvY/nemOMwpuVUtnznGt5cPmv2Ter+NMvfimlcc5K7XH3kTc+h9ukzjPqz0EutoVlcoqVVMXJ5MMHIdAz+aYOyLMpp4UWehroatQeIsj5sc9oBrKQeXk2rTbM2ngBaNWPlVLvTc38EGhQAFbx5LuwljVo1hiOIO3uWG51CdjNJ8Ps0F3/a2B3NmUuPhyw37xwj/uD8Foan0bYqTKPMtk8oLVECWrVP1q9KD6YfpvWKiAVKRkTS2gs+Dc5KjHrm7UUf8ddHpa6Mg++HJgCGzKSIaC3TK+JbiXiPZIhMM/b+eh0nDAHCM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:52:22PM +0100, David Hildenbrand (Arm) wrote:
> On Mon, 30 Nov 2026 17:18:33 +0000, Yeoreum Yun wrote:
> > Using ptep_get() and its counterparts in common code is suboptimal on
> > kernel configurations with generic compile-time folded page tables.
> > By default, ptep_get() and its friends expands to READ_ONCE(),
> > forcing the compiler to emit a load even when the value is not used afterwards.
> > 
> > This issue was recently reported by Christophe Leroy [1] for ppc32
> > preventing futher code conversion to ptep_get()/pmdp_get()/... helper
> > and the same behavior can also be observed on arm64 when built with
> > 2- or 3-level page tables
> > 
> > [...]
> 
> I fixed up all things I reported (commit messages, cover letter in merge
> commit, smaller fixups) and pushed it to a topic branch to give it
> some exposure in -next.
> 
> Levi, it would be good to send an official v4. You can see all the fixed
> up commits on the branch below.

I see. I'll respin with your comment and post soon.

Thanks!

[...]

-- 
Sincerely,
Yeoreum Yun

