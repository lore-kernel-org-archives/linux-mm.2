Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CDFF606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VP9Cco8N
Received: by kanga.kvack.org (Postfix)
	id 72B3E6B05DA; Sun, 27 Dec 2026 07:21:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B5156B05DB; Sun, 27 Dec 2026 07:21:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 555286B05DC; Sun, 27 Dec 2026 07:21:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1B1596B05DA
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:21:19 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7097BA042C
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:18 +0000 (UTC)
X-FDA: 85589673036.11.5EBF9AA
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf12.hostedemail.com (Postfix) with ESMTP id A7F2F40011
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:16 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VP9Cco8N;
	spf=pass (imf12.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798374076;
	b=dRkFxm7br+nC9NsYzVEg8LER3KYgFS0CGfqrkQwthwj6qigOdhXTzaCRFJ7iiKX8lXZtZ/
	FxZT1MFnzlfkyefXnwBm2pngc0iuW3XD42QNfXasVaN4NPGbo2x7IUYi/7cVwtG34HavdT
	5ZgyZnZStt1yBwOSDTfFZTldaHC4y4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798374076;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zmgHqxwmBSMQFtXcXKNRnN4h8+psdolVZ2qTQ1ApCyk=;
	b=NmsiFfJfl7umtufPfAb4mW3z5c9J68ushpwaQKW264f8IZ3UnagWXFNvjPXPAiraH6tRcd
	xN5fEEacHT3bj7Mhm8voQRF01euIgu6bkgJ3L+CdBladqk1/9c4Wogpyaq30gwozLr8ZDJ
	N+MfyM15C8tFyCCS/ji5fwkcdRRXIRg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VP9Cco8N;
	spf=pass (imf12.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so7077795eec.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374075; x=1798978875; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmgHqxwmBSMQFtXcXKNRnN4h8+psdolVZ2qTQ1ApCyk=;
        b=VP9Cco8NxqSf8TIpJ9RLuU6NR6dPRHWNXlBO5T9o12KyOVQ5HWFxYM9DrK9+Cc3vc4
         R3ib3mZ8mIX8axcBhf4zKlMFCueROBwGeZGiNIUXO+ev5uDlctnDZr9yDljBQeJmtyGm
         iQh/+PZRxPo6jR1ROwM1EyRfSO9bBzcBMqNOcPPeW+oxVb9h9X3vT9OA/45QApjvNhDR
         D2C/uX+Iw0XHC/SHxsAjeyQuAVEiN4taWYmzlz8lhrixUOJYM4zYfICLJrhW/x8I8obF
         J9tad7hrbKVFfvGlNDq8dtL9K1whl6bcGi6G3GijFVpmKVH/7UcIRLiicUdImFU+5bW0
         k/Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374075; x=1798978875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmgHqxwmBSMQFtXcXKNRnN4h8+psdolVZ2qTQ1ApCyk=;
        b=wZuUYBWsDEwkNM5EWxQHUKR4sypOqR+ybq5THNncmMswBthKnrpTLChXF/g+q0yjkD
         THcCLUYw8zH9Bw8mUVKDuWu0yjGwYe5KwkU5K/Oh0NuGVjWoqwkxkzmbuiyzqWkvQFbV
         y7OmaBB6UCEhYv8tU0AJ1HT6oFfDlNKLlxEePN6/LiUdrEFZjPSILahvcTPG4YRridbm
         APjM1KpmrszQMB/fQ5g40AANTabQ85lf6VSLJqPdixziTJl0Qc7bqHwYoc+eJ9lz18E8
         3z/rYNklsmkAnsyh5qEN4mrinWxDSrS/NGMp59WqV/t9ZKPYqxhtC9OE90ir31ydWniz
         dHOQ==
X-Forwarded-Encrypted: i=1; AL+hErF+HpeKB/ixDcF2cOIshrRYIt69HplWm2jW5OoLuNPde5ZwfJ9D0q3+ZiWGHjaiCmkuC3Yx8zD5BQ==@kvack.org
X-Gm-Message-State: AB4q+uGrGqYdK/esCsErDzyFlCWNBSJWX0GtdnPEhXw+5yrLQ6k+joik
	TxiZntCBWvEHcbZwjgO6CUATgs7d8/UlO/bCNVDzq65dIDUtPJ5dBIR0
X-Gm-Gg: AZFdTZc7yPLBXPy6yEobilHb1zUYXZxi5EbqIaAalHiaZS5gYtrD4W+0IjVSuB2x9tD
	37rm6H45YKq7Ud44KTPPD7f8DCLut5gD4KAZCkG6nl4ENDeG76u/TNejRjpb7VTBELIjmOTKxZV
	gs7q2uDzeG9hwreyy2PAqszSDri5h66AxbXguKC1T0W5O+61F4LBJNcA54BNv380K/RUygbTc34
	PaFKqHlYRgAY2N7BYMDQTgKqiV0zJwUfqMhemT5nTrhLy00AEAUyysjL9zt5YKjCLv8iMVtTIV3
	Aj/ycbN2LCLKvDGK5pY81FR5j29kW9R5tBo9N6WgR6gsenNOtV+NKKUOr1z4PhvesLmD4RGYQLQ
	Z36skxzGt+OX17iMtzYhlAYu2v0nFI3YnN4kORXrDyk2Ka7M+DD6+GWTQ0dZC7mCIar6RV/dtRt
	lmtTM0oMOjBMDlzoVF6uoLyEu9Yx4qqvx4rdmazYXY7NcbpwiTCKAaBzfjq49qpLJip/pP2kWGu
	u1C9bmQtSPBWNnlRWYsPwqp6TAl+U1zEdm+Ys+JW8dY8/Y/qrj5rsLca7m2iA6CR6JkhC0/6LyV
	7ukmyT2J+LqbDQ+VX21aw/zhma93uGxQFr9eUC3r4VCU1o62Xb8tAVTXGbbp7FIbbNv2sNG20vU
	JpUNefR6aF+TI/HWDF79KQS+GEXjvIDL7xaVQrZLwQTKU/3ij7poN92wJBZ9ZXXeImKFBfGAU6Q
	Cy9viRbthvg837oCYn7ABh+FscjjIfD2F1YT4=
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr23825204eec.22.1798374075011;
        Sun, 27 Dec 2026 04:21:15 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:14 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Matthias Goergens <matthias.goergens@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: [PATCH 0/3] mm: fix OOM with plenty of free swap
Date: Sun, 27 Dec 2026 20:21:04 +0800
Message-ID: <20261227122107.169580-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A7F2F40011
X-Stat-Signature: 4j5k1zo3g9w6yttq3h8y1mre73kxu8mp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798374076-691237
X-HE-Meta: U2FsdGVkX18f+DCuu8Snb4qwi4swJYGA+1eA2MPrSbqghtaIeLD94a/Oap3stuJyIvFNssld+0KPdZ9ubLz4ZSqfr6MvqNHEMmmQoqjLkjFWs2KKPGqyFFxRY9qN6siJ6TZ/FzGdek4l5wp6YsAs7YASX3IUP0xxDmWyLAxY615KaZmlVV5tJNDZPL5cUrK5BCxNUvV4qY/Q8RUn4GNDwnWN08tSMmbsM8K2IKhJixEv52CXpqcvwCoZ2GHQtIMa89WfJ2Xpj5TPAsg+00txNK1Hhwdp5bwWoCmcfjWDDwmxo9M5pBKzqD/gcGUQg4R53zGriJeUCf53KiYM32sQTtHwGCH0ZL0cqrcW5XMoZg2z2ydUNmRxiw6vT0ezXbxOz9V0Jq2/1Jbe19rIgBeMiu3SoW7J8IbUHAdsvkuhct4mO9N9ivn+uZloY1aoxyUGf/bNC4eqeX8T6P69jHmLCbQBZrABdqm4jwIq7uacs6c1CqQpnd+Mqb6XRBF4jAXbyGDpl7a9P8RMyXNXGPJL4HW3ewi9HCnLkjm+RArPMJQfYq55hssa0EdwT3D+BUp2cJxUi0FgaOX2vbytcFcU5kXUq7E0fpKW3eOuBERnBKLuuY3DdclSR0aHAfOdy4vsOWl90K1QxABNbMuXJpD6X7zA34pYhm9wylPm9oH/uaRKwYjR8wUYjBNY1UkYyHWDTsnEiqIBWxhbWiWQk6ehUC6KitUf+/pzwWUwb1+XCztmbZsqJEKQ1EBL7kl+cObRblzh2MAo6Sunc2IsJ11CWHHU9I+THUVEPCbqJRqJcamxCgfM5xUENZ52bXzeXE8/eBVovbDdHo5PzLBu1VqsE+OUYczIfNhWL838xLOdaKHPxyECXfChDhaKjiHJ2TRRhT/wJenaYfVXHNNBbobPbp/Ci0MVOxhKjO1gM43utoyRTNM3TUxzV2EymFow5bRSq/vo+lEGdq8P8sQzfU5
 Hq/91/ws
 WBKwy5FTLRyqMNzUwjCmDCjheH51WlJH/thf6RSMs2oFWinVokrAR7IDN0J5iy0v8CyJ5252xjv4ZjvyxUkxXRqUaEBuCrG4TjJMdTaG7Fe5ONLz7y/OYHfY9yN4z6HJUC+AKOjuOlh3iNQCT0Jt8WSiTaAkBqInWkXPW9CmmNZxhF/NPbUimGoODjFL0UbmCrqsXrATT3kTeH25VjjtH7+NZDs3KOQQGgMn3j5jBqMLWwMkOileGlXZ86rqVc0kfvGIo/iCNdAaKVV7ULCTX3/5nFTZJay94WUvg3tnOTOBsYImc3lCEbRLuymIClTmcyYqVuGVCmBQGPtiqA9YRiLnLpxyCmtBBZEtVZmq8N3aHdYm0CdUOaXy8KEaUOPzSQjCy4bU3T8X8JA5Wa/czHoHgCVxdiPaklT+LZeXsZdnLomUdleRVsq+KkY0C5DVO8YZpppRo1KLlX3R1MKl09q4FcA0E16pLwZkn6eArolmGIpmqViaxaeeGsB7BAXhYTgdJHih+zPHe/betMMUOSvPgIg70UTAUYBUnwDEM1YE7VhSByqYgjzKo2Co/e3+Bp7q+UnKnWe7Ynu5C9wQukl2R4UQZnoe1zcJU4pQ3j0pTTOfaVIyQAHq0tQ6QKkVOijllYlLaRgvSB3cjbPN+SiqaQ9wUXTfj0Vo87wRTXHDLRWwoga/AslzRYofdchSfCZOEkXZyTVsvg34=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under memory pressure, a VM using MGLRU can OOM with most of its swap free.
It happens when the host preempts a vCPU that holds something the others
need for reclaim. The others can't make progress, use up their 16 retries
before it runs again and declare OOM. My test guests have nothing left to
kill, so there it's a panic.

I found three ways to get there:

1. A vCPU is splitting a huge page for a swap file and holds the anon_vma
   lock. The others only trylock it and put back every folio they look at.
2. A vCPU has cleared PG_lru on the last folio of a generation and is
   waiting for the lru_lock. The others keep retrying that one folio.
3. A vCPU is moving the only memcg to the next generation. The others see
   no memcg to scan.

I tested with KVM guests with 4 vCPUs on one host CPU, 768 MB of RAM, THP
enabled and a swap file on ext4, running a program that uses more memory
than the guest has. For the table below, the swap file was 2.5 GB, the
patches were behind a run-time switch, and the kernel logged its last
reclaim steps on panic, so that I could tell the causes apart.

Panics on mainline from 23 December (19ccdec18fd3). The time slice is how
long the host runs a vCPU before switching; the default is about 3 ms.

  memcg  slice     no patches   patch 2 only   patches 1+2   all three
  off    3 ms      3 of 45      -              0 of 44       -
  off    20 ms     13 of 30     -              -             0 of 30
  off    100 ms    29 of 30     28 of 30       0 of 30       0 of 30
  on     20 ms     7 of 15      -              0 of 15       0 of 15
  on     100 ms    14 of 15     -              0 of 15       0 of 15

Almost all of these are cause 1. Cause 2 is what hits v6.18.71 with 3 ms
slices: 14 of 15 runs panicked unpatched. With patch 2 alone, 14 runs
passed and one was still going, very slowly, when I stopped it after 420 s.
Since v7.2 reclaim scans for longer before giving up, which mostly hides
cause 2.

To reproduce this, run the following program as the only process in a guest
that shares one host CPU between 4 vCPUs. It exempts itself from the OOM
killer, so an OOM is a panic.

  /* gcc -O2 -static -pthread -o fill fill.c */
  #include <pthread.h>
  #include <stdio.h>
  #include <stdlib.h>
  #include <sys/mman.h>

  static char *mem;
  static long part;

  static void *fill(void *arg)
  {
  	for (long i = 0; i < part; i += 4096)
  		mem[(long)arg * part + i] = 1;
  	return NULL;
  }

  int main(int argc, char **argv)
  {
  	FILE *f = fopen("/proc/self/oom_score_adj", "w");
  	pthread_t t[8];

  	fputs("-1000", f);
  	fclose(f);
  	part = atol(argv[1]) << 17;
  	for (int round = 0; round < 6; round++) {
  		mem = mmap(NULL, 8 * part, PROT_READ | PROT_WRITE,
  			   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  		for (long i = 0; i < 8; i++)
  			pthread_create(&t[i], NULL, fill, (void *)i);
  		for (int i = 0; i < 8; i++)
  			pthread_join(t[i], NULL);
  		munmap(mem, 8 * part);
  	}
  	puts("PASS");
  }

On the host, with a root filesystem that has a shell and fill in /:

  taskset -c 0 qemu-system-x86_64 -accel kvm -cpu host -smp 4 -m 768 \
    -kernel bzImage -no-reboot -nographic \
    -drive file=root.img,if=virtio,format=raw \
    -append "console=ttyS0 panic=-1 root=/dev/vda rw init=/bin/sh"

In the guest:

  mount -t proc proc /proc; mount -t sysfs sysfs /sys
  echo 1 > /sys/kernel/mm/lru_gen/enabled
  echo always > /sys/kernel/mm/transparent_hugepage/enabled
  echo 100 > /proc/sys/vm/swappiness
  dd if=/dev/zero of=/swapfile bs=1M count=768
  mkswap /swapfile; swapon /swapfile
  /fill 1000

That's enough for v6.18.71, which panicked in 3 of 3 runs. For mainline,
give the QEMU threads a time slice of 100 ms, or it will rarely fail. With
that, plain 19ccdec18fd3 panicked in 6 of 6 runs and the patched kernel in
0 of 6. I set the time slice with sched_setattr(), where sched_runtime is
the time slice for SCHED_OTHER since v6.12. A small wrapper for that,
scripts that build the guest and compare kernels, and the delays for causes
2 and 3 are at:

  https://github.com/matthiasgoergens/swapfile-oom-reproducers

With those scripts, plain mainline panicked in 15 of 15 runs with 20 ms
slices and in 15 of 15 with 100 ms, and the patched kernel in 0 of 15 each.
They use a smaller swap file and a different config from the runs in the
table. I haven't checked which difference makes the panic more common with
20 ms. In most of the panics I got with them, at least 82% of the swap was
free. The lowest was 70%, on v6.18.71.

I could only trigger cause 3 under KVM by adding a delay. 80 runs without
patch 3 and without a delay didn't panic (swap partition, no THP, memcg
on). With 10 or 200 ms added in the middle of every fourth memcg move, 60
of 60 runs on mainline and v7.4 panicked without patch 3, and 0 of 60 with
all patches. I saw it once without a delay at that spot, in an emulated
v6.18.71 guest with delays elsewhere. I don't know of anyone who has hit it
in practice.

I also ran the patches exactly as posted, without the switch and the
logging, with memcg on and 100 ms slices: 0 of 30 runs panicked, compared
to 30 of 30 on plain 19ccdec18fd3. Two runs in an emulated guest with
PROVE_LOCKING, DEBUG_VM and DEBUG_ATOMIC_SLEEP were clean. Under KVM,
backports of all three to v6.18.71, plus the fix mentioned below, panicked
in 0 of 20 runs, and the unpatched kernel in 10 of 10.

For performance, I ran 80 pairs of patched and plain 19ccdec18fd3, in
random order within each pair, in the same kind of guest with 3 ms slices.
Patched relative to plain, with 95% confidence intervals:

                                run time               CPU time
  same test, THP disabled       1.009 (0.946-1.078)    1.007 (0.963-1.066)
  same test, THP enabled        0.629 (0.592-0.692)    0.633 (0.588-0.672)

Without THP I don't see a difference, but run times within a pair varied by
19%, so I'd have missed a slowdown of a few percent. That load also never
splits a huge page, so it hardly exercises the wait in patch 1. With THP, 2
of the 80 plain runs panicked and none of the patched ones did; those two
pairs are left out.

The gain with THP comes from patch 1. In 12 shuffled blocks of runs, patch 1
alone took 0.67 (0.57-0.79) of the unpatched CPU time, patch 2 alone 0.98
(0.92-1.16) and patch 3 alone 1.03 (0.87-1.28). On the unpatched kernel,
96% of the pages that reclaim checked were put back because a huge page
split held the rmap lock, only to be scanned again. With the 4 vCPUs on 4
host CPUs, patch 1 made no measurable difference (1.01, 0.97-1.10).

I haven't tested large machines, many memcgs, other workloads or latency.
Patch 1 makes reclaim sleep on the rmap lock at the last three priorities,
so I'd look for latency problems there first. That includes kswapd and node
reclaim, which don't OOM themselves when they give up.

Older kernels need one more fix: from 6.4 on, only one CPU can finish
aging, and the others may give up in the meantime. e348ddb55e8 and
8b730614e59 fixed that in mainline. I have a small patch for v6.18 and
v7.4.

Zhaoyang Huang posted "mm/mglru: force aging the lruvec when min_seq
pinned" in July, for a folio that pinned a generation for another reason.
That was considered too heavy, and Barry Song asked why not simply promote
the folio. Patch 2 does that.

David Stevens posted "mm/mglru: fix cases where the memcg LRU stalls" this
month. Its first patch helps while a memcg waits for another CPU to finish
aging, but it doesn't close the gap that patch 3 is about. The two series
apply together. I haven't tested the combination.

I used AI assistants for most of this work. They traced the three
causes, wrote the patches and the reproducers, ran the tests described
above and drafted this text. I asked them to find the cause of the panics,
to investigate the runs that still failed with the first fix, and to
measure the speed.  I read and edited the fixes and commit descriptions,
and ran the reproducers and tests.

Matthias Goergens (3):
  mm/vmscan: wait for a contended rmap lock before giving up on reclaim
  mm/mglru: don't let a page held by another CPU pin its generation
  mm/mglru: wait for a memcg that is changing its generation

 include/linux/rmap.h |  4 ++--
 mm/rmap.c            |  5 +++--
 mm/vmscan.c          | 40 +++++++++++++++++++++++++++++++++++++---
 3 files changed, 42 insertions(+), 7 deletions(-)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2

