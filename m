Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32068606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 16:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIpxgKHB
Received: by kanga.kvack.org (Postfix)
	id 180B86B00EF; Sat,  2 Jan 2027 11:44:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 131A66B05B1; Sat,  2 Jan 2027 11:44:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 020D76B05B2; Sat,  2 Jan 2027 11:44:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 86C506B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:44:23 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E4C028064C
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 16:44:22 +0000 (UTC)
X-FDA: 85612108764.03.D645B47
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3355AC000B
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 16:44:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AIpxgKHB;
	spf=pass (imf28.hostedemail.com: domain of orestisflo@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=orestisflo@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798908261;
	b=8R+ePdJHjfUnr2hhpGUQb9cn7Q9OVPxKkJHtGMx6liHgnPjU7ZIwfiodm0/4GG+PfFJhlY
	mhtJYf34/FtM6wXCW/ZXItrWA01gBpmJmgfJgB26z87D9p6AumWilRNy4grMxd8PQZY9eW
	w/TQm3RG3A9acdTXFaw9Q3pK/xta+64=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798908261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4jNerGQ30lpdvNnOq1h4yIu+jYB8B4XoIC47EYzjYtg=;
	b=C12ty1R6JnJnCPOM+abGPDBRsT6IQGOBnrct6YCBnYpAmbxW65BmgmNy2RV5j4AEzfdXNL
	BwZcmb4AY9VStlJ8juJ8k7N7eCAVT80i67PQajwa/X573HWFsbSMUcOPTqlubyuJAnqH5n
	T0GGVLWJE41Erz4n/5wb802fgYjl5X8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AIpxgKHB;
	spf=pass (imf28.hostedemail.com: domain of orestisflo@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=orestisflo@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so5195307f8f.0
        for <linux-mm@kvack.org>; Sat, 02 Jan 2027 08:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908260; x=1799513060; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jNerGQ30lpdvNnOq1h4yIu+jYB8B4XoIC47EYzjYtg=;
        b=AIpxgKHBXfhs9Ymigw1VTTFKaXg5XXjtc44RbaW4y4J1e842OZzwfy1XWmCDCiuauQ
         VecQ218eIQdo+OTLEBp9Wcns3xxXF2p+jlBB6tC9fEOQ/sDPA4gOTME8F0SIxiHaM95z
         qwSeHPDfJBQDC1ZPwHXFK+/Z8gu1tDTLjSuwjL8gkceni7WzkuvYFTRxDlSY6/n3AS1I
         5iA53DEetMtGM08M7PXVPtBVFXoVTICE/BhoYz7TphexYl19lRtXDaiyGq3+SswgwxI9
         PzfNosrpZvYHpFpRpN2FP7os9FBYRdOIb2p6FByqPNFfKzatw5gdD4coSZfUbQBKeUvR
         JoyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908260; x=1799513060;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jNerGQ30lpdvNnOq1h4yIu+jYB8B4XoIC47EYzjYtg=;
        b=N+OV4JDI9HLsLHS3++SVR+JxsXz1Ba9IHWPx+GLDe2b6tKLLa7TJ8RO0kBpIQgyJnN
         Jt5qQAtVaDm5If9qTQs5rKjpfdna0uDty3JdCXYFVBOAjzZTKQcVe4nZ4HMUOTed9FGE
         Xqfh1fs20DTnA7J0M+Ai24ntjHY5hTgdDMQQ4bNj2emQkhU1AzKejTjMecYTcCrot7qm
         DkdbQk3euUsuLaYDmQ8lfmTQsasZOLBdDOuSDAq4DsDiKRT86Jj9Y/XLnaWDSogpWw9z
         S075okNbYwUnydIonIhnElKEMsSPN6XoUQm+hdRBeZ2eRgcu58/fRqoNZgY9zVbUarnW
         Z3gQ==
X-Forwarded-Encrypted: i=1; AL+hErHN0iP5oCqGiMBsy1YIAmi5Aeq5LOsIdUSRe7eDtKuunaVi1AIbavuevd20GoKGil0CabCeTRZDtw==@kvack.org
X-Gm-Message-State: AB4q+uHz2ouzUi1Gtq3n7bpksnk+VWNcrTZ9kIr6wwWeRuy6wFFfOtxy
	BocvMpDwEqEP2dnubTn3iKlRQuiKRmz1mDoYe8J0KwU7UWI9DWJKuZw=
X-Gm-Gg: AZFdTZd5o2vaqSa2rxabCgs4XtG3XlSIns7hRScW7V1wtn8t7dXevGBULTA8eZqjzm1
	WhCCB7mcLfUW5ezkETL6dlS2SpawE10WZ8KqfZhpoUu6oPYYYX2jjWn5py8EaVg9BZvGH+310FV
	CRdQlY9ThstzOsRHH6roNudczNqeE1XT8iJuzXXtohH0HULAndGkMSeWQaCtKRI+//OIfwXCMd7
	J31LsEzEhM54e9YgM/vHbIgweb3XuwSgkKO/X5+fov2OwTNiYEITRjV4HdjOko27W9X007sBQ9f
	/hrIsEPy27WpydNM4Fi0ff5EgjvnOg5qCrIrr4ttkkMioFTXEAogkiqRdp2UXtrklxH+P2rI/PR
	Pz0J+ACod8/aq+49qm8F7GYTiLf242bwSibnCCVRjLUAHm++klolI/9QhlZ5hLq7KNerVY5DxjK
	68iVMNMDpqCmlPXbzKWwj8vXx2+bpSFGLWpS+A4t7GzZA7MuJo1EjzrwYGwwCD02iGFtez+LLUe
	XxTLpFpP2VhUZBIx4eCEKYWo+CCvInQs0pIIPNSTnAGRVRuQWh/lhYth7OEVTR7g4mAfaa7MF3f
	BtPTwep9ydbv5S7F/Algmpqig4J9Kpy0ao+GA2VevDq9zRBZFDoyu/wXw/aKYdfOc/SuE2YxKfT
	55+DwB7/qKdy/PH+FYCyCY67sfmZL6JLgTZv03c7uQrmR
X-Received: by 2002:a5d:5d88:0:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4effb7b538dmr58030569f8f.6.1798908259469;
        Sat, 02 Jan 2027 08:44:19 -0800 (PST)
Received: from giraffe.fritz.box ([2001:a61:1299:801:8321:c7dc:41a3:9d20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm79851854f8f.6.2027.01.02.08.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:44:19 -0800 (PST)
From: Orestis Floros <orestisflo@gmail.com>
To: akpm@linux-foundation.org
Cc: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	linux-mm@kvack.org,
	Orestis Floros <orestisflo@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm: zswap: avoid depleting memory reserves during writeback
Date: Sat,  2 Jan 2027 17:43:49 +0100
Message-ID: <20270102164349.712259-1-orestisflo@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 3355AC000B
X-Rspamd-Server: rspam03
X-Stat-Signature: sc8uwimh7p1fcaadqkn43w9ywyb57a4h
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798908261-305452
X-HE-Meta: U2FsdGVkX1/0LsFe6/Nla5mA1ko3mhRBnrviThMZJC0iXAiq1rx9/ED9hKEdjUynENjiUWius5cffG3DODpSckoyqg9Qpw9BGwsVaRLTXxHS3iF+GSCkyzORkcggIm2TjeDJnzEexksrPFQBWt/Rx8AmcP+e6zPIXGMh0vmXd3W0QCnKnXg56FmBwYXy2UN5r8/WQIoRzPjweIwpK4VKEkIEK7o8Q3FqKYfeVRQETR5L0pr+PxD36ii5E3BSLWSfo11vVFcZ/KLUrKQQPtauBdOUIotwXnHMKrIKqnSz+uZIjgL4u/+wZL8qzuhYqyExDg6jN4zwjJBvecV6KTasIbt9Z9qvLi0JJoXF4hqpAVIAe1+QEQrjIvGNNozsc7K6rzA6gapE5CVsB/+qZmjHwLl76LVItv6yPofJVlGj6EMb43NJ47EPdEVFORXbHpm/5CXwuSUrCdm2C0/xtAK9tsOwk8bpqAoaFixEGaOM6+dkviQ1h6NOOXD0sx8z+gJmpUCOlbjwtTFj0w5yVS4kJw6S/CnNXsjKxkmtw74nNOIpq29cJLr+oAGKPug0IazP7E5nHI3XCpQgXa0xReOy9qbbu8v8YjSSNknaome7NeEunKaNrrsuRa3Zh91RHQcUwzBo2Tg/Oe3B+XtOtsU5HFq/KPIivTara74oczLTWKBQtmYtc7BuYDOSlC/uirUoAA+pdfrZqigr9NLtaJekiJcUfB3K+0zu0hCWEt83qKo5z0GKw84QlyNsS/ozIe1+PpjH6+HBDbYuZFvgFf1FQjN6e9adVsyQ0t5kCQhRi6GDunVRTIZ5b4SeibHtJbq7sUo2mtEv29qpWJxveQeesLJyL2Gpq61h1vyrk1xFw7lmcOgYMJ3mSY/o53l4piAJXHL6olhzTpjAEl0L+5YcEtoUz4yRfWrvKbgo9w0XS7H5oTojha/OE9u5i9wyjC1z9mbKvCK4J+x8CvpCO0P
 6voOGG/L
 IbbvrpAePklN1GV/zocOQ/go4UMZ3hF+l3F2OrICqXanAYYcZnUPe10KmlQ9gWSEkCxzFB7dN80LPBCNNr5dYyeUyPE1A5gTOtf1KWRsUjdQ4w07xzibRK1i7vqffZbbB9qDOJCzYlSlpDeO41O/dyAWkDTOoKs23Va9C/owMZJ+8AaLMZv7/WLyzpInlj0ImAK0DvPM+GZrcXlrk42iVw/kboRP4rch6KAaQO0xM0SLMBL7Cl9AdNsmjwJZBXRWDDBNewRoo+HWiEXqiEEzZQmUWVsYyAZVuIBS12O2hKBJKUp/04Myp3tv2O/BJzMIKTwCrLFQlG60Qf+WT/wa2O8E7xUxJyJVWHOiXmZBHBYTLqWhDQbKtTc8r7JJOUJzFJbi2wiFqvlM34F083ih9dnKkULbVP1+GjEGA+ChSpABIcATRDE8uDshoEEH0t8fS2LMkDZ1NqZ09F4nD3YQ8vX6QEilYOlpqSWm7+dQVoHpCKuFCuD54CK7a9LFy+7b32KeDrZXYc1ATHpgJ7zPlITK/XSJooVUDq3qgh5bE5Fo2WhsmYC1LhOQJsJTMiItaukDO87sjZOzssS4CyZkuQvI1o6CcoCpAbuOquoyw4StaRHeI13H5CwyF1pSyJlrUZWxjRSyZpCSJ21Nn12v8ejl+C/2iKmZ4YuIMyw/EmaSZ6qMiG1Ibvhg2VQPIWxIuuGDdMYuNofpDTArfZPbY13swf+RpiUWTXPdt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the zswap shrinker runs from reclaim, PF_MEMALLOC lets the folio
allocation in zswap_writeback_entry() ignore the watermarks. This can
deplete the memory reserves, because:
1. Each folio is held until its IO completes.
2. Freeing the compressed copy usually does not free a page right away.
3. The number of in-flight folios is not limited.

This was hit on a 16G desktop running 6.18.68 with several memcgs at
memory.high:

  kswapd0: page allocation failure: order:0, mode:0x40cc0(GFP_KERNEL|__GFP_COMP)
  Call Trace:
   [...]
   __alloc_pages_slowpath
   [...]
   __read_swap_cache_async
   shrink_memcg_cb
   __list_lru_walk_one
   zswap_shrinker_scan
   do_shrink_slab
   [...]
   balance_pgdat
   kswapd

Commit 78d2f14c6b12 ("mm: zswap: avoid OOM kills during zswap writeback")
stops the walk on -ENOMEM, but by then the reserves are already gone.

Pass __GFP_NOMEMALLOC to override PF_MEMALLOC, and __GFP_HIGH to still
allow writeback down to half of the min watermark. swap_cluster_populate()
uses the same combination. If the allocation fails, the entry stays in
zswap and reclaim moves on.

An AI assistant (Claude Opus 5.6) found the bug, wrote the patch and
tested it.

Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
Cc: <stable@vger.kernel.org> # 6.8.x: 78d2f14c6b12: mm: zswap: avoid OOM kills during zswap writeback
Cc: <stable@vger.kernel.org> # 6.8.x
Signed-off-by: Orestis Floros <orestisflo@gmail.com>
---
Tested in a 1G VM with several memcgs at memory.high, using a runtime switch
for the new flags and 5 runs of about 60s for each setting. Free memory in
DMA32 dropped to 0kB in 5/5 runs without the flags and in 0/5 with them.

 mm/zswap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..6e28eaf20951 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1096,8 +1096,12 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	 * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
 	 * swap if possible. Otherwise, an idle cgroup at its limit can be
 	 * randomly OOM killed from writeback.
+	 *
+	 * Limit the use of memory reserves: each folio is held until its IO
+	 * completes, so a long LRU walk in reclaim could empty them.
 	 */
-	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
+	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_HIGH |
+					 __GFP_NOMEMALLOC | __GFP_NORETRY | __GFP_NOWARN,
 					 BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
 	put_swap_device(si);
 

base-commit: e1d0f5fa4809c294a1e03261d51a7f58417098dd
-- 
2.98.0


