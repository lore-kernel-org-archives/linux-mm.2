Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A7B0606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKflcKrP
Received: by kanga.kvack.org (Postfix)
	id 29CB86B00EF; Tue,  8 Dec 2026 07:56:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24C336B05B0; Tue,  8 Dec 2026 07:56:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 117936B05B3; Tue,  8 Dec 2026 07:56:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D012D6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:56:58 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 58B4D80C06
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:56:58 +0000 (UTC)
X-FDA: 85520815716.08.255E5C2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 92AFA1C0007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:56:56 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZKflcKrP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796734616;
	b=Aw83ULmz0iLA3S2T35bot6dZ2Ta2zhwwD4hL7maKNPVEkGF9xHLK9VGluKVK7FlkzaEpgM
	MMk2pXguPmzGn6dDrv0ymLsqC30WjniIbPs92SdJrF/X61unZyS9o3JGMgLtetowHjbbzx
	ef0c3bg4JzN9LV4ym3WcTFrw/ClHKpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796734616;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o4QfJFlaP67ljVQB8C3bUzK52+6nHHN/CNNlMwIigLc=;
	b=Ci3JRw1MDQkUw5xFi6arrZBpPjslN1VDCg+W6Iqi1ARpaq/hxgrAy5vFzR3WLpBPUuF5ux
	wDVNJgoeLHJ3DMrDl/lkPLKw0fnra6+GuvztEJu1EsIlxyk4edUFPinvfdlf3gJMeVzhsn
	TapSwsv8o9po+x3kfFlZnuD68cZ4O9U=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZKflcKrP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0C82612CE;
	Tue,  8 Dec 2026 12:56:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D771F0092B;
	Tue,  8 Dec 2026 12:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734615;
	bh=o4QfJFlaP67ljVQB8C3bUzK52+6nHHN/CNNlMwIigLc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZKflcKrPM9vVedbCjrvU8dcRbtY9NwYJ/qBL3V4q4u0XtIZYjXRaD7Ar1PjcceBaO
	 N0xPKUndIJDShGBk1+qJwKo2Qkv6XdXyIrho/EnAHSffMh+ybLVa8SxFUmVYCKR2pW
	 SeKwpckFAYQEd4EU0KPP/KA68s6ukKY79uHFtA919aFCcjFow0M+klaeB4ZOBYYTwD
	 tRGeZDBe6KIBn733qQJruKP4bP0mclko0Yy7cpgYX1sz6A6bWrQjIMJTu13ya/ihjx
	 +tfC7yohPMtd5sRBEsFE1cwFv72OHQ4d/21Hlu8M0Qlp/W33UpdiYsWz6C2qHP2/xi
	 jaKqhdqLpz28A==
Message-ID: <80809f66-dfdc-4bd1-a23f-bd80d72bfa5c@kernel.org>
Date: Tue, 8 Dec 2026 13:56:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 21/35] hugetlbfs: don't skip private VMAs when
 unmapping on truncation
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador
 <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: x197sprni4fkjq67oe7j7w4wfysocx5i
X-Rspamd-Queue-Id: 92AFA1C0007
X-HE-Tag: 1796734616-40173
X-HE-Meta: U2FsdGVkX19Qc2yno3Sxa9UdpVJ+hzXPL+vYP83m8ir/aLXAXE+J6YVJ7SeJ64WZzkYKBe6A4oYC0ufSh75PVujoQf6+NcADI5b8YxV9jiZUGAohoevjGYoOwoBSPn92J/yIOnVVejQR0J6s1CN2Me1HsVNd808oflMnZLhIrDEaVhOI5uc9yasVRAm1yvfzfkiFqZyYOsQLYODQvwUXdw7WVe794LwCn4snLzBbaKU66M89ytnrUy78MYkqk1pK0F2CzU9KD9SBMPq2gBGiU66ybzCTC+7LXVML6cxNTi3kXAvALDH+iptp6dwE3MwfmpI52gXx270G2Dvxyz01rhGDxEX7Pm6caZBHMEXPObJyyoJaxSUj9OsSZWPT7Fmr6qU1/jxik+Y8haiVgBAFvr2pRphMwgqdUAcKrr3UYO0DW1WbGKwQh1t0YIspW+lGPhxtfnW3hgIujMk453Utb2BUa3hGH0ueul59okO9qpKxpIAe9izldt3w0nyHYOwspsiTVxlLGgr0it/c+UVUoyLhVTSVsKf4tQEv9ssCA9VtNYOAwZCN7XtMzG2wBBMMVifFoWmLQkCHmmE0ZIcFPBYxYSRzl5mud76Tp0Xn6H0zQkHS5QnQ0FCnD8DJq7vzkdbVPEuo98sWRvu/Y7lXQyaNN32X0DsKOmZI/c0MJZkoXA74z8VrF8UP46TFKFYB/w8YX7/JnaF3Zypje7dVZ/4qHbzXsXz2rlTh/E7QCLeUGp83EWIXfBIJGbfr3tu7zpJjDVp1V3nJvQb1KOhreZPf6jqfPvqNecITfu7EKqa585nS0VZrdV/zI03BFpvqd7Fp7bFr29YwnHkNLDhru7+glOuapgZrSwJgElw6XIb2ZMrzq3IVIQRNy1LsJGxHEcC1ZldJsjrfmvjuwKZuEkXGqEdEKoSlTuaolUPyqncCXLE6CwTztLODi7febE6Zn59+/ddxpXxpiF9IQRq
 1i9algeP
 uYIGjFrJmeihPC972NbJKSBY/79cdN6q8QUWm/WX8EGjqTMQJ5VNllmZV1uNgwt9UOxL9GpZyhKCXxzGpa3wY5KuufgAJiPGd1B5mCy43nHxTzLrIGt2rRR0AX1JbbFKIxx+xrR+u0TR5MOtKMnpDPpsPPMSUgOrpmxpdl1qzgompSqpXF533cMboC9O4QnFUA8AikiIVI2E3RORmZrtyPSb9EdTgwA+C1OPZ5jBqtZo/MC8KKtaVKtFcqxh0cgkqGGrYhqF2S3zq1SWryTUey1Wb6Ykkb9AWWYwC46y0W7o08h+WwSZtvrhnSg1XWa445WDtwzBH22w2CaN17GqFwRfhcHsTUP7n7q8Vnc7I7CNf1MRdAicSpW19VmUPE3/FBKrlfWh2CsxDQFkHa735XkFjkIOgKLRfalMcvETxpWtuWvmqBlcwZUtOcogmkCnQMZfbm7P6Np2AcpheJ34Q4FgFY+64VVGLWqJ3vS0vPqGN92p8na32lVyTvAyft4Yn/82x0UxgBcBFn0rGhaEMPAbxu+p3b7V1UcKTaXpWe4PcPqXlTIZtTLyeXRLy+IPL2dDwmi26yy4jFwM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37, David Hildenbrand (Arm) wrote:
> When truncating a file or punching a hole, hugetlb_vmdelete_list() unmaps
> the range from all VMAs that map the file. It skips VMAs whose VMA lock it
> cannot trylock, which is fine for shared VMAs: remove_inode_hugepages()
> unmaps their page cache folios later.
> 
> However, private VMAs that own their reservations have a VMA lock as
> well, so, for example, a concurrent page fault or MADV_DONTNEED in such a
> VMA makes us skip that VMA, and nobody unmaps its anonymous folios or, on
> truncation, its uffd-wp markers later.
> 
> Consequently, they stay mapped beyond EOF after a truncation, or inside a
> punched hole.
> 
> We only need the VMA lock here for PMD table sharing, which synchronizes
> on the shareable lock. We already hold the i_mmap lock in write mode.
> 
> Let's fix it like commit da48afefa78d ("hugetlbfs: fix unmapping folios
> from private VMAs") did for hugetlb_unmap_file_folio(): only take the VMA
> lock for VMAs with a shareable lock, and always unmap other VMAs only
> under i_mmap lock.
> 
> This has low urgency, as it requires racing with e.g., a page
> fault in the private VMA.
> 
> Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Thinking about this, the better solution is likely to use the invalidate lock
more ...

-- 
Cheers,

David

