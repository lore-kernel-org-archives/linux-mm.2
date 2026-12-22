Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FD68606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FoxCgrjj
Received: by kanga.kvack.org (Postfix)
	id 27A406B05B4; Tue, 22 Dec 2026 01:30:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 251926B05B5; Tue, 22 Dec 2026 01:30:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 167EA6B05B6; Tue, 22 Dec 2026 01:30:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E58F46B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:30:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5F1901201DF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:30:04 +0000 (UTC)
X-FDA: 85570643928.25.D31427F
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1B5C64000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:29:58 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FoxCgrjj;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921002;
	b=Qc+U/aQOBViR8o+uZK9QS/2bM1s0l1Cs2f/Eqh0TeNvlkmylYPDoGBtHJnEXN61ailgSxt
	RAu4Es4DzBicPppmw8fPLsmzYlNEpsCc0Fe8oBuYivBzGcyt+bUcSyLK85fgoS06sFrP2J
	R0mxR6AbegUrNzqWNbVsWRp2PdZ2DI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921002;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iM7TRyEjEoNg7mSluptCJXf+Nyv3LxNwOiQ4/d0rqXs=;
	b=RJTnD+TM1W0JWpbHz0gzGi0m8t+0Ec+2xDPqzCzmQnZJQ2hzxU0fbLyrYldnurQSVyJFfl
	ftugt+UOOBIy+VtNqRaHicfROGtCGkcFThC7qBZd/O9qsxzg/B3hHMuLgReTRDWeCUfmVU
	U+zQ+06dy5W9GZaxX5bcCX4PGh6PpXg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FoxCgrjj;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797920993; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iM7TRyEjEoNg7mSluptCJXf+Nyv3LxNwOiQ4/d0rqXs=;
	b=FoxCgrjjowRu1/qVRghjM+cXS1vkVgwqDWGEohYvSbDqyfdcv7covsB89dIugk64d06wXflRr2+eCxlJfHRxXv/CouiHJI2mDCYAmWivHH+B+9/RfvJVQybe4XjfwN+IU46J6m/HeSXNQwlH5qDAJV7ZR9+uRbFmfwdMOLwfhWw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R731e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=62;SR=0;TI=SMTPD_---0XI2PCSu_1797920982;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI2PCSu_1797920982 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 14:29:47 +0800
Message-ID: <5a03f36d-ae2d-4db7-bbe9-33f6be7c1444@linux.alibaba.com>
Date: Tue, 22 Dec 2026 14:29:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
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
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ngpegawity8otn1au3kpj6jycg4ekjur
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1B5C64000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797920998-349386
X-HE-Meta: U2FsdGVkX18hnHKhTNN941mTRwJrZxx765mFqdUiMy01+8L8SbHJyQTQp4SXX8EELjdz0+cUcJKdmWHRMWFpvrt+on+6TLEk2CehbuexXMFwjvalJvpmsmQcctJASmIw1HTbRKfSIaiwQqDNwpK0zcFW56S/T0ck+mlsWXy93/1D0kdJq4EG5eNjZ8Hh+YiCKgGDG/Txr48fMYkzqYDCKCwky+ASHzz1QFzHwlIJ0wrXlGtbIzwo/DFyq1CPIoSjz4nrgHo8lvz3ScWYc+FoSQHXSKbVheGSHQ40pXCytcGyVtfIo70z+hoEHzmJofcOC1hjNVJDkHqGf7IgOL1SVpVWs2qWPx5MBpZd3JVywMuEdFtbMPDBc+nrSTcbeUjz0WW3yzOQhU7eIqw6vzN6qdiYoKGdzp2vG0SvNcHA3zXtMpKhWX32UvwQwzIdPM6Ut8dTXENhHPh6C1TCEqLgkYcGxsKSVWWUVCpBH9MnzyEiFnER3ZPmzfwXN6SJyCQWBANGllVnbdDE26Gp6VN3N9CuWHdEizlBa5DfnbeEe1bStK+NC3S5uduSBTo7sqRcS5Az5JG/CSauJClYjX2ZfledcjslktIEc1sj0/pktThnClnMFiqG7jLKlTQqigETy0TOjGQoSoZTeEBQI9GT1qDik3VtBEurOg7+TdmseSLk26JemsvL323iF3vUfeC1uD2Y6cHI2nIg8hr+flaKPISmgOOMxrz5lx4VzOgn/UOLfqZuYPC73KUxCIEC2ZCX4N5vm0Z5EwA5PNp50IDkKUCjLxNT2uIY7+DUabXBsr7P2dhBIz9FpNkdXw2gkPj/HaZnoRMTWwy93HRNkXpH+YLb/n5CzMp4yGxCor4JmeX1JAb4ufVU3roydDYb+6w3FMU+BftiRrXfun5FyPtzNPlter0E+4RFWlnlo05p9Mi+aiR106nc2bSRaqYlfN6+3XIs70I/t5i/D39njBn
 3BvBGxIg
 vfkZWoXeghPl/Wj7IkdO7rfSnsL6+XTjGTXahp2yYi1IBobj1KBoeV2mTwkP/3uIJk4zwp4XTLJPW9shv+z8oU8lR7y9PD1b4KulSQCwQvZ+TCBJ168YHgZcSH9RC6RukCibols2sWhfuURrnNglW3JvSr9Rk0w5YoT9MYxKNoPRjrVEhMpLCrmTRuXztpD55doRgArlpjpByJ9xOXTU98xhkfViehy8zyTaYCuxKKpcKTnwkQQ6Pv7MXOH6cs46HZ2ocwhed0FrQDwAfPXTgzhIJRYgvNrM6S7DsIoATbXYRmPS1NRsCITh45t3t+t8wDM8uxHRxwAGBtkRRlyzdWTNuv2kpgqum3HyTxVx1dTu3sHUWpeY9PUHFnDGJC36ubskl3eeXwEyA0x0Ksgm55XNcgAoD7wl4zqFRg9vdbpjiAvfA7sNEbIo4+eCmxx5R+xZuB0+0Z8hMEZjMzPiiCETU63Q/1NPl8he7Y+257EGs0+cyEepH1IUAEsd8vw1xfcliYXQCvNOTMohHJ+cS1Fsm2Q2lqgDelWeGTJLsh8PNLvvNGk7DsOQSWaSlqe9MF9uC6oXJxPpU2GQ2Hh2DueubTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
> shmem_alloc_and_add_folio() unconditionally calls
> shmem_unused_huge_shrink() when running out of space to split large folios
> beyond i_size.
> 
> However, as it doesn't check for __GFP_FS, shmem_unused_huge_shrink() might
> drop the last reference to an inode. Eviction then waits for swapoff (or,
> since commit 8f59173b5ca3 ("mm/shmem: hold off eviction in
> shmem_writeout()"), writeout) of that inode, which might in turn wait for
> us.
> 
> For example, the loop worker of a tmpfs-backed loop device used for swap
> can trigger this.
> 
> Let's fix it by not grabbing temporary inode references without
> __GFP_FS, like we already do when eviction is disallowed. To have that
> check next to where we grab the reference, forward the gfp mask to
> shmem_unused_huge_shrink().
> 
> Without __GFP_FS, we therefore no longer split large folios beyond i_size
> when running out of space. That only affects unusual setups, such as
> tmpfs-backed loop devices or NFS localio, or writers in NOFS/NOIO
> contexts.
> 
> Maybe in the future we can just avoid the temporary inode reference?
> That would clean all that up.
> 
> This has low urgency, as it requires an unusual setup, and we were not
> able to reproduce it. Still, CC stable.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

