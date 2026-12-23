Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C513606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTjvpo1k
Received: by kanga.kvack.org (Postfix)
	id 787C56B05BE; Wed, 23 Dec 2026 01:19:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 737A86B05BF; Wed, 23 Dec 2026 01:19:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64DE86B05C0; Wed, 23 Dec 2026 01:19:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3052E6B05BE
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:19:41 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 89CBE1A0630
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:19:39 +0000 (UTC)
X-FDA: 85574246478.16.76D6C95
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2310F10000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:19:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nTjvpo1k;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006777;
	b=phk1fC5EMThPukTUv2Ba1UjLoFQTJmnSWl7E8tc80vHnegMB1bq497xykdTlXzpfO4bwSH
	7CRfqA87F0kcRS+Xc3GTiAXjAPLmdusDLfeOLjNu5Ab2GX2D8rPtoR3PTGshRDFHji7b5N
	9/eMa6hF/Gir5qEAEqYjBi6oJt4eeIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006777;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=flEyor/lJ0CsluzUlFVLCMUarApB6TVu6pv0XVoyWTw=;
	b=1s17J9maweNK1Zq0OuGQp81mqI9cGLBRlBWaY3lEJzKtAMCmH9t6ogEkmP+K0rBDN8SgcD
	AOEQrkCj+ZUKFibsPl3L4Tf+Nw/It4aNfwcUYYpC5FT0EWSg6Fm860anQ4Qq/mMnVtTPQ6
	2PpdoPdr/KDipWYs+KejeZ88+9pMo6s=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nTjvpo1k;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E5D140414;
	Wed, 23 Dec 2026 06:19:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877F71F000D9;
	Wed, 23 Dec 2026 06:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006776;
	bh=flEyor/lJ0CsluzUlFVLCMUarApB6TVu6pv0XVoyWTw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nTjvpo1kU1bGDISTL+IxQvfTArG5MN99/NxmLgqTrtq9qPCR6iMbz+pqYWXanYeCa
	 LWN+lP7pqF/bMjXjZNKbT6e9+NtBN7nNLXNsLeOuEXnAsEx0vujK8SM6i4fWMbzzsB
	 apJVjKKIE7AUGcHYWCbV1Qhmnd0eId2KlpWOlFR2sh55Dvc3h9tac5QG9/LBeGMFP2
	 PcueFKlgOYqwi4Ea0x3OcAiBfOa9+DNMBLARfj/+z5v3ZGYxSoqn0djtni7gx9kUGV
	 ny5lN5ICHgG+6gCpjkrYDqWsnmNa56STGjmOAZLfHJdm4gmzpkTvmkDcqQ5/SZlxxu
	 +UNgB2LxQ5mow==
Message-ID: <4112cb80-5275-445d-af95-bf11eece979a@kernel.org>
Date: Wed, 23 Dec 2026 07:19:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: avoid stack protector and double pte_val() in
 vm_normal_page*()
To: =?UTF-8?Q?Colin_Sch=C3=A4fer?= <colinwsnm@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Anshuman Khandual <anshuman.khandual@arm.com>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261222231703.319357-1-colinwsnm@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222231703.319357-1-colinwsnm@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nkfjt8rf9fx6izcqkzb96y3mhxhkxmgk
X-Rspam-User:
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2310F10000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798006776-253869
X-HE-Meta: U2FsdGVkX1+6BzkgRQMa251XgVhNJ6puTX7D/pw8WbsgDLM4fBKomH7Mybdy5rc3RkJ0fYFcByJS500FlPFEIwznLkDMLsmVA0n3wncbfBxCTW6PMOXWafGqgf8Fe7mc3ls9VjVN9LkApqBcNNGG4dmvEooDviyqVrm1BPzf1iAvutIWLE2GCKYxcz2eHBOFa5FpAadbFjmwiJWspnqKxYDMojpWDLuonJ3QXvvfYqY0wmk34NV0by96yaPxNbWgB5wXl0c2VowIZQrqT9qBo1+LCV018FxPzZwaBRHpU7PIQhBRaADBv0hpar+s9PlhhDgoVmCLjxiQir/97HTEhpuP3EfnT54SYVFLrLALgfATGKdoaVM6rlfUquayWzb+/zx1DwDJuXHVUEtLI0Q9aeVy6CZxTy+1HIHcxj0hwOr72HkB+jQ8o7NdxmqbfVt63NiRjq5dw/c1a+aOcswGVozgn0pskwJjs1GhxOKq6M9BByVcYZCHWdjq1nrVlcGiX/lJoo2O+U+Hems2pCGleBnp9r2HBIaU7eR7RolLJU4ME5xjrpwkR1gxDoiZys3T8zgqT7uQsvuUekZbZ37kSy5/xf/7xqKkAlmV/oUYm0QxB4Vk6QWW3x154lv24j03DSBKsJLWTvZ7EWyLHjnb2pgMrFHUiinlhsXtv8GzVbUiiw9p8v3hm4RWIpB8PMENM3MrrzucgzTxBtLQ3XrSdJBy9ibLmNYucMmi0lcWWlzo1yNlZLtxmHFf6vD8FoeGSYq5mrVRTp71NDDEG0oDL8TIy+pN0ieqmqkgWNLmWooKC5OBFwyZ7HSBCGEWTKSfuEVeOL9TeQezHEjTRLa1s9W0EoW97KTN/gH5B4rasWIBgAVaXIN858GG58fjyrtsaN5wN4boajgOKl8cDEAYfL0yuaQoFTpKOqVqmiSTT2pg5AKiMdd3l+oJChwbwbAvpdYnyZiJuRwYNI8dSJf
 7Q0egGsY
 MBnbq+Fn5em2XIV2Bc56KErJlvnQweTn6PXPEbX0NXY9kLacSjCJyA+zEJzfR92ygqXOnulBo8vR7IandXuwW0hT5ztnYinkW9KQ3GhhkYVVjLLc60viL+ATQPsoj5KOIob1Kal8fOU/bqHhOpx6hSa4wdTf07EIteXeqGznBsWyZgtOVMO4O3X1loeXmCSnlody5oLLI/T6b5uFJP1zuSRvQw5Zw2o44DzKpM6uK7T8ytem9bG7O7o7OzryZoDDxfweKLbiLApIqxf73liJb3QiuIb3Mav8MUlmeUe7P0duq31/3iZxpuf9iWp8rvQms4EZ59e8+PU1crX857kJ/CeoWPDIYmQ970kqn0sdv/Z5PY+ub3y5ycfDJ/JLcIO2QongpXNpVy2VSv+HLMbvrztI8c7QjLE/ptDqIYjznsv5/Jkq3vN7L1kJRtloiNFU/ZPL9NRqAGqgIJnPqppUWJ3LWm3alRI3UudYpz5o9W/Asako76mgphOlyQNqO0JtyhVzkRAC4xaBpwmHrD42UcQvYpvFbBz+lSwLnDG8+Qb9i/hKxE308+9QfFPIEIkjn7Ho1i4BMN6N60IU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 00:17, Colin Schäfer wrote:
> Commit 092836fedd82 ("mm: standardize printing for pgtable entries")
> refactored vm_normal_page(), vm_normal_page_pmd(), and
> vm_normal_page_pud() to store the raw page table entry in a local
> variable and pass its address to __vm_normal_page() for
> print_bad_page_map() error reporting.
> 
> This introduced two hot-path regressions on every call across all page
> table walkers (munmap, fork, mprotect, gup, smaps, etc.):
> 
> 1. Taking the address of a local variable (&entry) triggers
>    -fstack-protector-strong, adding a stack frame and TLS stack-canary
>    setup/check to vm_normal_page*().
> 2. Under CONFIG_PARAVIRT_XXL (enabled by CONFIG_XEN_PV on distro
>    kernels), evaluating pte_val()/pmd_val()/pud_val() up front
>    duplicates the PVOP_ALT_CALLEE1 call already performed inside
>    pte_pfn()/pmd_pfn()/pud_pfn(). Because GCC emits pte_val()
>    out-of-line, ALT_NOT_XEN only patches its body while vm_normal_page()
>    still executes two out-of-line call/return-thunk round-trips even on
>    bare metal and KVM.
> 
> Avoid both by having __vm_normal_page() return ERR_PTR(-EINVAL) on
> corrupted entries and deferring print_bad_page_map() to __cold noinline
> per-level helpers (print_bad_pte(), print_bad_pmd(), print_bad_pud()).
> Because __vm_normal_page() is static inline, ERR_PTR(-EINVAL) folds into
> direct jumps to the cold error path while preserving arbitrary page
> table entry widths.
> 
> Benchmarking /proc/<pid>/smaps_rollup in QEMU/KVM (-cpu host, 2 vCPUs,
> AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_STACKPROTECTOR_STRONG=y,
> CONFIG_MITIGATION_SRSO=y, median of 40 runs):
> 
> With CONFIG_XEN_PV=y (CONFIG_PARAVIRT_XXL=y):
>   workload             before      after    delta   (mitigations=off)
>   anon_4k_priv_128M   0.857 ms   0.736 ms  -14.1%   0.235 -> 0.199 ms
>   anon_4k_sh4_128M    0.893 ms   0.768 ms  -14.0%   0.250 -> 0.224 ms
>   sparse_4k_256M_50p  0.892 ms   0.769 ms  -13.8%   0.252 -> 0.227 ms
>   shmem_sh4_64M       0.453 ms   0.391 ms  -13.7%   0.128 -> 0.118 ms
>   pfnmap_sh_512M      2.047 ms   1.510 ms  -26.2%   0.497 -> 0.446 ms
> 
> With CONFIG_XEN_PV=n (pure -fstack-protector-strong overhead):
>   workload             before      after    delta   (mitigations=off)
>   anon_4k_priv_128M   0.608 ms   0.568 ms   -6.6%   0.186 -> 0.174 ms
>   anon_4k_sh4_128M    0.657 ms   0.609 ms   -7.3%   0.211 -> 0.200 ms
>   sparse_4k_256M_50p  0.647 ms   0.590 ms   -8.8%   0.210 -> 0.196 ms
>   shmem_sh4_64M       0.328 ms   0.297 ms   -9.5%   0.108 -> 0.098 ms
>   pfnmap_sh_512M      0.945 ms   0.741 ms  -21.6%   0.324 -> 0.266 ms
> 
> mm/memory.o .text shrinks slightly (65758 -> 65724 bytes, GCC 16.2.1).
> 
> Google Antigravity (Gemini) assisted with perf/disassembly analysis,
> patch drafting, changelog writing, and the QEMU/KVM benchmark harness.

Hi,

please don't send non-urgent stuff during the holiday season, as it will be
ignored. [1]

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

