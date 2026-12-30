Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B822B606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 03:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buk1dPtC
Received: by kanga.kvack.org (Postfix)
	id A04CA6B05B1; Tue, 29 Dec 2026 22:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DB636B05B4; Tue, 29 Dec 2026 22:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C93A6B05B9; Tue, 29 Dec 2026 22:03:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4AE466B05B1
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:03:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B6055A88C8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:03:25 +0000 (UTC)
X-FDA: 85599153570.07.760962F
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0281540009
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:03:23 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Buk1dPtC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of aethernet65535@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=aethernet65535@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798599804;
	b=R3JpAQzQzTDE1r5fRCMl4mz9rpCfAOkw+n4CwuplMoDyFE+zqVUN3RDJ7iOmYamybY7Ich
	2s/0V5wAvXA3rukoHBJ5yq/HKGo/WqiQznCANDM3GuloxahIn7W1Dpr9GI8zV0VLDzTeeI
	zDXEP3mQ6CitddZoF92+yVyv9mBCt7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798599804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=BQYB3JfWMbzYIS3M7xpzKSGrOSHxEAFsSKth3uSSlsg=;
	b=nOuVbDa3Iuxh34LsMYQc1Ez5Gn5qxv507+3HcbFx1PTLeV/f2R3LoA06n2ML4ioT0CPtc8
	Fc6JccWy1r6PgljrORB70kcUZ45AfzIoO11HgL/2tQFMV7ulgVr4yzUYF20nDjkhbb5EMR
	takcyncYmA1uj/wO94hSiOT13xOiXeE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Buk1dPtC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of aethernet65535@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=aethernet65535@gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so7177334b3a.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599803; x=1799204603; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQYB3JfWMbzYIS3M7xpzKSGrOSHxEAFsSKth3uSSlsg=;
        b=Buk1dPtCnRbRjuwf0zZyEcSA/d8rB7H3A6brx25ChLgLi0mtscJ2sGmKHDQvAryYh0
         6akPNGrUa4f6A3F+ZrdDlu+3RTeTz+zh3bIOvlg6z2qea2cZaJB105OChE7iyR2I9htL
         GuetjTotKYsOD/acBBZWTG9FDGBGjyUAkH8jMxE5OS/gU80VbK9W1Tj56fiVVc6OyTAn
         dHtHdaGSLtyY89ZMs/FltCMwfB0V5EQTTvhn+3LkR8qnn0qFJVuiF7liLh5+7SX5Fead
         PbzpXWG6KZ8x/NlXezVQY4cR1qjybCWvHZTOLRVMnzc+xwQ+79GPV06Hnif+KTa5RNto
         obCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599803; x=1799204603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQYB3JfWMbzYIS3M7xpzKSGrOSHxEAFsSKth3uSSlsg=;
        b=rH0jSeGfB3Q8wXCLyAVVXhXhLdtzSRHVXD3fRjmVspLdwcGvhhwpxlUCHR11vvpyRT
         9ctJR9uohulh76dECeJ7F4CKgJRKmHbZ3x3aAcKGBip1oPKDPOMc/pCD0fK2bQQ7McZ/
         EFGKr4xeTGA7Ew80xbt69Crz2iPfrCMIes8pTf0QwaJxQ5npeUP2qRTcTASsv/yJKDmY
         gfD/u06L9LCldVPYHdjmfNT2syWYIS4xhyv2V/0XKDFS82eHZ3EbqqRK2DZRXCrmxaFN
         cX+KkJAa4u2MC5/YLszojhYR+LG8K+WpPUGJeTOLyjhJrJ3CfZNXPMnHHqh0rj6nI7yo
         S1Dw==
X-Forwarded-Encrypted: i=1; AL+hErF1BQhXaqze8HMPPvCJNeK2xKGootRyZxhPBlkLPIVQC/NQkdgKyrpy+fKK5CYTBHsYPWeZV2qB8w==@kvack.org
X-Gm-Message-State: AB4q+uGHuK/DTpWP3/INk0pkq3QVXIVhSEMd1TWB1378KN+Q0qz2j8lx
	8XLHmHQaDvZub68TivQnipoZSFiq4OiHIeSnOfF5mq/WJUJTw3dB6NXZ
X-Gm-Gg: AZFdTZcJoGUj3rnUe6EXPtVkL5tBz8HXvijX6tC7VHXhPGhMHfOSgU3pi7sHzAdgCNQ
	xXopfr1/HPTp7HHx/PlmCnyc+B1shMTWSiCjwZJjRau9dPMIfCZIjtVl03/HDDFjvjRNbk2IieD
	K9LLOFgQo0qLYysBaau4EDMzGVHyonEdo8nrAcfZ9IbI1ZAGpIHUmH8h/V39MX6WHVuMdNvu8nk
	X0eWppBDFM5M4EWn3Xs9FxdKouGnPjTtlKYD31JVtQ9tC1lObgDDUopV+9EbNFJwHdrnVSsY9I3
	fHazvzz2C3eaCZ6qvuzOO0PmlGrFu6MwOBEM4dILFTP7lZAAhCkN63uYCleIka8ScqKQNmfP2Lv
	+V+4GlojvM+nPmDuhbZ8d8gLMe8fVR2QiEerrvsNeTLl/CFznTZHB+Le2L9tKqR+Wm87AW2uYky
	xId/LunmW50yhQjhAj81pHNtxlVU00X9f45hs7LilgV50Z88cC8ZQOHqCwsil/Xkz2SUGzr+y98
	ZYZWZbdeA6kahKJcssyQ0W/W2XynjAE+UNSt0E6kE0vKi4mGCU4gbSC3Eh5kLw7/bZxCqZsMKSy
	RqNlIqm0ucv3rq0HjHanQNGdMQtGwbixTaxC9UNJBO69dQFaK7qxvQ==
X-Received: by 2002:a05:6a00:4f93:b0:879:2178:b312 with SMTP id d2e1a72fcca58-8f274dca539mr19183440b3a.21.1798599802645;
        Tue, 29 Dec 2026 19:03:22 -0800 (PST)
Received: from celestia ([2402:1980:846:e5c8:7b96:8583:f824:fb9e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm23458473b3a.0.2026.12.29.19.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:03:22 -0800 (PST)
From: Liew Rui Yan <aethernet65535@gmail.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Liew Rui Yan <aethernet65535@gmail.com>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH] mm/zsmalloc: show objs_per_zspage in class stats
Date: Wed, 30 Dec 2026 11:02:30 +0800
Message-ID: <20261230030253.658145-1-aethernet65535@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0281540009
X-Stat-Signature: y8owi5m645mojxniff7we8fuydgg99az
X-Rspam-User:
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798599803-264291
X-HE-Meta: U2FsdGVkX18qpHykmbsSzB4islMwLok9RZQoT1AAg4s2Apzxkz850cEBhtk1usSG7d7EcF7OCNjr7QCI2RoBhUQk0tni/8QRmzJpHDtI9rlWJ8KJ7/JAINr0UctVG5BOJzMUTKt9LByg1cCEJ+m46/eVm9XaNRN/p3ipHcwA7BP8vEP4LauJ07bK60YuMM2IIA4b/UB0Uacto4b3zf1HoTXlOoC0STulqRXPJLdNZm22U5odofVe7RNOfNAkfN+fYdDMhR8sUb0Myc/vXVpgALrR80fvBbXR6HR6p+mDto0qNemOyLY4NKkt0qraPCRt970x15oaHOFcHCAtK88Z2Vv4LQVgUqip1rXr4q2lECciiiZG1qunRyN6+xK8xYtlNvqUio0PU4xLufcsv5/mIRv9NpsrByRBMC2nC0R/NScho62PzAAys/iGFL0VzZHv129hNLdP0z8sOehvDnDdhtWJEddamU9CkQXr6eZ0meS5pjdQqKyNOB7L7YCpWF7HPgaiWZksWf2inwCMU8Od+Gz3mLMLf7PUlqS9S2OFDOLG9ZZCpd1mQtRbEjtbcSDw1xo+LtcPMgnfz8qy1IOA62ieIWRL2V2p6vxbDHJfDkNXobpTjBH8Xi1Byh6fm1iKdCp4ytxUjatsLeZYmm4BhvEV/rHhrtbOHX+kacSVCjdcrTn9BYS/yFU3aWWcpt6ZbjBsxg3+7k6fHWrdLTMtOwc2Mg4Xcpejn3fvXpv4XB/BHqeRD82JpA1eqcFKDmnwadrB5786BzlEXuEKbxfxlUByA6awWE8ELBBNGYB22D3f99F8DvdWvhqyNp8DFE6OBxgR/OnUQ8hHDUHH7LnSi0L0LiOpZRAHx8dxfygNNPrKkeyAryBDBE6BE5yIK+m3iv7hlu6RXdNHyylMiVazkxpuns+dXNw2hVRZEFRDdtBSOasXfFUFjsnwuR6TdkGo1VXTBKctPg/SLdnlXuL
 EwVY2GG/
 9V/mDcBqWqKG+V9nZpXeFR0dv+iAisrDsLLgUzg+gQ+t30Dv+S/Di7ybqbvLTcpcQQu8osuixJaswIVaRQ7+9PBMmBkue0qOHFSkoYDZYutMWb+WF6TA31VA7W7qmZSS2ZOak9ST+Arz0977hMLPCxAvY+UfnL7jxeGKe4c2docOX2EvWFBbaVhPlJp63knbhyGR6N2b1k5pEOQ3qxPT5ZSVndWXZ/sio77B7scvj+UtrBKU+MJltZSiQQs07tqT/J3nvnPTWLydvx+z1UlpFTwjfNMg0XpUl0O75qAVUeknrTz537sZudwECtzdHEeGU3WsP3aetWP2mfa+SqsukMU0yMajNv/8trT4xkgEcZCRGlfFD9wU18BcIB8Wb3pMkWEpo1Z3XZtel7eCj920C1npcFyCy9A1ukVIZ0/JT34MOR/+uxn3rkgXdn/GfXD9M9arXKrtbIvMxREZQr+XWmqOZ8OG40elTNeJhdB9nwksqneBNpaqrwaZ4UB38X1Vl51wzmyYvDtW3qGKjSvODF6mmsn8DOC+q1kK7zEpu+Afj2q4e9KQOxNooYNKPmGDcqZkgeYuFwgdPbt1nke5/fg4OxknxDMqsjXiNF/ZnSodXbJGLFLLzFBhF1gw8MU8uqXKvuO7FM7T1KdxTg54m5kGvOI7jzFE7Jciwqe7XvB71bLdMT+U3FeuVe3Wxp0pwtMqC9z9ycMuIAa1OGSFqfn2NXut1u0UF/eUe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A huge class is identified by pages_per_zspage and objs_per_zspage both
being 1.  The classes debugfs file only shows the former.  Print the
latter as well so the huge class boundary is visible without deriving it
from size and PAGE_SIZE.

Also update Documentation/mm/zsmalloc.rst.

Signed-off-by: Liew Rui Yan <aethernet65535@gmail.com>
---

objs_per_zspage can be calculated using only the original output
parameters - all we need is the device's PAGE_SIZE.

    objs_per_zspage = (pages_per_zspage * PAGE_SIZE) / size

This patch shows this value directly.

---
 Documentation/mm/zsmalloc.rst | 10 ++++++----
 mm/zsmalloc.c                 | 12 ++++++------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
index 8132cd70a61f..178cd8b74c02 100644
--- a/Documentation/mm/zsmalloc.rst
+++ b/Documentation/mm/zsmalloc.rst
@@ -42,12 +42,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal information via
 
  # cat /sys/kernel/debug/zsmalloc/zram0/classes
 
- class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+ class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used  objs_per_zspage pages_used pages_per_zspage freeable
     ...
     ...
-    30   512         0        12         4         1         0         1         0         0         1         0       414          3464       3346        433                1       14
-    31   528         2         7         2         2         1         0         1         0         0         2       117          4154       3793        536                4       44
-    32   544         6         3         4         1         2         1         0         0         0         1       260          4170       3965        556                2       26
+    30   512         0         0         0         0         0         0         0         0         0         0         0             0          0                8          0                1        0
+    31   528         0         0         0         0         0         0         0         0         0         0         0             0          0               31          0                4        0
+    32   544         0         0         0         0         0         0         0         0         0         0         0             0          0               15          0                2        0
     ...
     ...
 
@@ -82,6 +82,8 @@ obj_allocated
 	the number of objects allocated
 obj_used
 	the number of objects allocated to the user
+objs_per_zspage
+	the number of objects to make a zspage
 pages_used
 	the number of pages allocated for the class
 pages_per_zspage
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index d055dc1d07ef..e2cdc1553e6c 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -587,11 +587,11 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 	unsigned long total_freeable = 0;
 	unsigned long inuse_totals[NR_FULLNESS_GROUPS] = {0, };
 
-	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %10s %16s %8s\n",
+	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %16s %10s %16s %8s\n",
 			"class", "size", "10%", "20%", "30%", "40%",
 			"50%", "60%", "70%", "80%", "90%", "99%", "100%",
-			"obj_allocated", "obj_used", "pages_used",
-			"pages_per_zspage", "freeable");
+			"obj_allocated", "obj_used", "objs_per_zspage",
+			"pages_used", "pages_per_zspage", "freeable");
 
 	for (i = 0; i < ZS_SIZE_CLASSES; i++) {
 
@@ -617,9 +617,9 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 		pages_used = obj_allocated / objs_per_zspage *
 				class->pages_per_zspage;
 
-		seq_printf(s, "%13lu %10lu %10lu %16d %8lu\n",
-			   obj_allocated, obj_used, pages_used,
-			   class->pages_per_zspage, freeable);
+		seq_printf(s, "%13lu %10lu %16d %10lu %16d %8lu\n",
+			   obj_allocated, obj_used, class->objs_per_zspage,
+			   pages_used, class->pages_per_zspage, freeable);
 
 		total_objs += obj_allocated;
 		total_used_objs += obj_used;
-- 
2.98.0


