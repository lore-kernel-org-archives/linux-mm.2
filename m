Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C522606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5vxm09k
Received: by kanga.kvack.org (Postfix)
	id B8CED6B00EF; Thu, 17 Dec 2026 00:24:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3BEA6B05B1; Thu, 17 Dec 2026 00:24:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2AB66B05B2; Thu, 17 Dec 2026 00:24:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7B6656B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:24:51 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 097881C278A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:24:51 +0000 (UTC)
X-FDA: 85552335582.26.B27BC5D
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5221AC0005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:24:49 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I5vxm09k;
	spf=pass (imf28.hostedemail.com: domain of flashhhhha@gmail.com designates 74.125.229.136 as permitted sender) smtp.mailfrom=flashhhhha@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797485089;
	b=rCF6LXuHJEj4ckod9/SaJNuXGnA+1yl9hy52b9EaoROU0BjCtEsy+A/UCTKOfmfx4Gv6RQ
	VgWnt5BPLtOGTefqdcb8qpIKkpdbsxPffcCh6zsa8f4THosEa8Axdyd6X1DqENpN8Uu7nH
	Y/Q/vY4tPcbNLOP5OGKBoqcMnXci8bQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797485089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
	b=KzQr50doC+lyyE4wmTS87+3nXtiUPVNKJY+k+WBBiGk1wNRD08XI4RMmGOij2DQH3lNk+z
	DbSMHIA0vcPFCBBIgidWRKxkrBUtV/bQ+5q3g3daSSRwYxnMpJIr0VYNmJoAH13EadBM6P
	FiPWauRGtwVPg8EcEDA8TWNlPby0ESQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I5vxm09k;
	spf=pass (imf28.hostedemail.com: domain of flashhhhha@gmail.com designates 74.125.229.136 as permitted sender) smtp.mailfrom=flashhhhha@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so129437c88.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485088; x=1798089888; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
        b=I5vxm09k0dAkMtVt08TYMAKl4SlZ6MCkbpW0zrvWAKhGEL1VOOU5kkjZbxLqdf9E1j
         R+keevFrRTbnh1jtrvE2LUIYjWDif9n1ToqhuByXU0qWL5xDJaAs0G8WbV1iF1D5brZ8
         d2e6kvMLgWWjSJ8RREeWnG5+du5taRs5n0c4Ogi5IzdcfKUG4oIzJ+fSVofqhNK08TYE
         A8vHtk0ylGlVVU3Xgx4Z9qllv0MN1l6n20DRxxhBersnhNEGrR7ZIxi5b/QrEOWKVa/H
         2C5pnZ+3awL3+m0MBCzAMHA8Jn+LVaWMp9oYFBt0lMDzOTdcxob+fllKnF5cPks0eaPd
         yAyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485088; x=1798089888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
        b=hn/CSwBMAFs5FE8nWA1pmd1KDCkK60HgaA6xLsfLxCFe8APlq3b57jJppfIlP6KJsC
         xFKB8t3y6VL866p8AAzE0urTwbrXysPh6AHveyOTIa6GliNGniiuip+PQktASIa287PC
         KiVGpaYH2OUmLDXBMsInXea+2bBRDGtR/mVrl+ffquZ1VuhCAj7Ta5TDxaTU5eNhCdvN
         wk8/Qjday+fDJuRtZblV+QjBgF+Aio+raoLgjOKMn0TNOseMh905TShPqStdaKXoBXep
         SibPQQVcxkSC+eMkc6dkFpa0O2VYNSA90q9CqyIK4rIFq/3Us2VPQE+LU3n+zacd3Nyl
         oJsg==
X-Forwarded-Encrypted: i=1; AL+hErHX2g7oMjcX0qFgEaM+YgguCINx0RnGWVqmdeUWn3rqMM59k3kH4+XLH732dMgItPFTNfdZqJzvvA==@kvack.org
X-Gm-Message-State: AB4q+uGP0WK6OknKR1E6vSDIYEO1+anKzMIt47NTGTeuMqGSWaB+yKGA
	YjA/t0RSHCM8BIYwJ9xTs9+DDW92HRhbrVAJiI8/aw3Kfrqc/zSJjGKK
X-Gm-Gg: AZFdTZeWGN+KgwJUZ0lB80qJQxOPYjgQB5vPKnFgmC/0JEzTE0AyO5Eb3IdPBhu9uBB
	2NZCHbOTQWSUFjNEqs8NGvbqeXlG4VGl5z+gwEcSKPvs3YoR96meQxJEr2FE6cTK6X3R3jtV/kH
	d1mC7GJLs6yYTC58BruxWUKiE/ADVx4pAd8D0dtJgX7kEc7vHftEd05JG7Y1lPxWVjrbYZqp1ji
	yB6uVhVaA2Uc5rtD2csxtc5knRkESyiQjWFikPZUxT+FWNGBCF88WaGixZ1zYwZ9982RhgX/e/u
	fuwa4quQou6w6lmWu45qPxPQViycrBtw+BQukFqShe5tXiWZW4pBGvK+TjMaDfHFEwlUsN2t5yt
	oj/HuFQVISCeHQV/XWAenoHBeVucDY4ibt4bv7ZKrRsOutOktxtRA0jXWqiF+l7orY3swiWfk0Z
	zPEf/pKJ/gEonsUbNhAAgV73vLoMWBav4X/XOrU7d6xfLbyD43e0kBkYVGfzUJ8hSfmGLu9NNQ2
	Dr6M3W82C/xWnFu7E+oolaFcOIG7XmkIIPBcqP74GYlXY/9t0QunkPITJvxFsGAX2QfBZOBVeKj
	pZpIRSXDZAUiZtdgs3bJi9eM/U2/d4uetJdS8J3kPLQFMUnm2DqG00EEy7LQMA==
X-Received: by 2002:a05:701b:54:10b0:1bb:4ee3:95d2 with SMTP id a92af1059eb24-1bc0948e6e6mr704629c88.21.1797485087841;
        Wed, 16 Dec 2026 21:24:47 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm15636140c88.13.2026.12.16.21.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:24:47 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Brian Geffon <bgeffon@google.com>,
	Richard Chang <richardycc@google.com>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] zram: fix bitmap size truncation for large backing devices
Date: Thu, 17 Dec 2026 13:24:42 +0800
Message-ID: <20261217052442.223608-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5221AC0005
X-Stat-Signature: yuan5be48xjmdnefyffhpnmr3gqogtt6
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797485089-457705
X-HE-Meta: U2FsdGVkX1/NH5AfxcOCLxntSZHQWQMsxic9LHxbN9nVP/qtTVapOE+r5GlVSJ8LsK+OAmjweAXIrHJKa8puQbaedDxFc4EFjIYnx9WgnyYfpZ8TkVMYVFytW+KSiV7z1kk3DWPXNw+eyz9wH8kTuXspRyaPLYP1zH42IGD4+2GkETtSF60qrLxF85dmbEHnuclcCQmp5EuId/T7S4Hn4r6wvNRiaFQPhzDwZxsontumBbPebF049EKHB4shYuM8HIosXhGuVPRtMTTAAq20bzQDjqJeMOxN/GIwP2mtoyGVFWMxmFE/NuHpXQ1gbp/vpcTPE35t7KBuxgZaxc3BSQ3ZNBNWMyRXVQQ5noWlzTrFWiwzkEAgZjeag04vxd7dK7YyMbSN7upzPvSKciSnXF3lKevBCAHFH/3ah1iJq0AY5vxa5ND6wgq9qg7VIH8dlAhmdmwIjxe8LCoP+8FQpUQrb+Q9BhFbQtPkHkBLu0L6MmJk7mTFVxOBnKgn46r5cqr16LV/wV2lR0hkRGNpB0KtYLWNibhyi1WtbFwLFHdmnzta7qM4xSS0pEx7IQS6nvl7EYcwkX+MkyZEDeIdfA9bwH32EDbagwF3q01DY+xXw4CzGvf0VpY2D0bi17WC9nY1KJBJMILyIC5zzMMY2X8Hya/6O80JTb9/Ll0/qShEeAJO0gDpkjsXCfBEA+xh0/QcJl6uOjrFAE2F9+tVBj3j+kZa6uCWSMMdVFiKNtMhXsng+AVuFxajPxPhw0wjYqegiV5Fz0YxAnLtCp4gJfffg5Mrxu8KyEnUQz//P77Zl8WE9i4LPi+Bzijgb1VGV0oIxPP4H3J/jr/oCFA+A+1wi/NKMDBZNC/KNREnerqxH8Ld2FOLLK2JG2Utdd4zcaq5pwFyDbMjv9GxNZ+AohFFcRXX4Vau/4RWHAQ0oyuqs7m93oh8YdZ0M+uhASE9NUawsi+JuXahfFxz2Pc
 7L6s9NGD
 bz8dtk530ME08h+uC22hg5wBZ9HzvnmQJwNLkfCXaOTvIJ8zFwyjZ9wuB118dyfEyYK7pJPPENH+LJ+XNK16tkPfzxRgBLURmv/2LApeRHmmMg2JtikrxYb4Pzd5p/jBUw4dB+v/Q05c5QEnpaFxRqc4xwlBGY3Rn24Zd7BA32Q5SV3T1ILDo68odb9Zcm4w5GU6o4GfkAzNoK6NLYFnGz2BYk0z9wdqNx5xLnVMDuLg2Noxe8JTCXrO63rNQzWfHaSUuC3N0oGm/j1UY/51hbMaeWmTr0tOipO7OyUXKBVe1lvbfZcS2XypHYOdqTATuQWqVeEPRBnNraAWLYhOkt+yTaCWT7X1dJ0AwRELsBZ6KyLkcz962LMXZiXRRXIwr2f83RJAuGsyqUkJp6P0JyF3wllpMBHiOgSV47Bse1jT2dmdRyCH+a1aX7Tzq7i1xA0AjtKxTlTxpXP4qc/Tq094bKmN3bmaI784YHxNzE+43TNQxrHc624CeWKdT/mMvWhIY/jGv7sz9tml6LMnYGX1ynaFvrsCMqRUYy2Metxrxsh2rexCER9gykTnS/OTh7biNq3pnOxRcMvOlvR/l0yKpxc4d3wwl/TJc5YEeFPsaH1DRG7uh52VwW9l7qA+oskwdNwRjbdgzDhJDHuH5PdKoTzgmnLkRokT6eBl0Sukb0ug=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

backing_dev_store() computes the size of the writeback bitmap in an
unsigned int, but keeps the full page count in zram->nr_pages, which
zram_reserve_bdev_block() later passes to find_next_zero_bit().

With 4 KiB pages, a backing device of about 128 TiB or more needs a
bitmap of 4 GiB or more, so bitmap_sz wraps and a much smaller bitmap
can be allocated.  Once the bits that fit in the allocation are used
up, find_next_zero_bit() scans past its end and set_bit() can then
write there.  With a 128 TiB + 1 MiB null_blk device as the backing
device the bitmap is 32 bytes, and writing back 2048 pages triggers:

  BUG: KASAN: slab-out-of-bounds in _find_next_zero_bit+0xe4/0x110
  Read of size 8 at addr ffff8880100871a0 by task zram_bitmap_tes/310
  Call Trace:
   _find_next_zero_bit+0xe4/0x110
   zram_writeback_slots+0x5e0/0xee0
   writeback_store+0x785/0xdf0
   dev_attr_store+0x58/0x80
   ...
  The buggy address is located 0 bytes to the right of
   allocated 32-byte region [ffff888010087180, ffff8880100871a0)

On 32-bit, BITS_TO_LONGS(nr_pages) itself overflows when nr_pages is
above ULONG_MAX - 31, for example with a 16 TiB - 4 KiB backing device,
and the computed size is 0.  When the size is 0 (also a 128 TiB device
on 64-bit), kvzalloc() returns ZERO_SIZE_PTR, which is accepted as the
bitmap and dereferenced on writeback.

Compute the size in 64-bit arithmetic and keep it in a size_t.  On
64-bit such a bitmap exceeds INT_MAX, which kvmalloc() refuses with a
WARN_ON_ONCE().  The size depends only on the backing device chosen by
the administrator, so pass __GFP_NOWARN and let the store fail with
-ENOMEM when the bitmap cannot be allocated.  This also removes the
warning already hit by devices between 64 TiB and 128 TiB, whose
bitmap size fits in an unsigned int but exceeds INT_MAX.

Fixes: 1363d4662a0d ("zram: add free space management in backing device")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on mainline db76e4b3b62c (v7.4-rc7+), before and after this
patch, in QEMU.  Each case writes 8 MiB to zram0 and writes back pages
0-2047.

x86_64 with KASAN, null_blk devices created through configfs:

  backing device         before                       after
  64 MiB, memory_backed  writeback, read-back match   same
  4 TiB                  writeback of 2048 pages      same
  64 TiB + 1 MiB         -ENOMEM, WARN in kvmalloc    -ENOMEM, no warning
  128 TiB                GPF on ZERO_SIZE_PTR bitmap  -ENOMEM, no warning
  128 TiB + 1 MiB        KASAN slab-out-of-bounds     -ENOMEM, no warning

i386, loop devices on sparse tmpfs files:

  64 MiB                 writeback, read-back match   same
  16 TiB - 4 KiB         NULL dereference at 0x10     -ENOMEM, no warning

The (u64) cast does not change the x86_64 code of backing_dev_store().
The patch also applies to mm-stable and mm-unstable, on top of "zram:
fix quadratic writeback bitmap search", with line offsets only.

 drivers/block/zram/zram_drv.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..743234176b9a 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -729,7 +729,7 @@ static ssize_t backing_dev_store(struct device *dev,
 	size_t sz;
 	struct file *backing_dev = NULL;
 	struct inode *inode;
-	unsigned int bitmap_sz;
+	size_t bitmap_sz;
 	unsigned long nr_pages, *bitmap = NULL;
 	int err;
 	struct zram *zram = dev_to_zram(dev);
@@ -773,8 +773,8 @@ static ssize_t backing_dev_store(struct device *dev,
 		goto out;
 	}
 
-	bitmap_sz = BITS_TO_LONGS(nr_pages) * sizeof(long);
-	bitmap = kvzalloc(bitmap_sz, GFP_KERNEL);
+	bitmap_sz = BITS_TO_LONGS((u64)nr_pages) * sizeof(long);
+	bitmap = kvzalloc(bitmap_sz, GFP_KERNEL | __GFP_NOWARN);
 	if (!bitmap) {
 		err = -ENOMEM;
 		goto out;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0


