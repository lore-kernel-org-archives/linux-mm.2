Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 405A7606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DE1g7DPq
Received: by kanga.kvack.org (Postfix)
	id 382A76B00EF; Sun,  6 Dec 2026 10:49:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 333BF6B05B2; Sun,  6 Dec 2026 10:49:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 223486B05B3; Sun,  6 Dec 2026 10:49:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A2E346B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:49:08 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A20A4A822E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:49:06 +0000 (UTC)
X-FDA: 85513991892.25.B8C4569
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf17.hostedemail.com (Postfix) with ESMTP id D613F40010
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:49:04 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DE1g7DPq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796572144;
	b=Kz/vco5FPhc7vHmUsC/55lgO+nZXjC1TMD+LNQLZ+RAOrTs/32rOITGHCPUTaHyEPpdAXM
	gmFK9YX4TpTJVj2CdnzuzGLQvrX38LbR1mBB9hMSX6G5mhQwYhGrO9j5QkbVz/4UTYAmJj
	rVj1/ouSidj2SAdsa9Cio/hnUdCMxs8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796572144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vt6qB7L7wQvtBx6qMv/Ab7rTatlUyKF5oNvYRPMZxM0=;
	b=7vhlCWTJ23dKc4GNd0X99sbW6GKMT+ELVeryRmzcfX8ZSBoZCXdTmU9p+bSOvsKlYYtVsV
	wL1jsiC2SdlY5HDsKcpjCLROEwG3Omb73Xr2yzJtvz8sNdckf5+rxf/nyW1wELh/FKh++k
	3uL1wLOT4RxtvDoyAfOG6jp0R/yK4Rw=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DE1g7DPq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so21388895e9.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:49:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796572143; cv=none;
        d=google.com; s=arc-20260327;
        b=QHj68UYT0Gt+PuQNB98+bju2C2WrdHoFYJ4urcxNXdCeX9eZx3/EKmHxwm9n63n2+d
         /qXFJwyymEmaKYoJexhJB+nihFASlprvawSpLhcdLi3/A2sIUhxoTl49AwCU2A3BCcuQ
         ZS7hJdZt/KLN+Dyr3YafOk6Q1ITQAWpYUovNkYwYR44ROKR1D7JrNcd6ktML0nZw0WAK
         mPjQDZkw6TPcir7Aibt2vf1yzH4umZyQLplYGWWJF3/BaQ2l0co/9sx27AtJkFXRSM+H
         ztq399/HRkaxvvfH+epLVgmZ0HwDEWVlZCzQrKzBq6VbEf93jriclEjNCjUfidzeydly
         N8JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vt6qB7L7wQvtBx6qMv/Ab7rTatlUyKF5oNvYRPMZxM0=;
        fh=FU+QWcSMIrtCfoLVQ7Qdq0r3B0aZkIYiSN0Up+XoTiw=;
        b=LLdgO/RqnjPw9VPozRqPjZvzRaX6sCYdwlAThiUM9RK5WQnuBZbRQ52eVGig0+JSYS
         GIs9EiRfiOCsY3+C+p/tsLPX54astZqMbKP8RlYKMXahfJvJJtAIZM3gWXI2mPlBw4MM
         o6SOUpOq3vf4Oo7DQU4o1E/H3KIMUDNjlkEDG5Rbik2G2KoeGx2xMAeYH4704yD3MUMC
         jHQTMLLrfvk6/KtBxrVNhWJ5jxrVmGpaknUazu5SuMwTcj+4aN/bCyAn0CVHCOov/Fh5
         PU/k688szXdnytYJnRlLtYlEoPjIl9OL7mJWhoSMzwaMDpgR2CjDUFc6Qs7iML2SRIEo
         ruBA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572143; x=1797176943; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vt6qB7L7wQvtBx6qMv/Ab7rTatlUyKF5oNvYRPMZxM0=;
        b=DE1g7DPqSPkRxIzIDEbqw7mTyfl4JIxEzE+9PzeFgkjn9nD66KqzTV71eIGJ29Yy6C
         gpDO2jocmN80bPxwZuthU1FZvl0mHYHt1T5BWLbg9zykK2Dp6aRehQThKk03g/T2jnpc
         FxrvNmE4bqkhM720usIJKB6gfuFyGRWbRcmrT/kp7Wx51/Zc7BimbZ+AmHR+NkXY7kRy
         azvjFzJt0bPCqzKob4MBXfOhfiWCoBm7Tv/ohWjTqLhUWbDitjNkSZx4O91L+uhC3X5V
         J8p4vLeD+99XaPyQD76DffZeb7NLwvznVY/y49DV1fH6TOPcshvVTZzSY2lTdlWhjexc
         eBug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572143; x=1797176943;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vt6qB7L7wQvtBx6qMv/Ab7rTatlUyKF5oNvYRPMZxM0=;
        b=iyLuHoLSwLYUM3sN9MRlhqd71tYfUfvNDWPlEg3bc+QL5IhBBYTE4oMAIjOOeXdfpR
         yLQsm9oJj+PeaVDuJkVhbD/M4cKi1at1n25JmqC8J0DMVMIGNDK41seIDQISbvyfNkvx
         JCxBUOLK/cTZ6jBYOxMA1fxoD4zWInjy5dSOZHacQfzMpSYgqG2ZykUxgn/V07cf/T8z
         EVuYjRrQYmgJwXAOxWuwYn/SpspQzW1rN48ShbilIBvGlxQwNsbpxC0fAIBde/vuTv1s
         ZVEqTr+an65AEqGvlepEPNDhzNlgdqki2ghRci0bdy7saqTnqiaWV1KZopr1BZ02jr0o
         uryQ==
X-Gm-Message-State: APuU4Z8QHObXVvWi+B3q2z+y31QfE7VjF0UYzsmTe9Af6fEEoDPbeKWr
	g9uTJH70h//j59hV6aFu+AqdnlOYYB/x/hNEG0kcs3k6E7mHftjVQFkwz8XI5u1sLNgW6ib3XmW
	Wqnx6p549edmx/pH16T8u1dSZDI+7IQs6drD2
X-Gm-Gg: AZFdTZfOauVWTwQ+Y5WREs7a3HIWPZAqXdCaS6ogPw/pXdp4GSmsxPNDGugc6tFQrRV
	YaZkqjq7RM25fTccvk6XpqqDFk0PLHz5O+rEPPSiPTQN7Fz7GRhgYNqot3Cv1k2GCKunJiYx/75
	bKCwr7rQrs9et+Sqgy1DK3wMA8HEMSmViZ2FLPiEr7s5lsXmpSTj7kcfqqy74MOhm/PtPUZHQ5p
	KtYaxvP0Xm2qYaBw8iT5+D+DRv2YP7pFGtWOcXqhZVEGkR31P1Eqe1xnYNz2NIfgwY8emGjKiu/
	0ko7s1dKkibrLFEmaB2LS1oOBMRNmxeOOnBlMdmP615mAuSfAnxlrEzKNOybI1uo+oMZX3kJwyA
	kywIRzVhFsrA4nSCyRRAUoNrCIolgl3XljbmIuxkk/KY/Gqk9zOvlv4ZjHrH3N5hLGYieZx7zkf
	1PeKTCOWHOpkaStyvMBKrBEwBvoynY2+tveUQOiqPp4WqHDjTzWbsNqX7SDMFHNQ8DWitmEz7Q/
	dt7lh7JCXwO+pu3lx66vtSDFvjEvSjLGhZ6m4LlpQp0fTGmNVzPMGWKn9Vbn0HIkgL+mip7lx0t
	WOkYoWQUeU2Z1oSz1CWesmd1XA5yhT6aAnHl3gEPmMqk3o+L+0+QQab4BSWSirywQqe6o6SEJHE
	=
X-Received: by 2002:a05:600c:4595:b0:4bb:68c4:2044 with SMTP id
 5b1f17b1804b1-4bbeb84ccb2mr149440815e9.11.1796572143222; Sun, 06 Dec 2026
 07:49:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Thomas Andersson <thomas.andersson@gmail.com>
Date: Sun, 6 Dec 2026 16:48:47 +0100
X-Gm-Features: Aa3M54q3YMzEwEOj3Io8V_CFdlbnmgXTJz5TkP2DxxIde1_c5xiAVd48zanvyy4
Message-ID: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
Subject: [REPORT] 7.3: kswapd marks the node hopeless within ~1 s under MGLRU
 with ~45 GB of inactive file cache; classic LRU does not
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 7esacre71bns5i63egcr9ymfbi318aob
X-Rspamd-Queue-Id: D613F40010
X-HE-Tag: 1796572144-127609
X-HE-Meta: U2FsdGVkX19aTtTGE5bSz8rZx+9n9iSSKB3U/Xlv/T/YCF6+VCRlBaXmdPC9mO5CVCuMGCpILyrOj+p2+/e9iObbz4jzj8D/sIqJR1ceaAvkySeGyDOP9SZbmpyPrg5RISHA0Ug/iUkcbqgFBpr3qU2MU0kRTTtLjmlI+DMejgDyN9YDvy0R4ZK1VyW7IcdnbHXntekbzSVj/eoz4yim+Iy24Cfz7nnuRaBVHiX2syBJyv/H9nXwUL8xZc6odiIvvEjTdbPfZzygcqNXNE1fn4jyNuH1d7V1y2gksmrnTMo7gRw/K04qQSbNNf89ibQwT2wZZ481chy6kqrmHWOjjqc957MxyFHF/pNq6bVOoWnReMGPkcgunG5ZtJwvLHUdh4FM8u/Sc66RNHS38Mc3vhPKZIGVxKLNVrKLU12LJpvE5sYPLYdgpXKTf/Sekc5pmjTmrjGp/DdC9KGOd6uPDo7PemEqVOAW3D4gJNTr2CSD6owt1XWPTVy41HUEYmxtqRdRFOAo63dETMd250xb0kHO9Wu5f5wfHNR6slZ3forWMhQhVXz0fFJnJZpQKRQAVhRmEFLxlzClsWOHd9Sp/6ja63/ZXk19qeFOJzrZVmhaQ0oo/bRvJPhcFdY3wh4Um+UyaT8CSYOTqZzxs9M3FWoaKyAS/7vYFSQPDkDQ7lQ7tOmeDidcMfEkBRkzJvdv1HPl98Z28F3X4jcZ+kD2EHX0Xg2VDDJLAaWQkVDY2VurdgoDct7PxwF3gIYDsmF/fawsTVAJAsnupNw/8J504kYbxBsA7dlsfLL3ppG8dwfYALwLJ2fFqlOgJlZsIDpaF05/sKr4w8W02k9qL8HXkKxQxeF+Efy6C1LfyCWz3Fvn8wO0UdOt4kiFndZUV302975svMiiRGnAc6lPBMJcS3O0hznUC8zTPoYbHC+W5CrNog/msqjiUqbgQMhcRDuAYbW7E4WZRWzYpo/Ir/f
 HgoeHlO+
 jEAcslg0eDxbTRpk4B2+J1xW8idp5TpFUY9T5MhDgbD9+wOBbsq8+iLlLz8G+J1Gsv6ph6qtv4rzyTKqOjjAVc3vpTyMhckblaDbw7oVl8UQKg0ukXIy15Ox0UfojF9tFtkjqEnJlDsQDAyPEk2oOYixCcJsmeLe/eN7t2jgtxOxgxdeHCdJ+4Ei4wm1Mhf8De7GlfPM6TQmnp8a//Tdc8NEIXRKMp3+IQMdeWXzg+u40I+OjlO1fvRim5ZPfux8mylzcWdclKKXx0xVI3eLeZHtg2ZfrnTd/sdVvZ9tHZ2oNOTM444OG2kgHjYCZ8Hrqb9uWhHHmWxeuAz+BDGI9qISFa6Se0w8quFx/1xyr/0K4O3XuNbtbab27SOzNPEfS8r7Vvzk9I/cSRHa0cFHPognqoNgdh6RSigjU99AksPxNgObNgaGFel/jbfyjWbvwF1Cb9wmN7bAku6Meag9QYxruDDn5C27OcLvA7aB7NSFTwvkVFyoqhN/WLOc6faPWyK+WlHPjpxlDcsK5gyyVwo3/z1hlOAWkdkWrtqqg/i8U5qql35KNgxuI4lu/lytI9T0bznhlyNIcEs5Ny+4oDVWJuxIt5AsB4RkpykPI1nZjbPxWIVUFfb8HfYMiircOEKVMgzFUSP1s7y+qBgTnbMHc1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On a single-node desktop running 7.3.6, kswapd repeatedly reaches
MAX_RECLAIM_RETRIES and marks the node hopeless within about one second.
It then stays parked for minutes to hours while 40-48 GB of inactive
file cache remains. Every allocating task does direct reclaim instead;
we saw allocstall at 290-1,400/s and GUI stalls of 0.9-2.5 s. With MGLRU
switched off at runtime (echo n > /sys/kernel/mm/lru_gen/enabled),
kswapd recovered within 18 s and has not parked since.

System:
- Kernel 7.3.6 (distribution build of the 7.3.y stable tree), one node,
  94 GiB RAM, 32 CPUs (AMD Ryzen AI Max+ 395).
- Swap: zram as large as RAM (zstd), swappiness=150.
- min_free_kbytes=67584, watermark_scale_factor=125 (Normal zone: min
  16,605, low 319,083, high 621,561 pages), watermark_boost_factor=0,
  vfs_cache_pressure=100, dirty_bytes=256M, dirty_background_bytes=64M.
- cgroup v2 with memory_recursiveprot. memory.low=20G on the desktop
  user's slice, with 18G of it on app.slice and 2G on the session. No
  memory.min anywhere. Docker containers and batch jobs carry memory.max
  / memory.high.
- Root filesystem btrfs on dm-crypt; a second NVMe with ext4.
- Workload: a desktop with many CLI agents, browsers, several
  Docker/Postgres stacks, and restic and rclone runs. Page cache is
  about 57 GB. About 28 GB of it is charged to the root cgroup; the rest
  is mostly unprotected (system.slice about 11 GB) or above memory.low.

What we observed (bpftrace on vmscan:mm_vmscan_kswapd_reclaim_fail and
vmscan:mm_vmscan_kswapd_clear_hopeless):
- Three episodes on two boots. Each began right after a reclaim burst (a
  snapper/btrfs snapshot cleanup; a restic backup plus postgres
  activity). The trace shows failures=1..16 within ~1 s, with CLEAR
  reason=KSWAPD in between. For example, the latest at 11:28:33-34 UTC:
    FAIL failures=1, FAIL failures=2, CLEAR reason=1, FAIL 1, FAIL 2,
    CLEAR reason=1,
    FAIL 1..10, CLEAR reason=1, FAIL 1..16
- In the minute before: 13,220 kswapd wakeups, and direct reclaim
  totalling postgres 9.2 s, rclone 1.9 s, the GUI app 1.7 s, restic
  1.2 s.
- While hopeless: MemFree about 1.2 GB (below the low watermark),
  Inactive(file) about 48 GB, allocstall 290-1,400/s, pgscan_kswapd near
  0, pgscan_direct about 25-75k pages/s.
- Once parked, it cleared only with CLEAR reason=DIRECT, when free
  memory happened to rise above the high watermark: once after about 20
  h, once after about 5 min. The third episode ended when we switched
  lru_gen off.
- With lru_gen disabled at runtime, the same workload ran for 2 h 25 min
  (and 14 min on the earlier boot) with 0 kswapd failures, allocstall
  about 1.4/s and pgscan_kswapd 11-53k pages/s.

Questions:
1. Is it expected that MGLRU's kswapd path makes zero progress for 16
   consecutive balance_pgdat() passes while tens of GB of inactive file
   pages exist? Each pass ends with sc.nr_reclaimed == 0. Could the
   age/eviction gating (min_seq/max_seq, should_run_aging, per-memcg
   MEMCG_LRU segments with memory.low) return nothing on a pass right
   after a burst?
2. Commit 15da1e4978dd ("stale protection" in non-kswapd reclaim, Cc
   stable) and 9436a736a148 are not in 7.3.y. Could either explain this?
   We are happy to test a patch or a 7.4-rc.
3. Michal Hocko and Shakeel Butt noted in the dc9fe9b7056a thread that
   high kswapd_failures usually point to a misconfiguration, such as a
   large memory.min. Here there is no memory.min, and memory.low covers
   about 20 of 94 GiB. Would memory.low under memory_recursiveprot make
   MGLRU's kswapd skip enough memcgs to return 0 several times in a row,
   when the classic LRU does not?

We can rerun with MGLRU on and per-memcg tracing
(mm_vmscan_lru_shrink_inactive by memcg id) and send the data.

Thanks.

