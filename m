Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7694606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z8WNlMH7
Received: by kanga.kvack.org (Postfix)
	id 2ED7F6B05BD; Tue,  1 Dec 2026 04:07:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5506B05BE; Tue,  1 Dec 2026 04:07:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DAFB6B05BF; Tue,  1 Dec 2026 04:07:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EBE6B6B05BD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:25 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9E736A0DF4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:24 +0000 (UTC)
X-FDA: 85494835608.26.C3E548F
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf27.hostedemail.com (Postfix) with ESMTP id CC72A4000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:22 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Z8WNlMH7;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.48 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116042;
	b=Gyk3z+Ki/mdMzTLMExd1AlSRB+gga1Xg5913oIxRuswiFHuWKLt0iYabiq2nhXW9EOnffF
	rrjgMy4iZE0I+dtk4JToZNqKTscw631jLYyyMcFmAFujgt2V8XlL+9EQ8vNtnqAJDodi1k
	FAHXtuTTNw16Qh+OnNbcyhRv0Ar3RWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
	b=2b+9KlkN7MVNlRs/4epFQmgEyU7MRwU8qe8sO3yeyR2dfpl7UkqbfUPvgpWDCh3QkXZf2K
	seB/ghgxc1Ac7OsMk7xd4pNbvnWb/QgM5+R79XIaOojjiKNFGEXqySD6StAMW4xnbf68Cp
	UHiYstvUXXiE8F+9NgODIN6WJceRZzM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Z8WNlMH7;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.48 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1488023a91.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116042; x=1796720842; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
        b=Z8WNlMH7XzClmjfbZ0SGak1TdX855g5NcJCxn20BzRMiAyJQRkjgJtYwMZpYI9MF55
         PMy6MHA+AvFatr5McAJxaaPBACdJI5jc7dQKYXpXS0jte9n6t+LzEGwLukFxupC70lhG
         3rb2NK9fsJcmQ4etJDYHsjpqHoRgKbSlMhG1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116042; x=1796720842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
        b=cHzGoiFqhHF0bGjUMthlOQSox3P1J9mkz2F8GbHpGdqFweqS7eyuke2llwKR7ucqnk
         b+vpcRo5UC3B2rSXF+HYyAUGjBopl22PL13ZagIuX9R8igyr8TVnsTaCOgtB3kH4y7p8
         KS1g3YP2HR4IV1B866TCN2Dk3ZsUFTVV8GCnZJgv/SwHkDJqEz+iknyFrpx2WIpo9Mk7
         FkD2WZ3YsIm4G3I54fI/ByzSbkyQYOs0/WGjqMemaEelcfemTDZqpDlXQ3bCVKfFTyyf
         BC4Rxj7mQUUU44ngpLOtZVRmMqcWMf9Y7o37nONL/mokNZhPEpHm4+uxZUzzoVXybpMv
         pdtA==
X-Forwarded-Encrypted: i=1; AL+hErG+77CE2tllNU41vv42kyeYGnLGm+1m1Wg/HhtkELzSvKrRmhcmwY3E2PZ2YpM39mZPHwQgoSLvGg==@kvack.org
X-Gm-Message-State: APuU4Z+FZ69eA5a0KLdiDjgvaozqh5Rafc7S/eB3rlGVhn/lH+hxCNlk
	VTNrFI6/B/vCdzaNf0PmKhFq1xBGtYb62Wuh15PU7O/EYs2E3ZaQX5uked4+OoGinA==
X-Gm-Gg: AZFdTZeyOQyDeMBzUlGfpwJw3xJ9DprXWU6qxvpwf0LK9S6kuDTnncYwapEGL13XuWB
	zmCEsFx796EWCHbp9GugXorGdHvBZAGEgpeu7UvfuyLaNsrBboosCK6tWfG5X3L7PZZCweM37i3
	OiF12XteOfiFPOxrlOsj1Pu5YEVFTjUlwV/AxPCsg7Z/o0a5DjGwnWGMfrAR9InNH8Ykzx4d7gE
	+Y9Eig8DY6QgCqu8xi7p4XsumBJGQXsPKFcxaZJyl+b88iRTB4P/08kU6/1QTyhqX6pN3a7/KkH
	P52clIi3loghLnXHwkoLKnpPYddFjK7iBgJfY79F6feHxEs3wc/FcK2/GWScaLw8P/s9dkb5a2N
	gbT7ekhRpBzApKD/ndoR5Y5g5i+2nBUdmTzmaNoaFcEwOhuNPCTR0Ivpy/ET9hLfziWRaGB5Vvj
	VUyz7ClbkrppKxIFHaivl3ppAD3b9sWRj28KeuQgYKv/Vt4h3niU58TdBFZjxFtQrHImDS0OPkK
	JEe6O1NpGymPIkahxwik4FciBMuW+/L3+4udlIrOv4yjPXIO1qwT9ELZOqVFJJ0RMRWwTXwwriK
	YADfR+L15XB+98jTtWvNu0NGX6B6uQe/pteJ09kOb3qBOiMF6lZS7p9hhJgFeGbCc5U5grrAxU8
	+2cZZ06CYZZ2qQK28pw==
X-Received: by 2002:a17:90b:5289:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b41c92c416mr37330861a91.42.1796116041559;
        Tue, 01 Dec 2026 01:07:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:21 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 4/7] zram: remove out label in recompress_store()
Date: Tue,  1 Dec 2026 18:06:37 +0900
Message-ID: <20261201090703.1040645-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CC72A4000E
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: aoxf9wazde1banb3d3fjfdujhadu9473
X-HE-Tag: 1796116042-925714
X-HE-Meta: U2FsdGVkX1/tCx/jwkHC6HJc14Nqo29PcbjJFUxg+dyJRLMfIShw7bXxhHjnPxy0T2smNAgyzQawped9Q1qrsoEyMjxqwoVdkWiUP129mRnNKWXzYSKKIdheDWvbE5w62IsAcUEOWMAc36TRf5f9UU1+I5elOnZGDRxzkTXFTm/9v3DUsIhSXR5AAIjCi4a5jPazXtpE/33RAiIjqHdAA+4KAF2KWPoJ9UkVsm/Ln5jI24S8agkfR5pC5mlbO+JdquOF2W29LJ1o1L+Um0qwdzO5i/yy5ipHRyJmu7/Ws68fDUDvXf4AqBNP+masxu0VshEtNT8BPI/yhC3ao4BT+7kugXDkMTzBXRRtt8Shq6lv56+W/GHxAlTjKIDCEkcW2uxSILOc/Za/KzacLMYQlxRnUfyzyPTxXu421BFBc/AfxyFqIWT5c4JrF/kpVMUGplKJanZMBleiEr9w1u4wNCzdUNxt83UbJq9J+HgvRWr+nr62CAPMjGKerWP0bFLhkM4ROziV3WCdt26oEfw04WCgL6bzCrv+IvfuPc9vToSKFM4FS3OTQPL4I8ekVs0rE7EZYVDILjqgF6TtYFmzL11c09n+7zLoFkQ+lkhV3lpHpaKB3PMyZUDtFTf/xCnyvMZ46mW9EalGNqjh7nUWXPdnPP2ANC0roIF+BXjecR/X5NXiErS46uOH/yyepy7ZPZvzJbnLQoW6tzZCxXWoQZYssAF7uRdb66lzGv/JeKisr/iXSn2+reSVVVEvAZ0k2na20e7JWEbb/qPvRNlknwkdNspdCD76KwNJPRI2dsSxpJ6QozRyuA/sjsPgy6FcA9eXHVtFHkAXRzOV3vDmA7exVstzZT+/xoc9+CD2Q5cQv82PYAmlU2yjDvk4WcD4XPmHNniH6nsvoq+k3Pcta2yeElR5I9Ba96O73wT6FUoc1NjCzBfVoAm3n7YBVJGBSORY3D4QPppNPADE0/a
 oGjFyFam
 VEegQ8PI3vw6KbrRWPmMfBNAHPAUNIHJQvuD2w/CE8QsR3+QaACbocITuHbpAonQX5LBPQKiPVAdBgV2mO7WgeBuQ5wauoEAvuCdOxgaebwNawMjft+m5J7zg6eoDvwzXDe5x/br5QKhdYdBg0y+Z1CyW+uQ2JLg95CGfnPwShDzY957AWxkKa4iX1qFXQgSakrPU9bgltwDd2Re/a3iyvL2xZtXuaKckvd8+Sn560s5AUY/lPeIpRpeE1I4EKz8sSQ9B0qnuyNM7QtkohupL/wbsQ2bRDks73eDsFfD1P4WLXCvqmY8+4+9G2HaMuuLT1mIY8joMbLA7UlCAFrsvq/kf2rF0B0m8ZcnEoJ9Y9b6TC8w0VA983/QVzs9SmQaL3PuQ73JfDJUY14TgHr43NnlcyMep0aZHeA0nUgpgsvbx82v62v3rxfQiwNspgYSR2T96X4IkyIR58GgXk5z0sG3Gb8t3l4i45sFNrVEDyhaA81gB51E5NsxWgQqBhycdTOZkw+2XpoTfp4VkPH7V0VJDTSnf7PfUAZSZCbPBS0B1wqd2PZxJtRxx/lsDSrSJCheI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The only two jumps to the out label in recompress_store() are the
alloc_page() and init_pp_ctl() failure paths.  Return directly on those
two paths instead and simplify the function return path.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 76778089b376..9b9c21e6aebd 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2594,11 +2594,11 @@ static ssize_t recompress_store(struct device *dev,
 	char *args, *param, *val, *algo = NULL;
 	u64 num_recomp_pages = ULLONG_MAX;
 	char *kbuf __free(kfree) = NULL;
-	struct zram_pp_ctl *ctl = NULL;
+	struct zram_pp_ctl *ctl;
 	s32 prio = ZRAM_SECONDARY_COMP;
 	u32 mode = 0, threshold = 0;
 	struct zram_pp_slot *pps;
-	struct page *page = NULL;
+	struct page *page;
 	bool prio_param = false;
 	ssize_t ret;
 
@@ -2689,15 +2689,13 @@ static ssize_t recompress_store(struct device *dev,
 		return -EINVAL;
 
 	page = alloc_page(GFP_KERNEL);
-	if (!page) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!page)
+		return -ENOMEM;
 
 	ctl = init_pp_ctl();
 	if (!ctl) {
-		ret = -ENOMEM;
-		goto out;
+		__free_page(page);
+		return -ENOMEM;
 	}
 
 	scan_slots_for_recompress(zram, mode, prio, ctl);
@@ -2727,9 +2725,7 @@ static ssize_t recompress_store(struct device *dev,
 		cond_resched();
 	}
 
-out:
-	if (page)
-		__free_page(page);
+	__free_page(page);
 	release_pp_ctl(zram, ctl);
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog


