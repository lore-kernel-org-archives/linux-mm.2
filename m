Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91D6A606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LTRd4Bya
Received: by kanga.kvack.org (Postfix)
	id 6DCF26B05BC; Wed,  2 Dec 2026 03:47:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68D0E6B05BD; Wed,  2 Dec 2026 03:47:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5558F6B05BF; Wed,  2 Dec 2026 03:47:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A26926B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:47:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 324031C281F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:45 +0000 (UTC)
X-FDA: 85498414890.17.EC94BB4
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf07.hostedemail.com (Postfix) with ESMTP id E278140011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LTRd4Bya;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf07.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201263;
	b=xXCuOKIRvaNuBwtfHijsBRT4eSek+1kmkjlmkUhaDPTWUF445pz+SeZCsbY19gdMTD9Enj
	1ca98SXgdCPtaItw7BtjMASd6X0RBjBPZiu172Fe0AeHvNXBZ6DanpnFuspsmXe1+RMLJ6
	+C5g5lSrfK9vJ1Ha1amN2mR8KciKFvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kch9ac3GLPv1ldPVndLz9jmJYoyPqJcBNq8aPaX2nGc=;
	b=arTvDCUcm4s3l9QxujIH1yNFdnF/Dz/2rt3asPKOCPdQpqz8RL4wktzah8Z2JH4tfWuIoY
	rTLXwlJn+PyeAyE99yMYThQmSOM4zTWCmFjx2hGvKtn72doABavuunpMzf+RyfQV94Gm8Q
	T4X4GN9sjtoXKqsJIFHDd5yJAHix9CQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LTRd4Bya;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf07.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796201259; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Kch9ac3GLPv1ldPVndLz9jmJYoyPqJcBNq8aPaX2nGc=;
	b=LTRd4ByaJj/R1gfS+2ehfpO8ZPsEsGOfV2FaYMM1w2AfNkdE9mTFeFFvoJMe4PHHFfrANI6sxnDBz4AO8fwB5Jh/rMZCbNcktoOoNHifubYEjKKOGU2Z1K68SVHGcVl06NK3ERpKElFfHnkVyHP7DNIqf2HWZ60e8z+swVaCxdM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG8V3Jp_1796201250;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8V3Jp_1796201250 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:47:35 +0800
Message-ID: <fdf57538-5cfb-4427-9b9c-96595285af6c@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:47:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/32] mm/shmem: don't pin inodes with eviction held off
 in the huge shrinker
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
 <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E278140011
X-Stat-Signature: iauxj5n9y8t5e7qjikrwtbe9uqecd3qd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796201261-296990
X-HE-Meta: U2FsdGVkX19WVjiYDjfzglScXPji0J1KbFW6NKrikp2JhRZEp9Abvyb7qPROIp8p+jAVoWwgvb557LOu1zJ+SSKiTSLPJHNot6aF9kse77LxV/lBAukqCNAcTFSpVxtp5lHzWtxg2eyBxSO6emM3syz/cb4PZs1BfL3QxKafNyJz7EeM1Ckp3vVAKZzmhdtEb3NVcZSPODra0QU3/i1Dt2LkCro6T3Qi7LGmUzfeiSEYQiRH2+L4kJdQfPXNlg3dmvnbUpMlAIlQ4Ep8m9J/oElmJjrCRb45f9ftxca8nitR44aPHpLL8QP+34kcPRDl4w/Czr8stm7vUcf+X46DBlvCbLaqiHoQCw4IUncaAg4St6h2vIQVRyWyD6ZPrZlUviOphu1pCacJljJMHOZaqhFZdrwNm2bHCI13AoFKbhqZMs3Th0YalScpzmCOzSdGOjO4cmlbM6LiM7pLfXd2IB1aIrwOBtItCPw1MRE+Pp3y+CmBNgSNP+t0b1R1I26xmmFN4jcOI09YWIm8t91kWWx7QT5NciuGqW/1mqfip2LzRsZOfWpN+iRjgsF9YIbpQUu0UE94ubFZ8HH69rhaXDmbIo/5ZgKoVAPBurkb//sgnH+wU7UrHLKJyS4iND4I93j5pK5GhR6ghMKW8+DhaWLdYYatOhxhKHiSKNgUvVgCxkJbCH+E9sXUyK5LvLnfmSlWwGTPvsjLgakC6QMuPUY6oYVc27AaaA0KD1PJGvDxwCTRaP50gFd17ZWRJykr8paOjOSwX5vLuO3A98HMm8on9a4GQ2W0R/NbF4YL7LFvjyEfxAYagcGHpY6kc6JUciIE4S1F2jojKwKrz0rLPmmxJNlWawjCNpOcamJzEM81awdpL7Je/IT82++dNKhs83+seme4/yqcbo3PiyxrZDdAje5Fh86PkpJylwWsNKgPaPAFv3RMMgFA9BgjlurSMoWtm6cvzWgrl83crDE
 xlx3yaLr
 uKHqZI/95CCvASGpmiOwUWaY9dzgDKCJXjkYni1P0txmMZu25ZEYLeYEC/07UYq6BkyUFSiCf40tFml3OA+z9ZYFtJGHw5K6uzXZ0lycpURKFtqSI5yyxUyETrwuIYBRuOevSWXOL53d+SbROqHN3hkfDndkxffyhuzMUR0XVVDR1+xSn8nj3hZpJv2M0s1sOFSkYedPeMTLyBe+UiubQsXI5jI+KaydPRofxbcb6yUOT8xvzvGLRsjT0G0Vz1uPKWU4+LmaQyoMbA5qHlAVVqsc/dElqP/rMUSi5XUh7pqKaC9BNjjXLJdB2wBZxP+XZqIrr+mNWDueUHmb4rRfwRb0hKhPrkVSlD5UMINgQwCuocjaSI3/rjhH3FeURiJDWyld7inLkyHAQS1gijPdJZijT3vm1OTf2sogDpkt9P7iB2SsIJFpBUtr/Y/7waS7Oc4t/MoVgUkLtGAXMVLnE3E/2tyxnnR4gi2GYHXjKJXWkrOHscXQZrpjcm2ok5lOv+sxeRi5yroR1DBPtcA981XWLIYJwxxJPuREhqOBsxRHdmiw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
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
>      swapoff                             another task
>      =======                             ============
>      shmem_unuse()
>        shmem_disallow_eviction()
>        shmem_swapin_folio()
>          direct reclaim
>            shmem_unused_huge_shrink()
>              igrab()
>                                          unlink(), close()
>              iput()
>                shmem_evict_inode()
>                  waits for eviction to be allowed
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
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

