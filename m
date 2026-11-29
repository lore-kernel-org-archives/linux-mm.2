Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4E7E606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwesY494
Received: by kanga.kvack.org (Postfix)
	id E1B926B05B0; Sun, 29 Nov 2026 15:41:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCD046B05B1; Sun, 29 Nov 2026 15:41:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C94676B05B2; Sun, 29 Nov 2026 15:41:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4603A6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:41:23 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BDA931208F7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:41:22 +0000 (UTC)
X-FDA: 85489326804.02.7167AFE
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf24.hostedemail.com (Postfix) with ESMTP id D3D8418000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:41:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wwesY494;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795984881;
	b=oKDVldKK0IDhazIpcRfj+BX1b+fSUk+q+ZYVsSTZEB/1n0ImWHUyixkL0I3sluq3h7LvEr
	Rs4atek63Ca1Hq1RtsGYZEWKlyB+3OOjMDkiG7j/Mtg8wNs8hiRAtILCTZ5t7Y6x3h22qX
	mBg9ZmcMCqLp3vaQ8PuC46WP50nrVOM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795984881;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w8XdXS0ZQeqoY1FOiYsXmmoui0VIdIdhn7QsfPJFtnY=;
	b=Bko6Z/KKRFQNrrW0WlRJ7okHtgHXsIHW7ZZZMiLK3dX1ib/Tp99uH25LwvEjvYR8tcqnFA
	EmGgwuii3EOWRUwaE61k/ETZTQ0/I+BUFP3ue0NPrYbla9Iu5H/52E9m6NmAb5RpcwkD6W
	Hn5vrQ4O/51VK9PNDNZaJcGA6Mm2nKY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wwesY494;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso8696311f8f.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984879; x=1796589679; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8XdXS0ZQeqoY1FOiYsXmmoui0VIdIdhn7QsfPJFtnY=;
        b=wwesY494RCFAeGN/L2LP/VzLezgpAi0h6p7eY/DpGf3BkWJX81q202G5M3l6oR8XsJ
         E32HYW/rNv4yJ9TOCtTMKxFEoUE6FYcRPLNQG9HTJLykSYvsW00p9pLIoTMMqM9rWIQU
         /smo+VXIUeHzicDsvb+ZfyjAARaW+RK6QfqsSPgixY06HVcJFk1o400tJN5X/eTmcX7D
         M7m1y/H5hTiL1N8ir756VXjeCXWhFcukHdlif7IMnBqg0Ngucu8Dx+5pKBZR/PryjV+W
         NlAe7k0twzj1033zQmTeJZEKZjS/L3oBdbDRb1l+gw/z3HQe02luowTEe9SPkKOBgKd7
         f0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984879; x=1796589679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8XdXS0ZQeqoY1FOiYsXmmoui0VIdIdhn7QsfPJFtnY=;
        b=qQGeez6L/LbG/OBeXXJu25PWjT6usAJYt2euBeyD56pA3qy0qWl40vlkFDs4pYmq07
         hXb0R5k0AGkeg/mXmoohrvgego45Lbb0F4NAdmsDgWsi9V/3BsLBYkmgRFqKCJajWci0
         3zpVaE3d36aJyEN0wFvSqNLaa9gWSQ9nB45eLkM+ACBWlbNVljLhvZvLBfn6iHBVGycj
         Lu1ER0Wwpof4J7XjsEkpqgWKPdBksh0B45eIDcTwtioszdsPrphKnKCrJFtWYPAnbvlu
         OSkwKZOrk7gnsQL0kxx8ZHGj0cWYA3OIkgYysa/5xaymrMAoPfmk2CkM4tQbp0kyJZGK
         h6kQ==
X-Gm-Message-State: APuU4Z9PPHTGdAa0wVWjht9aHD8vKNSyFLDcMWCwktAd6CU9kyjA7wrP
	VfzdN+lXbuE3sigUvJNERiSPuLBfpXwM3UyC7VqI05liJ17nHeb0oN7c
X-Gm-Gg: AZFdTZfl3Qr/wPbhWtfREPkX+Y8Lirl0ERBuDAyPmoDU/Wy6ZLp8guPJI355lUlSEbW
	HlgpqjU7p1sZ+I959dgJIHZAW+jfdv2LImcJi0nZh5YAqB4OyV0OVevip3bmHfHBnZuwdicsjM+
	Mog05qJOV9LEbRB24xyCFBAFGDwyW0nVmomWM6I+0SsdNFb4nJPyum8/ziCL1jLZfdm/WSLRL0u
	JVjwhYzCl+yjgZegLAmtttyfMFfgncaUH2trIyhRv9TvZscT6e8dNEIxdiJJuFYLSKNPYZmdIIF
	Z7E3i+XAq/FWBIxSpfVwfOAcP5kilNwsqifKHkM/QUgGX7m6sYNS2hUjMOUrMEgs58vKe/wVfxZ
	qDz63ZlPhNc83zYbsoO+JjP615gR6IBJbNp3HejMjNmk5NzvOx9QJO87dQty+/M2HmymiuOuKe6
	ZhxXn+kV3Ps4EcjN7RZ0Qc6akC8PLWTfatUJWPnLfG0+HQnSaxMXSPBydjR0vrry8LNy42cJdma
	BxZ5TXWAiJ+slTYKW+X1KBr8SyPEImUOKd8BkJ9OnHsUVK2LFufxbGbeMasLEPv0sGf1zqG9RFr
	5Oa5pedoQex92sVmW1YHOpYc
X-Received: by 2002:a5d:5888:0:b0:48c:4a62:9af7 with SMTP id ffacd0b85a97d-4abb70d6148mr54471697f8f.28.1795984879213;
        Sun, 29 Nov 2026 12:41:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm57584924f8f.47.2026.11.29.12.41.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:41:18 -0800 (PST)
Message-ID: <4db79aac-b8bd-4dcc-ab19-9008eeb8fb74@gmail.com>
Date: Sun, 29 Nov 2026 21:41:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/32] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: D3D8418000C
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ym3apgo1kjsqygficpntc5fp5d74jz3i
X-HE-Tag: 1795984880-633409
X-HE-Meta: U2FsdGVkX18aBIwIEJp6jHtB8qT2reRyHIVB4TjjjRkoLZDgVIicZO/nuq46M4LuUE8vUpHr+vvbV3qGJedZ5bA23vyKMWRMbh+EQ9V7Hu3Nw2kUhpGllra6AjkZDJr/IRaC56jtzfzU58n0Tbg+2SvB6CMfwV5UdTzYu3JN4K7kxzUA83c/DB/VaRpDN6s7GbK88+nUIaeoplD1Jt150LnU3gLfsM2Jm6r07ycMM1hbIvVSK5TFdH+uTKIOhD2wMxfd5EXHPVda1YwB1ypf7RKJxN8dLIAVk/ECZo5h2F+z75THmbgZRPd/Yn4sH05EVndYOfLq2M7qTzjK+nTBsUhJA/Fn/gFt8ZIQ+IXcT0sDMYN4mySWrVWVRYXHXJn3dH0oP4pESg/MXfxRNyeJfHBiw4rMACJeoph4h0peRqZGUP78t9s/Vq7MY0lxK0yCXIICyqwobq6d57f+jL/GJak4qaHCxPcx4aIO2c786GRiFWunwjtqSif7KdpP5MRx0xH/Er/jTADQWgZGPGauz6dnF9MWmEmDO1gGYEdO5foQUZNMHtGz6Mf3mTE3Rmo9b4iw+DoLlUv49ToYbeBLwCMxCg+cI1MJBsffWN5vyhueUjt0epOPtsuYzvcQBmQjQ2UkbJfJgwgt5hnjCricKUUN43B8bMbrPxgXSxNilyPgjHUTeGo3EzNzn+9R1YpRdPXt5/YlmFTkrH/UtiHgJdG60mIL20HywvcDeIxK9F4Fatc0Cl9l3hcg+67C7rcXFhfl/UHRLrPPomxTOhP2QETDDqbNB9hmJYruWnNOgSlmLNuttEuPEIV2Ii0mj/4XedphYpT3ZkFAIIh8bvGx8skT7MKQFC0EqU9YZW7ck4uXk/A5sOJWhEXAC3qU3y6vSUBLqWflEgXwDx1ZQWteq7ODk8AU3t29vQp+tW450v6/6VftOBz6hgN/Nnjb26iwlvOYsmHjXqM5dk2ryn6
 NbgseMm7
 o6RKSfaOyzSYpP7IgSoklOmzzV2Y/2LmQzg6G7sT0f5Cn/rBcutTREb6mvo3I6t4s+XGTR+U/pkagk1PRb07AHK27jaI4nQeYXLlfAOvRzm5IipZRmeHw+lRf5gZUSzi/HBFrEbPMUqJoVHeHUZq/jQkJJNT58fkLDzIxH9Ldg0i/tu1kRZCpzgNHHOOjwucCESZ+831q7KJAHqjP8/SJs2z5Chcnerv9+1lxjhit6DG9C6klNV9p4xMo2HqKXEOPp3KbXq/9Cf6673qKPmqEc29i2Q4OZAFiBpJLEPUsTAclp+41s3QtYv/r3nX01siPaZk8TaMo2ULlHA4zCNIFVuvjmbZYfNaEgW21hp2P7xFZOMU1kNPTprzJ6QmLR/o8njdyHcL1eOqeFAs09XDFLASUl5SCmpGkVbl7NDV0q5YjRJHC99r2Ufp4wWSXFtMwjXBz5+bd1oof4qjMJY/5wmTgWvhmRB72Fvuy38LE1QnUPtwE1hFMo5ucbibDtry3WNf3iZGaVjWdVCHX3EYC6cSOHVPZKICGMs5AIBOIkP45X9RHbarapDk2aCveSPhf9eV4fvz4rxWWzMXflfReDxcd+8uL71UcRz2SrFOxSWnMMuOEhf1053id46rfOv9sc8a9aZCfX3P4L2MzZbeIRRLEETREdenJk94HJwOfRXri4XEXgaRJgQfc6nlGcLcjbtrCgIN9KhMKe9BH4Cf8qkI1V1krmCoH1Woi8Dg76YsHYtMxxQitihxhS3wmWFoJByrI1Ryj1Oj7l2MrgPVfFfD6qo4YP9i4nnK/MkpGO3XrUMw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> change_huge_pmd() and change_huge_pud() temporarily invalidate huge
> entries, for example during mprotect(). The invalidated entry is not
> present, but still contains the PFN.
> 
> On x86 with L1TF, we invert the PFN of a not-present entry, which for a
> PFN at or above l1tf_pfn_limit() points into the lower half of the
> physical address space, where RAM might be. That's why
> pfn_modify_allowed() forbids such entries for unprivileged users. But
> we never check it when mapping huge PFN entries.
> 
> This was not a problem as long as only DAX used huge PFN mappings,
> where all PFNs have a memory map. But vfio-pci now maps BARs, which can
> be at or above the limit, with huge entries.
> 
> Consequently, an unprivileged user with access to such a BAR can make us
> temporarily create not-present entries that point at RAM, which is what
> the L1TF mitigation is supposed to prevent.
> 
> Let's fix it by not mapping huge PFN entries at all in
> vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
> restricts PFN modifications, and fall back to PTEs instead. We clear
> PTEs instead of invalidating them when modifying them, and mprotect()
> already checks for PROT_NONE PTEs.
> 
> This only affects old CPUs that suffer from L1TF; not worth optimizing
> for.
> 
> This has low urgency, as it requires a CPU affected by L1TF and access
> to a vfio-pci device.
> 
> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/huge_memory.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 0b4834f843c73..38b16333d3987 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -1732,6 +1732,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
>  	if (unlikely(is_huge_zero_pfn(pfn)))
>  		return VM_FAULT_SIGBUS;
>  
> +	/*
> +	 * Disallow huge mappings if we cannot reliably temporarily invalidate
> +	 * them later.
> +	 */
> +	if (arch_has_pfn_modify_check())
> +		return VM_FAULT_FALLBACK;

if I'm not wrong, that only checks the CPU, not the PFN, so
drm_gem_shmem RAM pages lose the PMD mappings too. is that okay?

-- 
cheers,
jose a. p-a

