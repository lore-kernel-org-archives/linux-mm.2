Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20785606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rEUWPW/V
Received: by kanga.kvack.org (Postfix)
	id 095096B05B3; Mon, 14 Dec 2026 21:36:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06E0A6B05B5; Mon, 14 Dec 2026 21:36:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF1266B05B6; Mon, 14 Dec 2026 21:36:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C6F176B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:36:45 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7F1181603C2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:36:44 +0000 (UTC)
X-FDA: 85544654328.20.2CE0070
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	by imf01.hostedemail.com (Postfix) with ESMTP id DDCEF4000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:36:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="rEUWPW/V";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf01.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797302202;
	b=TagVr5y44Yy9rAj8HvRX+ArEzhnUOIZRblbE4qzu2fRf6wvjB/yeNxQEhkYJELUdZL48BP
	PCw0n4zKm6lUBi3UQZtz6o3oB+0QBX6ieX0LyYjaMb/1BkT2WIyIuoOv/BLBtZnvLEfW71
	8z07ocn1SzjKkmw8xkg/ib6kUZduR7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797302202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lRfxu0D8sGu34Us5twKQh4kXPVMiQMbgdqTxzBIqkFU=;
	b=yRGMM5OqeAuOIxDW80mg7CJ+RTwZnrkvXr2a8P23EPa7IBwfcztVPV1FAW8p/5jS7CVLgp
	2QEjrtbOKOtsemBWDiHHZPOia7bm8YowG3ZgSWK9bfZ9d3qxNsbxPQL9uvCUrTaDDeHPmK
	7QIKO4NKpMW0+KlosdqCIIzJA7gsT2w=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="rEUWPW/V";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf01.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797302195; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=lRfxu0D8sGu34Us5twKQh4kXPVMiQMbgdqTxzBIqkFU=;
	b=rEUWPW/V7B0Ze4ydX3LL1O2/fBybXw/w8lsCCjJTfJ2xnGCjhH8/OApg8hDMbdIKMm9/8xLiTBSzyCg9TQ7lUAk/sBU0fWk5kyTV45tdpNo7sGoSh8O+SFyKwujxQgNS6AosuQxgnJQ49kYumgdh+diB3IKktGikCTeevlpcLPs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XHMVQOt_1797302190;
Received: from 30.74.144.150(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHMVQOt_1797302190 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:36:32 +0800
Message-ID: <21030850-9cf1-492e-b8a7-6bf84ae463f2@linux.alibaba.com>
Date: Tue, 15 Dec 2026 10:36:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baoquan.he@linux.dev, hannes@cmpxchg.org,
 kaleshsingh@google.com, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, stable@vger.kernel.org, weixugc@google.com,
 yuanchu@google.com, yuzhao@google.com, Kairui Song <ryncsn@gmail.com>
References: <20261214200839.47372-1-baohua@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 48m8atcxzdjyhh3e4cpsxnqm86c7486m
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DDCEF4000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797302198-97501
X-HE-Meta: U2FsdGVkX1+MuuKnwJ0nl58hWA8BSp4wJxr/PhGN4E8Xb/6zvaXTHxRcZV6eRtcusygn4ImGTGm4slRtmXmjgvu9mWrG4r7Cocc86q8s7yv1ivQfpq03fdVIVzjbDRepfWh9Y0Dvql6TPaQLpJWgb/+2srwAhAplJsQQ6fLk8QX5spEsLVxN5TO1P15/JPToWmkD979gjpmkDlTWKprgCqSKlpJithB5SSV/xDbDAthI/hHzgKHtlVs1M5ODs+1GnRewkoEa/cFdwxCq8ECIi1CMDu+kUdueBcPl8Le/1R3k19hI+WglYhM6ZmlADdcADY2w2hc2xO+aSSMskFRcsfLrX2x2vprKQwWMynF9DBSxYULXwPg8yKxpFp17xN6FfL1kvYuZoKDpml/fQtlcxQrd/6uSnn3DjuI85awLWR9f/5uC/jxVvjAYCZV2M6R1yEdlKa0HVRX5YaknVFVwwa7Lfdq2crqUFw04XOwVshso20dYGqDl7t6JEXQWFHbeIQHF4ZmuCY8pi7TwmknCAsiHkAr2fVa4sB+DtICC0gF5j+FVsbjC4je8i3WECkRA21Jr9OvQ2KlglJZtWbxzmmf3KFiuoVOQPEfb+eUoouNYdzEBXrc00N/ZF2dEXt/1EccVZhSDkbIDM9CJYAedSfFnC9SJ2yklXO7c8ijDwwhxGtcNGo5BpPNMRAmHENSzuBmq05b3PQwy4TindSSLGsXZhc7WJ2A0OtwLd6OhUKRlTS722IAhIgk407+mMUddxhGNH6k7fCV68x4CrW68nqXi4mjgJnup4eSNgjrUgrAPo6oRD4lScZu07Zq0UydL2rx8wNCqUGnWNGCaIXFYc8s/wbQHUHoiTEz07XRK1hn3RLUN790zhC7Z/xgtngRIvZ4sDSIwCkItHmGssiVCVXIyphuohbR/NVykSwUSuX9C6tSDfBoDJkXBMenR8kwvNVfWF7k6g1FYG3jGbjn
 q/Bg7KHS
 X5LK/5sS7EltFUi9j+Wb+NByaRAGgLj7b0qzf/t7u+EmyhdVtsoXP7wq/ov63wGQghKz8sexXwV+0pQljXJsCzDWwMEOhL9d/4Dpyr6gJ2+kGvPxwOquf0RvoK1/y77JMLKWur0p6lZRd9eZ69mAvx2y/uHPaosyZCkx/XC5RMfoTpsRPXlcBSbblbJME8FIrzW3fHha7UsJ9SUvzQYAp/hOGuKb2cstxfmDqYRvhPG/yRV6lH9ik3yzLO9XHCmCfZu618mNn0QFT3UcU1RihI0Xfn5OZJq42qRMuBrut85V+djawYC7ObfvAwvdztT+OdyKSAINE8O1Mi/bHTUq269+pTPUkQGFE2wwxuW/TFWE4hWD3byx7GeKQsNmdCgi1leqDWe4U+Z7vRl+wdGJrtQjHeWoAaZlj20gqRpNFEnQ7kCrzzRA/oCC40no6gkCbAJG+hPtdCEJelgAPJXeTDcAMApe8YEu2qb4SApda4vz/Ru0236g0rmbGYPT+F88a4jhP3/EBuks12tVX9pm6M1GbnVfi8Vge0n6etdGUsRb75iA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 4:08 AM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
> 
>      walker 1                          walker 2
>      ========                          ========
>      iterate_mm_list()
>        spin_lock(&mm_list->lock)
>        first = true
>        spin_unlock(&mm_list->lock)
>        reset_bloom_filter()
>          filters[gen] == NULL
>                                        iterate_mm_list()
>                                          first = true
>                                          reset_bloom_filter()
>                                            filters[gen] == NULL
>                                            filters[gen] = bitmap_zalloc()
>          filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>   fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>   The patch was originally proposed by Chris and passed on to
>   Kairui and Barry by David.
> 
>   v1 -> v2:
>   - Use cmpxchg() and bitmap_free() instead of moving
>     reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>     This avoids a potential lock ordering inversion on PREEMPT_RT.

Thanks. I did consider possible deadlock issues, but clearly I missed 
the RT one. Good to know.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

