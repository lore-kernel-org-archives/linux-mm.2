Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5658606A332
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag6KLjnq
Received: by kanga.kvack.org (Postfix)
	id C9A086B00EF; Tue, 15 Dec 2026 10:19:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4B196B05B1; Tue, 15 Dec 2026 10:19:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3A7B6B05B2; Tue, 15 Dec 2026 10:19:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 562046B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:19:08 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DE99A1A0DF8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:19:07 +0000 (UTC)
X-FDA: 85546575534.19.D45DAD1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1F60440019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:19:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ag6KLjnq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797347946;
	b=vkHacwkp1G7qS0DwhGo5R4jFNvPzasd4ofzx0MOHlLzZ5efBZFf6c3SkGE8HPjwKrekMdN
	jo4YvkFk7NjNj7acq4URL4gc87S2z/jsw6r6uxF/hOyDv9SK9blfoxzOMrcqVfF02aZ/5O
	NolFGIniv+wc+CgQaQs/cb099bFhhH8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797347946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fqqTwTqE+FQbtzh7QIGIyj/I7df8Pv7vtPqBAmCC1CA=;
	b=XU8RtbrLC+NbiwK5q3MlJqfa/lsT4dXW/WSj/4SjfU5M7mHKOANmGNzQBQqbfTZvMR4dqJ
	70ySo8tEOV0tqbqXJ018kJ/DG4N7O611JB6ALstow/5lI9qKEGT4ZSoHbSzkfJXezx0bkr
	c/l0qKaSyfyCFwQLr4+FhWqUCUC/Lco=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ag6KLjnq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E7AF43A53;
	Tue, 15 Dec 2026 15:19:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93D421F01569;
	Tue, 15 Dec 2026 15:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347945;
	bh=fqqTwTqE+FQbtzh7QIGIyj/I7df8Pv7vtPqBAmCC1CA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ag6KLjnqGrYHZTU0tQn/s1B9wrkNkmtyqC1V6BS3UFjH6kTvSOhZu6ObGo5kXvBE4
	 /xew71cjPm/rQ1BODT964eQSIuXpDWn8CiER7wOUSY6Xv2TCpEdYRIuaDbxZnMtCVc
	 BqWoJIgNye2dSjYvMgD+CSp8jV50c2swAiTqi1R02RdG8ATaJuttOpbbiQ8nmLeseT
	 Spy56kCVCzsXhtji5YYrPeVAKs74fYLCmhNkEhSLodQM3tS8G4uxyQXoG56jCvNWix
	 23TsJah01uVT4vXH0vEYCa2+3XU8qwYfRB0DzhDurSpWCPtN1cYB0a7jZWmB853NMi
	 8RtDw0vGYwv1A==
From: SJ Park <sj@kernel.org>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	tatashin@kernel.org,
	pratyush@kernel.org,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	osalvador@suse.de,
	gourry@gourry.net,
	ziy@nvidia.com,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	hannes@cmpxchg.org,
	surenb@google.com,
	brendan.jackman@linux.dev,
	harry@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-cxl@vger.kernel.org,
	sudaraja@quicinc.com,
	sukadev@quicinc.com,
	pdaly@quicinc.com,
	obabatun@quicinc.com,
	djakov@kernel.org
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 07:18:50 -0800
Message-ID: <20261215151851.84985-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1F60440019
X-Stat-Signature: k6rmk9z3gsfjbna8bmu59dg8okefk3tq
X-Rspam-User:
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797347945-278272
X-HE-Meta: U2FsdGVkX18KxJifZLb0BkjS4PAauTvNDsMnNXgRJBRXEMypGJUbhG6WOSCLcPsSUymqr/5h+EArv5rMS8hj70+4DiWEerODDnYwtTZexlzikK2savu6FhML3WNEQOyXIO9Lt/ULz70/f3H7y9E3vai75CblUworoTkE5Llu5p88wCHjrAxGi00WkWW0ErjbDT9Lnr1JCRBME1zbLm5M6vkBs0KOHtFp3KcEqsYrtJVCyaLACSulbANw8ZHgh3kMnFfVsYtumG9JbC0MA/6JCKPhsNtj83VrEew9fUybHlT/Yrig9zpdBKgjySYmVSSrd+B+KGHANDBwQmPXoHhrv0JptQy6RD2JDUsLboP6xrb4taWAeQr4cmE9AuSctZi0rwpElCxEUA2nZ26FSn0RfvDymKU5Cd3gQ5J8opHQHbVTnF7Ijh8x4v4+1dM2iXD8kp8jg3ani10JNfdawEyBxKm0zkeEn3/GqTvvJxxlIADVqYuZ0TsnnMdB/116yReBcIrR86uM345pzr09y7CC/XdwGifY2SsoavGudzR1+aA+RlgrkhodMXBpr0dQf6ztvr91CnaN1/E2RnIHaAI5yhTan3vdZWKk3p5jUV5IGbCq+MA8J/3H4SMAvDO3EJOJ3qK6i/yz1foSZ1+bapU6wbo/LIwzvihOPO0536kiThjCj5SLMSMfarSDaflANur2AODc3We3Z5KOXI+sniGqLHiOZ/4V6Ap++mnJU6P8U7ym0jBvKJN3fEH8pYG3YoyidA8f18suA2QTvKMftoRzpObCPt1sDhK36IT9vuhX4U4OKgSH1mDPBtyHDOsU2o1lyCThZ3yIlPVxy6azENZv3IbD+1fS7uvHgnl+7zidToBFfcmOvbFHybl1TAXcewjDEhQUfYHAmZ5lHqW6zSXAG6Ljz3/6Z1Tgi/wnEfp1En9bT6enXFTLaSKQqFquLrHiULUkwHDCBCMLFeHPcZx
 KZD5yf4k
 eqXI2WUebKs/6vdG5F+zrK8/RcwW+ccqFQjT9UwSOcrab1WKhWEg6iFx1k40u4tRr+iHoBEGoQiC5OMfglazIfVZYBBtu0SDCeZ3u6/k/XGMROSbJQ9Pa2dMs21Aiv+1M/UpdR4eNNs3SdexYg7A5N/Wx5Frvc3QlG9T7owNqwFFwfBE7K+0ZhUJTeuL/GyGgMAtyFm2bWBUyiWoRI634ql/Ba9u7ywktSn3BjvskId6Pvz1xE2dEnsiG/Y6Qy6uSxX0TC//vnSwgc0m62cwG8VVBT4qJz5KP3t1Vx/m9GsTKA0i/fmvbBd9oykbfwWNZ2pXQ6WdiFHgAIVL+spuZmA8AGXvMoSe1EndvjvUrPQarRGxaNdrtGr2ZvQvHybJpnzb5TxlupKKYmx0wbIadmpUe9i5eatH1yxdYGqOEpaDpOcuqiAlKw48wZKQu/d3u0FX3Mo5Lig8rk5suujQI9wwLYG5Btf1hP4/8qZv5BZBW4YcUmt9fZy5xmxhChediVHnQBk6ghLyGGNgCCiakbgqwF15mNSPSs5RlfeVLJsXOdUBc2SOYMYvwlbxDRelwbyKn+bk2mwnllIjQOM0/NYnGsyUaJHLGZH2m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Georgi,

On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:

> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
> specific zone of a node, so that occupancy can be rebalanced between
> sibling zones of the same node under a user-defined policy.
> 
> 
> Motivation
> 
> On single-memory-node systems that use ZONE_MOVABLE for power management
> (e.g. phones and other embedded devices that offline and online memory
> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
> node badly balanced. Offlining migrates the movable pages down into
> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
> movable zone comes back almost empty while ZONE_NORMAL stays full of the
> displaced anonymous pages. Allocation requests that must come from
> ZONE_NORMAL then run into reclaim even though there is plenty of free
> memory one zone over.

Thank you for sharing this interesting motivation.

> 
> Nothing corrects this automatically - the page allocator fills zones in a
> fixed order and kcompactd only compacts within a zone, never across zones.
> 
> This RFC adds a generic "migrate into zone X" capability driven by DAMON
> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
> capability as the existing node-to-node mechanism cannot express an
> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
> of the same node).

I will let MIGRATION developers to comment about the migration side change.

DAMON side change looks good and reasonable to me.

[...]
> TODO:

It would be nice and helpful if you could share measurements of the benefits
that you can get from this change.

> - Document target_zone (ABI + admin-guide), add sysfs selftest

Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
is fine to document ad add tests later, in my opinion.  Especially selftest
could be added later.

> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>   vaddr weighted multi-dest path stays node-only

It is ok to have some DAMON features that not supported on specific operation
set.  We don't ask all operation sets to support all the features.

Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
keeping it unsupported on vaddr.


Thanks,
SJ

[...]

