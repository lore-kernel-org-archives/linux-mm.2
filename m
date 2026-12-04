Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFF3B606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALiooWjq
Received: by kanga.kvack.org (Postfix)
	id C8E4D6B00EF; Fri,  4 Dec 2026 06:29:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3DE36B05B1; Fri,  4 Dec 2026 06:29:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B06976B05B3; Fri,  4 Dec 2026 06:29:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8662A6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:29:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 09FA7120356
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:29:18 +0000 (UTC)
X-FDA: 85506079596.14.DC44538
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf02.hostedemail.com (Postfix) with ESMTP id 35D2D8000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:29:16 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ALiooWjq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796383756;
	b=Q3CKtrdUC0L+tt/UAxiOKm8ozIbFhX306Qe6dcIMyyf4S//Hsmd1q/zVrep0K4KRmiyUqA
	Cjkg+GfZ0bzrj4mmAPcbkoj9aboP1QX5lAs+9M3BfXbsMhlu6YAfYXWx/7Znxdi+AYhNVF
	kSqBKXbd5SWTT90eWs9REv6OfpzwexY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796383756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
	b=rUVvvuSdRFQz3WiGmv3MUurAU4yTE5uGVg08dDVvHkO8VG5o3K48+bqAYJS2AZV6Yquv23
	itDxwRPRzSnDMAeXznc1MBIVdM9T9cWzy1ahgo2YOQ60pAb0+s97ZH9ltfySnqDrmfLeKa
	DKj7sChVA0YW9vrsXZPXzngEai+/77s=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ALiooWjq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so567730f8f.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383755; x=1796988555; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
        b=ALiooWjqmVB61aKy8F5Amv0xpPgl5UdX22od60PzQz3Vag8WpKTYOcvSZJ1qBqbcuu
         d2PMXfGzgpm2lbRazLoQreu4yQqaV8cPUjpOaidet9u/k323600NhHDno6uSK2Imm60O
         hOSWco5btYh3yBoaQwcBfaMXdRxCeotqp7GIvEj/3SGm8RMZKUoVAdLsPhUqiHiJum+A
         6spOWj/GijwTsC4TXqaO9ZFO7Jz8y16/BSsubwAQYZ5Me4h8ewO/Rs1KROrueqEIh5ql
         yD6gUEz6BBUzq2mGfpsraJFWSxoTzIZ8vR8lwocOwkzsbmml0yyB7z5ltLy+HG4MPWca
         K+Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383755; x=1796988555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
        b=RtmyoMFfIBPYun7FI1zEzy4Y8+DTIkFgJXH9xCcF9PfBH7EQWJMzJ6vOQscJF8wfYD
         8Zs7P+CJkaVFbIGTNGjUMkK2M8M2KUpn3pVYrHVHRVpjmyE5KGnXYy7ix7hLlfajoa02
         dTv8uc0X7L6mouw2S1q5Ez/Ht69DMFn4mDQvTC64U168eQ8zGekO6IVN28NdOMz4zKct
         k1n5OeU11qym4LFKpCdJOxvQH1auQj6mPb0CQ8R68G0yVPKjGPqzwx2ub+/R5vz2QJ3y
         9O7KN3zT0MYHJbGydTBv9pQ2YocLg3j8PWzGpof0TXAJs4Kt6knG48FM+GbVXd0somWq
         UjQQ==
X-Gm-Message-State: APuU4Z++LJZ3EG5wVQaJfFtpnvcDwyT0FoHvrIEa/cwi6quWnkDBvKgJ
	CXei0KC9T5Y915DmGH+17nY+WV9P7p73qazuVEv/sh9gzhX7ZOtVEVVX
X-Gm-Gg: AZFdTZfseSpGahttW9TVOxHm3r77Dcz0fDIJhuXjZEuX6LQBi79Sjo4zHyAHZ177Y0U
	Hcv05udcpt9p6oXYzrgTPXSA68dgks1l4GWkYOvnKaHBrbj46Hat4FMV/KOzhNSxzpoY6vS1X8Z
	AKExg0IrDhfrtKfiRqNsEOHT3p6kNBm2CanHxFnlkp5DeM2orqK2PgU5ISUaaHc8tZP/+x6tTUP
	z6VWYyP278RFRMxqX0uCogrm+PPDxnX4u6OzRdSS+oFMX0g/Ao5DwVSWr3a0ErY1+WeaCtQrXK7
	tuRKBRQRsvu4BqL2ViFpq2kre7y7hPXqIeDkkbw4LNcklwwVwah0dE8pxg02UoPP0Klv3pZAT8M
	tqjnY+t/6a/V+T4RHjIRJr2oHrJyfsZDnEk8cvl/mzTXwMoXkuIVeJppNLPRDKbtk2N2Ja165Qe
	8t+FVl3i9b3E7n1Gyt+zwbe6Pwd3/DjsVcnSamPK7xYmTtqvJrPl6OK9au/BRVtw9yoirFWrG7M
	WRNN3FbbiHAdaigX6KzCyMWvyKy6mfjzQO1TAdY9ic1Z7OouUJe6FGAoNwdq7CwaDoQ93ZGMuUk
	ZhFWfhI6VyJObDdNiVWYdLtlnbfvHG6OlfoH9wowYExFV89fg0aHvI8=
X-Received: by 2002:a05:6000:2011:b0:4a8:cf12:6f34 with SMTP id ffacd0b85a97d-4d1e236036dmr3652946f8f.4.1796383754713;
        Fri, 04 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm4380050f8f.14.2026.12.04.03.29.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:29:14 -0800 (PST)
Message-ID: <fcfa0220-a91d-41cd-b222-a8ff373b3808@gmail.com>
Date: Fri, 4 Dec 2026 12:29:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 25/35] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: roufzbbz4iypb4gduy1ngathmzt9im5w
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 35D2D8000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796383756-294036
X-HE-Meta: U2FsdGVkX18cidDcHQA8nKEo5xN0cFEbbQ7VYfY2iBCQKQfnDjiM4Jct8cY+s4DBf7nwTRbrq9KNarJT4xZcZLG1WRB8DQJQ3gndQgoxkEPilarJSK1zbCJv+j6X0ePvE+GBXVo/IIumB4jIqHu5qp5C37T97n7S6x994kLPk6H4oJfmQbp3UySI/mgBdJPfYwMojo8A/xjQSkRnOvO9HU3WsJ69fVc0KHo3XIeM72KbP+kHqr63cBTUWsmZ4ygflwhFF0nr7Wlqk8pj6ddBezLa7nqHRMV8gL7fJoU/l2CLeTKKrxamV5UiImIFGgAdfPg0XFIEVDGKVJ8mUaHhC1Nt5IAvxHwOlP7YHW7Z6H+yqjGU9t4BtVgQv0RpuJcaLIW7X3s1+4SE+5yKiNM8hBYR7otfrGifvFjm5uuNv4Od+h3rGduNyczjzCTP8j2GDBpZeFLELE6GSTWobXlGwUYjwnhPMJcTpVfhp/4ISLxlpcmCdpXtiviGNWdSX+R2qeroTCWKOFInN6Vx7OI6OB/Smqg5Bho7RoVcLGbZj5ZXBPxrn6/M6YkFuYOSN5xTQEIikIA/ZC9RG/hIcdrDWXxAP7SUsvGvZzPyugJfv8ZU4O+73tW57qqY2F8ZlyYAdh25sC2Ih1UDx+sgJyFhlNgrIAtj+xEPxVQtsZTczaVdQVScpTSGSWuNok4DoetGquyQYDgkh4rWOz/gDiGkre78TZfAc4qt8rV7coPccCPfYWV4sWuMwR7TPwFV/GHwoww0W6TY4qGOUZYs5q1q41IUryXHaOyyd5RXgwU5FmLIOubwtSuuNwdFlWwhOv2pTvCh+Gyr1b8nsFFELETd8VI38I9oSUUtlXAuDHTP+n6SkJCjRoDoJyluJENPJF/A3BLpSp9M4FqpQQM0P7s09mmlhDoyAoN2DoFVAFC0DGC3OEua1GhRdsjpqgEOMJIkA6ebvkF4yh5ceYJPuB+
 yKYbaOo+
 qkI1ixn15SYBQoSd200DW7VycC9NugJqdCtL4HHeY6v3RF7fTzL7ylk2oz4T+dfRdwv3cdUD7GQB8cfRdKsVxibk6TNrU/pSC/Ki/OICwJ106k8Ej9bSyFxd9i56tP+bgUrdXJYOJh78+U7e8dl5Kv1pkLUKr1eSb/+re+ifZ05xCsErXoDpJuALbA6/TVwjCtKSbjCaNJ0etSgOrBNhGW0a/KqDUvSSgFj/AcSb9MKuKQ/Yp0qq36dpDEc/hwhOB1x//wm6nHzLKO55IKMXCYvHaT4FwksIED/MacpuVPlamQYXROUgmJz5HYReyp9vaY60TrAfJxEV/SeZl4dZtKONqgR9+3Z4kO+t6LSozqh4Qx7QBwjPgH3flREp3WwmH6WYpTj44unynYMI1DJFs5DIfHLuZVoi/Y79neggnGuF0+F99ZIwjjKrb9wRpILz3JCeRQJgI2mLGXNjQhwr3NqLzbfvHAPgyYKnNra55cSdIj9F85vScVv/bVvyFNkLn/VAUyv0F5lVBbm1NJYxr/2lUnUl5ejPHs68v9qYEnlLxhYjA7YwSyzDXFXdCcag+b4JcKyE8Kc9UfcwOxyvKwVAoZGUbOzW31050scy3oa83Fr1au8EJg3kRZl8jSPjrTV7LLFwSzY6gS6GYgruGFXLcybRcAxxuKPZCdIC8yRg8ry03dRIJODdpQ3ONOD02fjz9va0lNbbE8DqkxIziWquAzmVyGgdmIG6niyvGyeH+y0OqRbF/s3YPSj4B0vMdacgFhGSFOu5EDf9lcMbSzLDBMg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
> the hugetlbfs inode tracepoints record them.
> 
> However, we don't initialize the seals in two cases:
> 
>  (1) For the root inode through hugetlbfs_get_root()
> 
>  (2) For an inode that alloc_inode() destroys right away because
>      inode_init_always() failed.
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

