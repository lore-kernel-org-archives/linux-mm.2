Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69638606A335
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAxp2TD8
Received: by kanga.kvack.org (Postfix)
	id 7367C6B05B9; Fri,  4 Dec 2026 06:27:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BD0C6B05BA; Fri,  4 Dec 2026 06:27:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55CEF6B05BB; Fri,  4 Dec 2026 06:27:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C14A26B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:27:57 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5F8F21C39BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:27:57 +0000 (UTC)
X-FDA: 85506076194.26.955FF8B
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf16.hostedemail.com (Postfix) with ESMTP id 866CE18000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:27:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KAxp2TD8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796383675;
	b=jEXDZV2obxMcEPT00KqzhoPT505WouYj3/+RBWO0nzvsgVxBZpditxNXocobmuXnB8IL7h
	sFBsLrE/18RCXu/FXnz8loSJ05wGArOlTul4cHKo5GiVKLy08uiruu+F/5M5fhQr8XPpg2
	DY+mFcaTGq+SlEOsNchrEI0hDz70QZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796383675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
	b=ffsfcJfRlJqTdTPZ6s8reawffODVizeOD+/EGjvQzoF4/nUxqHhw7DJD8xx8/Ba9sXWjsN
	Oy18Uil8JyfOrdCRJougHFuGWW3ZRXtQUA7X1uq2uh+dui+Js/LnpSRQ+Hwa7kSIhSRn2Y
	cG+EcpN2o8IynmLGaoty6olbYe9YdDE=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KAxp2TD8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so7661395e9.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383674; x=1796988474; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
        b=KAxp2TD8cCar/BKx+xkOJGQ5ZOAGzUhNAe0wvPscwwrpUIGoAoY4T9Plvm60JT0Nqs
         x8sLReAwiXih2NgDjdnRhRytcjxMMgnbTJJhOdoKCNt9mQtQNEd3myNDNxqareWC42nY
         53Et1hJ0lH6f7Nhie2Q4NgtAHfPcwj4imfPxTZQWG2d0PRPL4x4FncoGAQELQQ8Sx0Zf
         ro+N58qCoBregDB8zSp86Pqa2Z8GdEv5AIR+OuG0ctx95lWZ6Mzu7mOmmM8N3XDuhEW2
         irLsF4vD7+2wGxaFtcQx1o3yBxqz3Ka6A1YbMl5PoBRdkzsMsYJv5wnFmQmu9el7UvJC
         NubQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383674; x=1796988474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
        b=HJsYEOySpDUuVGBWHrFVoLnj+5jEBzStyNfWO5AcbO0Cx/+qnnRy+lzKtgp80gXIjC
         dtebXthXER45vbs4RpdvCJMVNB8molkY7s3HNFC3VvmYQDw46/kiYLivBbc4ZK5q2N/i
         87g+HSoPdx+LdQF23O7WBS2tscK9YOquLIWEBoMnf4lSWJgQOBoPM1dgRw4eEzC0fSJW
         jxuBdFXK2pmiydGoOUp7IistoVeU+4WTI6wlaijWsqKDkYli0vpcPsKNT9+cSFlIP8X6
         UtoavM7aOuXZvk5hgGOnMTldOHERg5WFsSSKpazaK5HBtvpe9jDNewiaiMbY1CHTuhsz
         vEIg==
X-Gm-Message-State: APuU4Z9Kfd3zxIXrgR6zWKH8tBTbPKU82zuRlsqlBhigCW4v8k3DthTM
	shIoCr9CCOa3U5SaIaTN3Kt/84zzUhFOVi2xGFQ86Z7tj88Z8EwEJuFy
X-Gm-Gg: AZFdTZdwBJjhfV6f4w1wCfDwQFl3mWx20Ok8VMnKB3Ik2w74Mb32ZfiWi2D/0gShzrX
	91v91pQ9w/fZ2LkR+rGn5RPff6BTM0G4B+zQOb8rHbSFF2xUlUziw8Cuan+RisDBf28MhCrYDZw
	yN+QVqm0/DaeoBPIQOdu+PRtDO5jb/UbR5cjQUuxVZX/SETHrgF98maln7l2+MiD8lHSdll2sRy
	MCNjbjzBhdYIJun5cOxDvYD5FmV0NVIgPoz5uU1eWXGvrb8fakxdh0mGJ+EKfeG0+Z1Uf9OCl3Z
	D0SBP+ONT7nAEiP5v9+5eS4pBhO/zm2RY/lO+s+vdDkO1+JLddoy6VRuQPRw65Ihj35d5GegPcn
	ZVxBxphw8DPrGBuiVHN8pPY4C+VW/POWGfDdtbjeuE7ML9oam8YvnEj+53DwrOjX4LO/OfKvYAq
	6d1X8D70ZLVElOeLWsPRfr62C/s8hEhIJjbPnfCPn8XO7GYmkQ1jrV85KdXVlr76FqhZPnOr1Fq
	HP4vD8x+RKKw3CxthImikDGL8IoiYek+gNcpKBYBZWPicn1ktRpfWDUpcfi+DyvJP5EVVM/wk07
	E8Kv5BTTSspbGvZg1rVMkpMHWsGQug2iw2lm3fDRDzdYVg3yuu05do4=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr34398915e9.2.1796383673950;
        Fri, 04 Dec 2026 03:27:53 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm141132935e9.15.2026.12.04.03.27.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:27:53 -0800 (PST)
Message-ID: <7a4cbbf5-f12b-4f3f-a555-9721aa1ae00d@gmail.com>
Date: Fri, 4 Dec 2026 12:27:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rj3ucsfyh1c5ea333s4fm1nsdbwis61y
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 866CE18000E
X-HE-Tag: 1796383675-888019
X-HE-Meta: U2FsdGVkX1+wqpWFVEAyv4RAHCU3t7lzMp1UVg6wfvaI50LCn322/8rGMZaQTBIUDQDxclfEP/GM1u6E9vI34I1SyZkfxMbRpTxJ/6FtQbnW6gmg+bMgotyFK3rWFMjimQNIbu9zGkn+p0Igm1xaSOvrwE+kX2uqxGMR1E6n596bSEKmj+YUEzLZphxkcOHgZGm3B5stLCMntBllH1HneskfQmQTVAkohcheGJszGwk31WCK6JWi2cMg6958UctXHP7P9EODhKgow4Ab4/kcR8JQzBKTnnwPgD1BsnHza1xw+KyCjm18qfI06AvQ0fUVOixP8EHB4iQnHVYZUbmsfHlfUNrhHjb2MIfPrPlWcA4YkW/C3xGGOMHPFGHXuOtVLj1U9t/nWA+/zKjCeYYBvE9MhBNNaVwuMb8WD1HAYcKFf22I8y0wr0vSvMUGOL+F7yPS7XgHlOTSukERsCGKKQxyBFJV3HZeq5B9AAo+PpH5rAE2aqu40++sZhBpKgUhwUGR1S8ShMpox0Zjrs9ODWY9FJO9M1cV1WarkDPqB6l69aA9wz+W4qCACxb5NLLW11J8ihWE22PNG4WmU2hmQrOsnTFI+IRtUobX6lxrGmFAGpx7B16FObaZ9G2nG8ooT/eFBBT5Ma8BjeS3S8ED4/N+D5ESCm1nCe+3mlPM3k/9XACxpgC7RhajLuJ3FrFpd3Y8B8UYwxwMneFdAeSNdWB/6n5CLtNMKjB83BGJW2qbO/2/lzVFC5D1T+ndt4yMY3/euvGbosjVqYGLyQGS1Z+JAhmKDxM+IA2W0wknN4y6z1am+oRouyJbiYX/TjO/jPFdE22ZvT+Aso7YsaIYvASTboWG/4EZMiM69wRek2QPLqTKGiZCZxVBflFhhelvE4z45PJiS7qdx5P+IoQuJMsMhIvsbICFD8SiwStqsEEjL8QxHE5StIKMjN1L6TQp7jkq/5GFfdBo+G29LXQ
 KFMF0NV6
 MGJb0MHHl9rwAYLvxQqyqQx3g1/4jhsUw8np4UJ1/D2P7Mt3rzQMIcFwMAxVyOpi9mHdEob12LsOYgkb7msqlXDvlJjK2dlg93Wm8KXgFgFkgRzJ4o85x+QaD2H273qk1VJNVFFC26L48Qq3mMggkAtLR9YYtPgUGJFqaTxEfAlJTq3WRrIw/FHwg13gio1RbGATcldWcEKF2XDPvub9hnl569hWT3EXT+/YZ0zp+NdjWlBAoH9vxJlVQAtiyoLGbqEYGrf7YmLVKKnommIGz64CEJed2QP1abUkxyuPTsx9eutnmy2W8uLcnRxuOX+MRnQlfHYS7PsdrNyoVwKo+gdqJmDGY9oufSRYbNkPur3bdAt0gtL4NGedUqTQ0ZXYkah59ToSAjS7Cur3WOTZizyyd/17vJcJ94ojo36IdE6EGp8ALtaYXB2808/x5Gb7PwJYNKuavZTOpC5NWC6+MRpxvuXRwrDsMRhxKVZ1GOvx7mE5g2y/vs9YlyUOx5KhoctaQduqtFkqmhn7ebSfuLnc9gk+I5h0egaWUvNkCGwx/zMRT5Df6SCir6mTNZdaUR4ujfFd16qtentHDfQLbCK3+w99eIh32eknyRDVuhxTwRMsE9ZBjG5RJFemOa+daMXfTP4RdmcBipHMAl0zaTTZtFaKPSPM66z5CxkDvBO2fXYdNQJmwXAMHUBtaaQP8d7DxTsnyzdLhghi7wMbppw1mP7YImJeQup6dOujMw8EkVNXGxtkWWwZ6WOtVJOLZiGCvOuBUdwTv50vr7kn3cwKEerBjxzVvAhHsCD7HjDOZVbMxbflMlfDmp7zuW7pPUOVa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
> 
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
> 
>     shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
>     addr = shmat(id, NULL, 0)
>     remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                             i_size = 8M
>     shmat(id, NULL, 0)                      maps 8M
> 
> Later calls to shmat() will map the bigger size.
> 
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
> 
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
> segment. remap_file_pages() beyond the segment still succeeds, like for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
> 
> This has low urgency, and likely nobody ever ran into this in practice.
> Let's not CC stable.
> 
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

