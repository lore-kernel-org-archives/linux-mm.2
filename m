Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51441606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNgR/Iab
Received: by kanga.kvack.org (Postfix)
	id 6B9336B05B4; Wed,  9 Dec 2026 13:12:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 690BB6B05B5; Wed,  9 Dec 2026 13:12:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A6726B05B6; Wed,  9 Dec 2026 13:12:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3131A6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:12:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 216A814046D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:12:22 +0000 (UTC)
X-FDA: 85525239324.04.0B81CA8
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf05.hostedemail.com (Postfix) with ESMTP id 3BD6110000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:12:20 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wNgR/Iab";
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796839940;
	b=iY+ZQtCVr7UIlk0FOGPSbVZiB8ggZlTbpJTATSFRQous/Vdfzjb8FMjPQduPTDAjUjhZxW
	wFEchZJG22+T6/j/0Xbj+TQEc5oT3dSUsUExwETUZRXQtwKn/Vl25eb5Yq1d6qFFEPt/G0
	1gyRXSJ7NyPoqamv4OWIe21rR/5ej1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796839940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
	b=DfMYX4MyiQczp0nmrCKPTKGlIeVZ6mlDXyP+I2ApkHtCZvnuV9YfHoPfY1QezplBRdrD3D
	E/z+QX89b297NJ/LNUa4cxlxbWBpXJXQMioC3anHZlZGqjlC0YuUDxjU9LWS4ojS5q69Dx
	k2jbjFbwkIY6Zh7FHRR+VJ2cgj5L4MA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wNgR/Iab";
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso8703165ad.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839939; x=1797444739; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=wNgR/IabyG8O+h62dMF9RdylTz2HNjYXKrq2CG4s3PWamQolTaF2okSy6olfZ9H2RU
         3k7SLEwhOebWH6k85J8YUwv11f8ZezceilZeFjV79iQe5VMj3MPrsM5R9bgPcsPMsdcG
         6AkUtXylFndqBU3BeuL1ZwxP+8878uW8y6ep+kI21xeQ8mGZn9RznzY16RAj70z6IChW
         kZNVMe72SQEBqSyuWdqGiZE+8QiTNwIVTRd8KP7XZ0wlVtcVYfvs7Y7zopmDJZK0o6IG
         kKgnEyoZUg8bR1qQIV0KmuiLpktVhMGPVKUn1qTkin/DqIbSdwC4q4VwXw6hJv1KS0bb
         4d3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839939; x=1797444739;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=EP+1TRz2nftdkMRwuFFNFK0lNsddqiv2s9xvoCx+bWjF2z5O7EaBZoGsCq72ryBaDG
         q3zE/PIgVAS6YvhiZQ18aoPSzS7a5OCcfdU5QCpwWmRPfiX3IeBnZw49vridNxHOYLEg
         Rsufy/2VmoVQv0bvKlr8mX9mdrG7Yd0RLpFwI6oy0ykvkr67TDA5OsyJxiEkdtCXqCaN
         /oD5NFx+C0bypTXer4euyBQOieHhcsq4BiuGhAT663BnH5sr4U5b6KDGCzXWllEdxMDP
         APnp4+F4nBMtcXt7oUnWIPDolVVpOinD2r7t/fbroUi9yTQkzGv9A6L5qpvGuE7VxvHn
         g7Fg==
X-Forwarded-Encrypted: i=1; AL+hErF/3pslCozQQapiZ6diPw+yrTnVPNEe8ZJ0CRQMeyDPPPRox0YUkO5QzVuO2qmjBs2wfEAo2GGYlw==@kvack.org
X-Gm-Message-State: AB4q+uHZuIgFN5nF7Hcc27qI/0DvZU4MQvdkO4xvLs4ZIuHWPrarznkk
	W12EmrLpe7CF8DI/lm1iNkJMG1bL8k0WnI1coOoGyVw1lqhFjj62z+lg
X-Gm-Gg: AZFdTZc+1zoBfdUXpatpzBYLFyEdI/LPhVRURZ34WYGBMnXXprAY0Eyd9F6P9BFkHOw
	aWMOYZdWcPDrTEQ8QVbEurhaJoFggeBZjQ69eYtrElUDzNr3Kn7BEo0yh148jihaqZ+Pv4pTeZp
	MH1X4Y+Xuuy7574ZbukmplpF4541Pn6CLoXpppAR5x0lO8TCs5hRC7FUQnygbH/6D+Jo3zEn4g7
	OUWkCc8dTsfipReZiH5v9uh2WWSJlmSMqYy+DMKqYFoaRXfIKxnvXSRDCFU133FqBusV0rsOK/r
	mxTOVz3vSUOK+Yt2fWLTIH/v5UmpVra+J1bSx6v0devEBgk9e9QPZc8mLeGd8Qcmr5p4iugvRAd
	Jya/KHcOpkcaDeN5RRJn+9imAhXftKmi9fmmk8RdUnOVS/tDnOm14/ML8txci70MJX82PxS1sGN
	i0ezED49GpPeWjehr8o8VaAq6LqjBBuqeyqDHubgUKQjHzCPUxe55pp/UNBtHHLUasLzsAEQ2gR
	SlEQ306dvpAroceIlF5GgDQqru1GPVN2UiH1RtNrIE8Twm4OuP+UXxLF24vSOCA07brsWAqO9kg
	Q5OwDP5O+p3lxchbIfZ1lBWpovIF+myuHTkDdCWG8E+zptomwKtuSSi93XMwpFm18ZX8KSoBqnd
	bqiWW9EVErYuPESrA0eQf49F2dAbd31gbxI8TrGGeYpjewRmtkse5o8Btcru+raM=
X-Received: by 2002:a17:903:15c7:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f42c34a4ccmr38929285ad.5.1796839938939;
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm22260785ad.27.2026.12.09.10.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 05:05:44 +1100
Subject: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6DIBCF4Vcxs+6kXlJa+ypNF4ADTiNoQEkT4
 7sX6vI/Ofl2iBSYIjyrHQIljjz7HM2lAj1Kbwl5yA1t3YqmbWp0DgfpZo9Sr5wIDU8rBXR2Chv
 2qhN1d+u1uD8gE0sgw98//3qfHTf1Ib0WszyUjIQqSK/HMjl3PSVjMfVwHD9ZmztqoQAAAA==
X-Change-ID: 20261210-mm-damon-active-filter-mglru-9b360359c678
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>, sashiko-reviews@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Kairui Song <kasong@tencent.com>, sashiko-bot@kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, Yu Zhao <yuzhao@google.com>, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3BD6110000F
X-Stat-Signature: hj9ki5iiemnd918tdp3hkkrzfi8rxscg
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796839940-230758
X-HE-Meta: U2FsdGVkX1/GoG1HNCMb7Ap6OSfRyFflfZuvOEMgLwRPDtc8bN2ni5P3yvvoM4/QXc+QcPPAXeHUMUswt0JKFn+SknfXSN6XhuN4HL+omzrOEPPFukx/IuDXPqlCPekgM93fix34BfRFB/1hkWXevcpzfq3KJQyhXYwVmBsoZBaT6NVkfLKO0kfcft//YYFlO6toDFwmc1q+o34Yw4Jr40RTtIvcIWPOQvwF4yq/cmYgVN5lb8s2WgaNdToKGXUUhJpxb0BLiZBSve0H4RuitjD7ztOwJL2Z2n2q3YInH77GBgxiHCDDvuPl9BU0G/cDNXxeZ10YjqNEG47JDfe/7A13qF9Gsv9dnBjpO1m7v39kJicCkam5eDlhISSfkFV70J4MOdKlxPwKB8GKEjVZv7vx5QWC0oJnq9TAc4vmYC2uaNdoyeek2pfcsYNnZRR5YYwp2iL9pqHvnt0l4MGgxlO9AdUfB0pHXtjR3+8KUhfvr2P2K3HO8pnvmqKfk0FW8c4VdehaRNzzhSmwNdlTV7Yf7Da748u30DYPWa1gXie4xcagRcOTv14i5h/W9zxGwpDVjlMbQ0R430HyGxLY1dDu5R+yI1iJyYddkz0ljkPm1SaySXV0cZuxJNDYk7RRgy2D9pwYj6fUvkSe0jDcnnGm88munyLUAJhVx9/BdST8H9PJ/DYULkwiz9zivKZpNCggZ6r/1MdJRSHJi1Vd2WNrITyBr87LFCCDsnZcngn9F9IeQYzJw3OqBN30vnDKWxGGUMIBT8sXikm4N03zArfyC9tf/sgLnnBUvgAfNpyH4hsr3+1wiE20avFLYlGGKDsvUePaSwQBBKVegBWDpNqRK8PfFpiPt5YOxFM2LzvlAgjWb7T9PXANBV2OZiInTtPDTv+gcXeOef5t1liBfY1LCTPUX7CdpOl8ah8KgZO0qAjeiSAglSjpP/vBdoQbBNQfJHdsYzidL+rGgdu
 ZAVbtWZR
 iEFGQ4rajtH4Ok33CpLLD8jLGsDEott4luu/6O3KcPe8e6+ATeDZmA3WhNUqYLSaYTdE8SMV3PRucgEaa0wZXyYnFLrBN/qcnfqIj+lyPSocne6CgcZwHvxUSxZq11u80SlMI8KRPU1KvRccdKm/QnGTWhicDPwlLc/iEiH0DTg/VhEEbNSUvsZfrbv9Mm0oUiDufyA0ylE0Qe671i0nJH0yARZDwQamvTmx01xCbOHD/Ymt+qzg719NIwM1LJjWaxPhikkXT2vy1pjZCRxsRBjdose9qOmLxEV3H4HNZK1OG+4HJ6Z95CMVuIRctF1YAnfdkCrI8gysoFp9OYcHvG/+lX5H3hQAQfZ3rA0pPLj6lmISd7oYnnqOcfFQ9U6D07ceubYVLFm+K12YiSY2mdgdlijBjSd6Dryqr8ycO66q77zShsgN5tDXba6UwmKzNSiBjccUyPqK7aelr/+WtwFTaVKKpzitIzw+hD8hwN1ExYzuvvKkMNivZx+H/b7yBJBeT+qSznK1V57qox1ZDS8J+boFcnR4K8usEg38p1CDc38TqwJzrBE5oaKg2P2uZplYzKxLnVt+cHK8KJwU2SDasoKlImHlfrqzQVdJwOsCHnj2+9yPs0cEywybGMwUUJ9HpYJEvbjWkGGAUOLj3P+ezxx3yluXQIL5dtBfDV0Q3m5RWGYwga1u+4W2R2dRR733FLZBgX6xWPhOZbj4TSlkPHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both the active probe filter and the DAMOS active filter test PG_active.
MGLRU clears that bit when it adds a folio to a generation, so both
filters miss folios that MGLRU counts as active.

Use the same reference count test as MGLRU's active page accounting for
folios on a generation list and use PG_active for folios on the classic
LRU. Test list membership, generation and references in one flags
snapshot so a runtime LRU switch cannot mix the two representations.
Skip isolated folios, which can retain PG_active for putback.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Reported for the active probe series:
Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4

Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/damon/ops-common.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..da63f23ad1e1 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -5,6 +5,7 @@
 
 #include <linux/hugetlb.h>
 #include <linux/migrate.h>
+#include <linux/mm_inline.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
 	return accessed;
 }
 
+static bool damon_folio_active(const struct folio *folio)
+{
+	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
+
+	/* An isolated folio can retain PG_active for putback. */
+	if (!(flags & BIT(PG_lru)))
+		return false;
+#ifdef CONFIG_LRU_GEN
+	if (lru_get_gen_flags(flags) >= 0)
+		return lru_refs_is_active(lru_get_refs_flags(flags));
+#endif
+	return flags & BIT(PG_active);
+}
+
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 {
 	bool matched = false;
@@ -384,7 +399,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 		matched = folio_test_anon(folio);
 		break;
 	case DAMOS_FILTER_TYPE_ACTIVE:
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	case DAMOS_FILTER_TYPE_MEMCG:
 		rcu_read_lock();
@@ -596,7 +611,7 @@ bool damon_ops_filter_match(struct damon_filter *filter, struct folio *folio)
 			matched = false;
 			break;
 		}
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	default:
 		break;

---
base-commit: adde64498788d76116b75a020aa7c0f8a58327f6
change-id: 20261210-mm-damon-active-filter-mglru-9b360359c678

-- 
Aveline Noir <jm5905938@gmail.com>


