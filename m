Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB556606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IYaGENuw
Received: by kanga.kvack.org (Postfix)
	id ED0F26B0616; Wed,  2 Dec 2026 00:38:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E81266B0624; Wed,  2 Dec 2026 00:38:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4A116B0625; Wed,  2 Dec 2026 00:38:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A0FE36B0616
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:38:05 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 92FB6C01D4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:04 +0000 (UTC)
X-FDA: 85497936888.07.EEEDA4A
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf21.hostedemail.com (Postfix) with ESMTP id B77B41C0003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=IYaGENuw;
	dmarc=none;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189882;
	b=AdarGJa97HBWqzk14e7Iir8PcP85rTpRp211axFDuyv/S4aZg5EEca8fzMplzETaVwnTKF
	t2yVAO5iN5z85zy2fnpo5VnMpwfTD7zqop+j0J6mIfypTu6l7hH7OmlXriBuNxb3VYVtCk
	pSdLU0GgO4P3eL2OqU1/tS2zCsQON5Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189882;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
	b=2+tleY+CBhdPT2kTL3fN4Jqwr7YxVX+tHWgEexhSLMmSB7+Z2f3DzD0c5DaOZcdGLDwGVc
	cNneVA2xav5POoAOg5gf6CtQnFkamEdo49F79ArwiGBhXaYZ/4wf3sK7ybAGWxBM6wjfoa
	PSby10szTbiGQ3anI63hm4Ej7ARbZuM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=IYaGENuw;
	dmarc=none;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495f083657so1337931085a.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 21:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189882; x=1796794682; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=IYaGENuwKSamsjYHM6E7IGkdJGDJXwPSILkYl03OsFg8fPooTouv2+usFLjnkyocIe
         dEqhP2xCkxUqFoe2bAuI4yPqA5iKMVw5CqlzUh1xQJ17QhVOy+qxiJvtiJhDHw3FFlKi
         ygC4wiGa7srNlts5v3GcxNMHsQ6ykBjMxHT23Yo5pu/zeb2r1sbPXqnQIlt70RZg/p2Q
         kmt9HEWzV4ihkwiUpDrQ5jZVkUWaTUa+ZpFGKcqzgoYW7oogrqK0i4arH/7/z9MXmsx4
         xaY3wseWAFRAi5+v6W9Jcq2ehK7XGtJUx2FfUWPTx3fIAZ+93Jqr2oCPvtoQRd3t3L3j
         1nPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189882; x=1796794682;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=e5+HenvovEwAh82pY9eYaPvQ5BF4EaNwF7eScZjamvX8VP7b7hO3lFY9EOsbR7KWdH
         JUYC0NCp4qfwLYo2GSIVr7JRGy8YTHwM5i4GPUK2D83IC7JJhYuyW3Xx9It+IIXdVEKw
         a6LqjBYKVdLsPnsOfGOfbBBwMTZ2FEuXRPOOcVXFIRBWY6qHiW7Ffa6gahUqX+Vxhajq
         6VX1skUwKSQXpQplD05kEEt0GyyjyEUhJBF1P60wxb7mpLIXY4Mwg+jRFYIJ3BAkENHO
         YfquQ12c1sQl44+rfrZp3sVDxUCdiyqKa30fichI3SEOHLeLOebiNqOs8JIp76Cl2xVE
         2iAA==
X-Forwarded-Encrypted: i=1; AL+hErGsp9Ipb/EsAy3lzV2kY+27hexjtcpdN2p7Vg0VcDhZeN/MHhozw9IAbixxAPK/dmrJ9Jogl5HitA==@kvack.org
X-Gm-Message-State: APuU4Z8sqbCKhQiOHn1fmn9khNQtKPlRV+VjSUVnTZhoXgP+rTnrVaw8
	OThCoD4mYDuY+Tx1ds0sL7/R5xXHTGLt+p+SpRNA1UyRe9e03Uy86WNZROEZZM7oTII=
X-Gm-Gg: AZFdTZep1sdeUks/QjB90FQYYBr8cqpxpu4ei8onu+gbo5ewPLIHZuDjy4D1tsOa+z7
	VDRKh24AdWFipXXuCor6lthw7KG2WV5bRdu0xrADBgkZVV5q6PqJ5lRUxXvSF/SBgKLZZgSP1b6
	gysIBZ+NQJlvwtYz0QMJdqCKzNzwnwzMl2uKchpz0kdMWKzxcZYGUpqb75jDzX8v7m4NxxV4nb3
	lfj7uApapx7Pe2gbC2n/6SULKIYnAsbUjdE0kAn+p3dIYxXeqFA7C72mUzHrCk+eCxKMYCpjp1e
	3tRJAIcX4dV303btXM7mO6WhYdmNHIEwUKqMyDcMCsDRnvKjxw78yS1cKai9Ne/dlnT2fP54rSS
	YJHDdhXCzcaOWLDJFLfdcuUxuNSKZYsKXT+fgpIMQVd+ShzIunnCzOEWGEErZUYH9dnTkegfYTR
	RIJLhZdNuHk2GIjKc8248RFmSu8nWwiABF4OzLKYhSU01m3k5DEB/6s8cHU0Hm9khGbypFStJKb
	Qn+omPsAOmZFkYdSZk4aXtv1qD8NAfid5fzogjkZC6YnWLHX+qxNhpaH+qGhMh8BP7RUum6AUHe
	K0jRxm8NTIXhmsBsUnL6HpZmV14lnHX0l7xYeGD5i69UNad0+y9R8ogWezZXyJbKCuxdwqdwG6e
	exmdOlgCdgFdHp3cwYoeHWlT8kL3J
X-Received: by 2002:a05:620a:838a:b0:93f:3120:6c6d with SMTP id af79cd13be357-949ba9fe6fbmr6992320785a.35.1796189881707;
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3001625085a.11.2026.12.01.21.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:37:59 -0500
Message-Id: <179618987921.1767256.8729691793498955965.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: B77B41C0003
X-Stat-Signature: dbpkpiu3khcj1qzpgoysd76fa4n48xin
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796189882-573617
X-HE-Meta: U2FsdGVkX1/mvvEd3gAd33LCgve1R2cUL6Hf/05lX0KzNQoU2u4Gt/nLHRJUtLze8WVm4VcNDxIGlqZ14ZYvbPe0y2cphpaTcg6B5MGus51/AElUavrFuCyvJgssDI4YyZJStbxQUWVQ7OTIrwXQmdC9QR8IeqsJNYyrljgrS2E6eR7qaFImHiT83ZBHtWB5D/wc6nRxTvEF3rGKZ1vp1YFsS7Xvy9pVgWZ2AGnnlL/5QTx28ba7h1KT3LPDRZwSx3bHRGgUdGS0sC+qCWIWxja9kRBHwq0iYorakTCDvr0mHxPo8nzUsNDB/rcDJvl/ECjieOxCgZkycxA524mh0ga9J/s3EG47NgWnaNHQEmqkPnr0pGhX+J+d7olaQ5uKgcvKnM0+CMucFh1IjY48WIcupfqEPrT8FYRkCiX+K+AarOquq0LyY1vrYPfNY8VaqaOfBdvBfncuGlJpNNHV6KhKmyJNDTnedJo2fAi5xUAgL4msqBcu5/0AGQQIwbVfsoAN3+YU5Ly2s+43j7sRrDdfSm+V1mGJAVMTYuyuCfEADapkoefyY7MlRT11yNebJtn5SI06aLD7imUAAUSNw/nfl1MBiDiz+o3CWMlKOGRLUflVbg5th7lCAePaq1oGv2TdFnSsQaiZlvBWEqNTwnRbwUnF0hR/WtUBxZHrjQevAn2IQfIlOrNTjCorZJv/t0UkE233YZXcMkS369FR7R7yPE9c6YCcLgwv5nfaBuOEHE10vWqzC/8oKhQtEcJIAaY6yHTLr4+os2iOB0dR0jOX4llvOkO6YQG909c8ZQxGtmQ15QvdfGFOGSeL9WTpZtfh9r4rH61uRt6H4WMvxmWrawC1e2N0caKxDXdyLELOjRcXzicm2B/aDwjOx+UsliYN90fL4eh3NUCntHciKaQG8Kl4iR6Yy+cfESmwdAGfVxm9pjpN0m3yRwav30DqCUYjdBgRmNucrdI7H3W
 /I67mukC
 JK6VrepBkAP5vb0q5MyrJ6GlfR2T555a0RPqf/mGMAcUslva2FeaBZAmTo77GuIrKSvPVz9+t5IFY+c/V/xqyxQOvqgFO6AGdvf3Jc8TUPXtnNA9Xh+V2e+bPZ96U2+9g4vBWtNXdfwsC059ii/FTu0VEktY5//y68ErJXWxy0ZTimIqjX5lXoUfiNRnjtBW3vuPj4EGK7pwBWQR96NpRj3LMgTpFNiYznG7wwYKwWyiRQWXnXaG3kNkuc6sRcnsQF5kyeSEL02R6fjSOohPOIQ9QfKyKVaDE7/nVKJf7F08lk/79fxMgk0MLH+S6ojEM8+1Q5gX0sTZ5TKWYRx2eQcVUAq8fipEG1iyzA7BA6UKntfrSoOIGhy2mcUitJrxIAGgUCF9cvbZotl82m8NXbTzrf+GMf6S1f4HYJ+N6rUFm3a50+rtwhgKdg3aujNIkGz1D2JjeSCYl7pViEFcyzT2zingvLdCUbtMJNBZEjtazjJ+tc8Mlx6igYsTZ3lM4lY+j/6RzGOjEhapwCA7WxDYN9wka0ugl4iA/y47u9elHXPV21qpLrZONf2EE4mgzPyPhGIUMJSt04m0HykAKNAN1Ljo4wCZjYG4k0rwb4no5vUpI0H3jSyNiNxyoOO/dtyBxmB5ueeOcm5RIRL7wSgTspJEQwYoOSge6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I enjoyed this test.  mapped 16TB sparse and the collapsed it.

before: 4.5 seconds to exit
after: 86 microseconds

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


