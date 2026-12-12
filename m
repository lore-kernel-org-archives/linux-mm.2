Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2519F606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYlcBHXN
Received: by kanga.kvack.org (Postfix)
	id 45EA46B05B4; Sat, 12 Dec 2026 06:06:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 437396B05B5; Sat, 12 Dec 2026 06:06:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D7C76B05B6; Sat, 12 Dec 2026 06:06:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BAA446B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:06:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0D781140C1D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:12 +0000 (UTC)
X-FDA: 85535051784.18.891016A
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf19.hostedemail.com (Postfix) with ESMTP id 236481A000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:06:09 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KYlcBHXN;
	spf=pass (imf19.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797073570;
	b=H1AbazzLMEVneiJ0VXEkB1idbCxMwGrvI5YD8N+1QcP5zlg1V+SpyutNKziVkBmuxUD2OM
	sPmoZhbOzuyfCvB0jg6ULa8iOxJRhBiPk13wTkbkhFnAjmVGMIC+ZRCUbXOlZl0rpurJKj
	CfxmmPE1qikpVOkiqJGL2HBK3DPLEfA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797073570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ot5Ssow0iH4yypiPHxOo3dOwu4F5hVt4ZVQ0kquhHTI=;
	b=Tkk81l+7Okg0vC1CMBg1myO9WMOn1H8bG5w2dMm8DOnsxc1BuDkBNq213LAWO4z8aU0apt
	WBl44eLIAhsNKDUa2xQMmAAfGT85xLrisiLKk5wza9yw5FlHS75b/6hfWI0h0fEEhqnE0F
	gKQJuODZlmspogHPRDFQFEbw+/9ZRhk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KYlcBHXN;
	spf=pass (imf19.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso7235275ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073569; x=1797678369; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ot5Ssow0iH4yypiPHxOo3dOwu4F5hVt4ZVQ0kquhHTI=;
        b=KYlcBHXNP9hnSuYWD6Sr+x18XcBaiGUUNer+9Ya6UlJH03sL/sSxC2UzJit/UIdsKM
         VOOZTz9m85eUh4Gbg6g5UVlc9NLF1qomIfDlUFuOuF35UvjWT/FXrODGM+GoCyU5H+bD
         6qxNU5iy4DmNhdwFO3UT62JKx5zzllXT5pY0HXmljIxkJC+zeHnYJsonDVoLmbr/rbst
         EC3dXLY5DrjDyZoHcvS1foqHvbg0iTMO3YhFCIwJZOAwcjSEb46aGhe6/FhKGjNORRR3
         XJJ83rSHWMUQN/60F+htFEpfMnvvbGBiRddsU7WqJK07m7z2SO2yQBROzPQCa3lrSgK7
         vfxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073569; x=1797678369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ot5Ssow0iH4yypiPHxOo3dOwu4F5hVt4ZVQ0kquhHTI=;
        b=1ZKOBsptR/LBLGW+V9yX/4fJ4wmv+GOWyH9t5l+T+gOaUYYS4q/jy3RrMWr+tPjOiJ
         tE56CkewNsMsKa34G32fCjRydb2GC718Th21CBMXxu5BgUP8aG4PTE0CAiz9atDDRVDv
         wm7KbWS1d5bLoL6AnHPGRUHxQgkEJSsq/raiocsawGacFm7C9gS+1Rqamb6YH4j/AIqJ
         DmT5yDUl57L4ISe7xx9xojqhJlIaIi5Ti+M8IOuyeuJY5Jgsy0lg6r0+KG4MnZjuD3Fi
         h6nLK3KwlM6KTM8ll8xPEPTRZK4DV0EauGuRVlyZOTSvjHROJYI5T5dTgpKnapZe01w5
         VgHw==
X-Forwarded-Encrypted: i=1; AL+hErF/M8WerE8dNZBBkDuN7S68nowH6Wv9nzBvHO09VgzRYDFSRzx2a6FxLsmFfdnwAg7xqBU2wF9dIw==@kvack.org
X-Gm-Message-State: AB4q+uF7QQGMiwy52mMt9/X06POb1j+kfxMdaqVgvAlG0e+k6dXkHXyD
	3TYvplGi84QZM2Xu5+M9uh4viEuv+/fcWeYkb9UYi0c0POE94521liTX
X-Gm-Gg: AZFdTZfaYonTnXXBuxOf/OphghMuhtiAOrhacvlyKmWYEqS4NgQoD6xCI7lqmtbe400
	Cpzv14uSZ7wxu67jPys8r3194pCJ4KSAHGZXCcw+BaQ6T9Z0RsNSa/rCFJkKP/gU8bX59DdelyT
	lfzhSlzF79CtAt+jFyC8sZaFyOvKZQyYQkSl5GP2y1AzZo/uWtYuMywCJVpwT5ZpWZH3FMxFnlL
	LcErnStALEklLtuDLeB38jMEuRLszV62ZqaPrzbi5tu6zkMh7GtcajQeNrWA/deJQ8dVGy5DABD
	qYSGNk2nA6R8CmRtWyBpos/9+KEQp2l5CsiAVdVG2RYI5L/daYgZndY5EE5ehXjX9sC24C8j3c8
	SxNPqYU0tvY3Ul5pt7TwN1u2WQm4QSwKoZvWY/Anfy2cG0dlMQY3g7vO5emNRS0mMcj6eGrL0UL
	hXPA0AreNz+8FBw3ad7QpmY/D+zygl+CK71Y7G2jC0+aQjfWYCWrtJJttsx2VW4mgJYmEA2K7AN
	rhL8UrMygSIqKqIpKG6bt06P5lF0ivURvTPA4E1vnfsz/FjRcv9AHqPcNalD0PdXobU8RRU3FTM
	8jgiS9PW2FWr1XWLonAE4zLZSxrWF8X71492n7qafRzMR8wxeVj4pH0WGmhuoO1IN9w=
X-Received: by 2002:a17:902:d4ce:b0:2ef:e32d:b498 with SMTP id d9443c01a7336-2f49f591c47mr10914305ad.73.1797073568480;
        Sat, 12 Dec 2026 03:06:08 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:08 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 2/4] zram: support compression at the granularity of multi-pages
Date: Sat, 12 Dec 2026 19:05:46 +0800
Message-ID: <20261212110548.2540976-3-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 236481A000B
X-Rspam-User:
X-Stat-Signature: yxq5eeceha6cy8yk8wh3mxidhscixgzd
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797073569-385182
X-HE-Meta: U2FsdGVkX19NxQ4i7zdk60aVZAq+5qdTwCBrPNf5ThRcX0tbTm9nHCqRgGGqq+wLxXsdOtR2SPGFKfT0l8LKGhUqkUM4LIw7aLpefsPpszoXwB5eSCjaCnXzF6ufKCLNZYUgdOouWso6OI9lzrpHKsUSrl2ilzMhqcwN/cBiuLkJDpEQph5wPhguAa7yxU87uAPxxGItaa9Cc1/xY6DsXmBiTJexZPzz5ByIyIHzwK/O4fJBXkBW+9bnVfMF/kTAzF2w5IlCeHIv43GKKnHy92cdpt2UAVo0hqVtmf+QDnJcb9Fwe5g7VrNfAbWc4VvjWHUSOiSJfX2LcglySsHWyC8dpjGYN9S5DVGS+OtRWrw9VIash8D3DG3RK5Qm63Y5XbAPAYiaxg+4mmExMTfERb+KIhnj3esvgHOX0vJM1TQ+y8BJYfqHSHHzFIoDK4klohfLN3cqGXhKhKuLHhUjeGyMsgyTqnCAWyuDMmH6dfSi3tgbbnkWxuRa4oJRklYSzoJ9HY91ggZfm4BSTo0kmekVySbUoiz4TIQYKhzv4owqGQVCsF2rzZ4ny/juFyRJYbaO3OxM36n35d+CXuhgVSKmKzvVtFDCxF0mHkX/vgjlZRDjghxv+vmKdLgvLo9jmahAFSxc5rofI2HS+UpD6WR/gp/Z0ne9+vzZONKZK14eD+cxrP0DFdWDv6YpLIt8TKT/eU/hVPOsNg/aiA02pG3MzRKUJlRXZKJAVoi9ADf3bwLfHC7Qs+xuFoacHePK4oxeQlrvAmMydu0gZ4PSsKxSyWfEk+T0zUbWNm0Xp+7I6uJ6+HaWU7fZ4QKadOlcLTf8MlgtbA/QJp/HRfZ+OxgQm6M/nh3Zq3Wr7KNSRJ7thYthgMZF5JWyzQW+lzbgTDTnVdFnbEJF+cMrf1rPy8DwMSmdVUX2+0gEBXPYfCKx9mz6t1pVQdJ7OqBpKUGnJBuRl4DqhUf76YEKKMa
 QmLfqpBd
 IHuEHabmt5P6WlYj4FqHA39/efiCUkgTIRcRHkk1DOxyYi2uFTwI1mOvd2QwTxiKSQH7QKU+wvEJnwhLzvkCTYcB37679zq7qyziEN0ebk04G2UApgo89eEKJJirgWCiA8AVGmpQGuCgfiQD7yiA4ujejzylp7kNqG4TYOOuh8TiJA3gsuNw1SASkNhMQG9jL6h/zEmaImieEB6y78OBnyDTD4ZuvDwvvjO0KjTxBGU9UkIMvipMTMV01yS0XCtDhyc6Bfxz5wgzxICi3NWG34p3AddniKolxqD94BBIxWRyyIHvb1OqZ4pnL1No1GbooD062q1ErSQ0px2AQcvwPlK763NgrWMf3QmTfZQ4RKmZlxqRSnXfKHhn8/vDcI8l3fyyIIbokCN1fj3vmiz6/FSqX9ruNcCHIauMvjPkrfU9UCcdCjX5qDJYn4f1lUV4ZBq6CVe8FaPr83RT+z04A5uvEdL7CJ/HvR9SNlYH8YnwDTcW4Xk9PRA1k65/mgW6KH/yzaN7J+c/ih+e82uBS18JE7+7i4OB5cGaFxgexOZNWPEb/7zmH0j49c6li4U2MYTWV7zBinbqt8aZPW9mMScPkOAJ2iQvo1WDnx6sB8hlzSyYhnKe4XSXgxfcTbKRKKjDt8RVb04s0ZgoHn5HhBx1d+llcjLO6y3pQmjWNPbdSlxoT4lsENy8lhDvg3iUh91B3Mn2+JR23lxdvuVxrkgsXpD6ZZSmoZSTwfhQgZEI9aU2txlyR4jlK06BjziMx3wwb4UR90k57m6oKeU57L1l0YNPtog1UswDprV5oyghMFrQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tangquan Zheng <zhengtangquan@oppo.com>

Currently, when a large folio with nr_pages is submitted to zram, it is
divided into nr_pages parts for compression and storage individually.
By transitioning to a higher granularity, we can notably enhance
compression ratios while simultaneously reducing CPU consumption.

This patch introduces the capability for large folios to be divided
based on the granularity specified by ZSMALLOC_MULTI_PAGES_ORDER, which
defaults to 2. For instance, for folios sized at 128KiB, compression
will occur in eight 16KiB multi-pages.

Every slot operation resolves its index to the aligned head slot, the
slot whose index is a multiple of ZCOMP_MULTI_PAGES_NR, and serializes
on that head slot's bit-lock.

A multi-page group is the compound slot formed by the
ZCOMP_MULTI_PAGES_NR slots that start at an aligned head.  The head slot
holds the handle of the group's multi-page object, and every slot that
still references that object carries ZRAM_COMP_MULTI_PAGES.  The last
slot to drop the flag releases the object through the head.

Multi-page group (order 2, 4 slots):
+-------------+-------------+-------------+-------------+
|   slot 0    |   slot 1    |   slot 2    |   slot 3    |
|  [ head ]   |  [ member ] |  [ member ] |  [ member ] |
+-------------+-------------+-------------+-------------+
       |
       +-- owns the bit-lock and the handle of the group's object

The same slots without a group are independent single-page slots.  They
still share the head slot's bit-lock.

Signed-off-by: Tangquan Zheng <zhengtangquan@oppo.com>
Co-developed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Bo Zhang <zhangbo56@xiaomi.com>
Signed-off-by: Bo Zhang <zhangbo56@xiaomi.com>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 Documentation/ABI/testing/sysfs-block-zram  |  13 +
 Documentation/admin-guide/blockdev/zram.rst |   8 +
 drivers/block/zram/Kconfig                  |  14 +
 drivers/block/zram/zcomp.c                  |  40 +-
 drivers/block/zram/zcomp.h                  |  18 +-
 drivers/block/zram/zram_drv.c               | 890 +++++++++++++++++---
 drivers/block/zram/zram_drv.h               |  45 +
 7 files changed, 882 insertions(+), 146 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..fda6844dc53e 100644
--- a/Documentation/ABI/testing/sysfs-block-zram
+++ b/Documentation/ABI/testing/sysfs-block-zram
@@ -5,6 +5,9 @@ Description:
 		The disksize file is read-write and specifies the disk size
 		which represents the limit on the *uncompressed* worth of data
 		that can be stored in this disk.
+		The value is rounded up to the compression granularity
+		(PAGE_SIZE by default, or PAGE_SIZE << CONFIG_ZSMALLOC_MULTI_PAGES_ORDER
+		when CONFIG_ZRAM_MULTI_PAGES is enabled).
 		Unit: bytes
 
 What:		/sys/block/zram<id>/initstate
@@ -83,6 +86,16 @@ Description:
 		format is not documented intentionally and may change
 		anytime without any notice.
 
+What:		/sys/block/zram<id>/multi_pages_debug_stat
+Date:		September 2026
+Contact:	Tangquan Zheng <zhengtangquan@oppo.com>
+Description:
+		The multi_pages_debug_stat file is read-only and represents
+		debugging statistics for multi-page compression and
+		decompression when CONFIG_ZRAM_MULTI_PAGES is enabled. Its
+		format is not documented intentionally and may change anytime
+		without any notice.
+
 What:		/sys/block/zram<id>/backing_dev
 Date:		June 2017
 Contact:	Minchan Kim <minchan@kernel.org>
diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b127..73ec6d5174d0 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -161,6 +161,10 @@ Set Disksize
 
 Set disk size by writing the value to sysfs node 'disksize'.
 The value can be either in bytes or you can use mem suffixes.
+When CONFIG_ZRAM_MULTI_PAGES is enabled, the disksize is rounded up to the
+multi-page compression granularity (PAGE_SIZE << CONFIG_ZSMALLOC_MULTI_PAGES_ORDER).
+Multi-page compression is mutually exclusive with writeback and recompression,
+and REQ_OP_WRITE_ZEROES is not supported.
 Examples::
 
 	# Initialize /dev/zram0 with 50MB disksize
@@ -255,6 +259,7 @@ comp_algorithm    	RW	show and change the compression algorithm
 algorithm_params	WO	setup compression algorithm parameters
 compact           	WO	trigger memory compaction
 debug_stat        	RO	this file is used for zram debugging purposes
+multi_pages_debug_stat	RO	debugging info for multi-page compression
 backing_dev	  	RW	set up backend storage for zram to write out
 idle		  	WO	mark allocated slot as idle
 ======================  ======  ===============================================
@@ -378,6 +383,7 @@ writeback
 
 With CONFIG_ZRAM_WRITEBACK, zram can write idle/incompressible page
 to backing storage rather than keeping it in memory.
+Note that this feature is not supported when CONFIG_ZRAM_MULTI_PAGES is enabled.
 To use the feature, admin should set up backing device via::
 
 	echo /dev/sda5 > /sys/block/zramX/backing_dev
@@ -496,6 +502,8 @@ know it via /sys/block/zram0/bd_stat's 3rd column.
 recompression
 -------------
 
+Note that this feature is not supported when CONFIG_ZRAM_MULTI_PAGES is enabled.
+
 With `CONFIG_ZRAM_MULTI_COMP`, zram can recompress pages using alternative
 (secondary) compression algorithms. The basic idea is that alternative
 compression algorithm can provide better compression ratio at a price of
diff --git a/drivers/block/zram/Kconfig b/drivers/block/zram/Kconfig
index 402b7b175863..9573b194979f 100644
--- a/drivers/block/zram/Kconfig
+++ b/drivers/block/zram/Kconfig
@@ -145,3 +145,17 @@ config ZRAM_MULTI_COMP
 	  re-compress pages using a potentially slower but more effective
 	  compression algorithm. Note, that IDLE page recompression
 	  requires ZRAM_TRACK_ENTRY_ACTIME.
+
+config ZRAM_MULTI_PAGES
+	bool "Enable multiple pages compression and decompression"
+	depends on ZRAM && ZSMALLOC_MULTI_PAGES
+	depends on !ZRAM_WRITEBACK && !ZRAM_MULTI_COMP
+	help
+	  Initially, zram divided large folios into blocks of nr_pages, each sized
+	  equal to PAGE_SIZE, for compression. This option fine-tunes zram to
+	  improve compression granularity by dividing large folios into larger
+	  parts defined by the configuration option ZSMALLOC_MULTI_PAGES_ORDER.
+
+	  Multi-page compression is currently mutually exclusive with
+	  ZRAM_WRITEBACK and ZRAM_MULTI_COMP (recompression). It also disables
+	  REQ_OP_WRITE_ZEROES support.
diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index adf6d368ae6c..4552102abc29 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -85,6 +85,10 @@ static void zcomp_dstrm_ctx_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	zcomp_dstrm_ctx_free(comp, zstrm);
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	vfree(zstrm->decomp_buf);
+	zstrm->decomp_buf = NULL;
+#endif
 	vfree(zstrm->local_copy);
 	zstrm->local_copy = NULL;
 }
@@ -252,13 +256,13 @@ void zcomp_dstrm_put(struct zcomp *comp, struct zcomp_dstrm *zstrm,
 }
 
 int zcomp_compress(struct zcomp *comp, struct zcomp_cstrm *zstrm,
-		   const void *src, unsigned int *dst_len)
+		   const void *src, unsigned int src_len, unsigned int *dst_len)
 {
 	struct zcomp_req req = {
 		.src = src,
 		.dst = zstrm->buffer,
-		.src_len = PAGE_SIZE,
-		.dst_len = 2 * PAGE_SIZE,
+		.src_len = src_len,
+		.dst_len = 2 * src_len,
 	};
 	int ret;
 
@@ -279,19 +283,20 @@ static int zcomp_decompress_buf(struct zcomp *comp, struct zcomp_dstrm *zstrm,
 }
 
 int zcomp_decompress(struct zcomp *comp, struct zcomp_dstrm *zstrm,
-		     struct scatterlist *sg, unsigned int src_len, void *dst)
+		     enum zcomp_dstrm_mode mode, struct scatterlist *sg,
+		     unsigned int src_len, void *dst, unsigned int dst_len)
 {
 	struct zcomp_req req = {
 		.dst = dst,
 		.src_len = src_len,
-		.dst_len = PAGE_SIZE,
+		.dst_len = dst_len,
 	};
 	void *src;
 	int ret;
 
 	might_sleep();
 	lockdep_assert_held(&zstrm->lock);
-	if (!zcomp_shared_decomp(comp))
+	if (mode == ZCOMP_DSTRM_EXCLUSIVE)
 		lockdep_assert_held(&zstrm->excl_lock);
 
 	if (sg_is_last(sg)) {
@@ -304,7 +309,7 @@ int zcomp_decompress(struct zcomp *comp, struct zcomp_dstrm *zstrm,
 	}
 
 	/* exclusive mode already holds ->excl_lock */
-	if (!zcomp_shared_decomp(comp))
+	if (mode == ZCOMP_DSTRM_EXCLUSIVE)
 		return zcomp_decompress_buf(comp, zstrm, sg, zstrm->local_copy,
 					    &req);
 
@@ -331,6 +336,9 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	struct zcomp_cstrm *cstrm = NULL;
 	struct zcomp_dstrm *dstrm;
 	void *buffer = NULL, *local_copy;
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	void *decomp_buf = NULL;
+#endif
 	int ret;
 
 	/*
@@ -352,7 +360,7 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 		 * the case when compressed size is larger than the original
 		 * one
 		 */
-		buffer = vzalloc(2 * PAGE_SIZE);
+		buffer = vzalloc(2 * ZCOMP_MULTI_PAGES_SIZE);
 		if (!buffer) {
 			zcomp_cstrm_ctx_free(comp, cstrm);
 			return -ENOMEM;
@@ -366,13 +374,24 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 		goto err;
 	}
 
-	local_copy = vzalloc(PAGE_SIZE);
+	local_copy = vzalloc(ZCOMP_MULTI_PAGES_SIZE);
 	if (!local_copy) {
 		zcomp_dstrm_ctx_free(comp, dstrm);
 		ret = -ENOMEM;
 		goto err;
 	}
 
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	/* Scratch buffer for partial multi-page reads (swapin path). */
+	decomp_buf = vzalloc(ZCOMP_MULTI_PAGES_SIZE);
+	if (!decomp_buf) {
+		vfree(local_copy);
+		zcomp_dstrm_ctx_free(comp, dstrm);
+		ret = -ENOMEM;
+		goto err;
+	}
+#endif
+
 	/*
 	 * Publish under the stream locks to serialize with tasks that may
 	 * hold a stale pointer to this CPU's stream across an offline/online
@@ -386,6 +405,9 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 
 	down_write(&dstrm->lock);
 	dstrm->local_copy = local_copy;
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	dstrm->decomp_buf = decomp_buf;
+#endif
 	up_write(&dstrm->lock);
 
 	return 0;
diff --git a/drivers/block/zram/zcomp.h b/drivers/block/zram/zcomp.h
index b9a2b57a649b..1502d94bd624 100644
--- a/drivers/block/zram/zcomp.h
+++ b/drivers/block/zram/zcomp.h
@@ -47,6 +47,15 @@ struct zcomp_ctx {
 	void *context;
 };
 
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+#define ZCOMP_MULTI_PAGES_ORDER	(_AC(CONFIG_ZSMALLOC_MULTI_PAGES_ORDER, UL))
+#define ZCOMP_MULTI_PAGES_NR	(1 << ZCOMP_MULTI_PAGES_ORDER)
+#define ZCOMP_MULTI_PAGES_SIZE	(PAGE_SIZE * ZCOMP_MULTI_PAGES_NR)
+#define MULTI_PAGE_SHIFT (ZCOMP_MULTI_PAGES_ORDER + PAGE_SHIFT)
+#else
+#define ZCOMP_MULTI_PAGES_SIZE	PAGE_SIZE
+#endif
+
 struct zcomp_cstrm {
 	struct mutex lock;
 	/* compression buffer */
@@ -65,6 +74,10 @@ struct zcomp_dstrm {
 	struct mutex excl_lock;
 	/* local copy of handle memory */
 	void *local_copy;
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	/* Temporary buffer for partial multi-page decompression */
+	void *decomp_buf;
+#endif
 	struct zcomp_ctx ctx;
 };
 
@@ -124,8 +137,9 @@ void zcomp_dstrm_put(struct zcomp *comp, struct zcomp_dstrm *zstrm,
 		     enum zcomp_dstrm_mode mode);
 
 int zcomp_compress(struct zcomp *comp, struct zcomp_cstrm *zstrm,
-		   const void *src, unsigned int *dst_len);
+		   const void *src, unsigned int src_len, unsigned int *dst_len);
 int zcomp_decompress(struct zcomp *comp, struct zcomp_dstrm *zstrm,
-		     struct scatterlist *sg, unsigned int src_len, void *dst);
+		     enum zcomp_dstrm_mode mode, struct scatterlist *sg,
+		     unsigned int src_len, void *dst, unsigned int dst_len);
 
 #endif /* _ZCOMP_H_ */
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index b733dd148f23..f528edb53c73 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -53,11 +53,32 @@ static unsigned int num_devices = 1;
  * Pages that compress to sizes equals or greater than this are stored
  * uncompressed in memory.
  */
-static size_t huge_class_size;
+static size_t huge_class_size[ZSMALLOC_TYPE_MAX];
 
 static const struct block_device_operations zram_devops;
 
-static void slot_free(struct zram *zram, unsigned long index);
+static void slot_free(struct zram *zram, unsigned long index, int nr_pages);
+static void slot_free_group(struct zram *zram, unsigned long index,
+			    bool keep_flags, int new_nr_pages);
+
+/*
+ * Multi-page compression treats the ZCOMP_MULTI_PAGES_NR slots that start
+ * at an aligned head as one compound slot, called a multi-page group.
+ * The head slot owns the group's bit-lock and holds the handle of the
+ * group's object in zsmalloc.  A slot that still references that object
+ * carries ZRAM_COMP_MULTI_PAGES.
+ *
+ * Every slot operation resolves its index to the head, so a slot and its
+ * group never end up on two different locks.
+ */
+static inline unsigned long zram_slot_aligned_head(unsigned long index)
+{
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	return index & ~((unsigned long)ZCOMP_MULTI_PAGES_NR - 1);
+#else
+	return index;
+#endif
+}
 
 /*
  * entry locking rules:
@@ -73,7 +94,8 @@ static void slot_free(struct zram *zram, unsigned long index);
  */
 static __must_check bool slot_trylock(struct zram *zram, unsigned long index)
 {
-	unsigned long *lock = &zram->table[index].__lock;
+	unsigned long head = zram_slot_aligned_head(index);
+	unsigned long *lock = &zram->table[head].__lock;
 
 	if (!test_and_set_bit_lock(ZRAM_ENTRY_LOCK_BIT, lock)) {
 		mutex_acquire(&zram->table_lock_map, 0, 1, _RET_IP_);
@@ -86,7 +108,8 @@ static __must_check bool slot_trylock(struct zram *zram, unsigned long index)
 
 static void slot_lock(struct zram *zram, unsigned long index)
 {
-	unsigned long *lock = &zram->table[index].__lock;
+	unsigned long head = zram_slot_aligned_head(index);
+	unsigned long *lock = &zram->table[head].__lock;
 
 	mutex_acquire(&zram->table_lock_map, 0, 0, _RET_IP_);
 	wait_on_bit_lock(lock, ZRAM_ENTRY_LOCK_BIT, TASK_UNINTERRUPTIBLE);
@@ -95,7 +118,8 @@ static void slot_lock(struct zram *zram, unsigned long index)
 
 static void slot_unlock(struct zram *zram, unsigned long index)
 {
-	unsigned long *lock = &zram->table[index].__lock;
+	unsigned long head = zram_slot_aligned_head(index);
+	unsigned long *lock = &zram->table[head].__lock;
 
 	mutex_release(&zram->table_lock_map, _RET_IP_);
 	clear_and_wake_up_bit(ZRAM_ENTRY_LOCK_BIT, lock);
@@ -362,11 +386,12 @@ static inline void zram_fill_page(void *ptr, unsigned long len,
 	memset_l(ptr, value, len / sizeof(unsigned long));
 }
 
-static bool page_same_filled(void *ptr, unsigned long *element)
+static bool page_same_filled(void *ptr, unsigned long *element,
+			     unsigned int page_size)
 {
 	unsigned long *page;
 	unsigned long val;
-	unsigned int pos, last_pos = PAGE_SIZE / sizeof(*page) - 1;
+	unsigned int pos, last_pos = page_size / sizeof(*page) - 1;
 
 	page = (unsigned long *)ptr;
 	val = page[0];
@@ -523,7 +548,7 @@ static ssize_t idle_store(struct device *dev, struct device_attribute *attr,
 static int read_from_zspool_raw(struct zram *zram, struct page *page,
 				unsigned long index);
 static int read_from_zspool(struct zram *zram, struct page *page,
-			    unsigned long index);
+			    unsigned long index, unsigned long page_size);
 
 struct zram_wb_ctl {
 	/* idle list is accessed only by the writeback task, no concurency */
@@ -1132,7 +1157,7 @@ static int zram_writeback_slots(struct zram *zram,
 		if (zram->compressed_wb)
 			err = read_from_zspool_raw(zram, req->page, index);
 		else
-			err = read_from_zspool(zram, req->page, index);
+			err = read_from_zspool(zram, req->page, index, PAGE_SIZE);
 		if (err)
 			goto next;
 		slot_unlock(zram, index);
@@ -1423,8 +1448,9 @@ static int decompress_bdev_page(struct zram *zram, struct page *page,
 	sg_set_page(sg, page, size, 0);
 
 	zstrm = zcomp_dstrm_get(zram->comps[prio], ZCOMP_DSTRM_EXCLUSIVE);
-	ret = zcomp_decompress(zram->comps[prio], zstrm, sg, size,
-			       zstrm->local_copy);
+	ret = zcomp_decompress(zram->comps[prio], zstrm,
+			       ZCOMP_DSTRM_EXCLUSIVE, sg, size,
+			       zstrm->local_copy, PAGE_SIZE);
 	if (!ret) {
 		void *dst = kmap_local_page(page);
 
@@ -2044,6 +2070,31 @@ static ssize_t debug_stat_show(struct device *dev,
 	return ret;
 }
 
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+static ssize_t multi_pages_debug_stat_show(struct device *dev,
+		struct device_attribute *attr, char *buf)
+{
+	struct zram *zram = dev_to_zram(dev);
+	ssize_t ret;
+
+	guard(rwsem_read)(&zram->dev_lock);
+	ret = sysfs_emit(buf,
+			"zram_bio write/read multi_pages count:%8llu %8llu\n"
+			"zram_bio failed write/read multi_pages count: %8llu %8llu\n"
+			"zram_bio partial write/read multi_pages count: %8llu %8llu\n"
+			"multi_pages_miss_free: %8llu\n",
+			zram_stat_read(zram, ZRAM_STAT_BIO_WRITE_MULTI_PAGES),
+			zram_stat_read(zram, ZRAM_STAT_BIO_READ_MULTI_PAGES),
+			(u64)atomic64_read(&zram->stats.multi_pages_failed_writes),
+			(u64)atomic64_read(&zram->stats.multi_pages_failed_reads),
+			zram_stat_read(zram, ZRAM_STAT_BIO_WRITE_MULTI_PAGES_PARTIAL),
+			zram_stat_read(zram, ZRAM_STAT_BIO_READ_MULTI_PAGES_PARTIAL),
+			(u64)atomic64_read(&zram->stats.multi_pages_miss_free));
+
+	return ret;
+}
+#endif
+
 static void zram_meta_free(struct zram *zram, u64 disksize)
 {
 	unsigned long num_pages = disksize >> PAGE_SHIFT;
@@ -2054,7 +2105,7 @@ static void zram_meta_free(struct zram *zram, u64 disksize)
 
 	/* Free all pages that are still in this zram device */
 	for (index = 0; index < num_pages; index++)
-		slot_free(zram, index);
+		slot_free_group(zram, index, false, 1);
 
 	zs_destroy_pool(zram->mem_pool);
 	vfree(zram->table);
@@ -2065,6 +2116,7 @@ static void zram_meta_free(struct zram *zram, u64 disksize)
 static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 {
 	unsigned long num_pages;
+	int i;
 
 	num_pages = disksize >> PAGE_SHIFT;
 	zram->table = vzalloc(array_size(num_pages, sizeof(*zram->table)));
@@ -2078,9 +2130,10 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		return false;
 	}
 
-	if (!huge_class_size)
-		huge_class_size = zs_huge_class_size(zram->mem_pool,
-						ZSMALLOC_TYPE_BASEPAGE);
+	for (i = 0; i < ZSMALLOC_TYPE_MAX; i++) {
+		if (!huge_class_size[i])
+			huge_class_size[i] = zs_huge_class_size(zram->mem_pool, i);
+	}
 
 	lockdep_register_key(&zram->table_lock_key);
 	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
@@ -2089,7 +2142,59 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static void slot_free(struct zram *zram, unsigned long index)
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+
+/*
+ * Count how many of the ZCOMP_MULTI_PAGES_NR slots at @index's aligned
+ * head still carry ZRAM_COMP_MULTI_PAGES, which is the number of live
+ * references to the multi-page group's object.
+ *
+ * The flags are changed under the head slot's lock.
+ */
+static inline int __test_multi_pages_comp(struct zram *zram,
+					 unsigned long index)
+{
+	unsigned long head = zram_slot_aligned_head(index);
+	int i, count = 0;
+
+	for (i = 0; i < ZCOMP_MULTI_PAGES_NR; i++) {
+		/*
+		 * Check the slot's multi-page flag without lock as a hint.
+		 * Callers will recheck while holding the head slot lock.
+		 */
+		if (data_race(READ_ONCE(zram->table[head + i].attr.flags)) &
+		    BIT(ZRAM_COMP_MULTI_PAGES))
+			count++;
+	}
+
+	return count;
+}
+
+static void set_slots_multi_pages(struct zram *zram, unsigned long index,
+				  int nr_pages)
+{
+	int i;
+
+	for (i = 0; i < nr_pages; i++)
+		set_slot_flag(zram, index + i, ZRAM_COMP_MULTI_PAGES);
+}
+#endif
+
+static unsigned int zram_slot_page_size(struct zram *zram, unsigned long index)
+{
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	if (__test_multi_pages_comp(zram, zram_slot_aligned_head(index)))
+		return ZCOMP_MULTI_PAGES_SIZE;
+#endif
+
+	return PAGE_SIZE;
+}
+
+/*
+ * Release the object at @index and subtract @nr_pages from pages_stored.
+ * @nr_pages must match what was accounted when the object was stored.
+ */
+static void slot_free(struct zram *zram, unsigned long index, int nr_pages)
 {
 	struct zs_handle *handle;
 
@@ -2108,7 +2213,7 @@ static void slot_free(struct zram *zram, unsigned long index)
 		 * ZRAM_HUGE flag for deferred decompression path.
 		 */
 		if (!test_slot_flag(zram, index, ZRAM_WB))
-			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
+			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, nr_pages);
 		clear_slot_flag(zram, index, ZRAM_HUGE);
 	}
 
@@ -2124,7 +2229,7 @@ static void slot_free(struct zram *zram, unsigned long index)
 	 */
 	if (test_slot_flag(zram, index, ZRAM_SAME)) {
 		clear_slot_flag(zram, index, ZRAM_SAME);
-		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, 1);
+		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, nr_pages);
 		goto out;
 	}
 
@@ -2137,44 +2242,89 @@ static void slot_free(struct zram *zram, unsigned long index)
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
 out:
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
+	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, nr_pages);
 	zram->table[index].element = 0;
 	set_slot_size(zram, index, 0);
 }
 
+/*
+ * slot_free_group - Release the object of a slot or its compound group.
+ * @zram: the zram device.
+ * @index: slot index within the group.
+ * @keep_flags: true when replacing the object, which keeps the
+ *              ZRAM_COMP_MULTI_PAGES flags on the member slots; false
+ *              when destroying the group, which clears them.
+ * @new_nr_pages: number of pages of the object being installed or freed;
+ *                a full multi-page object claims the whole aligned range.
+ */
+static void slot_free_group(struct zram *zram, unsigned long index,
+			    bool keep_flags, int new_nr_pages)
+{
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	unsigned long head = zram_slot_aligned_head(index);
+	int nr_pages = 1;
+	int i;
+
+	if (__test_multi_pages_comp(zram, head)) {
+		index = head;
+		nr_pages = ZCOMP_MULTI_PAGES_NR;
+		if (!keep_flags) {
+			for (i = 0; i < nr_pages; i++)
+				clear_slot_flag(zram, head + i,
+						ZRAM_COMP_MULTI_PAGES);
+		}
+	}
+
+	slot_free(zram, index, nr_pages);
+
+	/*
+	 * Drop single-page objects left behind by a failed
+	 * zram_slot_free_notify trylock.  A full multi-page object claims
+	 * the whole aligned range even when the head was not a group yet.
+	 */
+	if (new_nr_pages == ZCOMP_MULTI_PAGES_NR) {
+		for (i = 1; i < new_nr_pages; i++)
+			slot_free(zram, head + i, 1);
+	}
+#else
+	(void)new_nr_pages;
+	slot_free(zram, index, 1);
+#endif
+}
+
 static int read_same_filled_page(struct zram *zram, struct page *page,
-				 unsigned long index)
+				 unsigned long index, unsigned long page_size)
 {
 	void *mem;
 
 	mem = kmap_local_page(page);
-	zram_fill_page(mem, PAGE_SIZE, zram->table[index].element);
+	zram_fill_page(mem, page_size, zram->table[index].element);
 	kunmap_local(mem);
 	return 0;
 }
 
 static int read_incompressible_page(struct zram *zram, struct page *page,
-				    unsigned long index)
+				    unsigned long index,
+				    unsigned long page_size)
 {
 	struct scatterlist sg[2];
 	struct zs_handle *handle;
-	void *src, *dst;
+	void *dst;
 
 	handle = &zram->table[index].handle;
-	zs_obj_read_sg_begin(zram->mem_pool, handle, sg, PAGE_SIZE);
+	zs_obj_read_sg_begin(zram->mem_pool, handle, sg, page_size);
 	/* an incompressible object never spans two pages */
-	src = kmap_local_page(sg_page(sg));
 	dst = kmap_local_page(page);
-	copy_page(dst, src);
+	sg_copy_to_buffer(sg, sg_nents(sg), dst, page_size);
 	kunmap_local(dst);
-	kunmap_local(src);
 	zs_obj_read_sg_end(zram->mem_pool, handle);
 
 	return 0;
 }
 
 static int read_compressed_page(struct zram *zram, struct page *page,
-				unsigned long index)
+				unsigned long index,
+				unsigned long page_size)
 {
 	enum zcomp_dstrm_mode mode = ZCOMP_DSTRM_EXCLUSIVE;
 	struct zcomp_dstrm *zstrm;
@@ -2194,7 +2344,8 @@ static int read_compressed_page(struct zram *zram, struct page *page,
 
 	zstrm = zcomp_dstrm_get(zram->comps[prio], mode);
 	dst = kmap_local_page(page);
-	ret = zcomp_decompress(zram->comps[prio], zstrm, sg, size, dst);
+	ret = zcomp_decompress(zram->comps[prio], zstrm, mode, sg, size, dst,
+			       page_size);
 	kunmap_local(dst);
 	zcomp_dstrm_put(zram->comps[prio], zstrm, mode);
 	zs_obj_read_sg_end(zram->mem_pool, handle);
@@ -2235,28 +2386,38 @@ static int read_from_zspool_raw(struct zram *zram, struct page *page,
  * Corresponding ZRAM slot should be locked.
  */
 static int read_from_zspool(struct zram *zram, struct page *page,
-			    unsigned long index)
+			    unsigned long index, unsigned long page_size)
 {
 	if (test_slot_flag(zram, index, ZRAM_SAME) ||
 	    !zs_handle_is_allocated(&zram->table[index].handle))
-		return read_same_filled_page(zram, page, index);
+		return read_same_filled_page(zram, page, index, page_size);
 
 	if (!test_slot_flag(zram, index, ZRAM_HUGE))
-		return read_compressed_page(zram, page, index);
+		return read_compressed_page(zram, page, index, page_size);
 	else
-		return read_incompressible_page(zram, page, index);
+		return read_incompressible_page(zram, page, index, page_size);
 }
 
-static int zram_read_page(struct zram *zram, struct page *page,
-			  unsigned long index, struct bio *parent)
+static int zram_read_page_size(struct zram *zram, struct page *page,
+			       unsigned long index, struct bio *parent,
+			       unsigned long page_size)
 {
 	int ret;
 
 	slot_lock(zram, index);
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	/*
+	 * A slot under swapin is alive in the swap layer, so the allocator
+	 * cannot hand it out to another swapout.  A concurrent swapout
+	 * cannot free this slot through zram write while it is being read.
+	 */
+	WARN_ON_ONCE(page_size != PAGE_SIZE &&
+		     !__test_multi_pages_comp(zram, index));
+#endif
 	mark_slot_accessed(zram, index);
 	if (!test_slot_flag(zram, index, ZRAM_WB)) {
 		/* Slot should be locked through out the function call */
-		ret = read_from_zspool(zram, page, index);
+		ret = read_from_zspool(zram, page, index, page_size);
 		slot_unlock(zram, index);
 	} else {
 		unsigned long blk_idx = zram->table[index].blk_idx;
@@ -2272,6 +2433,12 @@ static int zram_read_page(struct zram *zram, struct page *page,
 	return ret;
 }
 
+static int zram_read_page(struct zram *zram, struct page *page,
+			  unsigned long index, struct bio *parent)
+{
+	return zram_read_page_size(zram, page, index, parent, PAGE_SIZE);
+}
+
 /*
  * Use a temporary buffer to decompress the page, as the decompressor
  * always expects a full page for the output.
@@ -2300,112 +2467,194 @@ static int zram_bvec_read(struct zram *zram, struct bio_vec *bvec,
 }
 
 static int write_same_filled_page(struct zram *zram, unsigned long fill,
-				  unsigned long index)
+				  unsigned long index, int nr_pages)
 {
-	slot_lock(zram, index);
-	slot_free(zram, index);
+	slot_free_group(zram, index, true, nr_pages);
 	set_slot_flag(zram, index, ZRAM_SAME);
 	zram->table[index].element = fill;
 	mark_slot_accessed(zram, index);
-	slot_unlock(zram, index);
 
-	zram_stat_add(zram, ZRAM_STAT_SAME_PAGES, 1);
-	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
+	zram_stat_add(zram, ZRAM_STAT_SAME_PAGES, nr_pages);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, nr_pages);
 
 	return 0;
 }
 
 static int write_incompressible_page(struct zram *zram, struct page *page,
-				     unsigned long index)
+				     unsigned long index, unsigned int page_size,
+				     int nr_pages)
 {
+	struct zs_handle *tmp;
 	void *src;
 	int ret;
 
-	slot_lock(zram, index);
-	slot_free(zram, index);
+	/* Same replace-after-success pattern as write_compressed_page(). */
+	tmp = kzalloc_obj(struct zs_handle, GFP_NOIO);
+	if (!tmp)
+		return -ENOMEM;
+
 	src = kmap_local_page(page);
-	ret = zs_store(zram->mem_pool, &zram->table[index].handle, src,
-		       PAGE_SIZE, GFP_NOIO | __GFP_NOWARN |
+	ret = zs_store(zram->mem_pool, tmp, src, page_size,
+		       GFP_NOIO | __GFP_NOWARN |
 		       __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
 	kunmap_local(src);
 	if (ret) {
-		slot_unlock(zram, index);
+		kfree(tmp);
 		return ret;
 	}
 
+	slot_free_group(zram, index, true, nr_pages);
+	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle, tmp);
+	kfree(tmp);
+
 	update_used_max(zram);
 
 	set_slot_flag(zram, index, ZRAM_HUGE);
-	set_slot_size(zram, index, PAGE_SIZE);
+	set_slot_size(zram, index, page_size);
 	mark_slot_accessed(zram, index);
-	slot_unlock(zram, index);
 
-	zram_stat_add(zram, ZRAM_STAT_COMPR_DATA_SIZE, PAGE_SIZE);
-	zram_stat_add(zram, ZRAM_STAT_HUGE_PAGES, 1);
-	zram_stat_add(zram, ZRAM_STAT_HUGE_PAGES_SINCE, 1);
-	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
+	zram_stat_add(zram, ZRAM_STAT_COMPR_DATA_SIZE, page_size);
+	zram_stat_add(zram, ZRAM_STAT_HUGE_PAGES, nr_pages);
+	zram_stat_add(zram, ZRAM_STAT_HUGE_PAGES_SINCE, nr_pages);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, nr_pages);
 
 	return 0;
 }
 
-static int zram_write_page(struct zram *zram, struct page *page,
-			   unsigned long index)
+static int write_compressed_page(struct zram *zram, struct page *page,
+				 unsigned long index, struct zcomp_cstrm *zstrm,
+				 unsigned int comp_len, int nr_pages)
 {
-	int ret = 0;
-	unsigned int comp_len;
-	void *mem;
-	struct zcomp_cstrm *zstrm;
-	unsigned long element;
-	bool same_filled;
-
-	mem = kmap_local_page(page);
-	same_filled = page_same_filled(mem, &element);
-	kunmap_local(mem);
-	if (same_filled)
-		return write_same_filled_page(zram, element, index);
+	struct zs_handle *tmp;
+	int ret;
 
-	if (!zram_can_store_page(zram))
+	/*
+	 * Store the new object into a temporary handle first, then free
+	 * the old object and rebind the new object to the slot after
+	 * zs_store() succeeds.  This preserves the old object if
+	 * zs_store() fails.
+	 */
+	tmp = kzalloc_obj(struct zs_handle, GFP_NOIO);
+	if (!tmp)
 		return -ENOMEM;
 
-	zstrm = zcomp_cstrm_get(zram->comps[ZRAM_PRIMARY_COMP]);
-	mem = kmap_local_page(page);
-	ret = zcomp_compress(zram->comps[ZRAM_PRIMARY_COMP], zstrm,
-			     mem, &comp_len);
-	kunmap_local(mem);
-
-	if (unlikely(ret)) {
-		zcomp_cstrm_put(zstrm);
-		pr_err("Compression failed! err=%d\n", ret);
-		return ret;
-	}
-
-	if (comp_len >= huge_class_size) {
-		zcomp_cstrm_put(zstrm);
-		return write_incompressible_page(zram, page, index);
-	}
-
-	slot_lock(zram, index);
-	slot_free(zram, index);
-	ret = zs_store(zram->mem_pool, &zram->table[index].handle,
-		       zstrm->buffer, comp_len,
+	ret = zs_store(zram->mem_pool, tmp, zstrm->buffer, comp_len,
 		       GFP_NOIO | __GFP_NOWARN |
 		       __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
-	zcomp_cstrm_put(zstrm);
 	if (ret) {
-		slot_unlock(zram, index);
+		kfree(tmp);
 		return ret;
 	}
 
+	slot_free_group(zram, index, true, nr_pages);
+	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle, tmp);
+	kfree(tmp);
+
 	update_used_max(zram);
 
 	set_slot_size(zram, index, comp_len);
 	mark_slot_accessed(zram, index);
-	slot_unlock(zram, index);
 
 	/* Update stats */
-	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, 1);
+	zram_stat_add(zram, ZRAM_STAT_PAGES_STORED, nr_pages);
 	zram_stat_add(zram, ZRAM_STAT_COMPR_DATA_SIZE, comp_len);
 
+	return 0;
+}
+
+/*
+ * @zstrm == NULL: caller does not hold the slot lock.  Get the stream,
+ *                 compress, and take the slot lock only around the store.
+ * @zstrm != NULL: caller got @zstrm before taking the slot lock and still
+ *                 holds both.  Do not lock, and do not put @zstrm.
+ */
+static int __zram_write_page(struct zram *zram, struct page *page,
+			     unsigned long index, unsigned int page_size,
+			     struct zcomp_cstrm *zstrm)
+{
+	int ret;
+	void *mem;
+	bool same_filled;
+	bool huge = false;
+	unsigned long element;
+	unsigned int comp_len = 0;
+	bool locked = (zstrm != NULL);
+	int huge_class_idx = ZSMALLOC_TYPE_BASEPAGE;
+	int nr_pages = page_size >> PAGE_SHIFT;
+
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	if (page_size > PAGE_SIZE)
+		huge_class_idx = ZSMALLOC_TYPE_MULTI_PAGES;
+#endif
+
+	mem = kmap_local_page(page);
+	same_filled = page_same_filled(mem, &element, page_size);
+	kunmap_local(mem);
+
+	if (!same_filled) {
+		if (!zram_can_store_page(zram))
+			return -ENOMEM;
+		if (!locked)
+			zstrm = zcomp_cstrm_get(zram->comps[ZRAM_PRIMARY_COMP]);
+		mem = kmap_local_page(page);
+		ret = zcomp_compress(zram->comps[ZRAM_PRIMARY_COMP], zstrm,
+				     mem, page_size, &comp_len);
+		kunmap_local(mem);
+
+		if (unlikely(ret)) {
+			if (!locked)
+				zcomp_cstrm_put(zstrm);
+			pr_err("Compression failed! err=%d\n", ret);
+			return ret;
+		}
+
+		if (comp_len >= huge_class_size[huge_class_idx]) {
+			huge = true;
+			if (!locked) {
+				zcomp_cstrm_put(zstrm);
+				zstrm = NULL;
+			}
+		}
+	}
+
+	if (!locked)
+		slot_lock(zram, index);
+	if (same_filled)
+		ret = write_same_filled_page(zram, element, index, nr_pages);
+	else if (huge)
+		ret = write_incompressible_page(zram, page, index, page_size,
+						nr_pages);
+	else
+		ret = write_compressed_page(zram, page, index, zstrm, comp_len,
+					    nr_pages);
+	if (!locked) {
+		slot_unlock(zram, index);
+		if (zstrm)
+			zcomp_cstrm_put(zstrm);
+	}
+
+	return ret;
+}
+
+static int zram_write_page(struct zram *zram, struct page *page,
+			   unsigned long index, unsigned int page_size)
+{
+	int ret;
+	struct zcomp_cstrm *zstrm;
+
+	if (page_size == PAGE_SIZE)
+		return __zram_write_page(zram, page, index, PAGE_SIZE, NULL);
+
+	zstrm = zcomp_cstrm_get(zram->comps[ZRAM_PRIMARY_COMP]);
+	slot_lock(zram, index);
+	ret = __zram_write_page(zram, page, index, page_size, zstrm);
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	if (!ret)
+		set_slots_multi_pages(zram, index, page_size >> PAGE_SHIFT);
+#endif
+	slot_unlock(zram, index);
+	zcomp_cstrm_put(zstrm);
+
 	return ret;
 }
 
@@ -2424,7 +2673,7 @@ static int zram_bvec_write_partial(struct zram *zram, struct bio_vec *bvec,
 	ret = zram_read_page(zram, page, index, NULL);
 	if (!ret) {
 		memcpy_from_bvec(page_address(page) + offset, bvec);
-		ret = zram_write_page(zram, page, index);
+		ret = zram_write_page(zram, page, index, PAGE_SIZE);
 	}
 	__free_page(page);
 	return ret;
@@ -2435,7 +2684,7 @@ static int zram_bvec_write(struct zram *zram, struct bio_vec *bvec,
 {
 	if (is_partial_io(bvec))
 		return zram_bvec_write_partial(zram, bvec, index, offset);
-	return zram_write_page(zram, bvec->bv_page, index);
+	return zram_write_page(zram, bvec->bv_page, index, PAGE_SIZE);
 }
 
 #ifdef CONFIG_ZRAM_MULTI_COMP
@@ -2523,7 +2772,7 @@ static int recompress_slot(struct zram *zram, unsigned long index,
 	if (comp_len_old < threshold)
 		return 0;
 
-	ret = read_from_zspool(zram, page, index);
+	ret = read_from_zspool(zram, page, index, PAGE_SIZE);
 	if (ret)
 		return ret;
 
@@ -2536,7 +2785,8 @@ static int recompress_slot(struct zram *zram, unsigned long index,
 
 	zstrm = zcomp_cstrm_get(zram->comps[prio]);
 	src = kmap_local_page(page);
-	ret = zcomp_compress(zram->comps[prio], zstrm, src, &comp_len_new);
+	ret = zcomp_compress(zram->comps[prio], zstrm, src, PAGE_SIZE,
+			      &comp_len_new);
 	kunmap_local(src);
 
 	/*
@@ -2589,7 +2839,7 @@ static int recompress_slot(struct zram *zram, unsigned long index,
 	if (ret)
 		return ret;
 
-	slot_free(zram, index);
+	slot_free(zram, index, 1);
 	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle,
 			 &zram->recomp_handle);
 	set_slot_size(zram, index, comp_len_new);
@@ -2676,7 +2926,7 @@ static ssize_t recompress_store(struct device *dev,
 		}
 	}
 
-	if (threshold >= huge_class_size)
+	if (threshold >= huge_class_size[ZSMALLOC_TYPE_BASEPAGE])
 		return -EINVAL;
 
 	guard(rwsem_write)(&zram->dev_lock);
@@ -2750,8 +3000,12 @@ static void zram_bio_discard(struct zram *zram, struct bio *bio)
 {
 	size_t n = bio->bi_iter.bi_size;
 	unsigned long index = bio->bi_iter.bi_sector >> SECTORS_PER_PAGE_SHIFT;
-	u32 offset = (bio->bi_iter.bi_sector & (SECTORS_PER_PAGE - 1)) <<
+	unsigned long head = zram_slot_aligned_head(index);
+	u32 page_offset = (bio->bi_iter.bi_sector & (SECTORS_PER_PAGE - 1)) <<
 			SECTOR_SHIFT;
+	unsigned int page_size;
+	unsigned long data_head;
+	u32 offset;
 
 	/*
 	 * zram manages data in physical block size units. Because logical block
@@ -2762,49 +3016,369 @@ static void zram_bio_discard(struct zram *zram, struct bio *bio)
 	 * and re-compressing and then re-storing it, this isn't reasonable
 	 * because our intent with a discard request is to save memory.  So
 	 * skipping this logical block is appropriate here.
+	 *
+	 * For a multi-page group, the offset can be inside a
+	 * ZCOMP_MULTI_PAGES_SIZE object.  We also do not want to read part
+	 * of the object and re-compress it, so skip the whole group.
 	 */
+	slot_lock(zram, head);
+	page_size = zram_slot_page_size(zram, index);
+	data_head = page_size == PAGE_SIZE ? index : head;
+	offset = page_offset + ((index - data_head) << PAGE_SHIFT);
+
 	if (offset) {
-		if (n <= (PAGE_SIZE - offset))
+		if (n <= page_size - offset) {
+			slot_unlock(zram, head);
 			goto end_bio;
-
-		n -= (PAGE_SIZE - offset);
-		index++;
+		}
+		n -= page_size - offset;
+		index = data_head + (page_size >> PAGE_SHIFT);
 	}
+	slot_unlock(zram, head);
 
 	while (n >= PAGE_SIZE) {
-		slot_lock(zram, index);
-		slot_free(zram, index);
-		slot_unlock(zram, index);
-		zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
-		index++;
-		n -= PAGE_SIZE;
+		head = zram_slot_aligned_head(index);
+		slot_lock(zram, head);
+		page_size = zram_slot_page_size(zram, index);
+		data_head = page_size == PAGE_SIZE ? index : head;
+		if (n < page_size) {
+			/* the request ends inside this object, leave it alone */
+			slot_unlock(zram, head);
+			break;
+		}
+		slot_free_group(zram, index, false, page_size >> PAGE_SHIFT);
+		slot_unlock(zram, head);
+		zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE,
+			      page_size >> PAGE_SHIFT);
+		index = data_head + (page_size >> PAGE_SHIFT);
+		n -= page_size;
 	}
 
 end_bio:
 	bio_endio(bio);
 }
 
+static int zram_bio_read_one_page(struct zram *zram, struct bio *bio,
+				  struct bvec_iter *iter)
+{
+	unsigned long index = iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
+	u32 offset = (iter->bi_sector & (SECTORS_PER_PAGE - 1)) << SECTOR_SHIFT;
+	struct bio_vec bv = bio_iter_iovec(bio, *iter);
+	int ret;
+
+	bv.bv_len = min_t(u32, bv.bv_len, PAGE_SIZE - offset);
+	ret = zram_bvec_read(zram, &bv, index, offset, bio);
+	if (ret < 0)
+		return ret;
+	flush_dcache_page(bv.bv_page);
+	bio_advance_iter_single(bio, iter, bv.bv_len);
+	return 0;
+}
+
+static int zram_bio_write_one_page(struct zram *zram, struct bio *bio,
+				   struct bvec_iter *iter)
+{
+	unsigned long index = iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
+	u32 offset = (iter->bi_sector & (SECTORS_PER_PAGE - 1)) << SECTOR_SHIFT;
+	struct bio_vec bv = bio_iter_iovec(bio, *iter);
+	int ret;
+
+	bv.bv_len = min_t(u32, bv.bv_len, PAGE_SIZE - offset);
+
+	ret = zram_bvec_write(zram, &bv, index, offset);
+	if (ret < 0)
+		return ret;
+
+	bio_advance_iter_single(bio, iter, bv.bv_len);
+
+	return 0;
+}
+
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+
+static inline bool is_multi_pages_partial_io(struct bio_vec *bvec)
+{
+	return bvec->bv_len != ZCOMP_MULTI_PAGES_SIZE;
+}
+
+static int zram_read_partial_from_zspool(struct zram *zram, struct bio_vec *bvec,
+					unsigned long index, int offset)
+{
+	struct zs_handle *handle = &zram->table[index].handle;
+	struct zcomp_dstrm *zstrm;
+	struct scatterlist sg[2];
+	unsigned int size;
+	void *src, *dst;
+	u32 prio;
+	int ret;
+	unsigned long page_size = ZCOMP_MULTI_PAGES_SIZE;
+
+	if (test_slot_flag(zram, index, ZRAM_SAME) ||
+	    !zs_handle_is_allocated(handle)) {
+		void *mem;
+
+		mem = kmap_local_page(bvec->bv_page);
+		zram_fill_page(mem + bvec->bv_offset, bvec->bv_len,
+			       zram->table[index].element);
+		kunmap_local(mem);
+		return 0;
+	}
+
+	size = get_slot_size(zram, index);
+	zs_obj_read_sg_begin(zram->mem_pool, handle, sg, size);
+
+	if (size == page_size) {
+		src = kmap_local_page(sg_page(sg));
+		dst = kmap_local_page(bvec->bv_page);
+		memcpy(dst + bvec->bv_offset, src + offset, bvec->bv_len);
+		kunmap_local(dst);
+		kunmap_local(src);
+		ret = 0;
+	} else {
+		prio = get_slot_comp_priority(zram, index);
+		zstrm = zcomp_dstrm_get(zram->comps[prio],
+					ZCOMP_DSTRM_EXCLUSIVE);
+		ret = zcomp_decompress(zram->comps[prio], zstrm,
+				       ZCOMP_DSTRM_EXCLUSIVE, sg, size,
+				       zstrm->decomp_buf, page_size);
+		if (!ret) {
+			dst = kmap_local_page(bvec->bv_page);
+			memcpy(dst + bvec->bv_offset,
+			       zstrm->decomp_buf + offset, bvec->bv_len);
+			kunmap_local(dst);
+		}
+		zcomp_dstrm_put(zram->comps[prio], zstrm,
+				ZCOMP_DSTRM_EXCLUSIVE);
+	}
+	zs_obj_read_sg_end(zram->mem_pool, handle);
+
+	return ret;
+}
+
+static int zram_bvec_read_multi_pages_partial(struct zram *zram,
+					      struct bio_vec *bvec,
+					      unsigned long index, int offset,
+					      struct bio *bio)
+{
+	int ret;
+
+	slot_lock(zram, index);
+	/*
+	 * Same as zram_read_page_size(): a slot under swapin is alive in
+	 * the swap layer and cannot be freed by a concurrent swapout.
+	 */
+	WARN_ON_ONCE(!__test_multi_pages_comp(zram, index));
+	mark_slot_accessed(zram, index);
+
+	if (!test_slot_flag(zram, index, ZRAM_WB)) {
+		ret = zram_read_partial_from_zspool(zram, bvec, index, offset);
+		slot_unlock(zram, index);
+	} else {
+		unsigned long blk_idx = zram->table[index].blk_idx;
+
+		slot_unlock(zram, index);
+		ret = read_from_bdev(zram, bvec->bv_page, index, blk_idx, bio);
+	}
+
+	if (WARN_ON(ret < 0))
+		pr_err("Decompression failed! err=%d, page=%lu offset=%d\n",
+		       ret, index, offset);
+	if (!ret)
+		zram_stat_add(zram, ZRAM_STAT_BIO_READ_MULTI_PAGES_PARTIAL, 1);
+
+	return ret;
+}
+
+static int zram_bvec_read_multi_pages(struct zram *zram, struct bio_vec *bvec,
+				      unsigned long index, int offset,
+				      struct bio *bio)
+{
+	if (is_multi_pages_partial_io(bvec))
+		return zram_bvec_read_multi_pages_partial(zram, bvec, index,
+							  offset, bio);
+
+	return zram_read_page_size(zram, bvec->bv_page, index, bio,
+				   ZCOMP_MULTI_PAGES_SIZE);
+}
+
+static int zram_bvec_write_multi_pages_partial(struct zram *zram,
+					       struct bio_vec *bvec,
+					       unsigned long index, int offset,
+					       struct bio *bio)
+{
+	struct page *page;
+	void *src, *dst;
+	unsigned int first, last, i;
+	int ret;
+	struct zcomp_cstrm *zstrm;
+
+	page = alloc_pages(GFP_NOIO | __GFP_COMP, ZCOMP_MULTI_PAGES_ORDER);
+	if (!page)
+		return -ENOMEM;
+	zstrm = zcomp_cstrm_get(zram->comps[ZRAM_PRIMARY_COMP]);
+
+	/*
+	 * Recheck the MULTI flags under the slot lock.  The multi-page
+	 * group may have been released since the hint.  If so, let the
+	 * caller retry this position through the single-page path.
+	 */
+	slot_lock(zram, index);
+	if (!__test_multi_pages_comp(zram, index)) {
+		slot_unlock(zram, index);
+		zcomp_cstrm_put(zstrm);
+		__free_pages(page, ZCOMP_MULTI_PAGES_ORDER);
+		return -EAGAIN;
+	}
+	mark_slot_accessed(zram, index);
+
+	ret = read_from_zspool(zram, page, index, ZCOMP_MULTI_PAGES_SIZE);
+	if (!ret) {
+		src = kmap_local_page(bvec->bv_page);
+		dst = kmap_local_page(page);
+		memcpy(dst + offset, src + bvec->bv_offset, bvec->bv_len);
+		kunmap_local(dst);
+		kunmap_local(src);
+
+		zram_stat_add(zram, ZRAM_STAT_BIO_WRITE_MULTI_PAGES_PARTIAL, 1);
+		ret = __zram_write_page(zram, page, index,
+					ZCOMP_MULTI_PAGES_SIZE, zstrm);
+		if (!ret) {
+			first = offset >> PAGE_SHIFT;
+			last = (offset + bvec->bv_len - 1) >> PAGE_SHIFT;
+			for (i = first; i <= last; i++)
+				set_slot_flag(zram, index + i,
+					      ZRAM_COMP_MULTI_PAGES);
+		}
+	}
+	slot_unlock(zram, index);
+	zcomp_cstrm_put(zstrm);
+
+	__free_pages(page, ZCOMP_MULTI_PAGES_ORDER);
+	return ret;
+}
+
+static int zram_bvec_write_multi_pages(struct zram *zram, struct bio_vec *bvec,
+				       unsigned long index, int offset,
+				       struct bio *bio)
+{
+	if (is_multi_pages_partial_io(bvec))
+		return zram_bvec_write_multi_pages_partial(zram, bvec, index,
+							   offset, bio);
+
+	return zram_write_page(zram, bvec->bv_page, index,
+			       ZCOMP_MULTI_PAGES_SIZE);
+}
+
+static int zram_bio_read_group(struct zram *zram, struct bio *bio,
+			       struct bvec_iter *iter)
+{
+	unsigned long page = iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
+	unsigned long index = zram_slot_aligned_head(page);
+	u32 offset = (iter->bi_sector & (SECTORS_PER_MULTI_PAGE - 1)) <<
+		SECTOR_SHIFT;
+	struct bio_vec bv = multi_pages_bio_iter_iovec(bio, *iter);
+	int ret;
+
+	zram_stat_add(zram, ZRAM_STAT_BIO_READ_MULTI_PAGES, 1);
+	bv.bv_len = min_t(u32, bv.bv_len, ZCOMP_MULTI_PAGES_SIZE - offset);
+
+	ret = zram_bvec_read_multi_pages(zram, &bv, index, offset, bio);
+	if (ret < 0) {
+		if (ret != -EAGAIN)
+			atomic64_inc(&zram->stats.multi_pages_failed_reads);
+		return ret;
+	}
+
+	flush_dcache_page(bv.bv_page);
+	bio_advance_iter_single(bio, iter, bv.bv_len);
+	return 0;
+}
+
+static bool zram_want_multi_write(struct zram *zram, struct bio *bio,
+				  struct bvec_iter *iter)
+{
+	unsigned long index = iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
+	u32 offset = (iter->bi_sector & (SECTORS_PER_MULTI_PAGE - 1)) <<
+		SECTOR_SHIFT;
+
+	if ((bio->bi_opf & REQ_SWAP) && !offset &&
+			iter->bi_size >= ZCOMP_MULTI_PAGES_SIZE)
+		return true;
+
+	return __test_multi_pages_comp(zram, index);
+}
+
+static int zram_bio_write_group(struct zram *zram, struct bio *bio,
+				struct bvec_iter *iter)
+{
+	unsigned long page = iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
+	unsigned long index = zram_slot_aligned_head(page);
+	u32 offset = (iter->bi_sector & (SECTORS_PER_MULTI_PAGE - 1)) <<
+		SECTOR_SHIFT;
+	struct bio_vec bv = multi_pages_bio_iter_iovec(bio, *iter);
+	int ret;
+
+	bv.bv_len = min_t(u32, bv.bv_len, ZCOMP_MULTI_PAGES_SIZE - offset);
+
+	zram_stat_add(zram, ZRAM_STAT_BIO_WRITE_MULTI_PAGES, 1);
+	ret = zram_bvec_write_multi_pages(zram, &bv, index, offset, bio);
+	if (ret < 0) {
+		if (ret != -EAGAIN)
+			atomic64_inc(&zram->stats.multi_pages_failed_writes);
+		return ret;
+	}
+	bio_advance_iter_single(bio, iter, bv.bv_len);
+	return 0;
+}
+
+#else /* CONFIG_ZRAM_MULTI_PAGES */
+
+static inline int __test_multi_pages_comp(struct zram *zram,
+					  unsigned long index)
+{
+	return 0;
+}
+
+static inline int zram_bio_read_group(struct zram *zram, struct bio *bio,
+				      struct bvec_iter *iter)
+{
+	return -EAGAIN;
+}
+
+static inline bool zram_want_multi_write(struct zram *zram, struct bio *bio,
+					 struct bvec_iter *iter)
+{
+	return false;
+}
+
+static inline int zram_bio_write_group(struct zram *zram, struct bio *bio,
+				       struct bvec_iter *iter)
+{
+	return -EAGAIN;
+}
+
+#endif
+
 static void zram_bio_read(struct zram *zram, struct bio *bio)
 {
 	unsigned long start_time = bio_start_io_acct(bio);
 	struct bvec_iter iter = bio->bi_iter;
+	int ret;
 
 	do {
 		unsigned long index = iter.bi_sector >> SECTORS_PER_PAGE_SHIFT;
-		u32 offset = (iter.bi_sector & (SECTORS_PER_PAGE - 1)) <<
-				SECTOR_SHIFT;
-		struct bio_vec bv = bio_iter_iovec(bio, iter);
 
-		bv.bv_len = min_t(u32, bv.bv_len, PAGE_SIZE - offset);
+		ret = -EAGAIN;
 
-		if (zram_bvec_read(zram, &bv, index, offset, bio) < 0) {
+		if (__test_multi_pages_comp(zram, index))
+			ret = zram_bio_read_group(zram, bio, &iter);
+		if (ret == -EAGAIN)
+			ret = zram_bio_read_one_page(zram, bio, &iter);
+		if (ret < 0) {
 			atomic64_inc(&zram->stats.failed_reads);
 			bio->bi_status = BLK_STS_IOERR;
 			break;
 		}
-		flush_dcache_page(bv.bv_page);
-
-		bio_advance_iter_single(bio, &iter, bv.bv_len);
 	} while (iter.bi_size);
 
 	bio_end_io_acct(bio, start_time);
@@ -2815,22 +3389,19 @@ static void zram_bio_write(struct zram *zram, struct bio *bio)
 {
 	unsigned long start_time = bio_start_io_acct(bio);
 	struct bvec_iter iter = bio->bi_iter;
+	int ret;
 
 	do {
-		unsigned long index = iter.bi_sector >> SECTORS_PER_PAGE_SHIFT;
-		u32 offset = (iter.bi_sector & (SECTORS_PER_PAGE - 1)) <<
-				SECTOR_SHIFT;
-		struct bio_vec bv = bio_iter_iovec(bio, iter);
-
-		bv.bv_len = min_t(u32, bv.bv_len, PAGE_SIZE - offset);
-
-		if (zram_bvec_write(zram, &bv, index, offset) < 0) {
+		ret = -EAGAIN;
+		if (zram_want_multi_write(zram, bio, &iter))
+			ret = zram_bio_write_group(zram, bio, &iter);
+		if (ret == -EAGAIN)
+			ret = zram_bio_write_one_page(zram, bio, &iter);
+		if (ret < 0) {
 			atomic64_inc(&zram->stats.failed_writes);
 			bio->bi_status = BLK_STS_IOERR;
 			break;
 		}
-
-		bio_advance_iter_single(bio, &iter, bv.bv_len);
 	} while (iter.bi_size);
 
 	bio_end_io_acct(bio, start_time);
@@ -2864,18 +3435,57 @@ static void zram_submit_bio(struct bio *bio)
 static void zram_slot_free_notify(struct block_device *bdev,
 				unsigned long index)
 {
-	struct zram *zram;
-
-	zram = bdev->bd_disk->private_data;
+	struct zram *zram = bdev->bd_disk->private_data;
 
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
+
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	{
+		int nr_multi;
+
+		/*
+		 * slot_trylock() takes the bit-lock of @index's aligned
+		 * head, so this free serializes with every other slot
+		 * operation on the multi-page group.  On failure, skip
+		 * this free, same as the single-page path.
+		 */
+		if (!slot_trylock(zram, index)) {
+			atomic64_inc(&zram->stats.miss_free);
+			if (__test_multi_pages_comp(zram, index))
+				atomic64_inc(&zram->stats.multi_pages_miss_free);
+			return;
+		}
+
+		nr_multi = __test_multi_pages_comp(zram, index);
+		if (!nr_multi) {
+			/*
+			 * No multi-page group here.  @index owns a single-page object,
+			 * or was never written to zram.
+			 */
+			slot_free(zram, index, 1);
+		} else if (nr_multi == 1 &&
+			   test_slot_flag(zram, index,
+					  ZRAM_COMP_MULTI_PAGES)) {
+			/*
+			 * If we hold the last MULTI_PAGE flag, drop it and
+			 * release the head slot.
+			 */
+			slot_free_group(zram, index, false,
+					ZCOMP_MULTI_PAGES_NR);
+		} else {
+			clear_slot_flag(zram, index, ZRAM_COMP_MULTI_PAGES);
+		}
+
+		slot_unlock(zram, index);
+	}
+#else
 	if (!slot_trylock(zram, index)) {
 		atomic64_inc(&zram->stats.miss_free);
 		return;
 	}
-
-	slot_free(zram, index);
+	slot_free(zram, index, 1);
 	slot_unlock(zram, index);
+#endif
 }
 
 static void zram_comp_params_reset(struct zram *zram)
@@ -2958,7 +3568,7 @@ static ssize_t disksize_store(struct device *dev, struct device_attribute *attr,
 		return -EBUSY;
 	}
 
-	disksize = PAGE_ALIGN(disksize);
+	disksize = ALIGN(disksize, ZCOMP_MULTI_PAGES_SIZE);
 	num_pages = disksize >> PAGE_SHIFT;
 	/* Slots are addressed by an unsigned long index */
 	if (!num_pages || ((u64)num_pages << PAGE_SHIFT) != disksize)
@@ -3056,6 +3666,9 @@ static const struct block_device_operations zram_devops = {
 static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+static DEVICE_ATTR_RO(multi_pages_debug_stat);
+#endif
 static DEVICE_ATTR_WO(compact);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
@@ -3100,6 +3713,9 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_io_stat.attr,
 	&dev_attr_mm_stat.attr,
 	&dev_attr_debug_stat.attr,
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	&dev_attr_multi_pages_debug_stat.attr,
+#endif
 #ifdef CONFIG_ZRAM_MULTI_COMP
 	&dev_attr_recomp_algorithm.attr,
 	&dev_attr_recompress.attr,
@@ -3133,9 +3749,13 @@ static int zram_add(void)
 		 * logical blocks in the part of the request range which isn't
 		 * aligned to physical block size.  So we can't ensure that all
 		 * discarded logical blocks are zeroed.
+		 *
+		 * Multi-page compression does not support write zeroes.
 		 */
 #if ZRAM_LOGICAL_BLOCK_SIZE == PAGE_SIZE
+#if !IS_ENABLED(CONFIG_ZRAM_MULTI_PAGES)
 		.max_write_zeroes_sectors	= UINT_MAX,
+#endif
 #endif
 		.features			= BLK_FEAT_STABLE_WRITES |
 						  BLK_FEAT_SYNCHRONOUS,
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 2b48bb7d051a..27138502154a 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -29,6 +29,11 @@
 #define ZRAM_SECTOR_PER_LOGICAL_BLOCK	\
 	(1 << (ZRAM_LOGICAL_BLOCK_SHIFT - SECTOR_SHIFT))
 
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+#define SECTORS_PER_MULTI_PAGE_SHIFT	(MULTI_PAGE_SHIFT - SECTOR_SHIFT)
+#define SECTORS_PER_MULTI_PAGE		(1 << SECTORS_PER_MULTI_PAGE_SHIFT)
+#endif
+
 /*
  * ZRAM is mainly used for memory efficiency so we want to keep memory
  * footprint small and thus squeeze size and zram pageflags into a flags
@@ -38,7 +43,12 @@
  *
  * We use BUILD_BUG_ON() to make sure that zram pageflags don't overflow.
  */
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+#define ZRAM_FLAG_SHIFT (PAGE_SHIFT + CONFIG_ZSMALLOC_MULTI_PAGES_ORDER + 1)
+#else
 #define ZRAM_FLAG_SHIFT (PAGE_SHIFT + 1)
+#endif
+
 
 /* Only 2 bits are allowed for comp priority index */
 #define ZRAM_COMP_PRIORITY_MASK	0x3
@@ -56,6 +66,10 @@ enum zram_pageflags {
 	ZRAM_COMP_PRIORITY_BIT1, /* First bit of comp priority index */
 	ZRAM_COMP_PRIORITY_BIT2, /* Second bit of comp priority index */
 
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	ZRAM_COMP_MULTI_PAGES,	/* references a multi-page group */
+#endif
+
 	__NR_ZRAM_PAGEFLAGS,
 };
 
@@ -106,6 +120,12 @@ enum zram_pcpu_stat {
 	ZRAM_STAT_HUGE_PAGES,		/* no. of huge pages */
 	ZRAM_STAT_HUGE_PAGES_SINCE,	/* no. of huge pages since set up */
 	ZRAM_STAT_NOTIFY_FREE,		/* no. of slot free notifications */
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	ZRAM_STAT_BIO_READ_MULTI_PAGES,		/* multi-page group reads */
+	ZRAM_STAT_BIO_WRITE_MULTI_PAGES,	/* multi-page group writes */
+	ZRAM_STAT_BIO_READ_MULTI_PAGES_PARTIAL,	/* partial multi-page reads */
+	ZRAM_STAT_BIO_WRITE_MULTI_PAGES_PARTIAL,	/* partial multi-page writes */
+#endif
 	NR_ZRAM_PCPU_STATS,
 };
 
@@ -124,6 +144,11 @@ struct zram_stats {
 	atomic64_t bd_reads;		/* no. of reads from backing device */
 	atomic64_t bd_writes;		/* no. of writes from backing device */
 #endif
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+	atomic64_t multi_pages_failed_writes;
+	atomic64_t multi_pages_failed_reads;
+	atomic64_t multi_pages_miss_free;
+#endif
 };
 
 #ifdef CONFIG_ZRAM_MULTI_COMP
@@ -182,4 +207,24 @@ struct zram {
 	struct dentry *debugfs_dir;
 #endif
 };
+
+#ifdef CONFIG_ZRAM_MULTI_PAGES
+#define multi_pages_bvec_iter_offset(bvec, iter)				\
+	(mp_bvec_iter_offset((bvec), (iter)) % ZCOMP_MULTI_PAGES_SIZE)
+
+#define multi_pages_bvec_iter_len(bvec, iter)				\
+	min_t(unsigned int, mp_bvec_iter_len((bvec), (iter)),		\
+	      ZCOMP_MULTI_PAGES_SIZE -					\
+	      multi_pages_bvec_iter_offset((bvec), (iter)))
+
+#define multi_pages_bvec_iter_bvec(bvec, iter)				\
+((struct bio_vec) {							\
+	.bv_page	= bvec_iter_page((bvec), (iter)),		\
+	.bv_len		= multi_pages_bvec_iter_len((bvec), (iter)),	\
+	.bv_offset	= bvec_iter_offset((bvec), (iter)),		\
+})
+
+#define multi_pages_bio_iter_iovec(bio, iter)				\
+	multi_pages_bvec_iter_bvec((bio)->bi_io_vec, (iter))
+#endif
 #endif

