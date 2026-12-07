Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8034D606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4
Received: by kanga.kvack.org (Postfix)
	id 8A10C6B00EF; Mon,  7 Dec 2026 07:50:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8522F6B05B0; Mon,  7 Dec 2026 07:50:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7687C6B05B1; Mon,  7 Dec 2026 07:50:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 520656B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:50:22 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D5FA21A08CC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:50:21 +0000 (UTC)
X-FDA: 85517170242.15.D5B582E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2660B4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:50:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TxhINCM4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796647820;
	b=Ns38iyt8n3jlFWDUiDWTinxhAAecVyCxTolY48TcAvAg5XnUiKV3j2oCwwxMXtQMiPTzak
	Fzcv2IqevNfdIETFLwZkDOWrvBEPBzsAoPgCAtv0gefkBydE4wQGongjIor/hiu+Wtflga
	mERM2mHOjxb3U0DOLgbNwYJa3kmLYkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796647820;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	b=N0rI5c80Ih95vM6hBzBPsr14IDJFbLBkP6l0soDnFQ4f/uVU3nn3l9RpynXngXcizwK6cT
	jh0HEL08M4phNS9ohzGeUSxf4j321uXPQGf2S7evSjBnQxttpz8Zb8fzKCMG1LwHWitX9n
	tRm6MvvNmKJuaunp3KF9rhVCVARoMuQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TxhINCM4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 181E9412A9;
	Mon,  7 Dec 2026 12:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68E81F00A21;
	Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647819;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxhINCM4Lp5R9fjhvwBscrH2Ipx6cpsyRqfwTsWhP/VYEISGKKGZ5WwSWOpL+0trQ
	 AmicyryTZCu/SEx3YlJeRcKmTTsm4TOET7MKcUb0USos5O9oR1ABAfJSn9EkCd+Pf0
	 wM9P9z6qzQb5FPT/q7VjhWH0llnogNKkmY+M8QcFkk5STfSBL+vc8Hh/O7W42E07NH
	 dK94AVkW4hPIthXHo5dG4oVVAV/kaChmSpsb5tx4dIcYVBu/amh0kK6/BdF6SwrT5I
	 NhIWzTA3foIbonWTfrrlpxrE8k2eUdUdKH4X988Vx4BSpfaujpYhM10d8z5kFKFHko
	 uYPh8TcGNY0kw==
Date: Mon, 7 Dec 2026 14:50:03 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
Message-ID: <axare3cN4vYu_p-a@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
 <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Stat-Signature: 5wzf544qzqzhhury4dw5i59hsyo773hn
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2660B4000E
X-HE-Tag: 1796647819-158326
X-HE-Meta: U2FsdGVkX1+n44SyZzHyiZCZ8TVEitJS5/X0jU2GNI1oxSmqF9lse5E2ne1qoCl09bX7yze9z2ziO38m6fHp4wKwHA93ssCkFhwHzOYhiIp/WhhP0VXjEyE1z9omCZ2MUisswcnwGsv+qoNx3TCjpizW6jQtLz41aBQynbKe8lUkkKLvX/SZ2WoXBWH8yG958xxchoSuATEVZZx1P3AnFUOILxiJYDS8tMAcrGlJYKwc5+bM9e4FFUv7X5BD9bw73JOjq0sfvNKs41xdQafy2yL2OBlcrfzfNZ6e3i3M+1lPxzKSvdkEMLa33dYFfBz7uj1wpjibr4q1oxoufdBiYjDQ0E02stlcwpJfKxVavNlXWg+ZZjzi5h68T6RzjPFQt8pFpBtQ8kNY+9d3tntcLWymiPcNjtUZN6qzw2/3A7MFvvj2JVNWd+J+Rc8SWGfhmdnG1RiaWSEmYtxyVMnQ4y1EGdY22K0Eg28yaeNP+pou6HVptvNwQvYqFp2vS0SMA8DhkA1N/kChvk51Au/NCYkvhtBdc01UFIFPHUo0L7TshGaEVYxoh9KtRUKjgwHzddoUj9ji7NJwUHRMMqaOoBTStbHOkt2MPksF2QFkt3UwAgjfcscbuXlOik20fwzR/zqnnYyxAWyAAkYEmbsg5o2UvSVa7zGlmByxuQV8K+VOAC4PUTJyb5ctnd038v7ZYlfeZJt/C0TKajBNYdR2cOjfDh1efx9JgwQ2krs2XBj2Fm2EmEb2Lo+QnF7J663dv2/dFs/lXBj27hjyhDY8a+DiXqGTygxctqXG640v63mbzDDGmwsMgFnGZeOdGaEf1Krrr/ys4kCK1CLyoE9XvRB5EavpubJmUCMWQxNq8Bwb5AZvuYQ5W1iakQi+AtFWliWBfgUzJNIKafW8IlxggNmog17O+yz6fTfF0Y8HElL7YP3jdntWHn/oB78Dtf1s0zGQ3lcazEfhx85lyH8
 4GpdXNgB
 ISTJwCOil6ZiMvYWWUOMIYsKETjPULzrtvuch6VW7LScXijVB3ScnI5lWoFB8jdZnNDA6ss+ZEOPfxXzjLZuoX8Rz0xPdI7f7e6cVruHng7KrBr80RzeW2imrd78X+VS19nvmjiSH4PUSaPBemUo/eIEdb5T2dYfX0ylNISHTzr903n1eFO5/9s7mB5AGi/9KZ1DlRrHr9yZH1s7YwIHwlfLW+rvLVVr6y7P1ScpAUrrA/nrVrmGgi2XfcJUOwmRviwMbJYPw3PBOJA9939DKhkA08XOb91TwWuJa9hklBZysnKAVxE5NvKqHK5pDfH+O3iXvJITSh5P4ZQ4u6bqfSPSC4horBVUsyZRWOxnMzQS3ElEXGWbHZ2pUwZnfNzcasCPZ5wOvtV7mfVrfo4nl50jF/ej3YVc9nrhtpcca+hd+UiYtlzpMuyj8T0U+z/esXsUKgoOjHriF3AKjYiiDRBCJkAVnZrBimdJNcyZvdo+wtXIQzGg7/Fq75AFCSjL+TTsy0WAZ944bQLiDaHnQTtpraImuq3cprAe1CTgaCDwTFE7ozHks6ehOhQ93hIlBtPlsdZU26Ni6ro8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Huacai,

On Fri, Dec 04, 2026 at 02:44:16PM +0800, Huacai Chen wrote:
> Hi, Mike,
> 
> On Thu, Nov 26, 2026 at 7:19 PM Mike Rapoport (Microsoft)
> <rppt@kernel.org> wrote:
> >
> > LoongArch selects ARCH_HAS_SET_DIRECT_MAP and implements set_direct_map*()
> > APIs to allow coexistence of hibernation with KFENCE, see
> > commit f04de6d8f252 ("LoongArch: Add ARCH_HAS_SET_DIRECT_MAP support").
> >
> > However, LoongArch does not have page tables for its direct map to begin
> > with. It maps the physical memory with a hardware window, so there is no
> > way to change the permissions of an individual page there.
> >
> > Protection of KFENCE pages is handled outside the direct map: they are
> > mapped in the dedicated address space area and their virtual address is
> > explicitly set with set_page_address() to keep page_address() working for
> > those pages.
> >
> > Selecting ARCH_HAS_SET_DIRECT_MAP enables secretmem on LoongArch, although
> > without the actual ability to modify the direct map, secretmem becomes a
> > limited memfd and does not provide the security it promises.
> >
> > After the rework of the temporary mappings in the hibernation code [1],
> > there is no need for LoongArch to pretend it supports direct map
> > operations.
> >
> > Remove the set_direct_map*() implementation and stop enabling
> > ARCH_HAS_SET_DIRECT_MAP.
> I want to keep it.
> 
> Yes, for now LoongArch does not have page tables for its direct map.
> The major reason is PALEN and VALEN are both 48, which means the
> virtual address space cannot cover all physical memory in its direct
> map and have a vmalloc space at the same time (unless enable HIGHMEM
> for 64bit, but that is a disaster).

Nobody is going to enable HIGHMEM for 64 bit. Even 32-bit support is
gradually being phased out.
 
> Things will change, new generations of our processor will support VA52
> or VA56, then we can move the direct map to the page table mapped
> area.
> 
> Current set_direct_map_* API needn't change, in future the direct map
> will be above vm_map_base.

Yeah, with the direct map above vm_map_base  it makes sense :)

I'm going to drop this patch from the next version of conversion of
loongarch to the generic core.

> Huacai

-- 
Sincerely yours,
Mike.

