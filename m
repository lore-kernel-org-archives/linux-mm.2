Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B9C8606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 01:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AMlDFQHE
Received: by kanga.kvack.org (Postfix)
	id 047BF6B00EF; Thu, 24 Dec 2026 20:38:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3B0F6B05B0; Thu, 24 Dec 2026 20:38:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2A1C6B05B2; Thu, 24 Dec 2026 20:38:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BB2006B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:38:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 99CADA0CFB
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 01:38:28 +0000 (UTC)
X-FDA: 85580795496.19.8EADDF1
Received: from out-99.mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	by imf10.hostedemail.com (Postfix) with ESMTP id 76CEFC0004
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 01:38:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AMlDFQHE;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.99 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798162706;
	b=0xJ/RMibCUo9uNsqc9Al9I2qEMb6RwNV12WbRGJaIYHjXsG5CpdI8CAw0H/3xqR4/dEKGK
	gngo+flfQD1hMRtE3poBwxGAYc+h5sCJimplb6O1wphzt8NBqHBsCcbHgeLve51x1dMM80
	SmppoOx9LJ5Bi15Opwb0vbgRAN4nnkc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798162706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2E03mCGARyAE8akHbyePNDJNgHP8eko74kzWEYU81HE=;
	b=C2GIh6o0c32tDuj49C3MIa8UujARYOL30LbsLZpuJ9OP3CFJ799qSVjCVwVZvyisbaswuc
	Od/xqOaRCDzRKRut7p66QSM0DcnKmInNEKbN0JGxrQsnKjRjQ3JrVouMwM1lc6r/hEbfHO
	Cdom/URa1tdK2kqi6abhiRhbY/sU2xg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AMlDFQHE;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.99 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RejZtLP49lDE5Y+TU0PTuj3bIcgT6ql/KKfA0lQ1lEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798162704; v=1; x=1798767504;
 b=AMlDFQHEE9r2GPSVOIQ4XAIwwcHH2Mrdj7xovsw1Q7DdCvQyZARSzc40eZIfGVtTIzHc75df
 yGjE927eJENl/P5c5eeLmT1R6qPE/b2Z0YYT57jZiRYmAzu/csN1qkWPLp8aC3z/6TsfPrppW2Z
 1rtdZ3XoylYzkNv207pps4tg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f9629d2d1ea5b22b;
	Fri, 25 Dec 2026 01:38:24 +0000
X-Mizu-Trace-ID: f9629d2d1ea5b22b
X-Migadu-Flow: FLOW_OUT
Message-ID: <b71160f2-a346-43da-a600-107baa1a3fe1@linux.dev>
Date: Fri, 25 Dec 2026 09:38:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song
 <baohua@kernel.org>, Kairui Song <kasong@tencent.com>,
 Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
 <20261224031109.572022-1-liuxiang.277@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261224031109.572022-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: zwfnym31xqdk94deh976xsq8j7ie5pn6
X-Rspamd-Queue-Id: 76CEFC0004
X-HE-Tag: 1798162706-110071
X-HE-Meta: U2FsdGVkX19tJwCOCkbABaZRY5Uu9cUD/tpuDQP4soilaHGuP6mPb1JDEr2ikkSdOGZGaPYV/gyuZBQqWzodDWJxbLn6Dwct7Qur38qAhEWqMDk6UfW/iBsu0hcMYINf8b3kjG5vuRSBKL9VK8R+l4TQTpCeghB1gjY2GQ5ULwTSFObm1gYtSinOXbJIsVBQhI1+bKWK5w/iieh16kBLn/qMdbI2R2H9u4EYHZugjHuAMvEFXQPqg/p0ntLmew687Mr4BMY8RPo4BOV9Tc/OXpMUwR8+AGxPzNnV1BijpRsuC61IjZ1XGLMOM1J3l5EV/wDLxWDuu2zyY6fdmDNOw3Gttuo+PqbtERNiqzf6vLSOWJ+FV1XH6AY4zYUTk2WNDrwx+uWhQSsXxdBB/LazanfPVClTTDmTCNXx+GuhbDeJQmHGFclbzyjC6Y8xvJ8ZuFdpzGWC/cVNrn4leMXN7vXjpzlprunBq5BXIp6VJu4Wx3TY51gbshZ6BMgfDh0TCHQKGzZax8nbIrv3v7zod+tAKoFJJIt76psmDroh3Twk7fL3xH/Og76z/BUILgZV/EIuBcQ/4tcSw0zvVILCXgwl2OLoXi9+3AUliBbgCQsRLnqX3O6HjJxLajypRTq3xiiZUbDPWWNR6Q6NfNy5QLLs439Hb/+hLRe9/mDO+SXi17XySwxcIKJPSyXBkykayM+B3Yl2zVXUG90M5r0t1ivCqtJl7QH5Ftg/rpQM3/woGCYzUobm1ydTncyL2vUHP+ZeOO1gsHv17b4wiKXIj5lUzmixyc692UkUEOeenwlbBM3kk2XSaOv9RqneFO+iB+l2XXV3i7wTgpAfb4Dm2U8SO/IFXJuWvD9Ms1WWl6cWf2I+fkl1ATCEX7QLAy5/yDQkYpexiFPBUbWrtNmOeRGxdTHSMwLPxql0tX/up3ttahSRNQRIhJMBh3GIjrtcgxc7YzJMtTBbKNas+11
 7txKT0xD
 t/bhI93KlFhviUoOSjPfQTC5CYhyAJJ1r9i0urV5uPUISTV/HtGsn4ioSXM2blAwR1XvLT5dlUF7AFzUe15ZZhRUA5AI+mLwpuqRkIoncYZEwFzyJYULuEjECpHOApWY5ilWziBLigmPuE+fRZenflhgM+fSYiZt5cKcasIY3ZCWkzEo3IyoUbHQfi8xNZe3aoqux2vjBOrkO2WR6YhOn6oSre7pcUILHPwdKfbBLm/fgtdSqPbaJSGS9md2ajScrLPHD5PKgm4h2W4UYvJdQqofJi7K5r+pW/eC6tDmzkx3AHukiSBevABlxC6WFYd8ag0W+Nj8nZ/f1pRNxd7U2N0EL4KlU4amw0aZW+h45cc2N0zSzNiauFxjMXIEwVOkolJDWxnwJhHG+HKuKQ6S1C6UxqP9OI7b42iQfrQIyZa42BVuADk/fW8Fo+tFuIb0FoSbVKRmP6FD5jNj+dnpl3Nqh0WVzquzS0AWG6wHigr/cUqK3mjw2EFcSWRnhNYCSH0EL7QqimSD1HWBAVnAvSBLVTxT2wgD7EjA/Q33isSBBtvF+LIvYoZWAlr9NoZ4P3naEK6p9agCgt5A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/24/2026 11:11 AM, Xiang Liu wrote:
> Hi Ridong,
> 
> Thanks for the review and the Reviewed-by!
> 
> Agreed -- folding the kswapd protection calculation and min_ttl OOM
> check into lru_gen_shrink_node() and removing lru_gen_age_node() makes
> a lot of sense as a follow-up cleanup.  Placing it right after the
> !sc->may_writepage || !sc->may_unmap check (before blk_start_plug() and
> set_initial_priority()) would also avoid calling out_of_memory() under
> an active plug, while still covering the mem_cgroup_disabled() path.
> 
> I'm happy to send that cleanup patch once this series lands, unless you
> already plan to take it.
> 
> Thanks,
> Xiang

Thanks for following up. I haven't done this cleanup and don't plan to take it 
on, so please feel free to send the patch yourself, I'd be happy to review it.

-- 
Best regards
Ridong


