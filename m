Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2345606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ROfXTSOp
Received: by kanga.kvack.org (Postfix)
	id B88186B05B9; Wed,  2 Dec 2026 16:57:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B38416B05BA; Wed,  2 Dec 2026 16:57:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FEB76B05BB; Wed,  2 Dec 2026 16:57:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 63EBD6B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:57:50 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 121D21C3CAD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:57:49 +0000 (UTC)
X-FDA: 85500405858.06.0E104B4
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	by imf03.hostedemail.com (Postfix) with ESMTP id 147882000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:57:46 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ROfXTSOp;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.176 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248667;
	b=mElSIeXBeoFz7WAVAXSZVUSyC7UA9Kcu8b+VyDblJtgmOpxCq0FDp77503eYt4dDI0h/iY
	mvIuryP/bkhpss8Y5/71ZJ6ZDsivHcqphwC0XuZ3X1FnKxou394PDO2CRs+Wbd+j4WTSf1
	5Mhyotbv1PCjY2u2m5pO5MgDuzszXMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
	b=iQXCXbr0Cz70RH4BdG7Gdu5lJWwfbZ+ZOayEoQIWcH6l+a1+H8PjVHD/cCrCe/9kve+cml
	NNbY5Ov5TBUiOmp+s9VR8miMoUjnlSJv8xncRRVFTo3HSmG/16heVNd0PlX+2dwBgX5+kB
	/ahyENuPI+jYzOU613gpYRgvc+s7W6k=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ROfXTSOp;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.176 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94958650b09so1280232085a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248666; x=1796853466; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=ROfXTSOpuBd7azJGoZNVx9qMx/J1URlfr4bvg0Jh+1IFwygctgnlqugealeoZlCJz8
         N+zLenAYDGjRsicdQNvh9ULLmldWqAA7RRvV8KK1Drn1K3ooxYg2vTEeDZGq7UXqP6WA
         NE6KP4u29gsoHYRlWKRDdNXOILFIKncxne1UZtEU3+jCQYkpicvbGr1q48MRxdJh8smO
         2WSXeBhDPq3xZf9wCJB10xuwpBkkacbaDPqBHxK/MoRz501iZ0SZd81MKaJzY0baTKnW
         96ZQ+rQvXrx3wlTHFE1MsniZpO7o4H0P0uPKr/JbmJ6RA9PKUOHPQlnGXMuBi+rAWUV1
         wjuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248666; x=1796853466;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=nWYrUdY9zj+3+GYzHDVXSY5xSf+GH7Rphr6scqHyA/y3ZZme+GvNPi/SvaptYp9Tyh
         r5F2IDZiLY1pEU7OqOUiBGUuMM2wUGQRJ8FGhYcQRXXNQxN1++dYkr/N/QDWTNpiizwo
         0k6J0uBJekvFIuqcXdw0CU6mgyPGZ2JtFNqrmLJ9V4roij8CRxOT40SWVIvULarRhAUU
         F4txYhimgRey6zRK1HThSeGsa1Wq6w+DWllrxsZWQj0T8u9Fl25RmmgTg3uID+ZQAqXW
         dO6PjdpUq8WEFrypZSXoM4SJeg6HC9dYEhLQpRNFCZMsgpBPBEYFJ3Kb/e+aoqTaejEJ
         E21A==
X-Forwarded-Encrypted: i=1; AL+hErHyeFM3nZWPpxmn78bhTTGH4CDlaPkyOS8/zzs7TbHwm15+H1++AUJkydkLTY7TcTXHRpepxsRjkg==@kvack.org
X-Gm-Message-State: APuU4Z8B9gZqHq1Vu6Y7UnYNvH2mI2mnolofpGTr+2rI8+Af0CvZR5CP
	z3iNxaLWa3JpSbbR9oGbTQDHWYjLd8DHFH2bloUUYmSU8Ai6juoqkgiK3yLPhREc0Vc=
X-Gm-Gg: AZFdTZdDqpghG7mHWIy8esuiYUZan8B5450+xuu/HvvusnGZB45/picxkzFCgpFXuRP
	2wmM31KrXRDhId91UZ2HzQWQvotcsPX0U3JcvusB0dkRZ3Rd2RKgHoqh/zZ3WKCTbzO3P/0jCKB
	5BFEP8CDEYtRbGdEEUHnrGGZmxIOpjC9LTUOasVcbvPMd1H+BWpr2WNmPXMrGgaJuZfnRd6sYmF
	lm+lsLKcwxOCZzg7h5AFYtHMUWdih25495/RAl4N5DUsErVosY3iBFEwPNCN2KIbcJRKw4V4Q69
	VR9MjFBxTwWqTo19SjRTPi3wG5U5RIqLsrwnvn1fXMtwQ81t7Tm4aIiLVb0MMP2bROraRz/F2LE
	zQAyvBl8YdaJEIbnOP3pzY1iSCD649FrmovF9ygtBDGNE2TkmjXL3sJ5TdIYiJv+SXb9kKNvik+
	jejJ//SlsIPdy7TYR7bsm6YVV3uoxZMrdOfQ6TAVw/HtX61x9jBGNMscJFL+hT3MSmpKWZrUn3C
	DgQwnBUkPfaHL6loVq8c/k7ouirVLjG8IJ5OJuyZgVI+JG3TSBOF0n09OS54s+APXUUmqo8fiWs
	7LS9CcygaWoFhgNwy3u7CI/TdHVTHP3qdnnY+SL5/sbAz/LptxsTLMs7PhIakc2wSp3mbCzKQnb
	CtySP2xI=
X-Received: by 2002:a05:620a:1310:b0:949:7270:b96 with SMTP id af79cd13be357-949ba9a3d0cmr7322744785a.36.1796248666041;
        Wed, 02 Dec 2026 13:57:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2178783285a.31.2026.12.02.13.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:57:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:57:43 -0500
Message-Id: <179624866372.2841792.16383095983733005960.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 147882000B
X-Rspamd-Server: rspam12
X-Stat-Signature: csspprkpd85ok764pq4x4dybid7bo59g
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796248666-126487
X-HE-Meta: U2FsdGVkX19gxS6MPJjbBT3tb8H4hXR1gRXJF+k6EIVtgEmMJKeLTkWQTIYHQ6sjMskQqofJ5LTsgwBQ3U2xYtSWf3Ij4yn9+DunKO1LahHOcDp9Wof2Uiz9VIZvf0xcK5tscwq0NIiTFIOYD1i5letjMy1mTX58TJ4+zPKGUQw3DL2HRWYKu404WGSXec/WSVEq1WP0XE9yQQawt9zdLk54CzWeJ6xgKC1+KAxou3uFqnsthBSAt+sqTx9cBIRGMsu41gg7q77pA7/7bCQo+qyllukyVhr43lwicsl1PTnbb5wlyq0FG5Pz3UfUSkblKxwE+eRLsq8hZ6eIWY4OZsvfowUqfF2UujRho0ad6gkddF7rnD5GxXrTAI4igJxB6+KA8+t9LS0FEf7qCYr+jl1L0nbQJ3iSi2sLqR9k9lkXZN6lXD/kksBk4ZIrJHoVUwCdVvb2G/+Btw/1JOBObvc4/YoIEoqy4dN0Z8CYpuAneM91xSII7CGOZysALdkObqEanlGbkCfqFC2TUQZeeZyuEls8PYXhkEdRBzieKqf0xB5dtsgVpHI/XJC8zwVUm3H81vnT9h3mWkc1svgCUaM9e+RxtB09MfxrePMPXlErM8F6tIcd0xuXMvV7/YuSraZ5DxEEAYOMU70JfD/5ceoG2kY3iAT6R5l/0lA03SP/Dg2kLV+6KnQlM/N98H8WpBhnaAPeQOqC2kGwYFZJU4/uBMcCUjDM315Ko5JUt93FRNqKh0ED6twbkaaTv6IgXKtRqloPIir7S14UnIFyg5C0hAVbUPG42TshV1ZPxCvJFArhrTy06oXMMoZPOQ3DZdbVGpsBG31MuMCiPsK4QQoBePI59KNcUGLxolpODH9bpjxh/LeayYPP+Up7jWm3BfUfB8k0Tm4vw29JFJOxKQssMLzLBtv5tpPzAUJQWIRQneRZwkCx1thajSl+2lHKLaNyPAnD35yca74XQiZ
 dqgg2eF2
 eoGeLdAvw/LgRgsa/HkHgQuWFWwCcchtynYSJJqfmCe6j55qeCW+kcSsjwLWte3q/twhuVySfU3qcwXh8EGE8WuY7GhQWByinLxFkpUaiPyFCfJJZEOpXBc62fNTObF0EyZiGdHyRH6hOTWTlL8T2ehW0pyLjK7MOlPBRPARq+l31N3x8TtFcL9tUz43BLHflD3ncroLFl4Q4K1+C/bfZO85++ezUJDvsqFGru8szvh35sXuECI86rTySotMwH6bGUxA3kJxyUXhqbTRLNmN81nI+bqCTC8grE6SjdNXzblZXDsQrilip1kmnEBBKVhA3O6qeFIOpKEYiPcN+fSnGDQpv7JLnKdUHYt+b8kt91FczQJDx6gXUvU4dZqmadZoTv1ErH49/3agMhJ+zhudAnlzID33qDgKVptrbHDgZcnQzcIQw3nTnAFLyGBIzlxPKhTdyIcbkhCwcAdIxOOyxYYOLuHQZg761w9o/XDtjlIewROpdxXRMd1yuof0Hdjmuq2ZHcmab2O5OJf4g4L/zTOBxahydB1r53K6ABsKQFDHZf11Nwihb2XoAYoIaRJU6s+6jlDZARASg+QpdTJ4C0TRPiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I couldn't reproduce the actual hang, but I did reproduce the
bad condition that can lead to it.  Seems pretty difficult to
hit unless you're really trying.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


