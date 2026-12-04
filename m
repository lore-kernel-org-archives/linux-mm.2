Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E4F6606A33E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uX7C8pur
Received: by kanga.kvack.org (Postfix)
	id 4F0776B05B2; Fri,  4 Dec 2026 01:35:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49F996B05BE; Fri,  4 Dec 2026 01:35:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 343B06B05BF; Fri,  4 Dec 2026 01:35:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0D5E86B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:35:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 50DAF14025E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:35:31 +0000 (UTC)
X-FDA: 85505339262.20.33D92C5
Received: from mta0.migadu.com (out-177.mta0.migadu.com [91.218.175.177])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4129640008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:35:29 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uX7C8pur;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.177 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366129;
	b=6fNZ690RAU3CgqJn8LKu04nWXw2RIqkyn0Ip6h1tHraGXRZYzvMkHGO0gFSkgC7CAltrh+
	azvrjgNcukIsOCrvZtq406msHuUBUMBYhGegwjftkYn6PFLk4c7pnu+4R0Mu/KtMk+pHS8
	fUfXXM2NhG0k3MvCMLrrHZVWlPxbKPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u5LwBNBom2LlTg2T4If99yRwaa1OpmScfNaOmjlnx6M=;
	b=sIdl4eNFbEORy0QS3uvROcal7c2PKcCHa9hTNotBeHvM59ywuwBWrNIv2f371JeI1LIUsD
	kB5TYpLgIW2aY4zHlpBKzX3FtBT7PZHw+B18dk9/ypxbsCVas76Tms6/M22gL1wWJOv8on
	I1Rt4oBZr3bnV6K6aXCAjjD8PNKO0YQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uX7C8pur;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.177 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=o9lC2/RYvOZRb5CQMEzSX9yt7plfru2rPMm8oRq2Qow=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366127; v=1; x=1796970927;
 b=uX7C8pur9NCXaglcH6PXhWzBly0h/UN1JlEgFx8PX5h9noCD7wXZ2kFTe87dwow28KG7Jhus
 Q1MHkdmuHjV+mfLTHmGvo9GvfV6QqZR3xQsDG40Myxij0eu/VDT6lnD3g2fkETlEj0Z8z+NWdSH
 ziYW6rZ92PrnjDbFYvyZiFSo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9e1476ba29b9ed54;
	Fri, 04 Dec 2026 06:35:19 +0000
X-Mizu-Trace-ID: 9e1476ba29b9ed54
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 35/35] mm/hugetlb: resolve protnone faults without a
 uffd bit
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:34:48 +0800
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
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: 7bit
Message-Id: <B1D2902F-5A5F-4B1A-BA56-51032ECBD2CF@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wpbmmdy6734pfefa5nsag1jpqqfo9n7g
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4129640008
X-HE-Tag: 1796366129-921936
X-HE-Meta: U2FsdGVkX1/9dxgdpeTjpnjJtf7izCcogJASM6Q5+NCFhVaqa/bacmayEo0h8nTjpTkoS+7zkH9fFaigDvddtqNsq/fjwjxzuQPf8R9+6FTZqHsWni0yXg6pX3W1VAR1NqiQqzgvnzx+yD4Zcrqy+4cGyDdsKJKyNmXjL1g2ltZALru98JlbpCalFFUQ5lOPWYlaCNK9t1pIl0l3el9Z0xMdfKbt3kxhtduAndBX2CWvXCUZoh41z6cYtmZjW0Cc9VnHLbUhmOakgbUaCDH2IkbgVI/8JAz08zFoAbJNtXzZkBA8tjnoXPDHk9JfSe+HGT/0MzVTLg5mfxOH7SYLUrhiKnVMBhJ9Ji5ypq3tMRFNUkPU1zCG8ODnzNk39FmfMpYmJe00IX6xIZ4BAXVTm2PZFPtLi/tOQVymxTR3J1mAOys4J/+nVx4KB4m1mUwnJKtT+V9NQ7NP1T+1uZ31skV2/aO6Noa7d/Nl1sfbP3Pd9S10iepfgYLN+9yn11CQnIq/P6t2e9z13tPAwftiUwBppmjCZlIuy8mhHirAwtuf28fSwvQGnO2OWToFqfiwdaq25hLttK1mvtM2ctSf89GJWIbaEmC1b2WLCCmC9CI2WjRgLLeYl898TFXnJ16apknomlhjL7tdJVl/yml0j9XOKKUsidPp8948SB8Fc6zgdj4DY4JaNix0+B0cHtisOXpu1/fgNXVv7ZDTB+0eB8NOd3i3rfeZzbMXwvZ+mZ/SzCnLKfwIcNrRht+JTSRCmu+giBh1Pc6TJGSHmxmi6IqwxrPjwxl99fhV8rfnTAb/RUcbQzbwoB3EUOU+QIl3BXsSp5QcD7SDkIIEXnhit8KBI8e0SHnoF1yUbVxjvfDz+dfMxM2V8mOqSgQ5xE74g6yG33wr0itUYC4Yk1UgwfkSz5sRmcLQx5N83DXjQIQctl2U23Kp9gGyI9sL+ttX5pqaRZhslfkUqYcXaHW
 F/ixQQok
 4ZPYVzfXh9Fg+sZJd2VzjgSx4qxrz3EwTAdh+aXvXCa3bjmGVkTfvwVXHb/HEu5Xe7h3s5Z5OGs9AzLI1P71wuD48ofZefPxEGX2Tz6P9gBAaXY5ioWInhccD3Q6hi+mRTypHlr8ZKkHbTDlF7iyQjWS+zvhLXQZewgO913+m8qsHqhSqepByUBogaRX+E2HIF6puqlaWDcMrjNEwd/q9SHWEAcCsOeUC4583Q7kdHub6kUBOR4WKQhw0hhk2I8tnhA4LS+XSDdlg292xARqw9tWwQY1FuQ32hU+BqH9DocvdktrhQwGOPVNbKnkO4zgbx0oglewmHdGGa9+x2oXRy2rWYTBloI3ewm04y/nShEaRav03BR/3a4N/0dOpIhi/iY3kxHfqF22vX8yEmozx+ZcUnr2XRaSc9GIVAiAWlLNuJyOXmoF+qHc9LLwxSjtDBNtE16HAfQpqDx/J3YA3QxFzw7dUA0G6Jy3UuKgq60aLAwRAvPHtan+kSIRZGEJsC0Eno7LQwV1/cbiXsllion9B6ZFFW3Hv4c1/AEaFyU4fYlUXLeydQVHcooMn9+x+QSTUOIxJ+UgpRcQtuha25shp1jyHlT08h3uwJGTtY+ng9sY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> From: Chris Mason <mason@kernel.org>
> 
> hugetlb_fault() only restores the protection of protnone entries that
> have the uffd bit set, assuming that accessible VMAs cannot have other
> protnone entries. If such an entry existed nevertheless, any access to
> it would result in an endless fault loop.
> 
> We are not aware of a way to trigger this: paths that drop the uffd bit
> (fork(), mremap(), unregistering) restore the protection, and
> remove_migration_pte() only drops the uffd bit for writable migration
> entries, which cannot be created from protnone entries.
> 
> Let's be defensive and make any protnone entry in an accessible VMA
> accessible again, unless it is an RWP fault that has to be reported to
> user space, like do_numa_page() does for small folios.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.


