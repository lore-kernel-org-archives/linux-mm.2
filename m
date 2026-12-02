Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBD29606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=v81dBNLI
Received: by kanga.kvack.org (Postfix)
	id DE8826B0630; Wed,  2 Dec 2026 04:07:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D998E6B0631; Wed,  2 Dec 2026 04:07:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C89266B0632; Wed,  2 Dec 2026 04:07:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A645D6B0630
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:07:34 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3D9FC1201F1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:07:34 +0000 (UTC)
X-FDA: 85498464828.05.FB847B6
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf15.hostedemail.com (Postfix) with ESMTP id F0234A0013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:07:30 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=v81dBNLI;
	spf=pass (imf15.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202452;
	b=aUfIFwrcHtILUefaSX0c+abFl41dtNlEtUuLR92eNpds/Rb2naQhAp9oJ9p/XGR/SkyFSv
	Q2ADJGHNWlsu7Y70vJoD2LM7aWM3TTkr3jDt6gRoKaGfNUnAovSrRTQARdLryW8n3NO7kT
	yaPlHFyvqF8lsxjKOQ204h26HPjZmVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YLPqfHoO21lJVpZDLFi0Da6jQzesoK5I1oDo94TZDok=;
	b=CUvK8QamEuS4n1n3Pbpfm1RlontXxFQC7BFNQfAxHmR2gfZ1GbPKPebT7aqQzbo/ldN36t
	DEN6N+aVvCAN4zVq2/wXr6WNy+4vHwnmJpdh6DwracnCrhDuNyaiZwvQWT59/tRRaQMwHx
	CfKWbx1UlZ+IlSBmP7Z2aSnUwxVsjfg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=v81dBNLI;
	spf=pass (imf15.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796202448; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=YLPqfHoO21lJVpZDLFi0Da6jQzesoK5I1oDo94TZDok=;
	b=v81dBNLIorMWxpb2vvTiwXcEPfTAq8Fr4+C95KKKctokPq6H8My+fSYBlwg8b6Dcr6PyYv0hwHS7T2QUZR47giMecdA8DaTvoYv9dgAVrGKDmrBYuLGd4acuj3bUv8hQwOgBIYVkF0TqU/7sLl4Rvx2vO0ebqOd/YQr03BFK8Xc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG8ycE9_1796202441;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8ycE9_1796202441 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 17:07:24 +0800
Message-ID: <b802190f-17eb-48bc-a8b9-9dd2be984546@linux.alibaba.com>
Date: Wed, 2 Dec 2026 17:07:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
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
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F0234A0013
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: pkbzknzq4gwr6jq6y3n3uxyedkkpc4z8
X-HE-Tag: 1796202450-951704
X-HE-Meta: U2FsdGVkX19qE4DWgP3jkiBZ/ChINa3p5F/K5lRTyV7pqKCMyEzO7sTw+nacHNsaGEUH0RdSALdecSNCL7AOvnx2d+plQYqg7tb1JGgXyGx8bYkF7UovmQBQtJtqOQmc7a0XKCbXXAfQZ/M66zsU+gR90+Hcy3ZCIrFcQ9AcgRnlNnfZxo78XU7b77aJxVTFU189yNIMb5iHU1TI04TBLhY3aG9njb2Lx+OFzHONzT3UNqCvXF+pawIsTShHODnSzKrwXt2pfhB3Ch9R4Xam8XfUlAEEUei6Ekq4ZbdtgPqLxU9Ig8vP17eb8r9nDJSRr4DkNak7sF35qAKLxlby9lduq46JBGieSw3AKKinS2cfmG58qmCyPWEWPSQtEAmoEgUGZ/Gqa8Kxm4zKTW+YINy7zkPj5MrvhLYOVLkESPA6BHyijf5A3uWzzskRa+8zcnBNlV+8wnyMC0g3f12aZl/JyBhtq2amyUNk3MShztI3zbseBtlV1MPEdaxFzu2KKTW6Woi0z+zQcArq/y204mSjJXcZuS9KEq0dhiFLWhrJpSstCF0TrW7f8Tba8FDio1pzUbmwpEC3LXOFSLhwiZ+jsV92Na6DuGoeqdy/8YRDdNnYwUtq/mUnpJb91/Yl1ZQtKtxlx+3do8Z9CsJUGGsTMQHawa9ykY7Ue6Ptio7OrPk2KbuzfpSi90lutKgXoKPaPTzSFXoO8RZVb95kicocK84NiwOV9xymeQmva3RjZmhLDuYZZzJ/ufcBwrIuKQzp93j2PHeGMXu9cmhZwGVEJtr9Y3MemsmnRBfRi0bUdXzn5umZ4PoLFgK4R9Ci+fICQanxorLCai8jYIuRZ5oHPAK2KpMXAHTJCNOi/s3RXczViVw5qSs2PISaVHn9Zng0mm48TeEP5Q2gfy1uM9ibXZ7EDoltAqDDlRfbS7MxMlTMjhxv4cZQfo0ZNSIxRvENVFalvdErIt2qJy2
 vB76SFYp
 WpFq5g497VgVTm6RALZGm4bM36BxfDaP/+E0d3V2T3lJ8H72/zy4fSP9X1EJKEdToEUpYmTnXmxfALrLP86Q4K39Cn9vOD5Sos9Sp90GI9MdYXA4uPVBg3Ry1XmPBhjzALdg+qcs/oCOphQ7bycoON2/Zd/mDMg/micOCMcrSD/uaph+76VJw2xtsaz8blsyWAxEd3050+eEkrUbChRnHkNeS3/4MtPakF+OxKF43z5n6BsGaUti6l2MVGj7xq5fxjeNdWLgffqJ5Jx9hg08imeId3nmIFp1yvRUqFyoNV6y0ML0x/dZRib7vTWk7CkUMuhrulAZk1xMwdAvC65x/ikI1sNVncdI60EPp4Mk0P5dZB9ordlN2vw7AyX0JXMB66R9/rRWxsGvc6DyEVYj2R6o0CNDyzsw0bnMXkI99J59+MKz7LqQIl5KSyn/J86nAF373DLSKd4UTk+o6eDbN2vwbAsV7tr9ZOxObyOng/0fKr/jnuPcWDmlNdXr0z1aopaTWM/SjQ3hVwPslGFj/WiBxg+tq1zuilj+GfeAkSWRKqIV/xfMsiHUZcwsib24Ivw3papaPV9n9lklHx7L+8qASF2sgIlZxVSjHQkVYnu6zIZEM09HyOZuHmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

