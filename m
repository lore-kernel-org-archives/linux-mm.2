Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C4DB606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExZnyXXU
Received: by kanga.kvack.org (Postfix)
	id C02666B05B0; Mon,  7 Dec 2026 18:17:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDA816B05B1; Mon,  7 Dec 2026 18:17:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC95D6B05B2; Mon,  7 Dec 2026 18:17:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8AE1E6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:17:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1B5ADC0B47
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:17:56 +0000 (UTC)
X-FDA: 85518751752.29.A16CB16
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2A37912000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:17:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ExZnyXXU;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796685474;
	b=MTRB5gvaUzd5tUjFeF4SH044MzogZ1gLYPdszZmHz8yAHk9TSOksEeEHRuYkHIUtCBaE7F
	nSstv4k3JMS1TBWkRtjMvubo6jap3hr20PdG/lXPoqyL3Wp+60Fdd0alyXm4z47e5mFreu
	ZPbSSgLmfQkM2Lw/Gyj2gZKz/En5B6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796685474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V7T3BqjdUogHRTTeP15z7ahEvol/eOJMPzeWhEjZjpk=;
	b=Y5tZ/fAeuk9FyPbKXtIUGlyxCMyc31vwVqpFBp5tdguTmulRLc1iXLZUznvGFvvBk1mZx/
	zDUiaAVyglvfa1rAis6311UgqmopAxOtSdgpdi5RudbBH052h3YGax8X5HePRn5f6xexXw
	bJa+u/NmvQ9Y3shiHbUK5Yj4hDYfQ8U=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ExZnyXXU;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 264BD4564D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E42D1F00A13
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685473;
	bh=V7T3BqjdUogHRTTeP15z7ahEvol/eOJMPzeWhEjZjpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ExZnyXXUPNDHtcic94X5RokkioSgVwm9VgUxjC82EvWFhy9B7MXKTAJ/qhalhgkNZ
	 n7S/RMC+s7YEsDPfvU3mTmvzQqzOHqO2wRMZzQyANwa6/sKHpbktA3CBMtVo9wEK4W
	 JfpruZ06ZtlW8tba8RegXxaatC0yWZsfNXOYccJd2KNAWBbKwWAbKgFr/r+o9fg+DD
	 VpCbYGNaCFrvmESU1P7Dc/Q0kklyo9CzhLtsCpo9VAU+JjNTSabVD4ZvHjYcbzW9UD
	 voBgeVRgjuBjI9nLTLTQPU+a5/dAUtNVKeBHOLsoCzcF2bs8gLn/jsJ4D+tzMx2rHF
	 hWmw8EyJ043kA==
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91ebf4cd218so36387096d6.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 15:17:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFDTdhhVUxFcJ0YNaDm6u89f2w870vkl/mBFVZJaBRK16JUw6msBY/YR/HFzthk+UH63/ukl/C1XQ==@kvack.org
X-Gm-Message-State: AB4q+uHK2BvfykOse/T5qwkkf3ddHl9Lk0qf6u9INHTpaW8G/grdhiee
	hTqKvYFlqs6w/wGdh4DxQyfzODqadlMEfIE5qNtGkP2ockD301HM0oBFwE3eGORb/BHwVDCMFUQ
	sJykC26XSGySjMTRp0eERkh5ZMbZsrY8=
X-Received: by 2002:a05:6214:2589:b0:921:74a1:7e1e with SMTP id
 6a1803df08f44-921e24612afmr173095646d6.31.1796685472234; Mon, 07 Dec 2026
 15:17:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 07:17:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wtrYRCXZHYirDA2GxrykzZD8urZ=y2T3niRsCA8J2CiA@mail.gmail.com>
X-Gm-Features: Aa3M54q9HHMKN9qrMFStMeguAB-TWDMUHEE7wlQiTMmorNz0OXXvJRYvZcI2dPI
Message-ID: <CAGsJ_4wtrYRCXZHYirDA2GxrykzZD8urZ=y2T3niRsCA8J2CiA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 2A37912000C
X-Rspamd-Server: rspam03
X-Stat-Signature: t7o1ss3814j8i5wu7dm7zpxerxd367nm
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796685474-216330
X-HE-Meta: U2FsdGVkX18Y1P/JafbXl2QThLr9wm9bescc22ZreoicL2NDiD3DNUDEfdQWyeWc7DKVtT2g7lVx1m4YvQklpQdOsPpU0ADmMh/gd5hOK3KUfgEJ7/XD3ZcaZjHkYfrByPjbGjNXEAF2ZnfpVwTQaEYYJOL/cYxKLJnefEQfOKWaV7IoHuygXbzz8riQrIUVG4Q8HCUGhIkGW+qYzcGahSW9C1EIFSV1Z95MRlICbzn04p4Ge0KrzfhtPza4xwF43D4KZDqZNHrD3BngnPW4M/ZP3s/5ZuCGU7qkZfv0JX1RQWtwehU3JUK2VKegaUfev1yfWMFbj/R7Uyw6x3EjkcSkS27QlYENw1xkgtKtMoMgryCS8N6h7PshRYEWkcjQYzCwKwlQC2EXCM2nUusa+Kzl8/f915Zocie/Oq2FuDInfE7PAWyywfr5mTm0ka7zuyW/1xBq5k0BXazpH9TLFV9KYMa4lYUayWXyM0vJFsuVJeXdD2w2RV+2Tonq1SKRVlHL6nmHBevuqjmXgiWjJq2yb14dgBCj9uZxazgDw1Zg8zfSRjgx2tD6tInl/v2EGch008TwTmf8oA2n9ZAaj/1/3BVw8myZkTwVkfSItXxfVtHhUBXtdgzr3FgJs5WeC1I6KSBi0g0z2ZLEXp7gdZUz2IYjR++KVqfXKxJ6ySgI2K7gfyuQqNY1s+D3WhnG8GAbO8kPnasB869+XEV8ZVLEjJ1qXNKHQmkXS2BzytacCw/fhogtywfomzKKpoBBNxy/fO9JhnCdESD1YwGUJCqJM01YOZBKTF4RYudxDmqtA5S1tGR3Yw8XtjvQIrglXz9b/dAgDoWvcoF7i+pdjaBe4CNJETnROuWHJJmjsqGUh8ijAaQumCV5uWmYdjkWfyw036DzwzaAUWkbJ/wA0xs2m3ewOzvCkSydW767aUEKWnZNjGq/WYIKysFI1RIuV5mAYhCNtkfh6etdk7u
 x9mPV72z
 OiXshStozYWs4slHCOhGh+gUaXnRnv1Byiqsxm4s0ga5IhyKV+GF0KkMEc1maZ2yZhcNWhhY1i6a7twAnsC06FY0eTJ+0++dYfKppcdzijA8Dy6V6vjWFRzBwFiTWhqeXYfd4/bTudDJppOXgDVGrUTGgIbLTC/fA563GMqaQPbUk/Yu5gS+SlUTXCsfSt+InbD6+hkjlU4hqr3ndins51qy/HRQLxlGfHKzEfCUSVYbDVGSea40PrDKEJxUZ/lXTspsGOGLTRIyE8CB4aXkdWPNBEveFO6j1boXpBHw6Cxd70ldWLvpimRFHhWuBkPgRdtryRNU2xP2nGtX0yz2pmXZDU3xkYi55VWRRcec1iusjSjgWsx3mY1soR/geXXzFjSYfbGl2fEeznMVxmVhKBgzEvivDdNRjtOBpXd8GbE64tMgWZS45IrILKbhbYzyvUo/hVg5M1ZdSJlNNM36AmBnkp9VVApWLvqliVSfYYfQgZzk4gbBSHqhpNQL8eQysfmvf1JCJbPwVclOUbHxfFrtXz7peFz1KyeVoBCf4113qhIUAY5/ADjW/BVS5lhZ10n5QIzYAuoscqCOdiqGVsNbdnSp/hIQaQDI1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 3:13=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev> =
wrote:
>
> From: Ridong Chen <chenridong@xiaomi.com>
>
> isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
> list while walking it, but scan_folios() does not. scan_folios() runs
> under the lruvec lock, so the cache miss on each folio's flags and lru
> fields is paid while the lock is held.
>
> Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
> takes folios from the tail, so the next one is the previous entry on
> the list.
>
> When many tasks reclaim from the same memcg, they serialize on the
> lruvec lock, so shortening the critical section also shortens the wait
> of the other reclaimers. That is why the gain grows with the number of
> threads.
>
> Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
> all threads in one memcg, base and patched interleaved in one boot.
>
> On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):
>
>   threads    base     prefetch
>      1     180688      +1.5%
>      2     189663      +2.0%
>      4     181787      +3.2%
>      6     168018      +3.8%
>      8     146523      +6.1%
>
> On x86 (i7-13700HX), 3 rounds:
>
> 1. Single thread, toplev:
>
>                   base    prefetch
>   Memory_Bound    37.0%   35.8%
>     DRAM_Bound    14.1%   13.6%
>
> The difference is within noise. perf stat shows the prefetch does cut
> misses, per 1000 reads:
>
>                       base      prefetch
>   L2 miss loads        9621       9151    -4.9%
>   L3 miss loads        3512       3201    -8.8%
>   stalls_l2_miss    1005849     949796    -5.6%
>   stalls_l3_miss     721517     671991    -6.9%
>   cycles            5171345    5155932    -0.3%
>
> The saved cycles are only about 1% of the total, so single-thread
> throughput doesn't change.
>
> 2. Multiple threads, perf lock contention on the lruvec lock:
>
>   threads   avg wait            max wait
>      8      17.7 -> 15.7us      76 ->  68us
>     16      52.0 -> 39.5us     200 -> 163us
>     24     116.4 -> 87.9us     332 -> 252us
>
> The number of contentions stays about the same, but each wait gets
> shorter, so the gain comes from the lock being held for less time.
>
> 3. Throughput:
>
>   threads     1      8      16      24
>             +0.6%  +1.9%  +8.4%  +15.5%
>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

