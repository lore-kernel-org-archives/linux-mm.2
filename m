Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DCDD606A327
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Ahx3Om93
Received: by kanga.kvack.org (Postfix)
	id 94BEB6B05B4; Thu, 17 Dec 2026 00:47:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FC296B05B5; Thu, 17 Dec 2026 00:47:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EBB86B05B6; Thu, 17 Dec 2026 00:47:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5A2B06B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:47:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1D9E61A01FF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:10 +0000 (UTC)
X-FDA: 85552391820.09.1F760E6
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	by imf19.hostedemail.com (Postfix) with ESMTP id 407A71A000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:08 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Ahx3Om93;
	spf=pass (imf19.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.169 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486428;
	b=TF5YPRII6hzH+P2+bl0UAd39EC98Oxn9SyTRhQ5sMcuXNsH0mcOO108kjJRj7mSqp33KTp
	yqusycrKyOJSu9zccNuvjSEVi7hYhkzLsOv34B2+z2ylk1IcPHj9feB7hKgYjzaH6zQd7O
	av/GDjpyZK94c7S+0Hw6xbcwc3w7668=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486428;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
	b=wKtqNqr58Mm08wyjmjUmOyjhhOxN2BXIKyhkTTg6c/JLOS+AmNOvMumcHq31vwrDrNUPsx
	0PD3ANg9VZmHUmqjF8MOThaIAAfYoYPv50rpbZltUysqEwzwYxm84clLgC/AK8bNCoCzw4
	OVffjeeZAbXlkPDkyHe5Oq7sI1tywcY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Ahx3Om93;
	spf=pass (imf19.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.169 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94a08e4f95eso41270385a.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486427; x=1798091227; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=Ahx3Om93RZ+a6sTp06+j2px9DP18+7ZDoZXdxSdYVh6PNJtkdw58Bt56MNig7pYkgK
         QNtaWf4FV4qnv3uyqJu7LN20wNqH52GpmIMBV+IJhUKJE15EE32xCyX42RnGzNIvCRxn
         8U97bNI7kY20cV8qYCp+8io6fUN7eHZaH8XSGe9RVpWkuF3zUEfJuQ2W5jSUeRk8ok7S
         qkoobh67sU80XKbeFIzcH6cjXGdtzd3O8sbgM6uDq/9jioPXFmgWpjvXXo6fKpMHXREU
         6JyJA8OTNBUsmyN2ozeeede08zeaUhMb55Gs38v6w5PFv8GRqhDG5rmWgu1FJgwI87vX
         x06g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486427; x=1798091227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=EcZYtR/QZYW4AXgBoHpwlFQPObE4ng0kgaAkumbPQc2JTEYZrlsguoQjB93iEaqROk
         C8QBG99jN4kYtLoPlD0tnPoVqaXv0BlzCQ+hBBj6SFVn7NPjFnwxjckUsjfEa3DDU/oc
         BL7OUO+eWGX0/K9pwr7mbP02e0TgrtAJqsfDQbpss1qLy8CBReWS+H8jgbJQ6C2+4gpP
         ME0Ig3cG5IInLbEL6v1wIchDQDQ2U983uFqQ1b1sDwfgmc758vnn6HHyJQMlA5q/9xMH
         l13inXQCjHmQ0GKEIMCoKQiDpL2SnB7EeB59kDL+EKpxlUr6NvUiRRpFHZvpysj3M8yB
         zJtw==
X-Forwarded-Encrypted: i=1; AL+hErGD4ARGqR2fAxJA9Ro2uY+cNLKemwoSmgMBNgJTNlv6hoqsakzjIgx5dqBbEcTCKEdqOEhvGUxUqQ==@kvack.org
X-Gm-Message-State: AB4q+uHZT8cPoze4/vpNQKie95WM6ytR+a2M7gcsJ/APHati3zkfo6HQ
	FcodxyjQW2dFLtkaJ6BE+2d06HrpaMNKdfY8HddG6vvAQWlOh9yqNOEvOIBuAsUJjNU=
X-Gm-Gg: AZFdTZfk50MpdOT9j+aj95aWguX74PVf4N34S9/FcnRW01XCVlPcQCua22ntBSvhaJN
	gvC/GZQg9AIM0SyVDol7NYNQ3PTPQC0zD6mUJmcUyiIHpOEXNTlfCShxmKqf3VEUCzjHF/x7a53
	SCPSyWkz1Wwy4DnWIxYR4/l+j669wXtq8unrEcerO9Lc/qV+sZ9mocIn3vNzcZUk8QEHmyvx0xy
	qVKF2uI+QvZxXaPIkt/koSCz9+z8eq94xutLaorUK+nclI2IeVJoV+rymGu2UCg5WH2PJQzg666
	tA1j8MOxevwXgvZI2BH/yp4nym6tEbWEcuZZgVAF3m9mYNgW128vZ7Y3WVf0YzkwKZ3bGW96epH
	7eOcdTgB1x7nkzfq1NeNahq9LEEc6Q0cCntTeWJDeHSWZZFI1hxoFPPsv6tgqRo1wDvjIm1XeaG
	ANEwJvDBxefanU8Elu7q4HUdZYWCtQu96KIqUqAA69Ia4It7l8Sze34TtxEvvIqpqrKdBoexIAZ
	jY6uy0wE+4zOZplq2uVoSPYvj40srEKo+OI03P4bQkld3B/q3BVHrWEaktfPuQzgDageu4GXBwA
	xR6SEELaz7YMM6Ok8DrUb0V1v3HeQUXgqftP9IRaY7Jw211sPSPyybrwqbqmfkwMs0Nwq82HStz
	dPm7M46q5Rk3IKKn/jd+/4zaBcLI33Ji08WX4mnHISqewlyai
X-Received: by 2002:a05:620a:4544:b0:949:75de:b22b with SMTP id af79cd13be357-94f0f3280bfmr118339285a.2.1797486427284;
        Wed, 16 Dec 2026 21:47:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm343984685a.10.2026.12.16.21.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:47:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <179748524767.2329398.3161392343075495502.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
 <179748524767.2329398.3161392343075495502.b4-reply@b4>
Date: Thu, 17 Dec 2026 00:47:05 -0500
Message-Id: <179748642568.2329398.9929616419284630670.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 407A71A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: amdou1wh1zgsisxmauk3u1nyf1jkfnf1
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797486428-52504
X-HE-Meta: U2FsdGVkX1/EDIZw5m3uWFsc5jJGY7MfmEgiHffs2LGgUKSMQjT5iYmzwpaZbHOGOayHuGdzeeSLYmqa23rb3wYDu57xyyQVm/K8Ory469DnEQrWIv+58TaRHOYECMPiaguc9IB9zNqdQSJywD9R3Zp75JsBqStyIlfgfCAQtGLutgK5z3fOpg7crl4wSuQO2qRfUFjZnUjDXhMkHCP0HGB321M9NLrSs6dnNAIERg8b0s40JfOw2JLvTV4K5yP5EesuHsjo2Y4oe5j02JWmXYUK+yyg6f/Upn3XaOeLclVCyFgliVJSjTlbsKhWbEi8PKOiv/YcWK7oOGocW4KFW1bvS7oKOuUtl9cZ/lPCfeDJKy81w+bCLp/TMV0UwTI1GfU3lObmJMhBdlcfwgaQoVFDDmjX1JsTr8RWZYM5R84T7aT7AeM9dGGvbeKRf+0pcBuahmCVTqRq3T+67InxLfA75Bdo+6dZqZ0JZSPhSy8hGRMHoZa0XxGqI04bO78LTKWFyq178K3kpYTHtEUDjka59/Blq0+JSLInCA0Ed9nY4MfarBKPCipPYs9QNdgSiIcNyNX8P2UYuotBG54vJElKy6yPHB/JtPVBbOpg8o8mixdw7dqd50jTIS8QyqyoQB5GskasEKUODZlc3842jtrLrE3YB3Xg5qKNnOHeocHj+rF1Wf0Je8EfNrGUmtHTy2O+rCseCd+UiNBCs4ujLJ3DJAMrY38nMKFdyaE1la1dXoRfXd6psou1zuAAf7gWSx4R5XFEpioyA6vxzMy3y62zCBpKNpAnU4zffPl87axV/W/R3phncYQ8gQ4UAWRgNt/KdlngDp7/O+HqX5cNP2AdUSfopkX2oygQzCbFk8ZECEkXcrA6L4+pTcv4G64gJvmbP2OFFRzH1EuQGeo/8fv4FshlwSx796MjV2G+Lg96aTfNAVlNQWGku9yuFN81UBrNxnoBvcbEbdJdxys
 qHh+dcYH
 TRHRmsrcBrDc1GBvcQXcf+/Ix85bUiUcYxzdU9TFAXVHY2+k56HFN0nUvdy/YqrQqLq6DipEdsDXvHZUKXFbYG1iul3B2iSeh8VWQku/upJRv9fW+R7gTpjnwAwDElynu4QV3URePPByZ+4I3Wq+NSGYuU0vZXNlUvhtzcsfq4zhPYsm+PkzgH85NzytOPqHFS/zx8G1eDTHkNgJzg3ScYY7TDou1s9LOe6vOFDJywTU+3UgiyS9a4zP8f09nye1iEgT8ph+G+dOnBgb+xyoznJF1GWmheBbEHSRb0O5FRqUv6OYxJONNMSvr6LFcP19IAtvIoCENGnw3qHMVEYQhRkDadmLHYsNGcV9635S4+UIAJaU4ixon3M90lrEKM2sP0OPeLRw3fin92RdNxRSz/8OKHVpcXe0h/7+eWZ4/757rdKjU0P8CKGNZmH+ehObsp4YqIietUQi8N5fupssDns1W4B488sAzbXHJqpwn3f8x2R/E2P7w8TTi5nDq1cBlI1Zd0eF0zwqNScP1Lm1Vnqqa4SlnYAGgBMJ1K6a0hfDz1GQO6kuwypVW22c+qTN1/0HQesVyWaxwwl4p4kY3KoIBuVUe4bH7PCTP+JzJnnC6C4+7AQSV3hUJbHv2fn71x+y43wfX8mhyF8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 00:27 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> 
> bit of cleanup below, but 
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
>

after another attempt - reproduced and validated as well

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

