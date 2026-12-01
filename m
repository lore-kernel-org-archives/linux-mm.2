Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81DD0606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q34jO64c
Received: by kanga.kvack.org (Postfix)
	id 5EEAC6B063A; Tue,  1 Dec 2026 11:49:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59F626B063B; Tue,  1 Dec 2026 11:49:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4914B6B063C; Tue,  1 Dec 2026 11:49:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EF816B063A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:49:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A8C1B80F37
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:49:11 +0000 (UTC)
X-FDA: 85495999302.16.C75EB53
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id A8DF040003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:49:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=q34jO64c;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143750;
	b=AldVH5xf/hO5u6TqarL9bkr/DBY7XMOgh/a7olJfTG92jNog1JkRsEEU7Hsw6A+bU0yIPW
	PDQhthYdUvCQy65KmBuuwbKmwC9ZYLpXs/hfBF8xcFy6VItl+H7s1WB8aYsN/dEys4nWV3
	7qYBoLos3o6FEqEUmHpGj8z0eCYr9kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143750;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ezD7iHPI6egYn2zIK9m+Ltj5YWBoJQg64zchsO6wZ+k=;
	b=E+uCrMkR0SzKiypGBCW6uKBZodWjEk1jsr/DCPtzpivvk9oTZe5OX5Ym5DW80N7eOnZkrW
	73yWXrUs5To+QiZbzF0y56Q4Bd8HlfP//FMh7eSQniL5YGUqo0L3vSAWfeRq0zoqZJiFKy
	jDiYdzCrROaUS6sedqalySaXRO8LCao=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=q34jO64c;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C9E3719F0;
	Tue,  1 Dec 2026 08:49:05 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1319B3F86F;
	Tue,  1 Dec 2026 08:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143748; bh=Puzsh3vA1l/TDN1MUa7oGbBgUI+wtcPTwleRFmSyhE8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=q34jO64cyCD1vHQnFzQaOi++EvjLlAHwwHdyJ5h1P/1lGjqq8tVcoEEyTJASx+S6e
	 EAi8LezbQFW+pbLFXYz3Phhn/gTPxz8P8xPAHFH5w6Q5Czw7oe8Wd6UMpp/fNpEmFu
	 4po5p+N6cCv3MgOmnDJsEprVsV9s3Ou1Fqkgb9v0=
Date: Tue, 1 Dec 2026 16:48:59 +0000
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
	linux-openrisc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw76e57W80dV15AJ@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-1-456081a8ed0e@arm.com>
 <1a14468d-5764-419f-9ff6-cf75e5bd74a6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a14468d-5764-419f-9ff6-cf75e5bd74a6@kernel.org>
X-Stat-Signature: 5ipahwddehgr9ojszt51sk7k5wb6mecr
X-Rspamd-Queue-Id: A8DF040003
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796143749-110276
X-HE-Meta: U2FsdGVkX19fuRlHZQyYUv9/cY8jAMwBvscFXMDKR7/8togytfwb8VOyfcaPeCt2LNYXD1PL1QcPtQUSNgEncaWuYO3IsmiLygBagPtNuYiqNky4G1+xgnpOSFkbyTMK95tO2d8I8yDxqRRvc6nEBd8Q3T+xu8cH+SDF4P4EPsswBVqUpocYYgUZYueXWxphI5dChGzdEB/imKYK6GHYemQqbEmMeaEAGz/eAVGW3gQ7QAGo9YGfSrR04CeYM4w0HtT+N0UVKvRJcSQNfCkoZqRYq+oA/VlpYk7bYIyuvLh8g5CWjWVbKs8MFE0x9MHkl/FIt55/EXDl0TqDx7uMIzKBuU8TUEggY9ie5qa38j6e9NEvzk4UDQvQUPa3T4IcM7PVzCflqg0VzefxxP1UrCc2Efqjz3Akry5VaQegf1OO/lFeQ2wbq/Z6L6XH0yYG5k3UlHSwsF1HH5dciEz9gZTZpKksW4gTfqj/IMOQ2v6G/v5+Iz4AOuHxFco9Q2FV1kIvvKm1yHM1tdK+/KfdS7xeW4WGkZH1cjgIZZEbV0fcQagJxywiekeWwS2CecOEWHiR2fBJTVq100Jsx5qKmGDMSe8yCAt+z/JAo8/K3yrY1FApQh/evCrgFMXKVM3D8qoDMe7w0sbg8S1Y20Ik8sWbZmGrFfVQz0iNM05hjJ2oBWtARyR/8V9Xkpz66PFtJH96iqd0iIS2Uh9tWnXDaHKFfxVVLsc4T9crZySOATuJMrEukw50DJSgp2vrEMjQfNHRDgfvrL2xdPonLkI9quz6rumGJIhd3Yjy6uat6icp8rky4UJ3iZ1SjFsecsxrru7CS4mdR31P74APmH3jceUY1xPzO9QiHUP3KNxUznYsSKGG0UohjO/SusKUPkpB56TWMCVCjttF9ZjqrYHhEakjK6WRGx+7wiMkFCZaPFivv2v4YYGn+GLEAWSJZ36N5FluPEcRuctP7N38Cyz
 yodgjr3l
 FmK3x+Enq71m/ITL62/hUxnU5KQl34mwySOlDoh7shocAfl42NgO3+pP3vtBZPIogUIw+Z3cPqq8sYpj29CAj3oLqheBOyEGrG6ndpVlJ2DGKiltG2vBnPjwU8daA/1IrnrQagC+sIufdiY4AZ7lA78wm1cd0rF1HUw/8962qMzaA9TG+mOIUDNtSRBAEOySxxT6oOn04sZO9+oIRkW6uT+3pUrDshkxiy9ARyLX3wZkeSM96N3NGefQM2+nt/bhNwZaOHTDtGeo3uzeAC343R9P11XtvRoPPqN1TBO3IprsaAeFlCFNikmO7GG/JVzsXiYmL6o6YkCjbCenfnbFmSRBU96Nu2iXhDbdR2aGFad+a9hCtgJqdg3DdGHXmN5x1VxX5YYMqoVyjtqoLdCSHvMq6ZhTjsdc9H/X/ji4olM/OLib8EhlmhhICI3U8al49jEC2w8aNUfjHApiGAO5T9IiJyZYLufHrvMgqECuwJXZBnHskfHgtZmUIfj7BHz8rc1LQkUA0x63xggO+r1CZpnB0vg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:21:46PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> 
> We should adjust the title to
> 
> 
> mm/pgtable: define (p4d|pud|pmd)_offset_lockless() for folded page tables
> 
> > 
> > The default helpers fallback to pud_offset(), passing a pointer to the
> > stack value.
> > 
> > Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> > but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> > pointer to the stack value like the default handlers would.
> > 
> > With this patch, Drop the arm64 custom variant that did that. As it documents:
> 
> s/Drop/drop/
> 
> > 
> > 	Note: reusing the original pointer means that it may be
> > 	dereferenced the same (live) page-table entry multiple times.
> > 	This is safe because it is still only loaded once in the
> > 	context of each level and the CPU guarantees same-address
> > 	read-after-read ordering.
> 
> That's not the actual comment we had in there ;)
> 
> 
> All things I can fix up.

Thanks!

-- 
Sincerely,
Yeoreum Yun

