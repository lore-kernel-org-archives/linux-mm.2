Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F064C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jEIFnC5J
Received: by kanga.kvack.org (Postfix)
	id B8C626B00EF; Thu, 17 Dec 2026 00:42:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3C2D6B05B1; Thu, 17 Dec 2026 00:42:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A08ED6B05B2; Thu, 17 Dec 2026 00:42:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 11D3C6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:42:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1E040401DF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:42:32 +0000 (UTC)
X-FDA: 85552380144.29.13E41A7
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf05.hostedemail.com (Postfix) with ESMTP id 38752100009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:42:29 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=jEIFnC5J;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486149;
	b=jy7hiScIPpRVXDdQCcX4m1fgx+wwGT05RAoWJJrUzx+F+huZEMrrL3DA3I9wdeu4bN9W2n
	5oxJHmArk497wepuUgwHRPwwXNUZNE36DObNmXd0sRIhwamg9DJ/ULbSMU/4W9/07xw1KS
	3t+nPhZnt3ZeyYSoHc1HJUAVFr0JIMk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486149;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
	b=xp9S7+3CTx2YKbhJG9OJ1p1zJ7U328RcAY4UdIGKHlYNciKueeIpyGkI0OfgGOKJr7Lvky
	otugj4iuAadLEvup+f3Wsz/s6LqJRvGnflI8CuAY1jG24pKHupfKxAXroWL/QWbuYqMrH+
	qOxb9L8hL20H5dct9+GSXyHYPn+LmbQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=jEIFnC5J;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5604006459aso3441121cf.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486148; x=1798090948; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=jEIFnC5JzWyQV6cOMsQh35p7KLz5B8DGxpL0DRp1Rzzd2U0wHeiP8rQQLHbFjNDemx
         skxL+Zhdo2fIO1CeAqPkKvAqwdjj/c55UtfT7NAxO17Mb7Ocj0JX24Lcf/o38qfBga89
         7Mh2O8LOeYkWqiLe9PhvxvlHCuLPXXNrdUNABnLxHbs90h3bm/xh14v6CrVv8dBQ/xoi
         NvtP8J7igOQmagmvcLcEiQmFG4rIbnd8isHKX02ykePZ37DBvIqjcZmbSCjeMFQ92I9E
         gfjjYZsDusd908QUFE0zEoucVCAln+9J7ouGYFQQXwlpdC9LQObfi87Sspqz5hqDEIDR
         CMmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486148; x=1798090948;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=GMKTlNg9xJj5eObchNnJhYAsCcCtJd6goa6trwJKpJYjKJSHp3yD8HI9w/etOn6Q8Z
         QCPDyv7eQYRVTPhgazWVsa5R2MPed586ZdV5teW7dS1IicW2H/4D8Qs7HOW/NHQzIKuV
         z9PZe7h/nl5d7YwMh8LOFISP+GSy4x1YG9EapXJF8Sm7gdyeD8gClWf8eM3si6vzT3rw
         /vmyxWAW/3rNW9g4mzjXUhi3qLf9hQ4+4MZJ64oUzI8elA5cavJ2VPozrF+3PahTcfGt
         1Td2xHP3kwbbK/vtuHXWtGJCGfX+JZFQaqugeP4S7M0NMxDVX92q0dX3tM+eNRt02F5u
         odsg==
X-Forwarded-Encrypted: i=1; AL+hErHXG6jlvDWnTGKHAqe+4wFSzKbLmo2ZgL3AHTRGHiE/EBaxlFzoAoSUrMsFWqtD3LhR0HJuv5EqIQ==@kvack.org
X-Gm-Message-State: AB4q+uFOZ9oEHAKRAL3SqqKsrGWRvp5Kw3HOch4HDZkefO0U7Bbzg6GO
	ka2t7ft+8PluTaOHtUscAdIS6Z2OukvmnERanqPE+3t2ZC5EkY5mRsPPB0N1AFn3cJY=
X-Gm-Gg: AZFdTZdJTJkgt4F03Q+SHwgEiTWhZD7KVDDx7XpK1XY2XKbPgEQRKSRavCTNLLSGkHI
	RnlMg+CLs/R8II2W5GOg8a2You7gIhO9Gf9yP7hWSD4B8cPg6Iv0XpiGcCfEOW2+RV8ltIMQvCw
	Wkn3Fu2lzYYdPqHzzDRonWp8vVuXISI9RcA3TZ+Bbc3P7HaBHfNTMwWf7UAxXVJsvZRxRnuQPCQ
	eskG1pbSnmxXbn/ZhT2JzlClcmhd6bFaIoUm0E5BnDsT4B3kz0Bfz+JIqvypteBqeyFNmJBXUnZ
	2ko7qis8vDRhrcIbzXS5WQ7024llgQihQ1R350D/outK4wj/RYRX4WJ2sfZMQupdIIiHnJfMVe2
	WL0iaHl02/uWW4+r4b8A84gQMGcImIS1VqzPJm1bRjyxOulKlrow45oUoSOwUTScZr+coXHMwuC
	8EPyHYyrDeOLrI6XpuFEvo8syql9s/EVpI5yhfpStDQN94zviV95ovGGvJE4GNZNjje6BAJmek2
	zPvTqBg5qVXqzfzYJ6Wq8JJUQF5FbSTSeuQDuxPmvB5wRgcaB//qpFV9ymBdpcZ5BCDHagwjPqM
	xFDZgPCKdE5Z2mX/2NYKOti9kJX9afDCZJV3oCvs48iG2XKw4GZhLgtc1vY+CzqWytKIFYXMx5u
	ESEtCoS2Q6Pb29hVUBN1CBxlFu8eoQuIh9yxuVhkyrNSNPoVD
X-Received: by 2002:a05:622a:1391:b0:55e:636e:cd20 with SMTP id d75a77b69052e-56050ac7024mr9030041cf.32.1797486148035;
        Wed, 16 Dec 2026 21:42:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm37194361cf.10.2026.12.16.21.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:42:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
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
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:42:26 -0500
Message-Id: <179748614639.2329398.5198446038531129366.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 38752100009
X-Rspam-User:
X-Stat-Signature: dpx1j4qhpjncd17x5hk1m8coybs87hrc
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797486149-749983
X-HE-Meta: U2FsdGVkX192dEjBAHxWoC8i6vVZ2q+8YVesydrfH+adKnLE/NYJGXI/qzR/JOWYx/+q+ZKOzOsJ3+y90ZoOzkp/3z0L+VdCUJaL9pMTZOIqQe++GSmnw4kNVlK/kdRnYI9oDClKtBjeNlCiSy37lHA3E4nq4/hMjwLjzjbcAFLd5UbtgVhPE5UJXButdgnt33X12lrhgyCA+CowetWGmH4owlZ6oBvZ7v9wEPsjJeXBpp1EuIto3OImb/PpeSM215mvqNGzGco8HjokzoS8bHCoKCVZatO24/uGdIrZL1yO0+E0OW1ncL+oJWwan9n6PS3Il+bbmD1j3g6lepgoGn9mBVV3fOxzq/nG9WT8wBQIYrH3QmMy6uqIidpyJdh4PCkcXULVc7WHI1+3eI/Wv6SRn6cQ4KE/4JSic/QT00aY5cmag99UfFUUpjr9Gi61fyOutYRFYjsrolhvcSGG4m2B7Oc5Gf0hQfD7h00RlNAWe/MhDL8ZekYm5sNVJCLi0YyuKRvyMNs46JcXhcM2BRZQQmFt59bsxZWucLCS/78FhqvlKyQc4+CcKNyrEeDHzb21gHcl3Yj9rXzWjlMPt3sLT9DVIGqCzoKrOdaOjMQZP/agnSD1Lbs5oqXENpY4MUHYLKiIqnr24z6AuD0kCk3pR0eFtxGuodQU8eD/UpPUJHMoMUhGuHzqhlMmFy0zKrY+mbWZi1LiLifgjpenJROjKvPmmVNNW3qyHVSVnvnRfX4sEYNW/3zG+qvQ96ILgukW7FYES5XuHWcr9VpdLDtwCMEDAbAx4PUn2TkCMUJOqZCFwAdiGPbJrbPkMZiKlKcFC7bN9xw92pWVgGso+JutRqaZzexOTAN0yMwtMNn7rqtJ5VsR4w+gTWmmNebaX2jWfYxWXVwer2lC4yi8hSrZdoWN7Qix+l8mjFi1Hog5kw34KSvZCsb96QliXoKw5CnS0ujW3uDF9KEMAjV
 WgPJQJiN
 CfJHRDNUCxREcJM2kamsI8Lk+ESvZsasRpLlMtmXHpWcVhzG9UGU1BwKS2sFaUul2EOlfd4zzTxaX0nhOiCwDxrSZL6x8EyXP4DrUwwCJEJnLx+hNEOZ0vnZvwf/Bt9JJVaqRwcEQOxMpiwEf2sxDjvlAP/JY8ej2reB6F499rCmtRuaREH0a0twLeIyPNhH4EmZl6lUUesR6n06KTM07a3o4PzWzLqwJ0ao0V5/7h6xbewtj5AUuw6MaxO7T4wL+ThfIE0XZXzkdpz/vcQASfuc3CqTv+jA0aqPsmyb/SMeUp7j/rvquXzb/pfMoQBsun1qG5oE57rWhXuFOaqX5J7Ky6gDpWpEoXoPIRWAujFbHCgOSfUJb254bcQgoS8IyaFfFIg7ULY04BqHe6wVc10TA1uFt7Ic5uLSWQ9t58aqcWT7kjZowynNw4qBZrHUzN/3KKHEIGWItiz70rQwPp+sMK5/zKkYVrnK4EYvNzDY3ba6v7DrxvTgGOwCsGxJzJKOwBbsUCIpeZCbQi373w+WK/bk+RUMqsxXaPKS8QOW7VgKHQfpCeS16Fr62njQEvI/GN/KaprVnlEjSHcqdF+n8BU/m6Zlb9vUS/1KTK75yXeyBKA0QUnCcmTNggX7jMSnYDcb9XK3DHWI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
> device-private folio as a whole, it tries splitting it.
> 
> However, the fault handler already holds a reference on the fault folio,
> so if we take another one, split_folio() will just fail. And even if it
> succeeded, the lock and the reference of the fault handler would not move
> along with the fault page. We really must use split_huge_page() on the
> fault page instead of split_folio(), like migrate_vma_split_folio()
> already does.
> 
> Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
> so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
> splitting makes the check for pmd_none() unnecessary.
> 
> In migrate_vma_split_unmapped_folio(), drop our reference temporarily
> around the split; the lock and the reference of the fault handler stay
> with the head page, which is the fault page for a PMD fault.
> 
> Factor out lookup of the fault folio from the fault page in
> fault_page_folio(), so we can reuse that.
> 
> Reproduced with test_hmm by faulting in a device-private THP with
> HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
> -EAGAIN.
> 
> This has low urgency, as no in-tree driver migrates only part of a
> PMD-mapped device-private folio on a fault, and only test_hmm falls back
> to order-0 destination pages. No need to CC stable.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced as described, otherwise this lgtm
the additional cleanup is nice too

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

