Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09988606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVQNovTp
Received: by kanga.kvack.org (Postfix)
	id 0FC326B05B3; Tue,  1 Dec 2026 07:04:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AD0D6B05C9; Tue,  1 Dec 2026 07:04:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB7A76B05CA; Tue,  1 Dec 2026 07:04:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C2FBF6B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:04:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 49E0CC0E95
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:04:08 +0000 (UTC)
X-FDA: 85495280976.28.5BCAE74
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6B8B312000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:04:06 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TVQNovTp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126646;
	b=5awNwAx75afb4dX4eIN0oksDGdKiyRs+yc483n5u3phvLR0+1BtRrHM09F8v774dSHoeMI
	OQpuKrivr/RmrdsE5Bm7+i0iWumFHjnQfTgiXd09/jAP6vW+G8rgp4p8tdUVj28CaO3HK5
	N413njLWX94n+ha3q164NJLYh1gaJtM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yzPR/fiocNkE92MuLr6NBcN/QTeh3EqhJLjLyiMlj5Q=;
	b=1v/gsdQth6wb4cwAeu9SiQyCkGYHOsKbQiYtpR1aChT5cym8NfzxTY3a1u8zdf2vHUJHOS
	8dMR7LSTSRk1Lg5JhRgy/bhzt+Mm33zUQyP7Fnfi5MtvfZxCjgRTkWPeDWvC+bI+PU7bNb
	N9Fbj7LmNm2DV5wEdicUbu9up4L3P2Q=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TVQNovTp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A26F4436A5;
	Tue,  1 Dec 2026 12:04:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985131F00898;
	Tue,  1 Dec 2026 12:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126645;
	bh=yzPR/fiocNkE92MuLr6NBcN/QTeh3EqhJLjLyiMlj5Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TVQNovTpdSfUA+U2/ntjqyOfW8yXS7hRbXCZnuHE21iwva2st5FuVt03bvtRHyyTA
	 YXEnX2uGEWXRQEXsoBsSpftJB0mU88RpTSeRIXL+msx5AOpS3mTkqg+7QJ3kiEIUkP
	 2Vg9MSFitDCVcrlikw3qfEFVC+xTrujvKeQu/LnFQ8gD/ZwbaUhru19hzA2tC8EttD
	 HRN0TSw5OzAwbox/Z4ABJKVYq+eIHTFKMe77hQeaqdwo/ArqOI43WbQu6w/5HpkXI4
	 GcNNJorGijAoPvduyDOOdFwRXLDCUYoUQbZuarYpeuu7/s3/vaJcQlWUws7OipT+8x
	 fjMKRDI0sbFIw==
Message-ID: <5466bb7e-d6d0-4a87-8b3e-e5532117a983@kernel.org>
Date: Tue, 1 Dec 2026 13:03:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
To: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: qdxswy95puuan83q9achuqh1zf7qsrjc
X-Rspam-User:
X-Rspamd-Queue-Id: 6B8B312000C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796126646-59733
X-HE-Meta: U2FsdGVkX1+LzzAxqTiW+nIJSrL32QsaJm7Kq2V8D4saj3CWihL3hA5Ct+kX/FJAU343r1KDQKU+Aqp++cFVRcqdM/EqS+EDeSG+hzE8QiL1jTba3eNA3lhCvllS4bvNaA0lx+fS8Lgppqn89OGTIUDh3Jpi7tPISmX5/Lk1ibJyzcMRn9BX2pW9AqTiN6CXnJ1nE/0DUaFnrjkBaf20IvkNllLCqUxxMgLR56APRuJGkE5w1AYYuvcqaYOslUA/6ctRA4GDZ7TT0/9ZkGu1g8pmfqf+mu3RExumlsjEVDQKoUXigrmfBacVE0IszQH91zBmkHGUqLspU97fL9rHK12rrP40atSAyo8xmXBtT4T2+K0SIYY23RD3rStqSdmb+SyZXjyfm7dc1gyswdP2thB+fj+gCvjkJzTi9pDBRc6ZxeOphWZMb8P6l0bgYz18OcGEJ3erWQGrtkMm7JIScTxBsGae+unL2/4mgaCLvQoPN92KINTqlWneNMpFcHwCkEZK9WUDYxY/jK8NEQQbfHUosNdzv4G7d7sZvLeYQ0ibkCvjPhTJR4rJLEAkrhikVr3eOYJUvqNZzmMGMS1WExpGFYC6H4h0wlxSlo9y01si83rAlMru9IPPSBxwUMfTiej0MRlITSiJFv89vkVMTynGUEtE2Y1NmMPqYWWrNRjm1FAkUgmXB/O2hvHR06S9OrGu1CWBCdfUBBct1T5L3Wka6s/5J4F+VNayFVZsNjuDFA0tmJQ0BCJVnfMUHEOIS9AOYzV2O1D9GAu1PFZkpVg3DemH+n5kcs0fyXtfhNjWEYf7u9yu+40CrJRTW0CTuzlVR1EmZCTHhnetaINXa3mNInHv8VlXRsFkXwmiq+YcfSLl28h+Y1sdzp9JVueCoNAmT1i7AQsrRusofvkvCtq+TQhDdRBBAWf6jACDfDBz+x+oLFD9l24vcglXiRekODNXaFQkfTVSSS3zK18
 HdtsT7M7
 ZggNO8JmUJYq1s/mbmlOxF3qdykYRSer2GvFiExrR1UCYrRjwN7dOoN8Zn/jIi4k5762dGtadmBM9HeOI9E7Ut3srF4MaU7Rqx0U2sehDl/9GeJ/xLiMLbGAmLd9BaK/+0vNt/bfKq+hIfnwgxCavfEa3uRca4eixcULCCRnheHmkS17Ip57e1tPF6q7ZLocYitBYnKrKp3ZSqid9ifagLWgwVU2/PGcdBiG93zGZbhOjOCFeAiPg0qSxngEmtovc+FkFC0XK1e9AzBPUlr/3089gXxmR18JLsivakHpTlpkIthf+YQN7Ad2Ve68QgZg4/hvDZDBSzKGNZKm5CXrVlvxlrosnC6qIPOInUxKqRAfKwDUWgsFEmY3BfBieax+KO0k59Aj+kH1qO0s7nVOWGWEc8QuYx6Yhj2silSmaml78M1SSEi9mAIdwCXyDsj9M/jRy8q4RYI4taF132L+5d6LoNHgUktNSrWqWn5PxfNt5z256qBQdxcMkLDPpQqRRZqNx8kT+V+eih/qSKne7rXQC7wB6vUOc+XhU4R7HhtOsGFFczbrmEFiFvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:18, Yeoreum Yun wrote:
> From: "David Hildenbrand (Arm)" <david@kernel.org>
> 
> Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
> that it's missed to define pud_leaf() before, allowing architectures to
> unknowingly overwrite it.
> 
> Still use static inline functions (type checking), and while at it, just
> use "bool" as a return value.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  include/asm-generic/pgtable-nop4d.h | 3 +++
>  include/asm-generic/pgtable-nopmd.h | 3 ++-
>  include/asm-generic/pgtable-nopud.h | 3 +++
>  3 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> index 9a912545a7b92..019c3f074b771 100644
> --- a/include/asm-generic/pgtable-nop4d.h
> +++ b/include/asm-generic/pgtable-nop4d.h
> @@ -22,6 +22,9 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
>  static inline int pgd_bad(pgd_t pgd)		{ return 0; }
>  static inline int pgd_present(pgd_t pgd)	{ return 1; }
>  static inline void pgd_clear(pgd_t *pgd)	{ }
> +static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> +#define pgd_leaf pgd_leaf
> +#define p4d_ERROR(p4d)				(pgd_ERROR((p4d).pgd))

I think p4d_ERROR etc is gone now, so we should drop all of them in this patch.

-- 
Cheers,

David

