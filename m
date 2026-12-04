Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98413606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xqt4FS6u
Received: by kanga.kvack.org (Postfix)
	id BD93E6B05CD; Fri,  4 Dec 2026 01:41:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B897E6B05CE; Fri,  4 Dec 2026 01:41:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A519B6B05CF; Fri,  4 Dec 2026 01:41:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B8A76B05CD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:41:01 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 260ED1A02A2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:01 +0000 (UTC)
X-FDA: 85505353122.21.714FAAE
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	by imf27.hostedemail.com (Postfix) with ESMTP id 156A140010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:40:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xqt4FS6u;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366459;
	b=iLGu578bSmcZ+BoTgnlmlajT8BKq0BreI5Tr9RPBbIMWVU9StbTAgMl3M+NWZGd6noujBs
	UDSBHOGa8s8SHE/MfiL7ooRDKoP4N2mt5yUNMcqBgkG002lmnE7gc3PDtBQbwXLd1FrrVt
	pGs2sTiaovlmJqxKtUovM7okOwRUkEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sqbCAnpJ7plARebxjEvCoOM/pkMQmPhSP8ZpsoVULaw=;
	b=mNAvJQpSzGFEqSyqI3yP97qgYtwwq2vsjHqtK4sAhJZ5iSV7pzxja0+GAXzqf5ksFQmCB1
	x5/Z50te52VTRVakXsjShlqUcdJh/ffBo4Kc1WHK4U8G+SDpVPq+H2bzZHRj2+al2NXZK/
	rgIBMwKGhsUpw/dxPkldidzzCKiNgEU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xqt4FS6u;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TEGRUCEYUh/PU1YymPmYKMayJqhyDZajkK1kIm9YUXw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366457; v=1; x=1796971257;
 b=xqt4FS6uaRQLWy1KRIA+1ZcjhKxDQ/NsIsyxtjVAY8f4OTE5AKa313dwZ214hCwUjXRrqjqE
 fNwXIlLO/pJVf7w4m+C4SLT6kXuKAYc0xgNJOxYewgJTbcBmBXRJTj4Hz0NwPPvvH0dT5gXfWco
 xuYypq0MXrwGnBFmXz/DdIu0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e2a6430a870bbd1f;
	Fri, 04 Dec 2026 06:40:56 +0000
X-Mizu-Trace-ID: e2a6430a870bbd1f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 25/35] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:29:36 +0800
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
Message-Id: <230F248B-46DA-4EAE-926B-2A30ACA97EB0@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: t7c9botiijpc5xtxwhgjqmwq4auhm9rj
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 156A140010
X-HE-Tag: 1796366458-887670
X-HE-Meta: U2FsdGVkX1+qByecdSxNNCmd88EbO9OYDnxyaPbQLE0vJGomeZUoArFdFpEBKR2efK6Em879zShb++HUUAPcOIxPt8+64H/r3tUFei7twCtJM4xgz6Jd2Auq24PBsA641BrlI2/NwLW5o6P1IfLSvXNEG1Whu6OL90xpnrHg1tLB/tpWtR86jIKvsthXEGpeYHaJE9Y170SsePPRessHfqSCipag1tkko59VIXc4gvjiAoVtLkyl8mjQh6jtxeehE9VcxuICRC2C8LndtIMo/LAXnjIznTO9bwO31pvEKCGEpkp20WkfdOahHr73N+hRFm7s3hRIlrawfH7Gpq5fLRdT1txjyqY87QmCFErp6q7E1ul4vRj3PrC1QcN0TQXY/+QjG455Zl2j9LxfiwgJ9RedXbqJ3QcjK++fV49kbTrQpyPF9LZi7gwz37fTNfcTQorP08Rvt0uachhxxaZH7iN03AJgUA92Cp6Ci5JHhdkxNgYSQShAFBY62w7s8TU6y+9CjhsgJvfyflh8SVqtF0BEuzcRDdMv9MoHKVsrVHjm4DvX7Z+LCvwGiSod6dMfX3kZfYLIB9E7fmlep9g4lbiJd2gDE+MaZEMqzfH5D0+O6c1InhY3EZP8XkDdKRyAlnHBzloCI9QpYEPPP48P/TJk/DchNSGwQ+7IDfCscV1a5iUmyfV3usXou4s48fLKsMlFbxkSYA1+cLPQXYVd0TMuTF4gpYBQdPmwsHDgHFxZ+J8KiBlaUS6Zakmt9jo2Hbh78jCCnzqSZ4Jtr2h8LicCUARUvGYKRSjRbSGFkZ35ZcGoFYpaGD3ATjr7rxE8i9Kmg++9xD/vW1ccsQel9QUZEY9/ALrA4QUWSOnrR5RcZ+RGLbwgnRcZjUYItAf24KjHPXgKlKTv1RMUPN2o5gMrt5sm4SUWo7YnmRnG4Z8bbpE/GoWPBu6/xWNKN+in9oNZFiOPVvsw8raMn5H
 4mBCy36h
 G+Waa6p4sVgwha0xTYl+nQkrrd240bDmIXG2aSkaOdTDWkabmrnniZAX+InZEkYCmJALvRwwd1WSSaOCAyIHdGPZVbUJCscv3dkLqSfgOUPj/xUHZsee3D/biU9fsut6VCq3RhlssTCTpP9bwU5Zio4GTIHUg8xqHLsZxsB44xKr6u53QNlDY9cLXCF7BaPMFNspxyd7HGQQll1YLa9JdzW8I02M1nD7Ma6uV58C3JYomEo6YWPSBXayACw2Hd5zfzDam0ImLYPlUqzyS5Ti23bOcjQyoRdyvWYkQZCuyhKZtZnVr/mw0KFXWxEw5pOVTkr8jZO0h7pP61JZubRoSXiSVZ3PHpMLU6VcrY65iw8Q52EuNNAO3vSO3Hzm7u4LGNS8c2c7tZg7w9eje+eRFMsONhE8H7FYSwbRURYurFBRXk3QpZYbjcplc7gDVZ9jaKpQWkTK6BSs3k5DXDRiPTsobZVXDOs4nrCtrTYTKat2IbhSr2f/Hqt5OA4y9Tu7n5X9tK5ev3/MIDptgfCYls4eU8c1etl7CNGtNuV4aRhSNEQx59Hk80BgObvOvDGzkTjFlV/shB6+bseIMQd5HAWePaE1G+MD/W7SZ3rylSukU/Ak=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
> the hugetlbfs inode tracepoints record them.
> 
> However, we don't initialize the seals in two cases:
> 
> (1) For the root inode through hugetlbfs_get_root()
> 
> (2) For an inode that alloc_inode() destroys right away because
>     inode_init_always() failed.
> 
> Consequently, when such an inode is evicted or destroyed with the
> tracepoints enabled, we record stale seals, and KMSAN reports an
> uninit-value.
> 
> Reproduced by closing a hugetlb memfd with seals, and mounting and
> unmounting hugetlbfs with the hugetlbfs_evict_inode tracepoint enabled:
> the root inode reports the seals of the memfd.
> 
> Let's fix it by zeroing all hugetlbfs-specific inode fields when
> allocating the inode in hugetlbfs_alloc_inode().
> 
> We can now drop the manual initialization of resv_map in
> hugetlbfs_get_root().
> 
> This has low urgency, as it only affects the tracepoints. No need to CC
> stable.
> 
> Fixes: 318580ad7f28 ("hugetlbfs: support tracepoint")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


