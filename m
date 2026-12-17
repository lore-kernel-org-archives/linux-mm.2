Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19EE9606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6Or6fxe
Received: by kanga.kvack.org (Postfix)
	id 0E5B46B05B2; Thu, 17 Dec 2026 05:56:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BD8C6B05C7; Thu, 17 Dec 2026 05:56:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F14366B05C8; Thu, 17 Dec 2026 05:56:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BA6E16B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:56:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A1BA5A0249
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:56:31 +0000 (UTC)
X-FDA: 85553171382.11.D33DBE1
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	by imf03.hostedemail.com (Postfix) with ESMTP id C6E1020015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:56:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n6Or6fxe;
	spf=pass (imf03.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504989;
	b=aUhxvx0lm92Ly8JbFZJLeKCuHsXPcejBovBwcF7ZGDaytA7m3slAnANnyW/GhAf8/daXT3
	sEqVATKJ2CFJXqYOIJRXVp6fAqjn/IBMlXKYhpJp6QOgGVGgDtZz6wi36mYjqZPoVzNsYG
	FrHUuHeP8+l7ucER4KsDmRrNl/Q+33U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
	b=Ki6Jd/0gOiEblF2JJTt8W0SHj/ej5dnejp7vZrnzkVLv1DqpxtCW31GNKKMSbTZ5OB/ckp
	cPQqLQfIz4SEs4tw6Z3SQa8r/5aQ2jbD2p/52Szq23dmjocoXJLOPgvtAz/23U1CelxI31
	5znK2RsDErtXWsBmlOfGudwsiQIMOw4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n6Or6fxe;
	spf=pass (imf03.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d2f3d65dso4922616d6.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504989; x=1798109789; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
        b=n6Or6fxePB2UaDweFKsGpHERKNugh5FsoU8nFcwKlycz8fbbBM+VmGxE37nPoLqsZT
         WO9wVeZW0GtR10zSpcSb1MAxi7NVkjVElarnCVe12vh9Wp1CtHQwozzKEsVsYKvwmhqd
         lBNGxDW4d8N4zEnk2QqtgWvsT1KZRhosqyIw7e1gxhwYfE8s0I+cb/FP69iVAycI5PTH
         fRJPwfIOIdEKSkGbQbrCBbIkx2/11AftpyXDWZ8r4HG4NDHEoYhunYz38rz8C9iu4Q85
         RgCK8zlQTtzKhLEL9/80eNVOG5nlJGD5ZgTFrkHiOakjz66FVOdY7fahKO97ZCMdffbr
         BgQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504989; x=1798109789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JOr944NQVHA1jQIS3V9AeLGU4XUdEd1o2132CQUge8=;
        b=DDHg2s9wAmO6a/qVEcalYwphGR7Rosia3C8LJEdS9XhlMKFTfk1SZUiPTYvXY5NVd3
         QSlwFR7XRs3Rp70gsDvrrOmueMEv0DUss/8oJ55DU5I/JqJ1guCIxw8NvuAO6CKRrJE8
         PQbigzbXK3HVaqZNmUtG9xl0tKjEQHH/O3O0IzQ0VAGpiTKriJFqC0aI4roaDDA5cakX
         E7oCtPOK6crLujRA2Vrmfv5Oto7QAihHLHfqfZZ7brfpVSomkcxpdGjPVmjdt/p1dUhv
         6YmJJ/lccAWvdDElp9VsbqE+rB+lFBkv3LJCsCmenMScsc6rOGH1icJPGBhMseU0bUmp
         MGKQ==
X-Forwarded-Encrypted: i=1; AL+hErH/2Lp8Zb9GJswlYuxDNFh3pJjUUGN58RH96DXoGoYcap+gj2qDQAaPvsKrkRmTz1hDn+6qGygCSA==@kvack.org
X-Gm-Message-State: AB4q+uGHy0H7zbtA50F39fW4T0K0F/w/fGDWKASrxzKJ/1tQPW9cpzb3
	aIP1eOMuGrg8ShE+RaG9zoytvRQIbRuSkmENc2CsxyjtjZpgoaHXYWI5
X-Gm-Gg: AZFdTZdmTU9xNlyo8Vn+xxUpsVBaGfrAL2zHkbXZ3Lqls0IKH2lx08ddFs7752YMxoT
	o43GvAeWE0V7Nb1UgH04mFgmTQrUCMSt2pXaQjsky+vwdtHwb1InnvR1DRrNB08uK0lRwYpzPBu
	SPlvr2lHDxEifu2N/y69UEJWyZyptSdBlOSRjv8CXN+E8ehDc5V6mA2DhgK+2ourS0q2bi+wYQg
	2Uz9pRcvdfDUS0r8/YAWuM/7xWHogEtMaBmabW0GkQmpnIkmesoEHYO/Iqky+tT0aT+QFvJKngQ
	lNJDvQLrFLobjO7sgl52Zsb3zU66IdJ2QA4vSbLAbREKPuZuE2Kzf7tIG+ULBIssQuhFiIXvf7I
	ewLV8DBXG/R8aPcEYykjV2ke+qrcO0l4ykiiwHhHf2ZQe83h1TDEqHQ7Zr+mzkUgpCVVg8A5KKv
	D7lsSxaZwyqDTGja6gieXUmss2kjiSLED4dS7MeNt3iU9xZj4AnT6Z0PiK/vkBzJIaCCuIF5NoU
	AK788UUxU2Abv4xC/oKMWjRBFIFacudk4uSW8bzPhTSUdmpSborP8Dr79/Huxpql0kZDi6yIXf4
	lbl6joRWeMVl5cCpPwcHznUff2UA2ZnUnkpBmSMQGSxxfpZc1QthUpUJRHsOTHFhNP/xoBSHVHG
	HYWX3Z0OS0mbIOsEf2GiVVJCQdbk=
X-Received: by 2002:a05:6214:1c45:b0:921:7897:493f with SMTP id 6a1803df08f44-92453347810mr27021186d6.20.1797504988812;
        Thu, 17 Dec 2026 02:56:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm41777566d6.15.2026.12.17.02.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:28 -0800 (PST)
Date: Thu, 17 Dec 2026 02:56:27 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
Message-ID: <20261217105606.500509-7-joshua.hahnjy@gmail.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C6E1020015
X-Rspam-User:
X-Stat-Signature: 6p9rn1urndgz4pqkgiob1uh4b7muyp64
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797504989-566734
X-HE-Meta: U2FsdGVkX1+xKT/pQ7elrGlDKf9gnlpFm2gdEYKSQ1VY7QMDDZNTDUUX4dg8nDGuC5oWElxLE7e+C1++5veTkiMmcO9odM/yuiBPhAdVml2RqucKOXpH20D4Jzdft1qTYaQQc4RFHGRggcdS6VjDPbZ/nxhS+rF8IlCjPMvAAF9vgCbcopZ/nD06m7DrHl/BIsfjherCQFTNroK4YGDP3b989zDWMZ2grxu7nG+LaDgokA6wgJqgIR22kjYBRzb4XIA0M0U32jDsKKCeHUroBklcXONUNs/Ha/8YxZgncBWWm9uLnuKWzeN3n6F00ggVR+m8MIUlzGt7nja3BbG9Y6BGSbLjlPp10JSHwfiLp8HtcJkFINb5BmorvnGCJeN8ybxGUihrgdE2EdGGzCPadzyk3Sra+v18ZmsPtuPfhaS9KSmZ5iqEHctI/5W7sxRSeomo51DrUzfKviQ3ouFr4Ffc3ldliTRkXzLuNxyBAkzt343iiaVauV942ROltmz2H0VgHwKCGROqpv+kkGQu4cWZdOGVE2pS/yE/PO0NYYRDIJ9cbBgaFZYYxmE8FEyPO8TLewMaSGgbKLUiFYxZKt5NLw6SY3HNVQNJNAGL3PHAagmhIRhtoPf9WwxfrxaykBG03V+LfJxuOGly0ycQkNjL199+a5PdlXRTCdwTSmEYQcX24wReyGVkVH14GZ+l6eyYzOwv0IPmfozwP/LUf6L5zjmKMTqcazPl3SMawjWSjDRilIJwJQD6EbqQUAmYfJ9+qEQ7RllXZBgjOTg4vtHV9J+P3xnxyhEHXl6eYrrQiCuyDPPnqdeI09RmegzkYnFKkeU4hSvnbHQnUcjD0ioo0fPUhDyJQTnUbxgDxT6CUbT89ypLE60/k+FRIrLFS0h1kkdzYLrj/o3SbTyCRU/wgycUJJ5bxWc25Gvwg0GjHcda2a4w6Gg3r4fnAfwfFqRx7nJcDErZ+ONxNyZ
 uQFHOF7S
 piShtaMNjsWkhPeGWyntM+/Qnk0nnHLN8uHANsT6br/F1BRfKmLxhMsF7zoic2u55NF0XqN1hY3WzF2vcYAKQwPaeY1uuhmTNf8UdcpmxY2J8t9EIu4bab80N6sIvIjRbTv91pMUfAZQ3m+gDvGljrneMewyP4syGd62fBbIPJeJv91l/smgT+aUASltWbl+U0o9NbykKl3Bqi/QePbhymgjZuJSXQvz2hgI9fkBU8ln+2G7Aum8C8xY7DISzAZwnM//unbgOGNVTcp9sGZosqUmzG5MqVxdsh1pMXtdimIQc708qVZFN1hHxbw0tK9Ggo6sg2E3BQBOXngrqN9DS+np8PuMjb/l4fBAC0U7eYTohdb/Su9b5rnoADiYPfbBu4t0jKwG/8ygWz9nMjQgw1GuRs2H211qfW8B4nRqxyr9xfJ/OuAC4UyonLXn5qgtO+pq6UXAtsFV0E6VHTG+0wAdFDivDrQFN9fu/6IQq2J0MLLl/pUdQay2hP1hSJ44K7Z3yxS0qaKkoY5ljINGFsdaw8e1gSQUGeI/jRxlpN70Kw7nILURgU3eHUaJj5tVmLuCp209VyxmU0fl4xj6GaL3SbaczGY95VP76aE3/JJ5h4xRspHZ1uKtCMoAL6ZBAUZ41h+u/xt+Q9TPSWW7aswfgO1IMZTZsWsfg2mpfvXHwiP/+jMlFSTOeJ1S9zWXq1D0+MHTYI+Uzqxi3n0g4ySA2qnczIzbF+jmgOqRmeLqtcyvl1u9u9zHdyQATpit6VPyZfIUdpTFP8ukqM1P4YktxFXlI0c2I4RxoRYZVXKz//PrmsD/7c7wdTif5aZSV84or7DFhzBk04ri+k6ybkzlE1onWRrfUnLsXb1VMg8No6zTb5Hy3PaKXUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:26PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
> for read using mmap_read_trylock(). With a writer waiting for the
> mmap_lock, mmap_read_trylock() fails.
> 
> However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
> for write using mmap_write_lock(), so killing the OOM victim does not
> stop such a wait. Consequently, if an OOM victim waits there while
> another thread holds the mmap_lock for read, the OOM reaper fails to
> grab the mmap_lock, and eventually gives up without reaping the mm.
> 
> Let's fix it by using mmap_write_lock_killable() instead, like most other
> syscalls already do.
> 
> This has low urgency, as it requires an OOM victim waiting in these
> syscalls while another thread holds the mmap_lock for read. No need to
> CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks good to me, thanks!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 8d1f9cec580bc..cce6875c06531 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1591,10 +1591,12 @@ static long do_mbind(unsigned long start, unsigned long len,
>  	{
>  		NODEMASK_SCRATCH(scratch);
>  		if (scratch) {
> -			mmap_write_lock(mm);
> -			err = mpol_set_nodemask(new, nmask, scratch);
> -			if (err)
> -				mmap_write_unlock(mm);
> +			err = mmap_write_lock_killable(mm);
> +			if (!err) {
> +				err = mpol_set_nodemask(new, nmask, scratch);
> +				if (err)
> +					mmap_write_unlock(mm);
> +			}
>  		} else
>  			err = -ENOMEM;
>  		NODEMASK_SCRATCH_FREE(scratch);
> @@ -1860,7 +1862,8 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
>  		return -EINVAL;
>  	if (end == start)
>  		return 0;
> -	mmap_write_lock(mm);
> +	if (mmap_write_lock_killable(mm))
> +		return -EINTR;
>  	vma_iter_init(&vmi, mm, start);
>  	prev = vma_prev(&vmi);
>  	for_each_vma_range(vmi, vma, end) {
> 
> -- 
> 2.56.1
> 

