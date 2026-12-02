Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5D42606A6AF
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MH7Hg1yE
Received: by kanga.kvack.org (Postfix)
	id 9E4066B060D; Wed,  2 Dec 2026 10:24:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 994266B063A; Wed,  2 Dec 2026 10:24:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 835356B0651; Wed,  2 Dec 2026 10:24:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 509986B060D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:24:18 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DEFAF1C3045
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:24:17 +0000 (UTC)
X-FDA: 85499414154.06.A121443
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id F38C740010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:24:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MH7Hg1yE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225056;
	b=IbAgKayi15XUmMHQfnj5f0zYnZ+9uCpuPRXIMcG4Iuchuo3J9oSPadaqEX5Eikuvu6lNnC
	5UBmdmPuqKf/aHUXxb9Z3p0JWhjk7j3a+AW0hfQCo8iV/lMGNVjUSa18ClFwPIUj+TPZfn
	rNbCFiDgH2JBS8AdvlmeboRMhGr+riI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225056;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hFhydpvw9Vdhn7WGChzhhH/QohnNIOagQ3tcy59GFQU=;
	b=3xmTH7QupdO+ksmUNr3beS8rz463KFNUCeKy4q8Y7GzxJCJOT+EZkVapzJf1P4ffYNH81G
	MiuJnHUyFxYKUvvey0biIH5DDhYTscR0RzaAliXRfNfbnIdcWu4nOSBCRp82MjzSIAzhgA
	NECwT75ir81rTm2deHmRhIfGemnTfpM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MH7Hg1yE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 22E3A41A27;
	Wed,  2 Dec 2026 15:24:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54F11F00896;
	Wed,  2 Dec 2026 15:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225055;
	bh=hFhydpvw9Vdhn7WGChzhhH/QohnNIOagQ3tcy59GFQU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MH7Hg1yE9jhcgQfeKcWZ3z/yN93u0I3sxzHkUC4k2eRWnc+ffuCLCljHxYBXBoHvQ
	 KH6hK7APDD+bnop+3dNRDSteC3bYJCugdCH5nnir56kMRGVDvSgLbLk4WQ01UtOSbM
	 Zq2H5Pd9IpgwzZSBJYHvbRpEKOaelmzkOaMPDzTDPXZ9cMaZTK8mK4W9ffRrCP1Ias
	 CMPsrcoEAiNGaYEecjUIoFum7UEWgSsXU27a1uzzgAimVOE0xui3cGGa8AAuiCPnRR
	 S378bvVnM4OdjwSRfslFBajtxWKZwOABux8io2KuaHMPj1LTRDF9brUvaKJFV/gCmf
	 vzgy2XimFgkeA==
Message-ID: <ed0707dd-16c0-4f65-acd9-f6f779671fcf@kernel.org>
Date: Wed, 2 Dec 2026 16:23:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
To: Dev Jain <dev.jain@arm.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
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
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
 <adf6227a-cd3b-4e08-9aab-a321b4de215b@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <adf6227a-cd3b-4e08-9aab-a321b4de215b@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 35u37bq5qc8ph7juykmo6mocbai88c5f
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F38C740010
X-HE-Tag: 1796225055-586643
X-HE-Meta: U2FsdGVkX18gZLtf/8xEueTJrxotNrBi9xMTcTzoxaYm4/DSUneM8BgmP6xKjtkRFfuPsX/43tHdcRHm3NBoRnxxIFmLWrR0MrRUMwhGmhsBEItIG1nQ85EfIDmIESCs5m8LvJKo52ksSfDTPQMTtInfKN12dJUtBe5zLpvbnV7OdlF+qb3FtmOn01fbwUB4bM3SCBGTsVZ3QY1aLXWhThJneKSGPNyC67JwdZST/GnA+bRQBbyXkHlcd2AmhNSiUDDtAmOYgwR+icof/Y1kRylkuznwJqKxt0Ic81sjugTk3E8IQJBbz5BgUnPG6tk/t/ybjrKUGELewOk4c8SHWRVKLKHRxdZoIsfhnJ2GV4JPaKXXkafC2cl4a88kSMXc1XeFgyDeFOf8b9VscBRBkRcXJgiUQMKy1ufenyeWI1dgOElLjclIdxN4K8tNrG4foU4FneKRKjAna8HUjiLMvbW0FB31tQkWwBiA8NS4X5vebOoWaJ6Y386XVYiAf1e5ycvOa2Io/HIpMJSc69m5gdp4gnUg6+E8WRNuULsrpC+mz/fHIND2NXY2IoMcHdrpBWs/X7Oq/R9/835GY7iiCIMRwtamZEzIl7mGvefJFbh0e3UBr+iRY0GBSUdSRBmjvgltuKIXDUe78/W1A3/B0cJo/MJVfKxJLg63QuZp6LYUQbtRR0yMeUOdI7szyTUO70hGBEDlG0p/WZMRBCYFTqSNQ0DJM7G5r+i4Eo0Yj/h3qmlVvWuUuAhATd8ppJ7q6rn/LeodhOZztjzyOOa53T9cKJ+3gTiU7wtWdcEsAaSW4h+5L/M2ZdEc9z5NFC0CKsfo78/RHqaoqMQ1v6LU5vVOzwEy6Uh8kG3ak8vXB4GLeS6SaowvWP/KSeC6U2+F//oFVchHgr0PXTim96EnHrLfn0buuKKd5h863ouSSG1bfNXZWVC56+5nu+FvMIqXfj8fpij1SR/3ckVPBLM
 acIE+rf/
 JFHdT5oHTyn0NLlxlQr5EvjyvaBjFbImWX9N4aErt6js4rBQspxF/4dFT0bjZL1xTRt4bkB2lG0OssRD3/hXl7k2unBWO53qw8dvt5Dc93Uwyh9+Ngax8k1Fot3zhmYOs+OB6IF+xR/gW1jltAJIKIkH6g2HLWNqauWWKiyuYhSMdqSvNv15gS30XrZ4gtZdHfp1aJTKCtKOoAK8LcH8kfA/hapimstHOPcyH7Y2LFXPKedRss66kllplr9LJ99+c9/KwdOxMZe4ZHTD6rj6ZsaMjuP3Z11SRn7hK4f2LhX/YQCyqPn2jLAJ/29KNX7GfSdRieO59OyrBbYTqJTprpfnCqM0zy9jng07sCopUGrZeXeG8t27U3gd/7k+Udighs3wHiJmm2C9gW0LFCJTD/bQjFkKXdqqyHjW4Cyyvz6tLO1NuEjBwGeP9toTZAOFDBNrcP5nj0IgPMtaLnXdKfzJdJ+Z8J5htNks3RL6iRbVrHFN28Ol+T8mgyD4vqyid/Sm3gxSqufNu3f5/zdAhZ1W9lOBnX3GAIiym0dCLldGFeiLkFdiuVSVIGncF+xaovFiXIeTvb0vebas=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 06:18, Dev Jain wrote:
> 
> 
> On 29/11/26 3:36 pm, David Hildenbrand (Arm) wrote:
>> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
>> through find_pmd_or_thp_or_none() before verifying that the VMA is still
>> as expected.
>>
>> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
>> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
>> a pointer to a PMD table.
>>
>> Consequently, we can end up interpreting the memory mapped by a PUD leaf
>> as a PMD table.
>>
>> Let's fix it by performing the thp_vma_allowable_order() check before
>> the page table walk.
>>
>> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
>> by rejecting any pgd/p4d/pud leaves.
>>
>> This has high urgency, as unprivileged users can trigger it, although
>> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
>> in most setups.
>>
>> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
>> Cc: stable@vger.kernel.org
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
> 
> So for retract_page_tables(), when we use the struct address_space to traverse
> the VMAs, we cannot get a hugetlb or DAX VMA.
> 
> But for the case described here, vma_lookup() can perhaps get a completely new
> VMA.

Yes, quite scary ... :)

-- 
Cheers,

David

