Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44E91606A33A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeuNb9t1
Received: by kanga.kvack.org (Postfix)
	id A0E726B05B8; Sun, 20 Dec 2026 14:37:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 997CB6B05B9; Sun, 20 Dec 2026 14:37:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8ADBD6B05BA; Sun, 20 Dec 2026 14:37:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E550A6B05B8
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6492316114C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:42 +0000 (UTC)
X-FDA: 85565371164.04.945158E
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	by imf06.hostedemail.com (Postfix) with ESMTP id 87194180009
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:40 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AeuNb9t1;
	spf=pass (imf06.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.133 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795460;
	b=HztOdB3LAMUTyzb2Wld1HrPN79WvqHKD6ip/cw/VZl1jmPrs0vGHZSsCpHVtvG3IOSYj2U
	vWYAEJo9KrXklSDkuyNdw8U/Kihi5dhMrKt4pzA+4o2Tl8IUPrW+BEEczzVbOz/5d5VSJb
	QJ1r53tFJvoJLKZNgcN6Y1RGqvtwj+Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2LVXBHjA0pe2vnNmQ4/inxKW865dpUsGStlmLG7XwNQ=;
	b=4HxURwr/FHUfI7pkiMKMiyoslQhqiPqRTj4GER3auRDY/Xhh6mV+UgbKYAW9g7WC13t+EH
	nITAlUR6KHqrmYdvF2pkHfrywsleHYi4miDsBu3D0aVB7GaTW8JsoVF6pG6ep4au1aHUea
	Jbp8Abed3j41AjKYWrfWBxXSKt0JbBg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AeuNb9t1;
	spf=pass (imf06.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.133 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681d486a0c6so318732d50.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795459; x=1798400259; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LVXBHjA0pe2vnNmQ4/inxKW865dpUsGStlmLG7XwNQ=;
        b=AeuNb9t1hPyRcfNL8INGMdNjcIo2TfEnmKmVYo3IggtNQQasyEBFHJrERrvQ1g8f+L
         X7vJlTsMVY+61UjPkkbK1TNmLhSBPOQspN54F1vcpRP/r9eQl5Nq4fdHRQNVn3luLAvt
         UVow2E6f/NJS5waO86rvUTeIYx7w4WRFhHmZ7XIJMy4Rnwfw7swfCFpd+++KFfPl48FR
         yeEfGo07C1rtmJmkyxD8PwwAnGcNxNH+pNzwfEAYvCQ7/uQ/zRduqgDenjrAFS6HtcB1
         rLwhhFUrx+W6/p/gj3nhD3oIVNjb2ZAJxN6XiMRxh2/YDpowx5OGl4HFxszkn2y4pHmX
         4DJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795459; x=1798400259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LVXBHjA0pe2vnNmQ4/inxKW865dpUsGStlmLG7XwNQ=;
        b=CikPIHsBmZ00XR+JZnkZWyokn/9cL2tl0HwUgrLLsMb1/EUD9Rdmnl3bRlGmTaZGNH
         qHIATDlRh2XloigjhPMJiabn0/IzwFsbf3rLwwq+Ls5b5a3gm45ebccvoZIA27nc89TO
         p00LPBo7knGaxs+WB7TJBY1M36xNkcqBLDfXAm7FYy9bSDIi0Kl/bO2fWK4IN+WcDcXs
         NZmHODaC+qmdpN70kD9xijlrj+R8TNHENOnLEV2sb5kht5LBgn7gxjPVTsRRZvtymjvK
         dAgQM8MUuFjmuXbBiDjfmGlHDtld6xyG4lJwesgpgSRlkHKos9JsIlKB+Gbv987bYcBD
         o+sw==
X-Forwarded-Encrypted: i=1; AL+hErEtHiKqL0uELTDF26zGFBlkDuctGI6yqZGnN/Rauhml/SgR6Z8ixoEHPbgPCsgD2/r3yXiiLeKYDw==@kvack.org
X-Gm-Message-State: AB4q+uECRDOt5X8d4QiDqo5ZWKoYO4s3KckzWcaFrLQ3UG4tLmiKu9LW
	YhZGLJBFE7Ehzi8UalDQRW7GyzVxQzKfZMoa2tAcvI/VZ9n0Z6AqZB0=
X-Gm-Gg: AZFdTZeQsm4btDDpzmPQQRbdY/u1lv8NDUBe/W4k4zAxuxbxRhW4mcVQ6jeSAv0O5KZ
	+nCyDpbfKnTKceUyyV/IWTYG2rEjdajMO5fHm0npFrdvCp36h01Ni/kzupXPrezOzDQblZc6qnB
	905iddnaop0zixorHUs85ccm/UlhNdqdX7+UkvqluN32i1ZS1gRKIvh6WI4G6V7hKVoCrkg/s9p
	/7hhwzqBDjgNWfvRLfY8L0/yi9E0LZRVDP+LgIns1VDMUuROGP//ma5b0ecyEXPMhKss52wShK1
	tg67ySFvchFwY1/7d5PC4HDcz4IBklDzsc0AipcAUwivkjM89/RwoNv6520hlnkxZ2S8bNONjTQ
	avK1oEhvnv++7HbGfOAi4bm8oMtK61/pEYQVdnp4LxcooSq++5ovRbRcVFY41FKqy5/nxPGPtb0
	nkSasJ17t/buRe6xc0guK3FEK1gR3cELP43jgxlKMQ9ggaNH3M9YQ0RsjvfUSz0fJ5ZBjyDEMyp
	j3QtiX4pe5S6fxmqvJRL1M5o9yGWzTF4WBvivnT3SIG4A6Dx9z5KGmO5ZhuO25t1rDks5ovVojT
	vIfyxeE+yFab2yv2OMggySk0qspXk49MG6XDAW3ooNlRyZKaP5THUkM24EXoaYs5SMeqFGHuo2l
	bJZiov68yB+7qxQkMZg==
X-Received: by 2002:a05:690e:c8b:b0:681:d1e1:3cca with SMTP id 956f58d0204a3-681d9ee9609mr1597153d50.54.1797795459648;
        Sun, 20 Dec 2026 11:37:39 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:39 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 1/9] mm/damon/core: publish report queue slot before advancing tail
Date: Sun, 20 Dec 2026 11:37:25 -0800
Message-ID: <20261220193733.65292-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 87194180009
X-Rspam-User:
X-Stat-Signature: 8os6q4tmecomx9fkfnb71rahq3y4bgd1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797795460-827767
X-HE-Meta: U2FsdGVkX18fsm20G4cGpkqk8VGQVZzky8MS7rfhGefNOghk9cgNwyi4ypOEpJ2HNSESx+/Elbu+vBKKubH+eeI8qpQd/JexENbuhEl6EGNFoKEmk0ROHuYldNW5hRu4es7HyypezqeE34HNNBx9pJvYBZ8BxeFOZV7qCuba2PvFDOTW0Eest+j69QgvcxYof5Alx4tNAnMYC6pxRgVL0Q/6RQ3NSCxDgGaVDnMtjt5f7SmfaeD6TVOP6KUUwDm6JnSljYEgXuXosFMFpaetHJz8KRdZjCwHM72fRS6x8RxEAER6KLyMSGweNRaHlVYqY9SL9NFpzCi7ZD01/qP8lmQVRs69uNsWH3vcDNCWcEWsIJqZTnbWizlb59Jog8OoeALb7i+GeqUtyzKbbljbIPz1aIvJKBtBrkJS8jGk7ZhOuufB1Lh3HSildKOSsb3SF3QhXhMBUJxXMF/pm8x8mTU09XC23FzcskvZjUJXAUZlaL8io7Jf+gysWhI7oH4nZPUXnCLP+ewSDpGYJZrCude65ieCm/h/XfoxehR6TEoPorBsnbsanUVEE4Y++7MNHRyfW6d7FXQjs2uFRHcwYRCFm4hDBQb4i92GMeOte3BpnsCFjK/lb4BBDrwjBlMm5Qhw+hx2zVSl53YuT3X8qjvO+ZpokaL7dbfn/xOc7KPmEHkY1DoWVbqKcbAY4Th/RLMw8yfB69cZiOgbAY+Lr4BcGTPfFpxnZqE0dubsr1R1MDNsY1DkQpX0Fej6XV1LuRhWk6FifD8tobJopRehQWKcT7XhiJsguf8IsmBhW6Vrt0ofDXeOLUWHlO1ijs9gqHyHuWGC1KOeIg4l2Dc7CXO6CzO6D2QP/XfcnPfnxJoDoliU18l6TmH1RCnir7ITWcu+3l46u+uIiAquZy7uDMo5vBwmZY0+oSyzA9CTbVCEiwrbt7eJMgFo2mqzeqwUOluAzjHIb1BtSN3iK1W
 ImOSfU+5
 jAIOXf5tkq7/zOtpbjNqeDGwviVP+ooGmZ+DHhrbXUb2kA5hx1+0MmmL2SiRtU3IKizcJm3ASg2TeJfAOOH1eWbfEXBHOgYZ0TUoMkAas/znQhRdSvnaocBlR/ZWmAVwPQGlhx01OpSwMO5jGSrcPUTnkaqt599MOnRoU2oVzTojMBVVcL32Tude85qB+qbO+ix5VJkKz9QncVc8gmMeKj5exrIWwkQ5b90n9YeBjasB6bg2JGYGIXe7JNRnkFz6aOK55FZuLVCBihTUcloYy5/ouJwv13MYUO5/fdwRT/ah1ZUoHpDq/YWZX0Qnenl/RIwM3m3EwOnjGLbbQBF1iqEw36UgcFsjhTDxU/5IXxyHLQ+/mGdLo3ypIGaaRmPCulzu843uHJgzByctxt/TbnZMljlOseCv721Fp1w97NiAcmO6qNy9jKvEIIDEzbHEK/60c9fpsjyEELqTPQ28MMqFymFi4Wo3G6xNsL74Ftj45ePibDuWMousS3DraoS34zvuJQJOMp6LzsQy1CHK/c2uquDeebjt6Ek4hj96ChCpe+I6FpwkmOOLo+6Btl5WTZwGBDD6nDMs9JjJAsX+jXLT4Tfen+Z0vJ5YR0lVkd7bYlFWW5gtSRuQgRviLc4R7Nj4on3CFg0S1DUHRWXtxgJrzb1AKAA7LOwWGCwPU7GqtD92FLJH72BMCSGrKXh0BTpe3E224sCXIRKkg0NVmX0PTpQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_submit_report() stamps jiffies before taking the queue
lock and advances tail before writing the slot, while the
lock-free lookup reads slot fields after its seqcount check.
After wraparound a reader can therefore stop on the stale
timestamp of the slot being recycled, or read torn fields.

Stamp jiffies under the lock, snapshot slot fields before
the seqcount retry check, and publish the next tail index
with release ordering only after the slot is complete; the
lookup acquires tail and queue size.  Zero-initialize and
initialize the slots before publishing the queue size, and
reject submission (-EINVAL) or return no match while the
size is still zero.

Fixes: a0785a457720 ("mm/damon/core: make damon_report_exist() lock-free")
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c             | 66 +++++++++++++++++++++++++------------
 mm/damon/tests/core-kunit.h |  6 ++++
 2 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index bc0ed0b9939f..b78bf1ef4986 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2702,20 +2702,35 @@ static int damon_submit_report_to(struct damon_report_queue *queue,
 {
 	struct damon_report *dst_report;
 	int lock_old_val;
-	unsigned int tail;
+	unsigned int slot, next_tail, size;
+
+	/* Pair with smp_store_release() in damon_init(). */
+	size = smp_load_acquire(&queue->size);
+	if (!size)
+		return -EINVAL;
 
-	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
 		return -EBUSY;
 
-	tail = atomic_fetch_inc(&queue->tail) % queue->size;
-	dst_report = &queue->reports[tail];
+	/*
+	 * Stamp jiffies inside the serialized section so timestamps follow
+	 * publication order, and publish tail only after the slot is complete.
+	 */
+	report->jiffies = jiffies;
+	slot = (unsigned int)atomic_read(&queue->tail);
+	if (slot >= size)
+		slot = 0;
+	next_tail = slot + 1;
+	if (next_tail >= size)
+		next_tail = 0;
+	dst_report = &queue->reports[slot];
 	raw_write_seqcount_begin(&dst_report->seq);
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
 	raw_write_seqcount_end(&dst_report->seq);
+	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
 	atomic_cmpxchg(&queue->lock, 1, 0);
 	return 0;
@@ -2738,31 +2753,41 @@ static bool damon_report_exist_in(struct damon_report_queue *queue,
 		enum damon_report_type report_type,
 		struct damon_addr_range *addr_range, unsigned long jiffies_old)
 {
-	unsigned int idx, nr_read, seq;
-	struct damon_report *report;
+	unsigned int idx, nr_read, seq, size;
 	bool found = false;
 
-	idx = atomic_read(&queue->tail) % queue->size;
-	for (nr_read = 0; nr_read < queue->size; nr_read++) {
+	/* Pair with the release store publishing the slots in damon_init(). */
+	size = smp_load_acquire(&queue->size);
+	if (!size)
+		return false;
+
+	idx = (unsigned int)atomic_read_acquire(&queue->tail) % size;
+	for (nr_read = 0; nr_read < size; nr_read++) {
+		enum damon_report_type r_type;
+		struct damon_addr_range r_range;
+		unsigned long r_jiffies;
+
 		if (idx)
 			idx--;
 		else
-			idx = queue->size - 1;
+			idx = size - 1;
 
 		if (!raw_seqcount_try_begin(&queue->reports[idx].seq, seq))
 			continue;
-		report = &queue->reports[idx];
+		r_type = queue->reports[idx].type;
+		r_range = queue->reports[idx].addr_range;
+		r_jiffies = queue->reports[idx].jiffies;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
-		if (report->type == DAMON_REPORT_TYPE_NONE)
+		if (r_type == DAMON_REPORT_TYPE_NONE)
 			continue;
-		if (time_before(report->jiffies, jiffies_old))
+		if (time_before(r_jiffies, jiffies_old))
 			break;
-		if (report->type != report_type)
+		if (r_type != report_type)
 			continue;
-		if (addr_range->end <= report->addr_range.start ||
-				report->addr_range.end <= addr_range->start)
+		if (addr_range->end <= r_range.start ||
+			r_range.end <= addr_range->start)
 			continue;
 		found = true;
 		break;
@@ -4960,6 +4985,7 @@ bool damon_initialized(void)
 
 static int __init damon_init(void)
 {
+	const unsigned int nr_slots = 1000;
 	int i;
 
 	damon_region_cache = KMEM_CACHE(damon_region, 0);
@@ -4968,19 +4994,17 @@ static int __init damon_init(void)
 		return -ENOMEM;
 	}
 
-	damon_report_queue.size = 1000;
-	damon_report_queue.reports = kmalloc_objs(*damon_report_queue.reports,
-			1000, GFP_KERNEL);
+	damon_report_queue.reports = kzalloc_objs(struct damon_report, nr_slots);
 	if (!damon_report_queue.reports) {
 		pr_err("report queue alloc fail\n");
 		kmem_cache_destroy(damon_region_cache);
 		damon_region_cache = NULL;
 		return -ENOMEM;
 	}
-	for (i = 0; i < 1000; i++) {
-		damon_report_queue.reports[i].type = DAMON_REPORT_TYPE_NONE;
+	for (i = 0; i < nr_slots; i++)
 		seqcount_init(&damon_report_queue.reports[i].seq);
-	}
+	/* Make the initialized slots visible before readers use the queue. */
+	smp_store_release(&damon_report_queue.size, nr_slots);
 
 	return 0;
 }
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 323bb0280404..69e1cf83c55b 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2568,6 +2568,12 @@ static void damon_test_report_queue(struct kunit *test)
 	unsigned long first_at, last_at;
 	unsigned int i;
 
+	/* Uninitialized queue: submission fails, lookup is false. */
+	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
+			-EINVAL);
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, 0));
+
 	queue.reports = kunit_kzalloc(test,
 			4 * sizeof(*queue.reports), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, queue.reports);

