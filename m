Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71F4A606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkFNJgFu
Received: by kanga.kvack.org (Postfix)
	id 6BAAB6B05B6; Thu,  3 Dec 2026 22:56:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 644516B05B7; Thu,  3 Dec 2026 22:56:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50F116B05B8; Thu,  3 Dec 2026 22:56:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1F84F6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:56:54 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A1A8FC025A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:56:53 +0000 (UTC)
X-FDA: 85504939506.08.307F223
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	by imf27.hostedemail.com (Postfix) with ESMTP id C904540006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:56:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UkFNJgFu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796356611;
	b=ViJRvApOCdBrS0XEpLNXwTUr2OlhjfTEmw7INDSxUz+Yv0tmh3UxLBhhoVd4e/kU+10AIT
	P4URNvSgvxuIA1RoSL3wzNeqISt2tP/SsT7S1mlhPKhWKtdaeOhUQxFvJSfHSLyCaEZwq0
	F9NiQK1kHUdAhswIl4Jp8gKLsZpsAmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796356611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
	b=MsR+RqMb1FhYlPV+vpal3j8xM+EP6OCLkYBHiHz7iLz7IWeo9JctOXIVlGCyHQo2ttJJ/N
	0eHphi8aoq/I1R+0lkkfPHYdJkUOuUiZSwEBipw8js+N2OMuckiTazUJ5fr1fdBbGjyMWN
	dIyXrBeZQFU5O1M1EAyowFUFsAK8L/Q=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UkFNJgFu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso873649a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356611; x=1796961411; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
        b=UkFNJgFuCedR7cXVNy7o8NseEyF88yS9kQnZOo8BOJw8UkGiTtYXgOrgdpT/Vv0rJH
         ubcNIez7sz6nfV54Cell11aIjjTvxvoEQOe630vSNVIWbirA+XavcHSmSyPs7aQlC6U8
         czSnL9KaVr1WPOU+v4HA1/xAWJI92xGu0X6bARHae/5Wu5T/CJrMZBYznCwlNUCDO5Sv
         WfzEbE/jcFI2+CgNZaHLENVqg228/BHglyH34zcp6u6EoljEvUApSg5V5N6uA0NCY7EY
         WKz2tXYkZva8bzmtkRexbebtek2aoIbvWTz+EPnUsDUaqVWem+lq30cz54N0SaZvkrtZ
         Fh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356611; x=1796961411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qImcCFDKvj69O0IqtLmyofej9e475Lxj2W8R8AQ1coM=;
        b=F1CRVb1dXPAcesC0d7NJRvYrZM49sXCDgB1SU+Wl0MELyYzTKafXtilfsxS/ikuU5K
         8iwNquwRgRN9myH/6dUarw+dRj7QEALvcPjZxaIQtLF8CoOqgDmDK6ir3BfiOe+RKvOq
         CY/thkMAvsx5KbBfOap8GIRRyWj+YkZ5KAcyBxQc3VmLa+0E+0xGF0K66N53IKA9Nhuc
         9jWMlGjmA4AY+pKK+uQJIBRXYWMqR7+HRV68G3Ima+TtSSSJntke+xfHGhqU1akVeeTL
         8fBzOlDZDgdGu4b1Q1039qyFI9tSb+F8lUaIM/9kZ+McqLAavXAhzadnkG7TMFvScuMm
         Xo0w==
X-Forwarded-Encrypted: i=1; AL+hErHbWTI5wM9gl64UwvXyzHDVJiHXMCuV/kjg9YslPC32YzGTNtp7iLJgE+PRdyy590lJbBtMCbO5BA==@kvack.org
X-Gm-Message-State: APuU4Z8D7RYiJCNhwB/prX0Q4QZgLGI3PxFjV/lPBn9LoPW3P1cZCaZu
	LsiQ2JR8kng581nPUdKboJCb06jKyRH7/j9kmE0O7WI7t89Ix1cRFDhk
X-Gm-Gg: AZFdTZdBeK4tuD3u8/9n8YFsSLDc0A1zVEV3rI4+8GjDSqNxNuGy2AJ6BqnsOIzY5io
	y+Go3S7Y97ccYHCM5xKFuUrTJr8btc+oJrbDh4e3A5QlkiSwrAjrudap8Z4A26n84WJ7b7JqaXV
	7+QaeWbcyoutkKuzQVKsLiT9bc4PcRedD/FB7pyvu585mS0tDJQ8bJTpHDQD2uBuBZjdc4W6UPF
	z2dTEiMZ0/xl0+uuEMKYvz2GWt4YRFli1LyuWw45G+/TlUhruUDQFbI9V/eWIy2sfZ0G9rKEuMS
	jFVmqmOR+lFpXHZ92OUT1sH8fguUCsyXbIkA/Ady5heIAfHbG0am3rlYsiSbI1xnXI5CKLpOlp7
	OTdlYA5zBH0OjnEoa/xPQHcZ6qlceDzTgyeFN3xk+2Y2RAJ/Ba0lDBnPjzRJBbylEFFA7xf6nat
	AxoIJQ2Z6vWAw5RG+D6Cbm0djZl/C59umBDitZmtu1L0JufoFG4oQg3nJrW9VlTagSg4yDLxqNa
	W7y2ePWAH9HwzAA9vfgg5rZ6AIloLPaxmvscr4UTIbxWr+SPKIoIzXnm7jhTvDv6IRWgjM36Gtf
	3Q71sW0vS6e54xmsvDBO5XrgBcOqlLmgd5iWMvxgfzytvXYoww==
X-Received: by 2002:a05:6a21:3293:b0:3e1:9071:acb2 with SMTP id adf61e73a8af0-4156232223cmr575690637.33.1796356610513;
        Thu, 03 Dec 2026 19:56:50 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm499481a12.2.2026.12.03.19.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:56:50 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Barry Song <baohua@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Date: Fri,  4 Dec 2026 11:56:39 +0800
Message-ID: <20261204035642.582133-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123054746.2579253-3-senozhatsky@chromium.org>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3rmwyiqqkc9pno1t9xmzqmiuf7axn4yw
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C904540006
X-HE-Tag: 1796356611-827488
X-HE-Meta: U2FsdGVkX1+Wvayu5bm+Lh0L3OF0y/4ZASvHb512lOknve8HeQ0YwcCCGEKmGbAC+UUd6gtLN1wNApvxzXZIDHX0A4S4dNE9r+IVUHoBqSerKUZmGfz2hslxgicQbWIQBZIHPNjMV4a6Kg6Brqjkgk/l3yMkKshUkqVXki0Xyj+RHx1UQIMDtKtdjBbBv4EX0+bfqp42Cp4b56UPzwaIlXNWhYOXzZC51PAUULqXXnKMK+fpG3xG4p70XQr7LFPl3plHRzjJANBW8x1wPpyebcxTk9WS39NNjGKp6VdP8n2ti8y10Sn3xl/j+mrjEGp5cAxLCQeAZtSNk/Ho0KNEaP2uPOXtdHYGHojmvWV0rq+j6IUx9pzysYpAAS20/4wAgsVbKuChAugVf7WQH1M0kjD3XJC54OeLYgoY2OWjun/TnuAhOZPNe8dOr5/MbXROHX+l4xDlr69Wxl97FvJdACHpYxHN6cnNRO3/tr2oFpzWBLKIwQpkG6f5FEhIs/xwr/dFKKEvFWhh9HjRFn8DcnevI0t7F4CTujJ4j4ghQtKBaiwTeku4lIry/47UUFirdonMGIspFI+B8SOoh9Bom9y/B90gAMaZuw2ua+5I09j1hB2p0/iWnUWnzkDpK0Z31wQ8KBQ+3WIZmhVKRyWh/dL2uTNVFXQQQZml+gacESSv2tS8SdQx5oe3OI0GRqbnWNpfTx459oABNjq2kgQXQRufB1gIBPnI3emoN8sSfqquyq0KKPkLKqg9W7e/t/AnhwJpp5sTuaxH5nqQ02wS/lmKPrtNV+QYPHzL01B14Y+ZITOIB71I5yUcuCQghEb089JjjCtMygPJqD7IWlfQAdsO4ct/LB30KgHcNzb6/ejIM3RgvpIY8mcuuuKOcMnGtaZ7U4ChfvMSRCmgHHzOo+UY4xLB63uUjXR05iPrfezVB2LQdmBz0d//is0PoazIywRFiIfLlmZXduZw+Fp
 db+fsfFM
 Mupv6lvBfwS2M1OmsCj5UcYaPU/cHwbo2apHqntIagi11QNJdn9ognwrIH1ElOGDQC5L4YSElAb6N9u2o6rhXAscf8jiEs7HxRvDA+nSZUG0C/4GKuCK/GK0SMMP3Dq8FPqgnNEUhcVdLEa+Wz5ZUawI1+LwIoHN7mO1hEDPJQHXZ++0eBFo0sIR6KJDm+TovCmm4+dWqKsgFGRzXn2eZstMkuKTHnzXVsxvwRN2OtjK4TKiBvqGb3bTrePCj7Y1nKppa9PNDgWJl1KL2IrEa1QW/buPZ6SiBV43r6AzA0AkEw2Sq2PHGLr6ts9DvPU7wQrULW2+vZtOpEJPXuyfP7wH7EiWTTZfUrbnZee3E4ZkKzdZ2wCjs3MxUfuIHsHLALOwU6KMDVEqEdesjmX8+ko409Q6eBvEJ2X8NRGc0eTrreYEsai8YjNKVyMu604Z3MToiQn5s8kayZ33u2tTjpI8k/bxuruzpXLqm3NYfJQ9ajE9eeYcwOUTa5A5auQhrwmVO3/NP2rlvKF2ddycnYjZlA0Lmtrop/ZKVPl/12vQj/KSFFddv0hfnx7dwW9qA2hkOwDF9+hi21un6HHrTg2LQgeyK9wn/mkfW5+RB9MeXy7OQu/tRi78HFQPU13d7MT8b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
[..]
> +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> +			  s64 amount)
> +{
> +	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> +
> +	local64_add(amount, &stats->stat[item]);
> +	put_cpu_ptr(zram->pcpu_stats);
> +}

On x86 local64_add() is an add without the LOCK prefix, but on arm64,
which has no asm/local.h, it is a full atomic64_add(), and this patch
makes munmap() slower there.

munmap() of 256MB of swapped out memory per process (ms), mm-new and
mm-new with the diff below:

                       mm-new   patched   speed-up
  RK3588 A76  1 proc    23.23     19.94     1.165x
  RK3588 A76  4 procs   40.00     37.86     1.057x
  RK3588 A55  1 proc    47.98     45.84     1.047x
  RK3588 A55  4 procs   95.97     94.73     1.013x
  i7-14700HX  1 proc    10.24     10.22     1.002x
  i7-14700HX  4 procs   30.26     29.89     1.012x

Could you fold something like this in?

---
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..ca4d38cadf77 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_add(amount, &stats->stat[item]);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_sub(amount, &stats->stat[item]);
+	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -127,7 +127,7 @@ static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
 
 	for_each_possible_cpu(cpu) {
 		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
-		sum += local64_read(&stats->stat[item]);
+		sum += READ_ONCE(stats->stat[item]);
 	}
 
 	return sum < 0 ? 0 : sum;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 1fbb00dc2c29..fe6ab482b280 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -16,7 +16,6 @@
 #define _ZRAM_DRV_H_
 
 #include <asm/byteorder.h>
-#include <asm/local64.h>
 #include <linux/rwsem.h>
 #include <linux/zsmalloc.h>
 
@@ -110,7 +109,7 @@ enum zram_pcpu_stat {
 };
 
 struct zram_pcpu_stats {
-	local64_t stat[NR_ZRAM_PCPU_STATS];
+	s64 stat[NR_ZRAM_PCPU_STATS];
 };
 
 struct zram_stats {

