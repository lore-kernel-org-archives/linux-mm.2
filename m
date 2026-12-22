Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10DB6606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AQsfaRXK
Received: by kanga.kvack.org (Postfix)
	id CDFD26B05B3; Mon, 21 Dec 2026 22:41:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C91496B05B4; Mon, 21 Dec 2026 22:41:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7FF06B05B5; Mon, 21 Dec 2026 22:41:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8E6816B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:41:48 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DDA7A81762
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:41:47 +0000 (UTC)
X-FDA: 85570219854.10.B4DFE04
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8E1C340011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:41:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AQsfaRXK;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf07.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797910905;
	b=P1rk06AEwMmkrAroq+lxFzwfkCVrEWI9gLy+QK7L5ThMefK05lyofULCCDaA33hU2TqZF6
	5NOm+YQpsdVrXLRueopdSrasS3kFNpq5UnP7oYvheLtjt3+VsvVuJl0iy7U3pK0nEV9CUk
	ml05MF1lMw5ZY2fSZ6VdQ4y3RwfQPgU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797910905;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WRkzaLKZ5JlOBzT+vtkm1FPT4Tx9Is1TCZTuly+hNS8=;
	b=jSevot9YlyDgYUaGnaZiqAk4VMH383mBKYZDubWjRr5n1J5u3WczCJGI8dl0j1DkG1aXhq
	T1CyxkbtiUf9HzvZzv1niyjnCQeKPwru8AoWrvkGbiPnN2PR7hVqGcGGpw6QUmMcysTZ3I
	6+VSm6sLpwUEw67F7nPsNkDWdZik6Fc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AQsfaRXK;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf07.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797910900; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=WRkzaLKZ5JlOBzT+vtkm1FPT4Tx9Is1TCZTuly+hNS8=;
	b=AQsfaRXKTuHRLqgBIZGYm7H0Vgk2tA++FkGRGyyYdnjGMEB9Fr0RfCfwew/1GDibrXtg9eYnnOGUUF+NxxIkOUqcHNNK5qR9/Kw8I1Wmyo6Xoky6TPUehiddfGjg9OFzWQMCHrDiwipmdqlxGkk3hv0xZeiox2qQ5OXa95nuBxE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=61;SR=0;TI=SMTPD_---0XI1BfRY_1797910893;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI1BfRY_1797910893 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:41:37 +0800
Message-ID: <38eb1d93-012e-46f6-9cc2-fb2d40dec7e6@linux.alibaba.com>
Date: Tue, 22 Dec 2026 11:41:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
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
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 8e114qaa3pzzqtf8ijjm5td495ugurr3
X-Rspamd-Queue-Id: 8E1C340011
X-HE-Tag: 1797910903-645976
X-HE-Meta: U2FsdGVkX19RoWLPmC57CSshZIJJyjd8mrFc165zm5LOohWLhdZphc7g1b8F3Dr7XQEzL5lgF0spDTwr+SwNj0P4Fc1pRPrraNLQZnIRDQ3gYBIP7aMCPryp+Rs4HPU795/xvW5ogXtySZZNkB3cqgAvwnOqTnkBJqeMFXriqvBq+o7GmRZeill6QTZpwSHtj0ZENqMOvI83gy1tEK2n2zKsLkpYYuykL/n/CeJbWmYnbAbl5nCngx75Dldnp28q7bi0/7vdDM5YcYvIb0/4mmvxHWXxoX2e6bypBWRVgjK1X9JqFS1+raKaEUL2ufwV/NiW1TLcPc5+OVfktmgOfLZ977ayUeL60iNfXnpNsJ4njpXW2qova+78TGRxcI6YBLr5DNzccjBrTWCFH8L61xvazvjfBunpmN/lbr9Li407Ua+wZxuLM2nSBQ2pMG0Br8ZiKs9s6oCWtTDcH2UOrwQVTCv6RLOxy2DKY2pFq5ZsoDyIRlEGAM7LChUgEG6AvJNs9GnEpO1UqWNnALN94yETpKiS9Y/vxWEF1PttsSICQNyrQtNKkiRhQoMrpO45n7x/5MdpKHMFwFqRvzWkXR21ttMQNM5DVduG3OgQRaCOMxB1pclNhFpTapkioQ7lMBT33jCOSi77UbX6V84CZu3bDJ19nsytFqQnLSgo71Pvzh6+WsJvgToJtq3x76oZB/xOBUi2Ykw+bkFjkeAatV4rsqr0lZrP/wBnHp+hccShUd2yT6oFSDupJZ90ozjIFAZtklaXZNQuCx3KfSi8DXv4OOtxEpmD+opNj/Bcmg9TaRPhj86dua42s1QAuC3w5bogzsxwhRTk/vjBZdi1q4DeNRuI4RJX0XXnCcRliptxAEPqDkkbcqYj4rVWLAT3iWlrR01LBajCrVZOl21U0gOlJcZNEYirkX614+Y30TZLC2AsQO3QweK0dbEgXVib96Fj6RWLN9ZWVabQC/Q
 gjuOK2P+
 LtSahRsWdSpGpWAn2ZdQRS5RgsCCj1AuRTTpie67dO/t3V9GcMfdEHxzGWR9ftwnt+VXzSd31IDgXPpoa/C+YOT1hkjFvMwvZXADQFOBY99MerufTVx+0AK0oqujXo3bfiH+ZgaVGpCbrzsMJqXep79qClr1CREIzmwWHpZtfQt/4YidRz0z5KuYbKcvVxGR+MKL8pZ3+O1r5DDjN7Fy7rHXUgDwP+b2jOaYQxzMA6+fb+jDHtB92GthBO42cz38oryhqOwDBgLyCEk9VYMunOpfed0RkAtezA5In7TeKqzuJGRYknuP5Ue/18YOxah6ruOrQirUZZLK0DTZIaZOQvpj77Y+LTz7XUGXEXhjC0JPVdYLW5vVOXnoTCILh4DDDiTAPFy/UGaW53UPBtv070UcGqHJIMsalesT+GiETklMdZfmtbRQeK1V1fPPDJPl4t5spZ52pqRwcye5yJ5jkWI+VBgRCf+KbN2zveHVBkFGhMXJo9J5WBsta2bJrYFlDYDHOrgzUDavJdAiXPhpThlc3fwhEMFPjRSNLQ655a1K4i+M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

