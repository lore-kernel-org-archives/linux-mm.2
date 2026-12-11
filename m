Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1B4D606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvT+/5Hq
Received: by kanga.kvack.org (Postfix)
	id D910C6B0663; Fri, 11 Dec 2026 02:21:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D69386B0665; Fri, 11 Dec 2026 02:21:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C57F26B0666; Fri, 11 Dec 2026 02:21:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9C6BC6B0663
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:21:03 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2221B1206A4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:03 +0000 (UTC)
X-FDA: 85530855606.26.7CEA826
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6355120017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wvT+/5Hq";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973661;
	b=jk14Xb2PsRL/thuLLc6x3QHQXdOXRNtgBDBXo9/89mY0IRyJS83HFRdtTqpQ2SAW/EBY2Y
	XUHX9sI/EbfZKVRXrRwk788QfABj5R89CGIh7U7ljlOBENr8l6D8RirE/JMtH9bn0IbJ9S
	29ObE/Z3oNkRdw7o+DnttDjbqwAHrkc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
	b=8KuDnNiVZ5++KAhn65L8AHib6FJlrZFig/t1MkeutL4SoRKq/kDIPVTgvgaAEZ3CPXz3od
	QPNS6nG7TwupQVPz/CUJpVLHoDSSFeQh3vi8bNPcndlQYo297uN2l6TtMffjcy0E9loKpV
	Bf2xLdH74yCdP0NEmdHH+tGpw52FA0Y=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wvT+/5Hq";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e07f81c279so303203b3a.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973660; x=1797578460; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
        b=wvT+/5Hq8X8QpHtM+N9PTiT+9mJQhGWc5dmDK10cFnjnc5exe23qY7n/zA46G3X0oy
         Pw0oeJGXAbJQk/30UK61WmqIIhf25W6GrSWvRHpZ8pc2KCPnNxFxhgNfqV7hyTMKdM5Z
         WBVxw11Md90T8bfKIj4AyywO2PUzjleAza7eXijJfGGRCLtfVIx+oGZi1rGVkdxkUhTD
         ZDx7WoNkfhdOnvowNL1a6DFGzPLduRnzT3WIDUSxc1FYBAT6mc/o+HnyNAP8PxdOsvSE
         ln6TIMDUje3oXBcIsG3GubpAlSJAc7Hb0DJsf2H/3aWOXVRIRnc5MnhB7KhztZUx0Xo+
         7lvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973660; x=1797578460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8vdbKfkEiSP+bl+11bxxtrHDNg4nUewcU1r/oTY+lE=;
        b=ND+EChQAuL2ka4X/CchGk/ybukFZIZsvWCUqo4HBiofFfklSyA1+AwugmxspoNXyLw
         WLGu1PQYc/bJY952Va4d9lRbTi5x1s8il9tlLJ/6DS9XLGQIpzuHitXPxqUNXrAM5V/x
         lG058C1oQupKMDrrPnTzSlZ+6863KH66fDCGDxE2tZW4vfZeRqCymGIs8uF3OoCI/FyY
         HkmOuIaOmWOGWldMd4XHHWGXIny5vgIb1iyNNwWASlUc0WWZejISlYDXMj7v3/SICRB0
         4M55Fzc+aafWejAe//V+mHLI6xmKGXvi6gVQBW+KeDBh03YpFDiuG/2wUR/tRun7ck0R
         PxjQ==
X-Forwarded-Encrypted: i=1; AL+hErE13f9SasyV3ssNW7BCrcUV0m5tYggeSsxgbpPyPJyaiuF0miNSZktOAdhleixJtQpVeM3OcmmmKQ==@kvack.org
X-Gm-Message-State: AB4q+uFa8NXTINcOvk+qeTQ2JoKlgQhzsK7SOJg+URf2DJs7AL31+3su
	EQzgrPrB4SA1hkppbnhqf6HgsiZSykND1oHz4CjBo95jrAD8ZVCqOd0O4chhSrEa
X-Gm-Gg: AZFdTZcnRLtyQumNwuKzKOXSaY1wlNT6e3DjyANk4Us3H/Kpf89v6MDhlliLzLo7pmp
	t2hjL0yaSy4XfobtEG1aDmaNyDwwm8lhrMu0zIF6OoIWG8jhO47uQqPE/bmkLf4XvbiEnR5ONGs
	6c3MxblRfQEe41cwj1aDxVZOO+s39TGFzsCiI1v0eVKrcH6GofLQI56zJQ2wAwaJUOwJqKjoEak
	97vGDRFnGAgNivnfRXX9MnC7v5hvrOb4fTDxDt16qE34gvV7IQQXgXAwZ3+2hKhvqbyx+B+gMTH
	YKDUpEL2gyAbeqs1tXv8Rwlb9fXK6aE3hhKghwRDCLcHttmKbfNmkcinxztKVhbh58ILo5WLde4
	G53wk4AzrRtdU/sUfzZge5jl/CotpFSxdWPczNEr9F0/sOySF+yRkGu7Pd+ViPqpxIYHLrkHvxg
	lAVOyCD7PdtJ4WpQgdDxbgzrzYZVSEahK6hne3o1lPMN8j7q35nPR3b2gwpJVJ7IopijaO2zALX
	8147IH55Q+oKfZmoqmr4gde66/1r+LRlHsdFk8L85zraeWXLhm0H5C3yjqmJ9zDAHDEmUCmw0s3
	knlTzHK5MY8Bla8Zjp0ugQD5Uwv/wHr7jPty4ULg14Fy2dEtTA==
X-Received: by 2002:a05:6a00:94d3:b0:8e2:a5ee:b3b8 with SMTP id d2e1a72fcca58-8e7c7f9cec8mr1978853b3a.22.1796973660154;
        Thu, 10 Dec 2026 23:21:00 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:20:59 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Fri, 11 Dec 2026 15:20:42 +0800
Message-ID: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qk7xfzg3a87adygk8t8hpg3kcqwcxako
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 6355120017
X-HE-Tag: 1796973661-475464
X-HE-Meta: U2FsdGVkX1/mAbWXSIqTy5O8bnySzjxy8DLp1VbsCTL1z2g4KnHJEdUXOg+Z3tNqM40PmCSSRHY4SynZzdW/duDd7HBBmKGapOeMXy9y3bB5NQW3OjeP1ntdN7vBWv5xCzDY4DUEqJkqf3a6jd12isG1JC+9itQ9vnFfq9Oomsh3JmwwcFOZ8F3Av6gPCVQPNHJ78ndteN6UBx3YR7NoEcT13bDW3Nktphn4I1nz7uoiSRxEJ9HARmbN4F3J4GlQF7TS3cBeZMD/Wd6up23QH5U4Z2TZLGygkZ9bEaQ9UE/r6NOCGRmMQhILWVKP3qnEz3qZTyYX8Oc6dD0Jjk/ui/nE754BMAppCH1KFjX3T7lpjzhR18fS3LbSwqfj1kMlEchU6lbPR+G2pFG0xRbdup5JIKERNbPzOlCIrhKhFLk+T8WeU+Z2DLWToKz/MDxpngixlGMyTSaYL2Fmvww+4YF2OqzcP3b8ge2/pVR4YRUUhz8DNgJ0Xw9MT5aEyZNKL2chj0YkOrCkqclwbfOGhs7/c+CimGX+QmU78Z/9RMZq3IeLJF6Z1wAj/Xh4EwcCjpnuUJIOuW08xMlns8E377EUvclZAwum3NuiFbCDScP+8+EzFl99kEagxL2Cry7mRqSalg5Ja+heYpbx40a6CxaCy8B/GqbyOxg2dNBm/G8VOvbtn2ohB5D/r9IFyK8fQ32BxCAKOnYGhMv/yyx0ogNGV9jt7I64PerntslsN77fSjwqlU6OcGNDfDyrBCDEjLTVx5ey9h/YcR2NpQ4EPxfCN+iBVdmsoWNwcGVsHeaaPK802wlVVl1RdaHrwmJocBL48h2m6QVzwCTfEbM4EtkI+0flyJXINyWoKAOTD6H8vz1E3CzUOq/z5NBwEj/Vd0OnETrB/261+XE1MVNlEKnq6hOyvsHnC8QMkKALbeCt8B6ibrT1f5w0clCiXNYWI2q35v+wEtx+AyLqJat
 aY7SrXbs
 RqXHIIksfN/4IiVfJPRJbTAFv5hYlaFMEELXeJW3MvZYEyh00BU9sxXvmhML65aTeZXtpofi2QSRuCrukfCWbOiCJggjz2SEdKQ2VSX7v6u/wAJqBkRKTYFNXpt4g9DleLB1NfGD8Lbfkd61Xlt4pfcrzJfKuA7G+uIx5wgkH5tAzSPIt7YBVte9CDmsmYwzP60FYeeBYvAJaBeYxSFLboqSPFkKy5IKQKzsd/3FETD9kf+Ts74jVO7jQOjUGrywmtBvSnBgiOma2HUTkvMMYKYc7mMnROtL7iaNhvgrWbA8Pv2yG9wIACzA5jsB3HcqQqlK0lHPVI/ZOWdAn+Kh+a1RL7h776dSTyu3oeWORx45BYzd8PwtAS9X1kJTSTGOGblcjwaeCmWRMTKDsZb5Jpvutq2wrl3oy89pQI+jvypNSzASmc4NM/NpqjXfM3ZVuQoOaijznxYhWG5ij2dG0EOMtkU6QgtSpVJ1r8q8N6ARLYzNJrWBZ01oOFlX8Lh2+0SPY0SxbqeNz3fkO4dkc7pwaLlV/1QrBPKf+32JaS8uR+gV0ktC/UMsonfzqy/pj19J2JEWOuxb6m+sMlDj9YmU3kYBIMLa79jGPsWYHkjBUCkNpPviDDb2w3bpalRivM8A4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

Freeing swap entries is expensive when unmapping a VMA that holds many of
them. swap_range_free() already has the freed slots as one contiguous
range, but it notifies zram one slot at a time, and zram calls zs_free()
for each slot. Every zs_free() takes the class lock, frees an emptied
zspage on its own, and updates pool->pages_allocated, and zram updates
its statistics per slot as well.

This series frees a range of slots together, so the unmapping path does
less work.

Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
handles in one call, frees the emptied zspages after the last class
lock is dropped, and updates pool->pages_allocated once.

Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
frees the handles of the range with zs_free_batch().

Patch3 makes zram update its statistics once per range instead of once
per slot.

Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
the tags of a range in one walk instead of one xa_erase() per slot.

Using the following microbenchmark:

#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#ifndef MADV_PAGEOUT
#define MADV_PAGEOUT 21
#endif

static void die(const char *what)
{
	perror(what);
	exit(1);
}

static double now_ms(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
}

/* About 2.8:1 under lzo-rle, objects in 16 size classes. */
static void fill_data(char *p, size_t bytes)
{
	size_t i, k, n;

	memset(p, 0, bytes);
	for (i = 0; i < bytes; i += 4096) {
		long *q = (long *)(p + i);

		n = 106 + i / 4096 % 16 * 8;
		for (k = 0; k < n; k++)
			q[k] = k * 8 * 2654435761UL;
	}
}

int main(int argc, char **argv)
{
	size_t bytes = (argc > 1 ? strtoul(argv[1], NULL, 10) : 256) << 20;
	volatile char *p;
	double t0, t1;
	size_t i, pages, holes = 0;

	p = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	if (p == MAP_FAILED)
		die("mmap");
	fill_data((char *)p, bytes);
	if (madvise((void *)p, bytes, MADV_PAGEOUT))
		die("madvise");

	if (argc > 2) {
		pages = 1UL << strtoul(argv[2], NULL, 10);
		/* fault in one page after every 2^order pages */
		for (i = pages * 4096; i < bytes; i += (pages + 1) * 4096) {
			p[i] = 1;
			holes++;
		}
	}

	raise(SIGSTOP);	/* ready */
	t0 = now_ms();
	munmap((void *)p, bytes);
	t1 = now_ms();
	printf("%.6f %.6f %.6f holes=%zu runs=%zu\n", t0, t1, t1 - t0,
	       holes, holes + 1);
	return 0;
}

Performance results:

ROCK 5B+ (RK3588: 4x Cortex-A55 at 1.8GHz, 4x Cortex-A76 at 2.4GHz,
performance governor), single process munmap of 256MB on A55:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0     177.84  177.85   1.00x  177.45   1.00x
  order 2     108.14  100.20   1.08x   96.00   1.13x
  order 4      68.97   55.34   1.25x   49.47   1.39x
  order 6      54.34   39.47   1.38x   33.57   1.62x
  full         47.92   33.53   1.43x   27.63   1.73x

1-4 process munmap of 256MB each on A55:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           47.53   33.52   1.42x   27.30   1.74x
  2p           64.52   47.57   1.36x   41.53   1.55x
  3p           80.22   61.48   1.30x   55.29   1.45x
  4p           95.92   76.39   1.26x   69.69   1.38x

Same machine, single process munmap of 256MB on A76:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0      57.39   55.97   1.03x   57.22   1.00x
  order 2      39.59   37.57   1.05x   33.48   1.18x
  order 4      29.87   25.76   1.16x   21.09   1.42x
  order 6      25.08   19.95   1.26x   15.30   1.64x
  full         23.24   17.94   1.30x   13.05   1.78x

1-4 process munmap of 256MB each on A76:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           23.05   17.95   1.28x   13.00   1.77x
  2p           28.18   23.00   1.23x   18.17   1.55x
  3p           33.92   28.49   1.19x   23.93   1.42x
  4p           40.15   34.69   1.16x   29.87   1.34x

x86 (Intel Core i7-14700HX, P-cores locked at 2.1GHz with turbo off),
single process munmap of 256MB:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
                time    time speedup    time speedup
  order 0      16.32   16.29   1.00x   16.26   1.00x
  order 2      13.46   12.21   1.10x   12.25   1.10x
  order 4      11.72   10.42   1.12x   10.55   1.11x
  order 6      10.87    9.58   1.13x    9.54   1.14x
  full         10.36    8.79   1.18x    8.84   1.17x

1-4 process munmap of 256MB each:

  times in ms, speedups over base
                Base     Patch1+2       Patch1+2+3
  mode          time    time speedup    time speedup
  1p           10.34    8.78   1.18x    8.83   1.17x
  2p           18.05   15.09   1.20x   15.18   1.19x
  3p           24.50   21.96   1.12x   22.12   1.11x
  4p           30.42   27.80   1.09x   28.09   1.08x

The speedup drops with more processes because they contend on the
zsmalloc class locks.

I do not have a device with MTE, so patch 4 was measured in QEMU (TCG,
virt with mte=on) by counting the kernel instructions of a single
process munmap of 256MB:

  PROT_MTE, kernel instructions in millions
               P1-3  Patch1-4  change
  order 0    108.90    108.50   -0.4%
  order 2     91.96     86.65   -5.8%
  order 4     79.45     70.75  -11.0%
  order 6     75.45     65.21  -13.6%
  full        74.26     63.86  -14.0%

Hongfeng Chen (4):
  mm/zsmalloc: add zs_free_batch()
  mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
  zram: batch statistics updates when freeing slots
  mm/swap, arm64/mte: add arch_swap_invalidate_range()

 arch/arm64/include/asm/mte.h     |   1 +
 arch/arm64/include/asm/pgtable.h |   9 ++-
 arch/arm64/mm/mteswap.c          |  15 ++++
 drivers/block/zram/zram_drv.c    | 124 ++++++++++++++++++++++++-------
 include/linux/blkdev.h           |   3 +-
 include/linux/pgtable.h          |   3 +-
 include/linux/zsmalloc.h         |   4 +
 mm/swapfile.c                    |  13 ++--
 mm/zsmalloc.c                    |  96 ++++++++++++++++++++----
 9 files changed, 216 insertions(+), 52 deletions(-)


base-commit: 12a7412dbd244ebc4324469c231cf0153513c009
-- 
2.55.0


