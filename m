Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0012606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ioVm2LkY
Received: by kanga.kvack.org (Postfix)
	id EE11D6B05B1; Fri,  4 Dec 2026 01:20:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E91756B05B2; Fri,  4 Dec 2026 01:20:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D80506B05B3; Fri,  4 Dec 2026 01:20:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B97BA6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:20:28 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4A3721C30EB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:20:28 +0000 (UTC)
X-FDA: 85505301336.14.3AC5E6B
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	by imf25.hostedemail.com (Postfix) with ESMTP id 36208A000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:20:25 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ioVm2LkY;
	spf=pass (imf25.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.92 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365226;
	b=Cfl2Ix2tL6JYpvZS+r3cupcSpsiu1uYPCDLjJRsOsnNi/SCFjs2sKMuQbbfOj8Vf3F8a+q
	YfIKt0WPzNd58Bm5M9PDBQav7UD9+QFGZtgrB8Mml8gZaQqlXfJ1gFzmo5wlS+UhpEjy1y
	8Jhdng0Ds/sQuZ/Ni7gwWPQ0R7t7KPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365226;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5FYs6GyXJjqSwIlG04aFvcvjaWhss6BlvR7YnE+i3yg=;
	b=Jcj8iLxdhFnmNDzM8B2smzCVHwScySSLhrXk9Mg+dZhNf50Uu59tUY1cbMvhpvxt41iwr/
	MGuC4AlSmjyUJlS85htFSdeyP5a0zIB1Jc+agl6LKEscBwDRaz+Dzx/vUgJ6JSAJXIotNc
	4SDcicggApNd9573cIUjeo2g6wk3HgQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ioVm2LkY;
	spf=pass (imf25.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.92 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DsZUz25PMl6VQXyGHxuPiDhakrejakCFXpRTTBUVIc0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365221; v=1; x=1796970021;
 b=ioVm2LkY6OAZSzv8tcS+lNE0GXElcSSslVt3DIkmY2IcEF7To6LI6tYPikJ7+67kfO2JyyAI
 cDtgHgMJn88la7NIIJlJAMeO1ZcgUEXEmm05UcIRRVIAI/P7SY0KP1gQgw3bYUEiACaj8EV8jQB
 rfOU4IH5NOd/wJhDM3WGiBCU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6baa505504c9ca05;
	Fri, 04 Dec 2026 06:20:13 +0000
X-Mizu-Trace-ID: 6baa505504c9ca05
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 17/35] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:19:51 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <048C90BF-48A3-4C71-9D30-6C09BD8644C5@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: iuo1761f555e9mkknkbwq1cnttxxpbyu
X-Rspam-User:
X-Rspamd-Queue-Id: 36208A000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796365225-194366
X-HE-Meta: U2FsdGVkX199JkwuwafcSx8Y0uZkQyJPtr+41TwBNpiMrKI7WnBYuXdRlltPHxG1z0VSm97xoarALw7vKcRSIO8HirFKrn+tfzDd0DhT4TTB5TA+xjON2T2QIKsz0mYEIqu11MVoY8DQvuuuGooC4hSuLahQZ4O872T11LxFXYZ8VPyvBrvNNWtaijUZxMBqQ0vCeVOug18d29J0XApyHX7lZHM086OrEcRkq9EPQB7VJGbD7pIMwaSaP3qJAVw/BT/ijA+D/IH4MQOyxwo3HESozeltYX+y+BcP5rno4bGm+kXiFTUH2qc4WXL05SdnZ5Ln/lv6PiukbSp9yfVBoJ/xlRXtRE57HkPvjWEwltToawAKoPeWN5vki2zs3lkFYnrgFdZO/3vy9wjP86OoF1dDX+MT9bAiw6TDPArMRX9zCiGn9j3DRJqQs7W7WK8DKJKXtIF9HR1+GYHg7DZUbHWlAg2O2DofH6SmE7+1xIQfOdRZOAY7csxiskl4pb2SMmxy7dJWdj4VqetOhaT5Jpatwf38x6TWOxCws++gpJHxeV+oHAQCjtCHiHfiMTa9I34Y0pf29f2bfRcXVx3SwnYjX5XLnnTN4duj4GDqZrc3ngzVc4fM3Cdipsa4xUnF+QgFvau6enkHyWpKaeRInOAdDNjUDB/tCA8APgyp64A5wFWRqaxopcTmSuK/jezEgJn9drJz4u3E2ZRexJddUUw9ewU/MDB+DmWU/VVXfn0c9iDh+JtYDUYkwf9WTwbdNYBk5dAuRouF/xTodbOX7ANlVea0aahL7Z/pmIaMzywdv1O1z94Qq/Tk6OyIixd/pUAdOkVcZxWePYuOgKM7v/LnZiinLKJlqdrH70k/ZMV39y6U3GzG7YhZzqN3YTYi0zoqrm7nb6KD00rtbTWLtbbQZw3X1Ro4JAapwdTndVo5R3zZskY39P2XY6C21i3ENh39f45s3dYn2zvyNZI
 P+c20k/E
 1VFDSsTB7xIpczYQPwIYoICfoNGPCxMUGVPP5uMJdJB3t9a9XBXP06MrX16GrfUuiNYkNG9VWcU2ADk/1mPlyxFdX2IH9GzTr+kywWqN8jwVdUW3+DR4Z1heghVoe20NoZZNVa997MAndMf/UgL+Rudn5qoy9ZSQXFnVEJYHowUnO2R6TdkSpEMYoHLeGxwqIHHQwXZwa4PQTj66SlDEer5PPfZZOYHbKSUlE/fjvIVFd84+d1qyQsOBXWVy5QbR2Gh3cpUnOUmySTZKFDj3drJ7MO4CAFEO5tHHj7ydDEfaoF31ApDQEDIQznNRlp9SGqEcCubqn/Yfqp5Wc0nHLzCtKwsqQ78UHVP0CHFEXziN/Ou0S+Xzv3zm/9PB8LXJS/ygoMyhhoEntc+PlsDZdxvJt94v+b1PgpBNWbU/rbc5ZQFy2t5p2AXHYrCB2+tyuh+Vntc3h1queb4igsdru2YV67ZGPwNE9xetqFOHbi9jY7FAX3MdFdlVGkWv2JPTnQgC3IFRn2ZGAKSwG2M91C5yPQoiBO2k480SWVvbPW2dbflOT/nKE4utS3XhBARhgZJ/V/8qFBL8f5z3/v7oGSVXO2kcXT30pJZ3A2xxQqvBLP/E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
> at address 0 and file offset 0. It passes the file offset of the folio
> as the address. The reservation code then derives the reserve map index
> of the folio from that address. Confusing.
> 
> However, on 32-bit, that address overflows for file offsets at or above
> 4 GiB, while we still add the folio to the page cache at the real index.
> 
> Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
> consumes or restores the reservation at index 0, messing up the reservation
> accounting on truncation and eviction.
> 
> Let's fix it by setting the file offset of the folio in the pseudo VMA
> instead, and passing address 0.
> 
> This has low urgency, as it only affects 32-bit kernels with hugetlb.
> No need to CC stable.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


