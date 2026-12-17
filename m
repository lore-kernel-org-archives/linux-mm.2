Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A202606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=k+WWSMZt
Received: by kanga.kvack.org (Postfix)
	id F39A96B05C8; Thu, 17 Dec 2026 12:19:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEA746B05C9; Thu, 17 Dec 2026 12:19:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDBFC6B05CA; Thu, 17 Dec 2026 12:19:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ACE846B05C8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:19:56 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3C5D1A7EDC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:19:56 +0000 (UTC)
X-FDA: 85554137592.30.8DB7BFC
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf18.hostedemail.com (Postfix) with ESMTP id 57EAB1C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:19:54 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=k+WWSMZt;
	spf=pass (imf18.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527994;
	b=VHma0UQKBE1oV0wiW+mmfqoBO1+ajUcn9FeMk6WwV2z/6bbkgDE3n+7eGCiQqN/7UomQSi
	750OxdH7k2virSg7K8tpMFsQzBhvGKtswccEoVopbnzmqhQQyS5Je9JUCHpr0+5SMwO7PF
	elQSKUqpdIMghnzQrynYFrTxmiYwNno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s1l/VJuQWdNo7ld2aF/MKPnlZ8YxhGIQ6UKfewgeAVQ=;
	b=4dQrBXCg8uPA8JRVe4knwGrHQwijYb/R/M19O52xKtle5+e9szCqbh2nTeEEdbC423jt0G
	oH0L+DW546CcHl/ElOO+lMPu4TUkuOvx/8ala1HCrZjqOhSXLL0BDNGdJKW0OVZ9sZDLKp
	zZjCz4eFwmA+hjLFmfMc7wycNQmsbpY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=k+WWSMZt;
	spf=pass (imf18.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
Received: from [192.168.1.70] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7120320B716C;
	Thu, 17 Dec 2026 09:19:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7120320B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797527989;
	bh=s1l/VJuQWdNo7ld2aF/MKPnlZ8YxhGIQ6UKfewgeAVQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k+WWSMZtVOWRrBNcyl9Jsc/72dXu/3cFMt1/Uc1AdMHlmzt21Drtwf4kppcbCAZgH
	 0E+NsBmeOkMAqKjIGgidOG4+22usxizxyrhqqirLe3CA0QXjQuCOUk2ErUUAFftBwQ
	 txeutTokWR3YsMoUrpEAgfWJka80A8QJNVlBoM4w=
Message-ID: <898a81ae-ef7e-4111-977a-557c8aa459fd@linux.microsoft.com>
Date: Thu, 17 Dec 2026 22:49:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 57EAB1C0013
X-Rspam-User:
X-Stat-Signature: g9uc7s9ex8r8h9zsh9smetcwzn91auky
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797527994-205140
X-HE-Meta: U2FsdGVkX18mCSfbLIXBe93AuIWLI+F7UqM1/l25BacFWVKBdjBnVdmJy/sFlZIQY45gPpRTSlk88yt6yDRW5hbRXUFnddYhEM6setTwJUnwG/1ed4y5G1ngAI84i3Y6IJngk6FK8IAHfnfEJOPglE1SfPb/h7x/xbfPfmjTwdcE4cds9nrm+KMYxcoPoNQnpFQDEQ8wvbFU8wM2/9eoAOgxWejCkdrCb9ZLNjGjZ0gkf/VHmmJ1W5K/QFIcqYZi9s5vYc4gnAY7E/5vIdFNiy0OrUe6IpCarsnTwdZu6vtwdKn9YA4SrtTj170EHQzmipI/JVgDCAom3qmCI44GoEoso+jlZHxvXTs+xuzymQnOEBJhbo6xVGD0id4rhHxUrHgwWXV+Oui+ubdh2PhXClU9E37jdWsLKfmXswkTtun9Ua8lbMboT6XO/XzhTkJ2w/kyfWCLce7lE1ED05zWvtfLVTzOezDm9CAUzcgarUNM2gJM+CR7r8sEsT33TjZnHJkbbw8PCtRRTSmNdJ0lCDIpb5wzFrjWELfOjEBhc1icY3KjEPZoYkkpPuy58VyuDBKFjcRY/Nn72HFwQAkE5nVFzNSfgUf2pgVPeH5w1YKWrw/3tUjcWnU29XLhPbJJ6IihywSxpFSbDVnYP0vYyQvMg8m6pSZTWW1kNsQEImDE4rmpyQR7fzRbqrLwtdKcjKh5SiZP5b7LEQvUpmn7yZQUkhTJfOSsyjKJ42yq172h5xQaqIorhbqbwSNZbScKT4SF1+fGEbC5P2hQYf4Fq3z/uhXtLN0DHFtVE9JvgDaMKF8Kkowg7xppZbjQsPFVb+5t15cdCeFShwgdjWXlJcVt4bxcv8pXLYIt9kIILhGqk7MhX8BTEFhbLetICzIP5j8pVLEnH7VqkUNHhJ5jnwMelvZpzz6X4Ln1eeUuFrRzGTd9YfMmNftOo/tzBEQ1PUlNKCtselkbQ+Qe1zX
 OvAzj7UX
 wGToyXTBlJCuXoBGYpvoNmLSQn9Tythh8RrB+d/LQJn+ccRqSueToqvIBdAfThnmE4oPOEgYYkTxNYpLM/7d3J6PvYW5TGYInc+N/0F22kd+4tOIz/jmdB5qCRvYIWYw2VCVyTew+or+yRxQYiBX3QSbXtgO9pOQSEVoPbjgjC3f+cIDIzF60dTn+dD6vtMK3rzGcLeSM5VC3idSdODpuZphIdcIuZQ1vxkNQlme8q8XYtr+yIR1e0JX1x1FUEutGVXagTmI7xwCeryDT6IWhIS7cRmCoO2gVvballU4rPY+Na4+N7GsLMIEi28Hj/g+RJE7uwMLz4/va2tTd6eVQfhc71EaH2due8qxe5qTssxGIy7hWq0W6BlTAMlExxomnYF2SLwBZXAyIlRqc7ka+lZzwSPqbntAh+2juzgLafk4sdYvOlZvoIJb5gDonEzg5h5attkOr5M5VWNtpKrDDJKeMCHpN7VmV3TdCbEvULQNDxznZF6llIGMqS9YUx/xcrb6n19itzQ/1mGYYaWYjUznfQetoY7heHuR7xJmrTX/0RRC77MqPfnRqgMiDdscU6nCQR1iriuR3uDA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>



On 12/17/2026 1:33 AM, David Hildenbrand (Arm) wrote:
> follow_huge_pmd() and follow_huge_pud() are so far not aware of special
> mappings that don't map a normal folio; they only handle the huge zero
> folio correctly. vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() can
> install such special mappings.
> 
> GUP-fast rejects such entries (special PTE/PMD/PUD bit set), but ordinary
> GUP only rejects VM_PFNMAP, not VM_MIXEDMAP.
> 
> With VM_MIXEDMAP, as used by /dev/mshv_vtl_low with large PMD/PUD,
> GUP can end up grabbing a reference on whatever pfn_to_page() returns.
> If the PFN has no memmap, we can crash. Otherwise, we might grab
> references on free or frozen folios. If the PMD/PUD spans multiple
> folios, we take all references on the first folio, but unpinning drops
> references of the other folios: we leak references on the first folio
> and underflow the refcounts of the others.
> 
> Let's fix it by using vm_normal_page_pmd() and vm_normal_page_pud(), and
> handling special entries just like follow_page_pte(): fail with -EFAULT
> for FOLL_DUMP, keep allowing the huge zero folio, and return -EEXIST
> otherwise.
> 
> This has medium urgency, as it can corrupt folio refcounts, but only
> privileged user space on OpenHCL can trigger it through
> /dev/mshv_vtl_low.
> 
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>   mm/gup.c | 22 +++++++++++++++-------
>   1 file changed, 15 insertions(+), 7 deletions(-)
> 

LGTM.

Reviewed-by: Naman Jain <namjain@linux.microsoft.com>

Regards,
Naman

