Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C685606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEgKLUG1
Received: by kanga.kvack.org (Postfix)
	id 8E9446B05B1; Sun,  6 Dec 2026 00:29:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C0336B05B6; Sun,  6 Dec 2026 00:29:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D6AB6B05B7; Sun,  6 Dec 2026 00:29:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3A86A6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:29:41 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7F44BC0757
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:29:41 +0000 (UTC)
X-FDA: 85512430962.12.6F87825
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf27.hostedemail.com (Postfix) with ESMTP id AB56940006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:29:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pEgKLUG1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796534979;
	b=0DmvBngUq4kJudKf9oS+OHe+DdBvB6tvspoFk3HhlEWENoh1BVI5g/+o6TiuwA41sCcTmJ
	eV67a5sreFIC/nEUUntRa5ZGxN0jsACD9LEUXT3dp041ooOR0S1SKdV2ablV21TKFHu5BR
	AazyEyxl9V5/KW88B3x4+2uDvm1vh7A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796534979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
	b=1h8nd4U+6D9ManXgvbN2pVOQe+Scl4krSrD1kuHZ+UQsqNA2HULMWlalZMgHHr6d7Tk3o0
	J00+wJvVawawPMd4lcwQoOEUk8ITKRYb9nvKuXPhBPMmJn7RZK1k4aYh/DAzhkI4xzikQh
	jultRAsTlc8imbVYAXCQuoD9f7ImPxQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pEgKLUG1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso887055a12.2
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534978; x=1797139778; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
        b=pEgKLUG19bCVOMX4hmw7QJTVRzTleNQiM9t5Y/hSFjQWJtPXBzhtPWzfXT+f7L8Hj1
         IkrAtZY9+EEJ73hbxTbBsUkb/ERnQC9RrZKgfoC2iN0PtPrQ+7YGlY9tz4GCljdZGVbt
         r1JCJO/CC0iDkVzW2qZ4FVPnRo0Tk23UpTHwviEe1k6fw7H1Crr9YzRy5xbMrddSp3Ms
         JZInVMjHeI7GTnheNY3KPAYHTgS31xlolOx/0N7rVePuBABFM4+Ds75jFVbXFs49SDzw
         ArLWe5aOHea4Dak0QYjg0FUNMu1EgxTeqeUzFqpHeIIGWQB/e76PBkBchDhry+Ddfyr2
         Fmag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534978; x=1797139778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
        b=HZDmV5JdmDXmuZIrBjS06i/tvUJB0e65lqoauAchBgxlBkLur3h0yjxpaey6extsDR
         NJs9CBUAa9GeLbKg4lkEEDS1YDksSUiywcOY6I7UamQZwARIFUyItlv/rYiWXw9QFPNG
         MXI/IXnm9rMNmbP8ZM37Dbal6pqH8wMUZfdPuHrs8XLC3cFX5Hrc1zZMCLDAY3gloroC
         gSkYvrva7HaOU2m17rRC2RhqEcOzO4X07wmISQ2G/+JJtKOaNnREjoaxUQgH/yILVbSu
         wUqbyJeeESdKwO0QSl+GZYblccjLMkkjw0Oyig+RgLKjJ4b+qw3BfguxP5Ak3aeZzyRK
         r7lg==
X-Forwarded-Encrypted: i=1; AL+hErHY8ZBoVnWLzRAzfN9rBe0y7+wf6aV/fhwH79xLdDM2LpszlhuHBkjSd0xwasPNbtaaz5yMFsY3rQ==@kvack.org
X-Gm-Message-State: APuU4Z9ESBr033amFZApwdpvSUopMb6fJFkl4PoBOk/IXRBb4YOOr9Dn
	7G1itSiHL6NswB9bXdFFETRkpJS65xFvkV7BGWLEUPAJvLmW4C287q8J
X-Gm-Gg: AZFdTZdQoVxwD9dHMqL3Tr1CuyN4gxdv1j3E2flNXId3MYsmVhhHbAAhWTGumkhOLSA
	gp50e/GvzzhobbdKUpVbn4mTpIPTWT4fUE7hMBlvJb/ufT+qaRwIV8UC9jOGjxkupN6VduDoFQH
	T4PtMn5mx35Py6RqxP5VOnJWLSgBrtxxlBEITJXi3DxyWeLNCbkzankhmOs96mWCA0+cO60e1jS
	nAytfO/ePisKZPx3zWVUxU+NFsmIJWJGPyL7GZ2OF3Ki5GCbMwSzH42o5tLdJY7ojRAbFimQcFj
	aPXv/5aCECw0dVqwm/qSwE7Z3Qlu3GdHZ63mJVGU82R/q92/WKzrqOwExVijXUNiEwVT5UG1eFk
	l1BdI/1DOYPDC0cTseT5h8DnCfqzqy+K+afqyjukvjDgzXySnNXASCRj95ChJWKxWfXcH/n993n
	Ess+KQXipGrTTkYPzSrbmImbxk7z4vto9g3QeP3rZm9OMeIAo1ubzqK5iM8gcxMWmPgBB2MecAU
	N9yG9BWti/wdKyS1mhzbyDeuSlNqdJsA72nSDTuKaMef8X7kZjAvhXSYf07cYWxt49xnZe83luI
	Y/hKYER6iB9K9PAsNZB+TR5IpEXdVr5F/GW8k/R77WKykqUfQw==
X-Received: by 2002:a05:6a21:7e89:b0:3eb:a7ca:4d78 with SMTP id adf61e73a8af0-4155eaf5380mr5980679637.8.1796534978434;
        Sat, 05 Dec 2026 21:29:38 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm3347478a12.15.2026.12.05.21.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:29:37 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Date: Sun,  6 Dec 2026 13:29:25 +0800
Message-ID: <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org> <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com> <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AB56940006
X-Stat-Signature: 79sgut3yd3tac76s1igjppcmpcsy7qg9
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796534979-679220
X-HE-Meta: U2FsdGVkX18WgyVdopDXf/Tezy2TBnMb4iF676Wqxr4YyAeFViP+Rr53dSPL5R8tZk8XK/+eXQkyTTVLG4ZWCteumOr5J8zCtKF9s6Z8T/vJ2b9Jg4HzUWGi8Rljke3fc6L25R/jhdMjtg+shKnAUqkMiYOM1imqCdWPHf83ZDUENDoq6xM/macCXZMyxfyC3/IKUfGs1hlUvXfbHYlElV8lQ6EUiDKy+CjzptlV4Ho+aI0T3o2ON4/pVaAunSQ1gE1Or+UC9knOsqqd95Z+Jm+Xwgn0Z29yNf+6hG10EFBa+6UsEaFITMDOIrPo8zW6/3uEi35B8XAP9UEoWR2a+GGPWh4SmwJwiZ06ZmF1uwsoljSGdS+QX94AAFHWkJ6BsZ7DJEoRipWTBMV+c/DeSFV0JP+Nqkter08lrSD4TPemMhFXzj/rSnx/I36IntKmredSLulvRYaduk49I8BmMDYKQ0ET7PtjWa0JlqJZi5Nq1Ll9cy4y0GaPDkQMJDuZ2dXqpLN5tOjOuDmpt3Pc/lZw/1Lf1oYLtwXqnZOM7DwfyhvHssW86bde8EZiTrFfRUEPUoQjeMQHkSICwTI9O1rKqU2sFo78pNDRa9DjRl5XrFQ7saSa9IIvxUnWHhm/zR5BC7PgidEq1tEGREmCtN5vvhjn7AStNL9mc8KiJ7fnjUPpjQFTge574enDroOgr95FP6F24CdomfTuGpS3hexcqBhR2llfbftIQAI9zjHXQ8dMcvVwFzP7se0fzi60+WWrwTIZbWeksf3tHHn70rFqMzaKSYiX8A7rpFbP5lpzcEhszHnvFmqrTsHbKr3GD8J6VulrvOO4JelxO9AfTpjXR+sGyA7hdV4WG0Df036pYuBnWp4Jfr9gXoR/zPMXMA/SYh99bP08+oll1jElcIfNoq7fSCWU0D1s6f+emUGj681OY27bWfTiMAt0iD3Tx1zP0JVaueqWlglaTkD
 EOSmW4JO
 jrXUQEqVwrG79yRSfB/iEJRgYjJR6h3BGqwmKLWOvAlcPB2CJ8PuLSaFYfnEadycmr0Mvpl+KHZL0iSprmCo3y3zzE4JvUr2pGLFeKODDYmjylvOJgA0gnegrCeorqpoi/iHZovLM8QRjLgZhyKIPfIQu1bTbq3nEaY0MbEaxNuJ8RvfKXVE9soeXYk52tfHYgv0uAgRfWTggDQFu2bj4FRWlJAZSDup1S30kFBNA4dFdCLc3bB6H+MkwN1x3A69bH69oytyNDmZ1bRyILYVWYTQY0EJmt9suYa5/W+dTD8mIke0biI5LJpkqByTyJKAL8+tug0xW0SenC4KytJ3892seyaxA7FvgB1UZW23g/BzUpkW/j0x+FqF/6bx5bvYFJjt3bpAFV0pj7r8mjLjz9Ozln6eNmI8g96fDiFBACiYZTfhJ8LOQnV8MMjuglY4xt8to2hzqEE/hYPLI64m7z4t8moRMJFuMeSGzyHSDeMmzkhoKyTuMinVozkUMI8n3Ns1MN7oen24HnAjBxqfU5vk7ILhl/F52X0ljOW1EjSG2Mr1mK7EKrBG3xQfmWFe9qLzq5HrYF7LiI4uHLBDoAVKxtEFPjVEgIxPrxpAUeSehYq33QGkzDNlerB7K5pV7OEnaWyCPXwilwAlbDH4rCNUuiCY9879KJZgR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > How about __local64_add() / __local64_sub()?
>
> Makes sense to me, thanks!
>
> > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
>
> I don't think so if there are cross-CPU reads. get_cpu_ptr()
> only disables preemption on the local CPU and doesn't prevent
> other CPUs from concurrently reading the counter. A remote
> CPU could still observe a torn 64-bit value on a 32-bit
> architecture.

Agreed.  How about the below?  It reads the counters under
u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
64-bit u64_stats_sync is empty.

---
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..820e693f0593 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_add(amount, &stats->stat[item]);
+	u64_stats_update_begin(&stats->syncp);
+	__local64_add(amount, &stats->stat[item]);
+	u64_stats_update_end(&stats->syncp);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -115,19 +117,26 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_sub(amount, &stats->stat[item]);
+	u64_stats_update_begin(&stats->syncp);
+	__local64_sub(amount, &stats->stat[item]);
+	u64_stats_update_end(&stats->syncp);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
 static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
 {
 	struct zram_pcpu_stats *stats;
-	s64 sum = 0;
+	unsigned int start;
+	s64 sum = 0, v;
 	int cpu;
 
 	for_each_possible_cpu(cpu) {
 		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
-		sum += local64_read(&stats->stat[item]);
+		do {
+			start = u64_stats_fetch_begin(&stats->syncp);
+			v = local64_read(&stats->stat[item]);
+		} while (u64_stats_fetch_retry(&stats->syncp, start));
+		sum += v;
 	}
 
 	return sum < 0 ? 0 : sum;
@@ -2914,8 +2923,8 @@ static void zram_reset_device(struct zram *zram)
 	zram_destroy_comps(zram);
 	memset(&zram->stats, 0, sizeof(zram->stats));
 	for_each_possible_cpu(cpu)
-		memset(per_cpu_ptr(zram->pcpu_stats, cpu), 0,
-		       sizeof(struct zram_pcpu_stats));
+		memset(per_cpu_ptr(zram->pcpu_stats, cpu)->stat, 0,
+		       sizeof_field(struct zram_pcpu_stats, stat));
 	reset_bdev(zram);
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_limit_enable = false;
@@ -3128,7 +3137,7 @@ static int zram_add(void)
 						  BLK_FEAT_SYNCHRONOUS,
 	};
 	struct zram *zram;
-	int ret, device_id;
+	int ret, device_id, cpu;
 
 	zram = kzalloc_obj(struct zram);
 	if (!zram)
@@ -3139,6 +3148,8 @@ static int zram_add(void)
 		ret = -ENOMEM;
 		goto out_free_dev;
 	}
+	for_each_possible_cpu(cpu)
+		u64_stats_init(&per_cpu_ptr(zram->pcpu_stats, cpu)->syncp);
 
 	ret = idr_alloc(&zram_index_idr, zram, 0, 0, GFP_KERNEL);
 	if (ret < 0)
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 1fbb00dc2c29..311cea397f6b 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -18,6 +18,7 @@
 #include <asm/byteorder.h>
 #include <asm/local64.h>
 #include <linux/rwsem.h>
+#include <linux/u64_stats_sync.h>
 #include <linux/zsmalloc.h>
 
 #include "zcomp.h"
@@ -111,6 +112,7 @@ enum zram_pcpu_stat {
 
 struct zram_pcpu_stats {
 	local64_t stat[NR_ZRAM_PCPU_STATS];
+	struct u64_stats_sync syncp;
 };
 
 struct zram_stats {

