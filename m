Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06A21606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oxHjBj4D
Received: by kanga.kvack.org (Postfix)
	id BF1166B05B5; Mon,  7 Dec 2026 01:00:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA1C16B05B7; Mon,  7 Dec 2026 01:00:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8FD26B05B9; Mon,  7 Dec 2026 01:00:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 40AD16B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:00:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C64A91608C4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:00:52 +0000 (UTC)
X-FDA: 85516138344.01.A46033B
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	by imf05.hostedemail.com (Postfix) with ESMTP id 425BF100008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:00:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=oxHjBj4D;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf05.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796623250;
	b=LKuu8HW6H25P/wD5OKgxY/BZldFGj7Ae7iRh/y1FOEnHGBvN7ktgSjqbWfR80P6cBF9fIt
	aD/rp0+jVulsKwD4DtR/Bc7oB08c1CPQdO9HoXAvtZRq+G82fUCXJtL7apCvvXjSLYjuvg
	OTgog2gW2HH8LQdDbSvCOFcSeqyy2dk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796623250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R5h443m9htFyNnluq05rDW5sp3XorBBdgcvTA+YMlFE=;
	b=hP0LUX/KKHYADlbBnvUIXDbwtcr3Sf48ObZvODKQlTdvO92OQHJXoaHyI7iTMUGHpl69mN
	oRvOaw9xlwzLCkK87hWNpQKKL0wtSKyBCWcpQ2aWI4dEkZ1pX5fGo9+qoNiB2eXDRN4uZ+
	nRaBb86pwPtRpgK58tGFzRc+AQ23kQM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=oxHjBj4D;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf05.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796623245; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=R5h443m9htFyNnluq05rDW5sp3XorBBdgcvTA+YMlFE=;
	b=oxHjBj4DZqdnUySsER7bv73ADrMzf6JD1I2Sy/ghxUJGUHs0nXXmRrTh/9L5RKU5nuoJHtuxdasPYrO2pJoEvaO/mjCjsx2EGX58VaqvdMztQLlMJaP2B4Gy0qrdRHLnrQB5BJ7U1ZX/nxcENMEsEh05ictZ01TbGzApEimavAU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=82;SR=0;TI=SMTPD_---0XGOyQBW_1796623235;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGOyQBW_1796623235 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:00:41 +0800
Message-ID: <9a082986-860c-4b46-9f87-00b04cd670e7@linux.alibaba.com>
Date: Mon, 7 Dec 2026 14:00:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/31] mm/khugepaged: check PMD support with the folios
 locked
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ii3gxy4sdqta9dayzmnzyaksyetz4dmd
X-Rspamd-Queue-Id: 425BF100008
X-HE-Tag: 1796623248-414406
X-HE-Meta: U2FsdGVkX19k4xDl/GEfGjYHi5gkhqIDNxZRJ9rpO4kQk+AIAehzAtWHbKduIBUgNKuJ2CTI0+J+ytwB2bTuf7G8JEWkmmz29ulWblH2knGqAuktZjDbXm85iuDNkyhTz62Jz/UxAKFVVqjw5k+WLTRpxGP0O+tAmEZHF3/emFcFUZYLjvbJDIKutO5VzHt4JPT0c3xAFvTOm+x+mlX+3enT5vK/yH32lay3zAih+DU/GA447O+oBGMSJWOAkT39/PYeQg/If2MrSLcIjBGNwMvgagTQZayP4b6+IJLNtSVN1DeH8pfzrASN33At/FFG7xdknrBAUBYvSZInNZZ1ZDDYmzgKCHdNCyn8oZqFHQTiXbzIEThH+fJnFs5xOOyIhTvg/bjEnlNTF3bWHuaHtH+CrPuxvMnhgIMA5XRLD3FrubwSSUP4DuYBnNZL/mRA6AnUMhV+68kPOqLE2mkVt1vSm1qn9Uva3Zc9a96zE23J47CtUTS5KL5ZXDyA3Ky/vUxsFSDWFxSiukNpqwPyo2b2EVhEVhdF2ijvTU9QrBkq5sZycAdWv9Z93hW4+lo47qDxxSAA/fTkMobgqq4npLw7DRhW32QlofKzMhOCJOahrHhiXEvGejp6342d3Pbci4GzWWBoy4Jpj5LuAnfKeH42mqWyecMZr62IZUAOTxHlAzJaZ6L7V+1PaEh2UtR63yDGwBCx7vdB29uIdGE490fqVdoXwlkM6KCtudnZDLUarBTDmwyNtnQXJWrOwu55uoFpRH9iheuvCDHv+vU1AKEssqczCIjNTBrH5Gm9NFIEX5XnAnyh2dfANnMOgDY4k021sLWa/w1r1UtxGQGGq8OQHe/21cvzfaSQWqDJzAo+TZF18HrOCHloqy0snJ1J37ZFxUophhL6DdpjZjKdMQ/MgxRoJiI7WOLZ5Bo6si23TOmXylLEyuyMwi0RYOVwkm/n39finCur1ZbUIh5
 qXKqMB53
 usJsgmDcllOqn88o85Gs2yGCB2udR8Z67e31OWe9x7LRUAwjat14bU2YW/GkELxKaewIgLpTFDwLk3BHNhO5iddcEfjDPCMKWa1IpsMdMDOGwL4iIR7ErTX/Gy1Zh8Bbh/E12+MXAv9AmtjmA7ANL+AwrlZaCIrTRJ5UT4ZGhwEBZardV6K8bqs/w1hB2QYsMw9y+o6SlBwID4i9Wd1WjQqs26GOQt5aZ2pYes10T3XINlaztZ7oBmGlgZBauLiDQEqQYpmUFVBhP/r6iji3C4PBeMd0tAsamOidLacyYTs/0HLDxL95XA3OsVZ1R/Qkh0xu5TLtGjZgdcwEeg6EojG4hMxbvQwDuswbGv7tGvRGPORihw8pKQ2SGsdYuaMFyt9rcZErX7uNeZFDQWh4yQ8+CTTkzPOgvDBhMzewxULB/BtM0pxaqk91wS0buaHiSjJ57rz5fBMtMrgSXW5kd6o58QTA4YDZeQPP1FpDnZMh5NtYY383OnvHv5EV359O4VMpgoWPD61/QTwNg8mzRh5JK8Igv+BOcWSEYKOsVq2eRry2+XH6pDbNDASdMqSIl/cM1AKdH5wsal9yQMLoeTo2DYJcRUGm5dLQikOZ8aUF4snpx2fCEUnDp6WhhNu8L/vbPA6jweg9mxEnH5TJ1BqXHDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 8:50 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>      madvise_collapse()                ext4_change_inode_journal_flag()
>      ==================                ================================
>      mmap_read_lock()
>      file_thp_enabled()
>      mmap_read_unlock()
>                                        filemap_invalidate_lock()
>                                        truncate_pagecache()
>                                        ext4_set_inode_mapping_order()
>                                        filemap_invalidate_unlock()
>      collapse_file()
>        page_cache_sync_readahead()
>        xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> While at it, drop the shmem related TODO+comment and just check shmem
> as well, as proposed by [1]. This change was made possible by
> commit eb92d97f7e6a ("Revert "tmpfs: don't enable large folios if not
> supported""), which went into 7.2 along with the commit we are fixing.

Thanks for the cleanup. :)

> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Link: https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com [1]
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

