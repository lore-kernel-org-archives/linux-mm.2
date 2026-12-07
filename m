Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45E92606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJivQBkk
Received: by kanga.kvack.org (Postfix)
	id 893B66B05BC; Mon,  7 Dec 2026 16:39:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86B9D6B05BD; Mon,  7 Dec 2026 16:39:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 780E46B05BE; Mon,  7 Dec 2026 16:39:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C7336B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:39:03 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B898D140A10
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:56 +0000 (UTC)
X-FDA: 85518502272.14.5EF44D3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id AC76B1C0013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:54 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZJivQBkk;
	spf=pass (imf18.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679534;
	b=nfsfdeDh42HtphPztEBn8ZABjAy3OVIjXu4zGBIt3cD6GJ81J5F01PQimh0+D+wf24wsxK
	LxMvWp503gS/Dqdegy9OQbAiNw80+SnU0kRH65RA7AYUAnyxMvxYJcsC+IO7PZ8VZZ6C6R
	4c8iLuXUbTzzn+nYe6conAy8UtKd6uw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679534;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w5lLnoLFcwgtw4+IpwzazWfeEtNRzQ5V43HfJyY3tx4=;
	b=kgKh01HDGKuLn394GCTVr93lfR+FUpzg/mxROLT/IXpEsnibACQZdy31jRu9w3FqL3MCHx
	+ezsEeynhmy7Vhmx9iUkpnMgTuVAV/RB1jz1ztItJ49joTBQAtaNdbBJ681pt34GMBCH/A
	VRWQffOcn2SewwJHwIzixCYI+Sb5nQA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZJivQBkk;
	spf=pass (imf18.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3F294577D;
	Mon,  7 Dec 2026 21:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1404F1F00AC8;
	Mon,  7 Dec 2026 21:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679533;
	bh=w5lLnoLFcwgtw4+IpwzazWfeEtNRzQ5V43HfJyY3tx4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZJivQBkkTTCVL93EsljitkG/ag640vzgqHWVfJPFV4UfRIwBWEOLbqR6wJb0wX/v4
	 pf6ONMQ6l5DWjvKGTLBCO59zSPg5o/Q5jhQQvnkyF0b9x2TnnUoEabMNw0lk6dt5aV
	 g1/OETubC1RIvXFwoGivVKJkou+nWHkDRDjGC3JbzHys4Z0stnUt4Mo1QL4G6MIc2x
	 jvtixFnusoEy+9e4i3E2zH+RXzDOK9cTRw79aIilL6uGcIEarkP1/eTlrBR/rbiT0L
	 y/BGWe3HuuwqDwOXLtvFL/kp+P1/EbdWubPu3EKCr3lBnLIJuywz8cLtBxynUS/juV
	 483k/e7UqELaQ==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id D1D62198003A;
	Mon,  7 Dec 2026 16:38:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:38:48 -0500
X-ME-Sender: <xms:WycXa3mB8Vj8a36cKdCPC6pAphrYdva42mjFRzFRmiP8K7IVShCROw>
    <xme:WycXa4Cp-0y53_dlpiJLQU95M8SZeTeRT49fs-H5jDI0Z2zOxYcfGINE1In_Oqm6v
    3TaBaHHp94Iug4U8g_2syOvQsol1dRGMH7MDpssi4SzpVWE7HfyJ-bK>
X-ME-Received: <xmr:WycXazEMtp_AkfYT8kZPQDVtUwTdFXf48di6dFPAb3BzXqE5GLklSJY9SRQ>
X-ME-Proxy-Cause: dmFkZTEtEv8u8Rk9qkijXrcy13YDcdlgomkeKggXhUIDVUNMb1UNnLJgIeUnqO2ueTGQkU
    sL9vcQWSHzcblQaLvOGjyRt7QFi7zcbd1wl7MAMjAm7qNxrnzu260AYFiSitM8UL6tBMmJ
    3UyYkqVK/engmyt7mf6y32/XzUqe91Rt1hqtZCfOMZgvPHamxo29h7afrvm+waMIjUlcUn
    uOX94BvnwhAM09t0oDGu3kTd0iwnxXJ7esNkmy1gFD0zRmxVofE1ska/robK+ZvJenhK1J
    w0EMVgVuW21lkDxtZaj6S/4ULYrsa3iHccZWbUxp4KA6sahLXgWCe1HnCUNgZz7mFrAcK1
    1E7jS1AFYrDKbn2tMU56iVgtxgbCEyD3SiWvr5IvoWSU+iuWWhWjIgkPi2ihzkrzy/369c
    3Mp/szSIAwTqwDMp/q8fJGy2JAcqPLuadQql+GQDGvrcLc3JTwO4vJ2d7r0vELe0zOELFA
    JecpI5qOvk+YFHy40G+AfZG1UEvdq7Vcu2HH7XNlieltwV1zpuFfC15A5BscSm17HhLxP4
    6+e3//q7QvICodPky+EXZLtxwJrlBwy5CYvaol8jQyfI1C0E69EpvsZtKWqCQ1aOLGwv1L
    xVXyIe+exm1Tzprw8xGlMUeTcilKSeZsgO8LMJhhp7b8FKkc4kDXCOD7HFEA
X-ME-Proxy: <xmx:WycXa6pGYhUdUCRrmBWZD7bcEhkJvcOjNrjCopHgrdIqH4GhCQJQAA>
    <xmx:WycXa8DOhoL3AMfVy0N3zoF8bAetDtAhV0qWyna92AAl2YDrIclm7A>
    <xmx:WycXa4XdKC4kgjwCQ11pCseTaYujl1JvEJbN3r6wnxFkxhay9Lr6jQ>
    <xmx:WycXa-Xw2OBqwM6utuALf-umAJEG25Q57hXBCT26f3WKc4H72NWQow>
    <xmx:WycXaw4j61vv7-Z5-JleH5-yFpgxn3RLkyd7GLjtwLdeHp-XhWTmxrzZ>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:38:31 -0500 (EST)
Date: Mon, 7 Dec 2026 13:38:30 -0800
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
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 05/31] mm/shmem: don't pin inodes with eviction held
 off in the huge shrinker
Message-ID: <axcnOMFbHCiUbtf2@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-5-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-5-9aad65727632@kernel.org>
X-Stat-Signature: anj9jrc3jq14upzrsz81iyqm6x8ptm6p
X-Rspam-User:
X-Rspamd-Queue-Id: AC76B1C0013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796679534-439015
X-HE-Meta: U2FsdGVkX18sYAvBp0lPRjgx5lDT8vwc6nloL/FeLszgyn79ozHvlOy6TsjOVJMz8BtJ1cE3mejvBCSbYvZwayZNq1PesovuNZfxEOoUHCSVroEtrFxYju6X6HYP/DUo7KwB6adjw1av4bII4Tjwk+ZRE6amu8qQz2Lxw0xoOt2mhDFRDKpr+GkqeZykCguTWcDjQnDwEfVmH8sEbBYKDKhcs7+FFarAXNxWoLWDntMtOCaj8jo14w7HVTkWww1lOI2zRurIIk51+baP0aRQ2NNhhxFoTSEereAj7OKQ5yltkEwM7sxfLTRignOU5s57EL3fJJ0RQzG/NJrtExZ6pjx6BZBrnU82zKYFRKuJ5SAmiHfrcE+6Gtbe52x1odtsiRhuzGg0ENg0WVEnyMZeqqI+s5Yy/c3Uj7sl/Y3lUonzvSeF9+EHCmF/DkHYvZj/cQrj9d1xgrIg51tidKPUDY8kzCoBvf06AJ6bFCHsooFq2XKRNUtdoFkSkbmMRmp4uwqHlzn52SDP21Ry/DEk6tSSnC70uqVkpoe8s9m//ljovTCVYW4WH6xGEbnLIUnLlnu9G6uUxmdSr5fxb5f9ldoHQlDncdpZNalXrsFoxpzUNNTM3/AJOUb4Ng0krTodQTuerb+19iw2u+eAhwb2YlYbHjZ3/uEj1ifaZO9gYT5kKAJS1Ajfc7eFZA20yna40y45svZjYtXdmnCnRAA9sQt3c/1ybzGXuiZGlrMnm9utezQo4kBY1DwRWyhIq4sMlGJv8hUTrp1WN2SOI3l0CL/V2+tbxYC37Ivg2hKEhL4YBB0xg5k4RoGEzph6ysB5C6gsTwzLhJYlWb08Op4d9OIDC2iQEmiXwXI96MGg9da3jq1MOIt6/W9Poetyo/H/A525LGhHoG1GfgwMuwZBE5pZb6rLzNgSrc6Oq70/u5ND1ECs2oscmwPKFmnGi2bWj03O1xvfNRHxofwvblD
 TTlN0vEZ
 hhPoDLhft2Dnwy5gSvcfjJNxllewlma4hvt8e7BmGn10hWrF2/AH+J2flFTbaI9SaKtDQk6VxQfbFwITuTTjnSO9CpYCrGeb6RsgCZ8CysxYp1ygIG2I0kRdwh8aIlN66rK6431udfpbCm5UDXYTCrZ0IiR3D1FL9Vh6rvWEz+57KLuYDP1odK7CiznP9Lp+c/YxqV8B5DW2A5LK3AMUKVhHVRIZDF8fqunqKRKylN+yP1bsqqk6+ZhPfj0DR4RSFdkcDqkJioctASMs3wyGAhye1yVO5FcKFVlCaXP6O1YFCAePXnAC18pPQIPt0Tpw8pLnLeH2Yu6Ud3VC6s4XcrS1P2MjEzZx89rWBaTpPWK8IT1IGG/x8aUOSsV+4Qz3YGM0XBoFURUyTZ3pM+i/jHVDv1R0HAJEKS6HSnIB8CkaMybbPD8XifbyfMzHYxng6A+LND5ecda4RpcUu/IiLpINlXsk7k0PzkYTbG8kcZyTf82Pu2ZmOARMaQB1Lzgf/8t42Z2PHJxfEqnnVrfVk1JjE0LlAa4QIqq/v2XT5/vNNemMHnjFHTTlB5wfmveAo5KJt+XsyZkZEJ2qBYZDefOeh5nSh59LMiGW6MH/Xn0ub+ATpVXoYJOTQMyZgNNm3qOzOYitY+cWY1wf9O+tXaeGYCFGmoTX2LgT2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:56PM +0100, David Hildenbrand (Arm) wrote:
> shmem_unuse() disallows eviction of an inode while swapping in its
> pages, and shmem_evict_inode() waits until eviction is allowed again.
> 
> However, swapping in folios will end up allocating memory with __GFP_FS,
> possibly triggering direct reclaim, where the superblock shrinkers can
> drop the last reference to that very inode.
> 
> For example, shmem_unused_huge_shrink() takes and drops an inode reference
> to split large folios beyond i_size:
> 
>     swapoff                             another task
>     =======                             ============
>     shmem_unuse()
>       shmem_disallow_eviction()
>       shmem_swapin_folio()
>         direct reclaim
>           shmem_unused_huge_shrink()
>             igrab()
>                                         unlink(), close()
>             iput()
>               shmem_evict_inode()
>                 waits for eviction to be allowed
> 
> Consequently, swapoff can deadlock against itself.
> 
> Let's fix it by not pinning inodes whose eviction is disallowed in
> shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
> Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
> takes and drops a temporary reference to a shmem inode.
> 
> We could also avoid the deadlock by swapping in under NOFS scope in
> shmem_unuse().  However, allocating a lot of folios under NOFS does not
> sound like the right approach.
> 
> This has low urgency, as the race is hard to hit and swapoff is
> privileged.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

