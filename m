Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0885B606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld1ZluqT
Received: by kanga.kvack.org (Postfix)
	id 219DB6B05B2; Mon,  7 Dec 2026 18:18:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C9FF6B05B3; Mon,  7 Dec 2026 18:18:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BA496B05B4; Mon,  7 Dec 2026 18:18:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D6C456B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:18:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 63505120B30
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:18:45 +0000 (UTC)
X-FDA: 85518753810.05.70928C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6A108A000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:18:43 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ld1ZluqT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796685523;
	b=UWyiSnovhouHbMVoqUilR9d5SW5QX6lb1Ac0gbljwtLnZW002Giys6N6A12KmpUII2CVpA
	YSuA6FwT6sJtoz3x44orJr88KbSCWHMmidHiUPHRa0QCiDxHifDBT/4b3K9k9bMCNqIZl9
	IyH5dRB/xz/aj3w1RnTJ1/A/ompZzJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796685523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l/7yxYB71rtHZBE8ya73dPKHZoZ4xYYHUGsIYRrDYKg=;
	b=y6tKDlfxLAHdrUUTsuyOn5G20/uZnUfK/dk+lBAP5u4ut54T3T8rJHmIYerTXxyGcjhJUY
	9zYStMjWpPDHKv18Zsg9fBX/wL/P8o9RzOph5GrYKpVxzhYKxiDV9ErYDfodfYSjNKiQ1b
	8RbR7G9oT8RqoHOtp2FPUgOwUBgtT6M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ld1ZluqT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC5CC60CA9;
	Mon,  7 Dec 2026 23:18:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86EC61F00A04;
	Mon,  7 Dec 2026 23:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685522;
	bh=l/7yxYB71rtHZBE8ya73dPKHZoZ4xYYHUGsIYRrDYKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ld1ZluqT7AxmZ5JgAtPzA72F1GsTjLol5miQ3+00IKUxp7jA7RxJS6wnst3Rr19Hz
	 XNdxhx3fjxhmSIzhHUY8eEV96mO+knpQeQuBrUQWdutxEwVSUUTs4ooYWU6InuE3QA
	 9HYOb331hoNCMglqfVE7sT8WkNWtzeCJZejrKV/Hhm1srdTqoC9E+jIWeGSWtppofU
	 KK8tG8yQMuv+OgFnKwvsGzMgZLRP7Skm4Te89mVNrdqwXU1cLF3IrDFH1mSLTmkaHg
	 rJYQHuNgVPIsHtpk06jYxOM5RM0J9WfSmEseptXxlFTck4gUi2TTwJifKO5UcO3pxn
	 xHk/4e8BzUQwQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 4A992198003A;
	Mon,  7 Dec 2026 18:18:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 18:18:37 -0500
X-ME-Sender: <xms:vz4Xa-SBZg0kPqu2QdlSgyAgebwWniSW8xl24FBJ78pKkVw4CQqL9g>
    <xme:vz4XaxPzNPddDjo0-yKNVSSLm0t0stryktXmgrcCBYaaFcIZpJX7zYXJ0gUtkzENA
    ohIJVtDnU0U1MkSvNF_Sgx4otGU1Yb898n-oPMmTUdtFlRZKrVn0Lma>
X-ME-Received: <xmr:vz4Xa6iZNNSYOlJ7TezltwlJi85Xea4gf0DwhrD-59zkLsfX38gaO_cRRNE>
X-ME-Proxy-Cause: dmFkZTEwyDDINFhHiGYLwON/oO7xGjQtvMO5RwjpZh/Qf9ETSJEW2LsWP2o5I9lBg/qymX
    qzuUjQ9hc8K+BXDNqvGT/DoT+xUB41j5MT42UyC8ixBhlW1OjmdB15xfvL4jcTuhYzQ6CQ
    5gucGuRLGzXUBMqvtwAOD1jjZx/zoBF3r+gGMGjIjIfI5FQPoqOkYmQqOQXGRqyyssN1SF
    k5old62QHh2X1c3p0KQYJSA80oiSE0YpwrOIeO5FMntxpoYNejaEwWoRVY64VQ2g9i79ck
    Ncl6h4xjepVYFKcfqy8GrMAnQsFT/BV8nCjSCsrvHDyMvQza3zr3WQIZajVRzKvAakUfNB
    ty3fBWw/Q1E7Ab/aysygfbUMcwv68Xa3lNQOseTz4Ij7f9BBSiTO5x6kj2FWmz2QZM1BTd
    mz4X23lqO/nSF0jhP+5cfMxEnvaB2EFumnTkFPNxkXo8dyMds/dzQrYMWWF087cBAe7M+o
    CKzCQ01lkdrCHbFRH9UkJ9GLimG7cONNt+qU96yYP1PXhanS/fpVSlE51QhztFM/gtUn21
    H0SIo0qeogo6THCtIk6ZwdnEYMZfSgM/LCa0+xDjdTv5C5LXJh/Ia/aeRDqzKByCfxjOpK
    NFlBkhM4f3TtmZ1NrcN+jmAYz8ezbmyd4x7nlaDbInMneEXs4Vdo6Nuzs6/w
X-ME-Proxy: <xmx:vz4Xa1KFC4bmp07tEnnzJNR08SQfgptUmalJuwZ7F5cjgRBWTzXY7g>
    <xmx:vz4Xa0B6SV17i1I_x6TgvLycAbfLs5C8hFqSoODKa-CT0Knnl1MrZg>
    <xmx:vz4Xa8VvjQNWfz906GkRjAnPW2JMxB-Ky3qyEZ0rU9zEciQco5SdGg>
    <xmx:vz4Xa7IC_kRvmxGwExbxGGTo0XcpxWUbMhKsYKt4rJh7-zJk6aTbvg>
    <xmx:vz4Xawi4TjdJ_PL0IL9O-FJsfyWpeYI2gzbnIdePKa0S7BKSIgECZQUC>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:18:19 -0500 (EST)
Date: Mon, 7 Dec 2026 15:18:18 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 07/31] mm/khugepaged: check the VMA before walking
 page tables when collapsing
Message-ID: <axc-HI80tfXMs1uH@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-7-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-7-9aad65727632@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6A108A000F
X-Stat-Signature: pyg17nk7j7nhqf6wsaeph3fghtre13d1
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796685523-422483
X-HE-Meta: U2FsdGVkX1/TlzEWHsJimVrWSHWLozihL5QUu5lBsdgVeWuF+wZT/x2G5yf7vJ2IQ+uolTyUFzntZ/dOD66A9JriWIjG5QNdoIhJz42aUzvnDaRWz+oTNh8Cpe4ddd5eKMXZ20aVJhpxHjcTNojE2YzSBbp1hlmbGtP6cvsoFHPZsdVOF0CIinlsULGKFTdTe7Lq3WUnCU8me2Ltgp4hriGA8FlnbdKUzeVYD0BO3XWv40C0YprY8gPcdtPGodtUv0iNPz8717Yxf6MXdnIQN99iUoWt69/lU/W3VKOVHSgVdCFJ5wZg9Ld8s9cDQweuKaBwUDREjn/bUCm77VftzPCvEUoRLEBX+ubPYxHlBVDhZztXIHSCN4ichuL+Lej2z1t/HEiTTzBa0huwNbRy9BX2rRc37xKk5cgruT9wbkQ/4a0fAelHOTnOibGipsO2vR0VPUU0t3L6Ug+TUTiuh3N6T6rZAaKSvWTP/8QurDs8Y1iy6ARJQcIU0OYu2tpiVF4hOSpELJhDgg49z5BCJQHGONPopqXS0UEkWmaqSTLbzHQDoNhIHSso/gn/UNQBMV5aHK89RnvTxDzd4VXz9QpGJGXf1RBWp3d2rhLiZu2EAPv5qY7eZAmi+c/ZyKiika3xhq1LGdY7iycImAArOPNj11YBjpyg43BRAwvpLt4aQvWDaczQqR8m26j/yKhCXb/UXN5eesJybMy1gItfmyBlcDoxEsNODx4CHZN2Uw3GG8FQoRniTnS2+MflooJWehmpXhUB5VPh4au1gbziRkGRSxpfVYHQIYaP/eaI9Ckeb4VNZNw2LKFdl+NeNz7c4N6p3me+INQTj0hwTl5ZUkdDeNlpZ+004qbtiYbHIRrrC4TwEWiuAiEh1UyH1pDhJoENlVqwj+wAFm/ARO5ETNShHqYiKxnc+UY9sdNza6YBCBUPI62Qtnc+lEWIa5iV/Vf2SHCpV6MmTyxwhta
 i6L2CjKt
 46epm+aN73NBbKSRXX+XKnERQy7UxZ2WYWEyYmOL+e4bkNxfX6GuIMqAj02yF7z4nLYJ3fBwQFOEDnljvG8xv3GMQqqayMOV/GWvCfF88A/dykAFGV/2GUpqUcGv1LSb1mo2/2nx/fjXhWNLKM3hjh6Cxf0O1okyM+/foK+1ejL9L7q1oNBMSr3r7CQBB59C5bSTRutDYXsSMMSFqaqzmJ/UUJ2lNvRLBGZPrm0C21YCoOpeviXpTvM5Q2yPboMlPrEW9hBtMzO8J+OyvhFzfMeshDNsdV+fyiEAjxKFnX4n8jo53vD1Lcr+1M3ItQ6SX4Q7y8nDf8z726QF7dxgyjdKWZX/GkKkwfFWKhgKMrMGIo6vZkuwj0eDRXh3h5deAHeAzpBQ/Xv2jIR8K61Fe+NB1bItz7t/029HdmOxYPFvOk+Oka7ERPNIMAkB+Cv582GMoE9jRn41VdLq4ueFvOQkcCa++dTDgcnHDoZksjIBw/FHLr9cB7USzcGwQcsfABXAAzCNDI5O77e62ePf0qKC9ouHwuznEw8NoTZkkRMTMalIiLu6xxNZLgA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:58PM +0100, David Hildenbrand (Arm) wrote:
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

The patch looks okay, but high urgency gives me a pause. Maybe I miss
something?

As far as I can see, the bogus walk ends with a single read:

  try_collapse_pte_mapped_thp()
    find_pmd_or_thp_or_none()
      mm_find_pmd()
        pmd_offset()            /* __va() of the PUD leaf + pmd_index() */
      check_pmd_state()
        pmdp_get_lockless()     /* the only access */
    thp_vma_allowable_order()   /* rejects hugetlb/DAX/PFNMAP */

For hugetlb and DAX the leaf points to memory in the direct mapping, so
it reads 8 bytes of user data. At worst MADV_COLLAPSE returns 0 instead
of -EINVAL, if the data looks like a huge PMD.

PFNMAP looks worse: vfio-pci can map a BAR with PUDs, and __va() of an
MMIO address is not in the direct mapping, so I would expect an oops.
But that needs access to a VFIO device.

Am I missing a path where it goes beyond the read?

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

