Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF557606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUGq3wDi
Received: by kanga.kvack.org (Postfix)
	id C47A46B05B1; Mon, 14 Dec 2026 05:00:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFA0C6B05B5; Mon, 14 Dec 2026 05:00:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE7E26B05B6; Mon, 14 Dec 2026 05:00:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 909CB6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:00:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4739A01B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:00:25 +0000 (UTC)
X-FDA: 85542143610.01.4A0C9CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3534820011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:00:24 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUGq3wDi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242424;
	b=coba5HB4m8cOaW5O625uREs5nha3K19NDUrVRsZfS7Qx6Jvw7gRESrthHT/64UPDUUp4M6
	oCxcF2nFXw7ktpEhAHJ/GTQ/k8WujBsWCQ8XfoPzmlr7Ric6M0wN8Edw5i1SvytHnwT4WK
	kGiH9UY1gJkHHg0qLCcUt+KGqRkC6Aw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Atcroozkia/0Xlu8txgumQtuZM1xAt1ZpxI0SfG8OXQ=;
	b=wgNZiRyRtVDGA3Nqr6TGv12gk70w41NnaDHje91rHECBytYhQcciw+8tpPtHrmW/h+APhy
	DliW7VLbwSP0iTCsd92NjhzsWQrbyqo+PcNiGoNfzpnOABx1LfzBJYl/geg3WULErBraeD
	H71XFTM6zYgGBnStPChDjL8n3i8C3JY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUGq3wDi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78B8E440C1;
	Mon, 14 Dec 2026 10:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5D1B1F01563;
	Mon, 14 Dec 2026 10:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242423;
	bh=Atcroozkia/0Xlu8txgumQtuZM1xAt1ZpxI0SfG8OXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QUGq3wDiSyY3KU9+GzSbx6fkIjgQTleUd9EiKPtz03jXY79lEsgkJOpsHNF57KD6E
	 DASrRIa3bZlNv3JeIZed0SePxzOOqB+qRTJynTggEGn39V5lz0BHQ4hWxmR1kHrV+r
	 +MiXr6mRh6jWmGe9GavyvVqa0oG2h1NJX7fsjqMuodEsA0ZvuEBqMvXC48jinU4Ie4
	 O8UN3mxjPt2+u2XsM7O4cY85kul58IQdw5uPmGfGdwBLjBh+2Wqls4V68spVpJqQyJ
	 7ynaWTjKC+cEH8IMtUSed6B3TzHIpjCYeX1RXAZUf+RJTr5O4EUif+J+wUcOLpOdXc
	 PaWlbhrd1gHJQ==
Date: Mon, 14 Dec 2026 11:00:01 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hongfu Li <lihongfu@kylinos.cn>,
	Jinmeng Zhou <jinmengzhou22@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Andy Whitcroft <apw@canonical.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Guillaume Morin <guillaume@morinfr.org>,
	Yang Shi <shy828301@gmail.com>,
	James Houghton <jthoughton@google.com>,
	Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andi Kleen <ak@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	Joern Engel <joern@lazybastard.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
	Sashiko <sashiko-bot@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v3 10/33] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
Message-ID: <ax--IZkQvVcPb5FB@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: fqedmtt6js6nskmewr7mrqn8e8mrxwyr
X-Rspamd-Queue-Id: 3534820011
X-HE-Tag: 1797242424-388865
X-HE-Meta: U2FsdGVkX1+GsLJiasnRGveKNj/6Xsco3i+oCl8sAJwmuv7/u2y6/DfwwnN0VmxBH5Knw8vnaQnsfvKrkwKkvA8JnUOVTeqi+dlEo3UY13ert4RGpFcAUBug7Vt3dwmaWkNVxU3lTyLpN2HLlXBZrrXctPKCbFmP1rt9oVbZz2CBW/5GPB5NdU5Sl9n9sgGxXrPeD46tGAmp1NL/mlMHIcvy+7K1KfyK5BDSbX/9x+3/wLI9aoOhFB3udK9QbRhn4n+pumfw5TwR03XOTqQHCYK/wrkpfv03++8ZkHQ64T3vBSNhY1k01z6VXKA13pmjDKUI7PABb0i8byFwqrOm/QOCEHTmPq51oy0SCG5FjgokPDzFCOX6Xb+0mLqzeaPIMhjfnZCIJInmEgnBTZ/cTGJtzbQcn4zqolwgu9IRd4CZwlJJXoY033NI5+9HU7pPYTlrqTNYUMli9sXmRPikx3FjInPYevbSXKLXAbCP8u1TGvVCv6pF0yx6ocOfxpUd8cgmLm54OQgvm63S22IWguY3T1i5XocKI0DZBvCwq9OVPI4paBPKoP7nJBJVjsHCrqJy6tURmucvf4E44UkHnUVoBHwXVumiZ01zfl8Zso3G4BfRcU7vjOlbuhmkcsQcDtKeT6nULL3lhvYIzTT9qB2E02PS3rPlU3qnp/o91GlK5taPshEBbBtcdrK+DyCFay9OBuKjfYbmiC+0cAFagltDlgATkBnAp9NVjTXWv0q3uyi0DLbqpb1HfCScQsuVuWZ91DJFn0bp63UO9Hv7wqBT4RVU7VZtYSCSTC4Dm0LYeme4uZ4rL0q34LGCD6BakPW1M9qw7+BV6/Udi9U/HnkR/8FxAqkRnPhHpof719C/TE8De6yxynQHqZ+/4L21eYcf8keGENW4aTUlKNfOVdPgjRtaViLiK5rv52lbwHX2KCc5GF6jdgacDxmdKYRdo90Qw/yVrTCYnaAXr4h
 1sdbvmel
 LvpwTyz0TIbd83RjnLjKTEE0CQKSfkZI06IDeRVFOK8eONx0dzBdNGjMBEhYv/CF3VLyM0AY16vv0bCJST7UXa0wKj5ql/4c7EAbGVr7oIo+bSi8GQwkrZnYSinVUMSVRtejDV88dbNpS9ajGffJ3NaqafJJfPZcBbqOBCytKhGu81pItkARaBxH4Yj1pfBt6UPobxegNqGPDnpnkXBgYIK7Fs47JOkXykuGA/1hx20A7ulBs9Gdd+PiirnZOul2kV5c75rjR0WUW15dHQQCeMhR+mvnwPTiMKpVy2LxdQEjAuicmrmJ6CyG8gG7/Sq18J39a1es9yE89IXpREsT5teLSfEDvuB2kJmj6eO4NKUuyO1CqX2VOAs+EGycVe82idqhMk1fgmANJ9lzAzX/I6sRBltbh4JRu6uGIxQd4J6Bth+HkRI2RHOSI/y6WrXsTdgkI/PTuRhwKZH74w7Jwif8DlVufOFVi73CH8PeWmNCJj1aB6ks6IQPUf49F693y3uQOssRR5few6eHce4Ds+nXLK9cbtCWvEkOQu0pd+3ZYLq/trY1Q3hBVN/DXg1hjMquoJdEh3AKNMa70JNNIecbb2ZxoskD3383iumdHvLDZkuHPMbdRQd1cGlYqavSADcYUoFtRk95WopchRv5oWf8qx2WrJgywLI1U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:02PM +0100, David Hildenbrand (Arm) wrote:
> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
> 
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
> 
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
> 
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
> 
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
> 
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
> 
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: linuxppc-dev@lists.ozlabs.org
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

