Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 403FC606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll9DPhXH
Received: by kanga.kvack.org (Postfix)
	id B983E6B05C2; Mon, 30 Nov 2026 20:53:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B21F86B05C3; Mon, 30 Nov 2026 20:53:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C2A26B05C4; Mon, 30 Nov 2026 20:53:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 75CEE6B05C2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:53:47 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 02F551A0BDC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:46 +0000 (UTC)
X-FDA: 85493742894.16.D168BDB
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1BC19A0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:44 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ll9DPhXH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090025;
	b=ebNjbUhmeDwRzU0xgSDXCdwodaliFWuZs9Q/IZ9Pwvj4WQDA8/QxH3JQ2Mxyxq8utYXQHt
	ShsP5rdCufBYi/9C+TwsIaPnI1suxl2uY5Sko/GUuY904u2OqPtjo7bdJc1gCl6fPVqhmz
	66xbef5h+Suvaq7KXB5PSFIH6z68vTY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1PdM5SvsoA0R1C7WxmmJeY2guA3mXk2fN9R1nfp9HDg=;
	b=ygpOKBlVlVX5Utcl+wjGLRs316B/FiMwsK54msu5rG7qjGlJ98fAyx2uH+qf+XdFh4MXJ1
	hPU4Wwp2Qk28HVYOLZ+P7ucvY1/LQdPCcYTDlPcFf3UoaAxTon8cBHqII1U18FVxdKtuew
	u1N0AkX2tKhH01oV1iHhhPsaIOb3Qf4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ll9DPhXH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118107835e9.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090024; x=1796694824; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PdM5SvsoA0R1C7WxmmJeY2guA3mXk2fN9R1nfp9HDg=;
        b=ll9DPhXHI4ADgV+iMN6EIenqTKhhhUZlq1zS+wwpLDDt8UhIla5v8hoIE9+yfPbPcJ
         YSxPoaVeIEs5Rp4TNUeaXLQWaU3e/CHixYmWtgMpAfKwRGyPJLVd18BpWdGBobCBfrL3
         /cDOi2apA2FSJtB0c4sO4/KsXiUBf1gtr/go3rkSfluc2E+fiaduRMTbpdDp2dLBH3Sq
         MbKGJocOJR0V5TyjstEAVTPo9arzvFBqe7txSzz97J/90Wp/zSzFXGoSDUd6l9l2EEjb
         JZkz068HurDSI2EUzauE4j0pJvHvGXWPCELfGqoja8ZsjY4+fp76BtpzUWf7aGsVD6Lg
         vuqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090024; x=1796694824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1PdM5SvsoA0R1C7WxmmJeY2guA3mXk2fN9R1nfp9HDg=;
        b=f+f2f+PuZOTTQd877q1qGDtvNJGVSb63bEKQnM4PCML5NQQfXlUqdTg6RZqf+EMyK+
         5iXAAl/+Zd5i5Lp1Zzh+rhg4jCycqlGnGmNYVw20/SIh2EyhVqk6mwgFy+MEKi5omV20
         NJEXFxzUXUWD+bRpR1CffeUBwx1H+5I3YV9eLe+hVZ7pWEHVyt3YzT9EvyH4l1cf7F9G
         GgadUA26+M0PDp40px4/LoyqiY4RWXhlnd67Wl+OoyWgVBs3ss8lYQrw4RYnhaJxUc5B
         bkP0yloy/oEUc4iU6Ct48YTiNP2P1rbdMbcuJco8XhhAkaZgMG0ilq+lp4bMGR7iP7on
         ePcA==
X-Forwarded-Encrypted: i=1; AL+hErFRGh0WYVC7I0rpkRyOOwQA2F6fgjH4T3QeC4NIlJgsGu03K1/IAYWUS6MH2lBuxfrxi+u9ki7Xug==@kvack.org
X-Gm-Message-State: APuU4Z84OtbM8pirOyoRXjPW0j3e58CAFTzYagmVVUBRx+NQ+nsY9o08
	BijyYAbNlG7X44gzoM2M39Mg03nvGc2syiqrsccAiISrJnh8NUCCPNJ7
X-Gm-Gg: AZFdTZc+xYyyhtc49CtUDDbi8GIFqPE/cULbJSrpt2+pwhymjOMhJiKE3DK47TmKaFl
	gvV8s4pRufhVbxRrGvInDo73Dqx94v5WtQIuD5BHGRHdOwbJS1EX/i4DGetcoZXbTI/FCZv1BYu
	Mnv0+R5+S/12ZJ4rfMm1vGK0CwYsWpMez5mtTE1TeS0XIhv8+slvb2vUwlrZ66HszEqjf6AUDHy
	neTW+odrqSkDrJWrxhToTU8ZUBpl6wDL7TQMV8+9cYqsQFMSuZk0kR9IFN8+aFt0pbL7fctOAl9
	5Gkcuhz/Z/QXEEObso8YxUYIsPmLqJwXN5d8+CC3Iz4sVXXk+UN2xQNrMOoDbDQ2HOsxaaOyrR+
	WhvhYntB38RRvt3EDe0tEyWpOAZGZHJ7PcDplh0tNvXnhof6VsGwFAQLCdr3UwLYubK8QzMDXKE
	Bq5aBoLlpwLxvAeWsPgkWJ71b0kbQbftftvPpSLoOqcEIEvh4qZtKQpYoFpB8mg1BHQqdboPWz6
	fJauCGHTfeAH64MTR3bcxQdZRrymn10Hlh0Ogk5oDXK0bodfjS1yGtQT5BtTVgHyE54qIimbJzP
	42Z5Sr/TO9fF1fqCi+aK2M1eY8m/m0wE0l2CBg==
X-Received: by 2002:a05:600c:1d08:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bb8882bd7bmr683856035e9.28.1796090023672;
        Mon, 30 Nov 2026 17:53:43 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:43 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 35/43] mm/zsmalloc: Size static limits for the worst-case page size
Date: Tue,  1 Dec 2026 01:52:07 +0000
Message-ID: <20261201015240.1017259-36-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1BC19A0012
X-Stat-Signature: h96weyhc199fo93nnx66cofpnmhhoroa
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796090024-392431
X-HE-Meta: U2FsdGVkX1/Hj3xkLQT71ZhpsCxxkLEZYftpDASV3bIp8jOsbyQ48eBa3/0bh9B/S1azfmfihHMm+QLInRFJNYzT883rZv3MrD3ViNdppShWnp4o0rwT99gMcT9sQlSSDVYoPMNAD1aH6WQ5MkTEvwbHhPLaNLS2xQXz0OADAiCYeN/D/PEzTE1rKlntuh2fE3hmz9SrShZInryrXIJoGVexVFNmYd7O/shwc2EZjN8lHQvMNO2xwUewLNO/cA4XvQrq4P8hoEpw41oSVKKZOT9ZjkBPilIIaS0koSvqI+j2BlTxm1VU4FEe2nnM6ulHDHvUcZii4eu/Xv02/wGXDF3rjuxviubXQbELJ1g50c0bRKYYbXhCgs1huazhBIQ4iAVpqAwNA71iU6J+9sqRYB1JUTDv3/dzGtE7L5LjY3I4U56MGNiWuTZCtS//gSF/KuBjtOtDSrKr5S5sK8I7Xt9wNSiA8WUcS3B2B6t4ILZ/nCgx/ZUeCvZ7TGu9XJucRu8CrxOEM0cbVUPdMPjOR6Wip18GM1PXTzqFY++sl7G6gC3tiDcqYPVHAV7lmdbcIrjEP6HVJUIjGXTRzDSnrARCJVV715m3iZebExdLP1FdR11aaC7r1dkGLZwvCpqkUCj58Ao2axYzqvRMSI85TM8zuh0KE2btGArJLQ13M8vL0RMZ4BKEKo9NE/OZNAJVrQ4PgrrNaghKlqIsli20y53qRbGaJntMAoTQ9LRaTSmUnIzIzZoFGmsveZVANtuOVGv8PvN6mi5StRhg27CCLqy8FiPrkrYrjo0ytzwAySdhsbjJa7NkHHOpCS+hTNFhicWR6WvHnCLyialoP1OeO9VtgtCOXw1DEoFHRyVf5ZsSFgsj0AeOzXkkypKV4KFiN4xTAUG438VA5E4s+1Q6DQUrkEvvFFjVyAal1p+zfaM3y48mJ5YmJnjWzm0vWXgam4wUSca7P16lgv1EPpw
 XyJMcDlh
 7aboJ5lRPirxhvBE3zFummUqzL4xGs1KZ2yr1DyUwybgLddNlPPl9vfVpmbMu5HWNAxL3wT/NkvTr0R47hiZMstBMaXZP9X0LZ4LgRLO7gShNmw/ObD9w7GIZY2I0Gh+i4mqxvir98pWHHhujDmHWGPwkAsqQB396QCTBuKgGR6iye4+NlrUto71XJBCoD+5Zrfk3lZzGotnJ5FQWJI9eLRK8uXCw7Lhwcszl/0ZF4jLUTbB+IDdeAWytMfR4vrU4gMIAs64X9iB91yU0xYrfAJ1bpw5gC9D3Q4q9jj3afEkJe4Al2snAKmHLlF+FSJJiHNi3av4rhJ4KORtEwKdWwBAAnJZcn1YPb1GcIEY2eTVU1blUyCAIjn1T8+Ifw+HQdiAsKAw5nf7WJEmwZKYA2sgssne0Cady5Pf8gTFpJg0HhRU8T0cUKsWa521/7Ac2uIBr110QfHeBdgqfFoVSwTRarQ6SSujUAebuNxcv2yVAHogsHglwETFplRwj4uWNsHZ4qZY1yfnmJCA1/sEj20BdzpgBb5WuBJuX7YzW5AcUYv8uTUNCrIeqVxPdTFSBD8C6EKcLKZUknI9jyJYij0pJGAJEDTM0M5ptDSsSU3hGqnrT09JSDvZZ58q20Vm9LEyRNQ9Zxr5mb8+fJKbO0UAJQLdtyVxh16XbIV3oxQMPmCnmlGVl0JLt+Z8JbIFYG9PMIgEk1JKIpXkdN7YOd6aDolepsg8z8788ZdogBooKMuc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

zsmalloc uses PAGE_SIZE and PAGE_SHIFT in constants and in the size of
an array in struct zs_pool, none of which are compile-time constants
with arm64 boot-time page size selection.

Take the worst case where a constant is needed: _PFN_BITS uses
PAGE_SHIFT_MIN, since the smallest page gives the most PFN bits,
ZS_OBJS_PER_PAGE_BITS uses PAGE_SHIFT_MAX, and the 24-bit first object
offset check in set_first_obj_offset() uses PAGE_SIZE_MAX.
ZS_SIZE_CLASSES now depends on the runtime page size, so the size_class
array in struct zs_pool becomes a pointer that zs_create_pool()
allocates with kcalloc() and zs_destroy_pool() frees.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit dca1629b5374efd825c6a5bc6d4f210dae3b861f)
---
 mm/zsmalloc.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 7ef80e0da626..09d131da22ac 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -72,13 +72,13 @@
 #else
 /*
  * If this definition of MAX_PHYSMEM_BITS is used, ZS_OBJ_PFN_SHIFT will
- * just be PAGE_SHIFT
+ * just be PAGE_SHIFT_MIN
  */
 #define MAX_POSSIBLE_PHYSMEM_BITS BITS_PER_LONG
 #endif
 #endif
 
-#define _PFN_BITS		(MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT)
+#define _PFN_BITS		(MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 
 /*
  * Head in allocated object should have OBJ_ALLOCATED_TAG
@@ -137,7 +137,7 @@
  * possible object size: log2(PAGE_SIZE / 32) = PAGE_SHIFT - 5.
  * 32 is the hard floor of ZS_MIN_ALLOC_SIZE.
  */
-#define ZS_OBJS_PER_PAGE_BITS	(PAGE_SHIFT - 5)
+#define ZS_OBJS_PER_PAGE_BITS	(PAGE_SHIFT_MAX - 5)
 
 /*
  * Bits to index any object in the densest possible zspage.  Below this,
@@ -270,7 +270,7 @@ static struct kmem_cache *zspage_cachep;
 struct zs_pool {
 	const char *name;
 
-	struct size_class *size_class[ZS_SIZE_CLASSES];
+	struct size_class **size_class;
 
 	atomic_long_t pages_allocated;
 
@@ -502,7 +502,7 @@ static inline unsigned int get_first_obj_offset(struct zpdesc *zpdesc)
 static inline void set_first_obj_offset(struct zpdesc *zpdesc, unsigned int offset)
 {
 	/* With 24 bits available, we can support offsets into 16 MiB pages. */
-	BUILD_BUG_ON(PAGE_SIZE > SZ_16M);
+	BUILD_BUG_ON(PAGE_SIZE_MAX > SZ_16M);
 	VM_WARN_ON_ONCE(!PageZsmalloc(zpdesc_page(zpdesc)));
 	VM_WARN_ON_ONCE(offset & ~FIRST_OBJ_PAGE_TYPE_MASK);
 	zpdesc->first_obj_offset &= ~FIRST_OBJ_PAGE_TYPE_MASK;
@@ -2151,6 +2151,13 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
+	pool->size_class = kcalloc(ZS_SIZE_CLASSES,
+					sizeof(*pool->size_class), GFP_KERNEL);
+	if (!pool->size_class) {
+		kfree(pool);
+		return NULL;
+	}
+
 	pool->name = kstrdup(name, GFP_KERNEL);
 	if (!pool->name)
 		goto err;
@@ -2276,6 +2283,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
+	kfree(pool->size_class);
 	kfree(pool->name);
 	kfree(pool);
 }

