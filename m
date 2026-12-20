Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A1A1606A333
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcrMFA9H
Received: by kanga.kvack.org (Postfix)
	id A5D706B05BE; Sun, 20 Dec 2026 14:37:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E6B66B05C0; Sun, 20 Dec 2026 14:37:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A2F66B05BE; Sun, 20 Dec 2026 14:37:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 397986B05BE
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3BF21A11A0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:53 +0000 (UTC)
X-FDA: 85565371626.04.3724AFA
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6BA7C1C0004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:51 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZcrMFA9H;
	spf=pass (imf20.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.139 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795471;
	b=vt2t+bVi7lDlww9t4c+GeX6blEGOtW2aUJ90iWN2Kw3C/OgVsWwvEQqeF2d9pOmLmaSk28
	eCakrO1glGN2Cpu/YWdwOD3RugkxzLlAU3XMD1BSrYnToOjR+SeppoJqeMFuYO28vZcSmY
	cSKateVTXSyJ/3d/GggERehFEwuTf/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jsbhdAPPsRkpNZfeKbj59iFBdUHbolC4bSc95/5BBe0=;
	b=gJPUaYebjao23SkvA6koPBmLszf4UJ3o3V6vxv5q/VHm4iO9Id5u3HdmvmaeXUdsDLdZ/d
	vJZL2qNvsoJfeu0ojbFrh/w6mit58SoiHc8XtoYf/xExZzXmWma1T3G9Bg7Sa0RkNsEwA4
	Rtsc9Nfyhj59NY+mSghPuOFfuwN9Ktg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZcrMFA9H;
	spf=pass (imf20.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.139 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so547803d50.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795470; x=1798400270; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsbhdAPPsRkpNZfeKbj59iFBdUHbolC4bSc95/5BBe0=;
        b=ZcrMFA9HpQMZaMU6uGVAMylc26w/mxTT40jfvuyj0lgmgXUeVbA8GcoRO0YVArLh3a
         FZW8by7HpngdN13LsTVS+8PZox5MpGwAIeQHgEhFi1vi3r0pwlSzbegMAvDtxkUECVoO
         +W7SEHCYDv8WzApgoDDI0Cp8tdfhLPOrMbyYYLz+AqLrUk7UzJopC21UecRWS6QA3Jov
         6GBynKQA3k1dlLBN5+k/jPCEf34OIxA4EBf+B+H1Zm89Wz7bASZq44z0O/09i1+wxBPG
         B7ZJ3WWsfWTO7S7V9AHLyU0J2UjMrt0NSmWT3C+LAECo4neaD8f/ilrzBwcHfbfrlLNM
         ZIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795470; x=1798400270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsbhdAPPsRkpNZfeKbj59iFBdUHbolC4bSc95/5BBe0=;
        b=oairPWutsuh5ETzbGr5Iho6OFAjoXGs3xZFbzxAjKXPcN6O/o8bwOlM4C5VXFLCw6n
         ShzhvBE/2fvoxKWuo6mM9HhZpbUaZoL5YMJHoouHqjPPhnxioOHFTFRUMsAiHVMze6lD
         1/paqAa+0wfCfwnJ43FenDMugjIRgUaEGZdniJL/TxZMkTG4LI3KV2dUXCqFHMJrmnvb
         eXUKE2LrONfHtdzcvPKIiBzlgfcJr6AnNczL3sqcC/UENjIP2JhvjBgi/HBxBcn6Py5I
         vS2aL/qIF61kQr1ICyNha3GPJKUFK2oGQHUfDaA67OjoG5Bo9cie8OZeebPUvVF7glvC
         o25Q==
X-Forwarded-Encrypted: i=1; AL+hErGQpZ5b5/hkXrOqaW22KZPLjimCyn3T4RswFRyB1c7MfBR1s1rejp3POtY3zNgBMS9rVvvg1OXRng==@kvack.org
X-Gm-Message-State: AB4q+uEnQx49iBp2uzj6rW5i91OmaB1HkszQS8EG6BKSqxsTKF966QEl
	QYCrx0eUSzM5o1bpvBjaVnzHT9dDbTzw9xj8IUN69Wv2OUXfbbks4xU=
X-Gm-Gg: AZFdTZdMruR4imw+QGdvceDlWHkhE2Q+FpTedx4FjwhOfkD4Zk8/tQWYPOntHcu5ooc
	ldAvGwACNg+4Yh/I4Tes+zYO+4C9tGmq90YKrYlLrESYnVroNfN8oue9S4yJFw2G+gm/HUB8DeZ
	yVA2Ql6rekI7mmk1u4kTBjC7l9UKKaPOFotbmoLErWh1rW4bn5mkDaxH431wY3FF2PbJvIHaTwC
	izPGQQpq8csG6zyfc8RaWPQyreKi1qxFAKPTSvKfke7XVK31aPiJncVOsfFFnlXQEwla33p/sC6
	lDFleOyd+jXqU1drvv4r79EpZ3oQzsJTTK6WuBow81mwosKCyL2aw0XT4ZaFelJfAynlVs6Ivm8
	08b0uJVXtW7bsyTttSWWnbMJDvlU0FaLGnM9L4dN/5DOxpYTwk+I9YUIXUHW/I8tbh5hckUNOE8
	+eW75nkWIDkF7l/dXofDTGV9VBF0Hnd7S7tQPPpayCw/cwBlN3+WtTr2nk14tCMHL7fnxW5Sz5L
	QZPmOS6b97dT+YyI0lERI9kg5tFTZvppgLw3W93xu8pXG3tni+Cnad2iQIjICoCuAFuFsFxscHH
	DGQYPQrH9orjiSHpDN+/92RuIPVZx+GYbviSq/aSteOy70wnic8272NcFPpxfdCtEZVt0rak7KM
	WoYfjlogneqxMUbCODA==
X-Received: by 2002:a05:690e:138c:b0:679:a4a5:10c2 with SMTP id 956f58d0204a3-681d9f73a4dmr1940006d50.92.1797795470443;
        Sun, 20 Dec 2026 11:37:50 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:49 -0800 (PST)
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
Subject: [RFC PATCH v6 5/9] mm/damon/sysfs: add monotonic producer_id to report producers
Date: Sun, 20 Dec 2026 11:37:29 -0800
Message-ID: <20261220193733.65292-6-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tmmcsuuf1cw1knpkh5jiu8gh4rzzp5x1
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6BA7C1C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797795471-373260
X-HE-Meta: U2FsdGVkX1+fLHXuOKZQ7UQWFOme12p0pb1HyxepCcAvM99KIXSi+O5mj8LfQurIkRvGsMFHpZbUIasSIAdj9h8w/Vj1hCeQhuZeCwPyi4d+ANUdP1fQjzPZcmQzxMbVYPfYsRiaB7Ye+t09gNn3NFR3/qKOLcVA9e7eanXhpNWXPAPHa4/fOD7IpPRCGQK5XqiDyiAMX3nE0wSh57k7o22OXWhayhQoRA+xlqku5FmixRW1JvPcZ8oJLjUiooyRS0INUrrzNne+nUoWvY7vLy74dVVuAGtNCUh1UH9AWn8uPfBiHzpzrWen+OYJVRFJ9TQ9/rPFQ3TVtbg/gz6E5V49VBUEqBwXSW26ZzSCgiIc2m+9bit3ff79SKfMO1M4kepyEREg9rxE7WPzHLopdG/18Ui2ZvYOAmpHSQMtHZydexSTaJKUTRqeDyqJORnKdVtzXwwV1Kkka95NJA3xm9dFjK0hAHK+a4GCb5npMFBYlaRwOMRo3fpKmtlG74Uscnz4e3Yzr30K0voZMzVzpLOPQygPiqKzXuVgLmRpk97QNkXbaEShKTsmIz3xfI1HegaBEy74w6YL8xxRfUo2UZ0NrcGFnLifwZ54puzrl5C/7h6GUStYnNTG2woBUvB6eWfpGPCfIWjwXvxzmWgnBnKcttBMciHpYr+rCm8G62mKVmmRW1sOHp/v/HCCWVvqNJpK1W80Gb9y8Rf68CUIJ/vPBQhg3IBGj5IRIVzotRn6Ro1CJmRP66YiAzrEMHfqCsmaJ8/NyhCKdi25vq/F8fG42o4ba6bmDUew5JELjZgDaUjO2egr5JqdNRyMDc2Pb/TmJ9aPs99CSuam/PDAixk7MX915xFM4Vb9LSfVBXX34m1Ari2Z9xTdNdcvKH8XI89aQ8QYKadfCnPmEg0hsO19w1fcUk0Sp+VBMyD8CeDB/taFdEz9jFtgJtgJxnLs42IIoBhRT8Al7pcCkuB
 cFW11gS/
 ngrEmt/3cMdGrY4bCqz7WNXgACIDLa7OQI8hgwHSIT5awQ3EZOFJWlzEwsh1eSq9fEi1QrDiq9IFR9GjIXEgx/JlNqp1n+BU8lJ332TyF79cRU7nNjkBqHlILOENphjg6kv5OmoPKUaBS8XKOTgl47r34/1OHL7ar8H1XXEvKAZHif8B/II69lBfEe1SpsDExG+vUbPWRupfJ02W3Ah/iSY+pf1MueaZzs1cp+JMpRGR71QOEiALREoTheyBMMQeL441rQO/gUawv2qrEm1J+RO4g0v1IXpBJubTVvUKijWcfLs5gyVO7o7GaGzYfFKv7rmJ/MsSjqJmHTlBimYU9T5LIGyHtjqRmnRh9EJAcEn4REpMwYe/+JfGeSzD4d8jmfUdZj3EjH9sR9tsLm1xuM5N2k6IM+wLfdwG+c9k+fgF8lS6p2VJkQLwLAfjaTFyKPXVkvQLGueTlD4Ij2QmP+PS2p4QoLwQINplrKoMlSY+zRy++ApTnKiGodDW0pZP6PgrwymBxHZzuIoHZg8l+x/xIZrDvXrxjxHr92Ktag8B9LXE02MRt9dCYnOeqbSbApTC6u6GsR2Nw4rRO7LLrRPGmG3iP2wKqmjuDjZggRdxYyWpgWFD4DzybUOoQjPBvfp6DogRNed+3S8hNnn6ubz8GBl3tOYuhVS9IQ15m2MAtbEW01SlbZHr2YRHthk9LdPQo3rU/UOtWzo/nTrw0QRqXvGXy0mvMWQCobKuWMX6WtmFXvRUjJcV9ZyD544FbhByuX6U/2u5W4/3bV4yetR040Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multiple producers share the global report queue, and
reports carry no producer tag that userspace can name.

Assign each producer directory a monotonic, non-zero,
read-only producer_id, never reused when directories
are recreated, and tag submitted user reports with it.

Guard report_type and producer_state stores and
addr_start/end access with mutex_trylock; contended
access returns -EBUSY.  Numeric writes parse into
locals before taking the lock.

Document producer_id and -EBUSY behaviour, and that
empty or inverted user-report ranges are accepted
with undefined matching.

Add a KUnit test that allocated producer IDs are
non-zero and strictly increasing.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |  36 ++++++-
 mm/damon/sysfs.c                              | 100 +++++++++++++-----
 mm/damon/tests/sysfs-kunit.h                  |  31 ++++++
 3 files changed, 140 insertions(+), 27 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..70c9e0a3b3c2 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -717,17 +717,36 @@ Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
 		named '0' to 'N-1' under the 'producers/' directory.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only monotonic non-zero identifier assigned to this
+		producer directory instance.  Never reused when directories
+		are recreated.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing to and reading from this file sets and gets the type of
 		the reports the producer will generate and submit.
+		Writes can return -EBUSY on damon_sysfs_lock
+		contention; they do not wait for the lock.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	A file for requesting actions including enablement and
-		disablement of the producer.  Refer to
+		disablement of the producer, plus 'submit' for
+		'user_report'.  Writing 'submit' submits one
+		'user_report' report with the staged
+		addr_start/addr_end range.  It returns -EINVAL when
+		the producer is off or its report_type is not
+		'user_report', and -EBUSY when the report queue lock
+		is contended; the report is not queued in either
+		case and the write is not retried.  Unknown actions
+		return -EINVAL.  Writes can also return -EBUSY on
+		damon_sysfs_lock contention; they do not wait for the
+		lock.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
@@ -736,7 +755,17 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	Writing an integer to and reading from this file sets and gets
 		the start address of the report to manually generate and
 		submit, depending on the type of the report producer.  Note
-		that the start address is inclusive.
+		that the start address is inclusive. Reads and writes are
+		serialized with report submission and can return -EBUSY on
+		lock contention. Updating the two address files is not an
+		atomic operation; users must coordinate multi-file updates
+		with submitters to avoid reporting an intermediate range.
+		The range is not validated: empty (addr_start ==
+		addr_end) and inverted (addr_start > addr_end) ranges
+		are accepted and submitted as-is.  Matching behaviour
+		for such ranges is undefined; with current probe
+		checks they match nothing, so do not submit them
+		expecting a match.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_end
 Date:		Nov 2026
@@ -744,4 +773,5 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	Writing an integer to and reading from this file sets and gets
 		the end address of the report to manually generate and submit,
 		depending on the type of the report producer.  Note that the
-		end address is exclusive.
+		end address is exclusive. Serialization and multi-file update
+		rules are the same as for addr_start.
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 107e39993276..4715fc75a46f 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3114,9 +3114,12 @@ struct damon_sysfs_producer {
 	struct kobject kobj;
 	enum damon_report_type report_type;
 	bool enabled;
+	u64 producer_id;
 	struct damon_addr_range addr_range;
 };
 
+static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
+
 static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 {
 	struct damon_sysfs_producer *producer;
@@ -3125,21 +3128,34 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	if (!producer)
 		return NULL;
 	producer->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	producer->producer_id =
+		atomic64_inc_return(&damon_sysfs_next_producer_id);
 	return producer;
 }
 
+static ssize_t producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_producer *producer = container_of(kobj,
+			struct damon_sysfs_producer, kobj);
+
+	return sysfs_emit(buf, "%llu\n",
+			(unsigned long long)producer->producer_id);
+}
+
 static ssize_t report_type_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	enum damon_report_type type = READ_ONCE(producer->report_type);
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
-		if (type_name->type == producer->report_type)
+		if (type_name->type == type)
 			return sysfs_emit(buf, "%s\n", type_name->name);
 	}
 	return -EINVAL;
@@ -3153,16 +3169,19 @@ static ssize_t report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
-			producer->report_type = type_name->type;
+			WRITE_ONCE(producer->report_type, type_name->type);
 			ret = count;
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
@@ -3172,7 +3191,8 @@ static ssize_t producer_state_show(struct kobject *kobj,
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
 
-	return sysfs_emit(buf, "%s\n", producer->enabled ? "on" : "off");
+	return sysfs_emit(buf, "%s\n",
+			READ_ONCE(producer->enabled) ? "on" : "off");
 }
 
 static ssize_t producer_state_store(struct kobject *kobj,
@@ -3181,27 +3201,32 @@ static ssize_t producer_state_store(struct kobject *kobj,
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
 	struct damon_report report = {};
-	int err;
+	int err = 0;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 
 	if (sysfs_streq(buf, "on")) {
-		producer->enabled = true;
+		WRITE_ONCE(producer->enabled, true);
 	} else if (sysfs_streq(buf, "off")) {
-		producer->enabled = false;
+		WRITE_ONCE(producer->enabled, false);
 	} else if (sysfs_streq(buf, "submit")) {
-		if (!producer->enabled)
-			return -EINVAL;
-		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
-			return -EINVAL;
-		report.type = DAMON_REPORT_TYPE_USER_REPORT;
-		report.addr_range.start = producer->addr_range.start;
-		report.addr_range.end = producer->addr_range.end;
-		err = damon_submit_report(&report);
-		if (err)
-			return err;
+		if (!producer->enabled ||
+		producer->report_type != DAMON_REPORT_TYPE_USER_REPORT) {
+			err = -EINVAL;
+		} else {
+			report.type = DAMON_REPORT_TYPE_USER_REPORT;
+			report.producer_id = producer->producer_id;
+			report.addr_range.start = producer->addr_range.start;
+			report.addr_range.end = producer->addr_range.end;
+			err = damon_submit_report(&report);
+		}
 	} else {
-		return -EINVAL;
+		err = -EINVAL;
 	}
-	return count;
+
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
 }
 
 static ssize_t addr_start_show(struct kobject *kobj,
@@ -3209,8 +3234,13 @@ static ssize_t addr_start_show(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	ssize_t len;
 
-	return sysfs_emit(buf, "%lu\n", producer->addr_range.start);
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%lu\n", producer->addr_range.start);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t addr_start_store(struct kobject *kobj,
@@ -3218,9 +3248,16 @@ static ssize_t addr_start_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	int err = kstrtoul(buf, 0, &producer->addr_range.start);
+	unsigned long addr;
+	int err = kstrtoul(buf, 0, &addr);
 
-	return err ? err : count;
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	producer->addr_range.start = addr;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
 }
 
 static ssize_t addr_end_show(struct kobject *kobj,
@@ -3228,8 +3265,13 @@ static ssize_t addr_end_show(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	ssize_t len;
 
-	return sysfs_emit(buf, "%lu\n", producer->addr_range.end);
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%lu\n", producer->addr_range.end);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t addr_end_store(struct kobject *kobj,
@@ -3237,9 +3279,16 @@ static ssize_t addr_end_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	int err = kstrtoul(buf, 0, &producer->addr_range.end);
+	unsigned long addr;
+	int err = kstrtoul(buf, 0, &addr);
 
-	return err ? err : count;
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	producer->addr_range.end = addr;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
 }
 
 static void damon_sysfs_producer_release(struct kobject *kobj)
@@ -3249,6 +3298,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 	kfree(producer);
 }
 
+static struct kobj_attribute damon_sysfs_producer_id_attr =
+		__ATTR_RO_MODE(producer_id, 0400);
 static struct kobj_attribute damon_sysfs_producer_report_type_attr =
 		__ATTR_RW_MODE(report_type, 0600);
 static struct kobj_attribute damon_sysfs_producer_producer_state_type_attr =
@@ -3259,6 +3310,7 @@ static struct kobj_attribute damon_sysfs_producer_addr_end_type_attr =
 		__ATTR_RW_MODE(addr_end, 0600);
 
 static struct attribute *damon_sysfs_producer_attrs[] = {
+	&damon_sysfs_producer_id_attr.attr,
 	&damon_sysfs_producer_report_type_attr.attr,
 	&damon_sysfs_producer_producer_state_type_attr.attr,
 	&damon_sysfs_producer_addr_start_type_attr.attr,
diff --git a/mm/damon/tests/sysfs-kunit.h b/mm/damon/tests/sysfs-kunit.h
index c2bba2e01301..af2ca74ee5dc 100644
--- a/mm/damon/tests/sysfs-kunit.h
+++ b/mm/damon/tests/sysfs-kunit.h
@@ -103,8 +103,39 @@ static void damon_sysfs_test_add_targets(struct kunit *test)
 	kfree(sysfs_target);
 }
 
+static void damon_sysfs_test_producer_id(struct kunit *test)
+{
+	struct damon_sysfs_producer *p1, *p2;
+	/* sysfs_emit() requires a page-aligned buffer. */
+	char *buf = (char *)__get_free_page(GFP_KERNEL);
+	u64 shown = 0;
+
+	if (!buf)
+		kunit_skip(test, "buf alloc fail");
+	p1 = damon_sysfs_producer_alloc();
+	p2 = damon_sysfs_producer_alloc();
+	if (!p1 || !p2) {
+		kfree(p1);
+		kfree(p2);
+		free_page((unsigned long)buf);
+		kunit_skip(test, "producer alloc fail");
+	}
+
+	/* Sequentially allocated IDs are non-zero and increasing. */
+	KUNIT_EXPECT_GT(test, p1->producer_id, 0ULL);
+	KUNIT_EXPECT_GT(test, p2->producer_id, p1->producer_id);
+	KUNIT_EXPECT_GT(test, producer_id_show(&p2->kobj, NULL, buf), 0);
+	KUNIT_EXPECT_EQ(test, kstrtou64(buf, 0, &shown), 0);
+	KUNIT_EXPECT_EQ(test, shown, p2->producer_id);
+
+	kfree(p1);
+	kfree(p2);
+	free_page((unsigned long)buf);
+}
+
 static struct kunit_case damon_sysfs_test_cases[] = {
 	KUNIT_CASE(damon_sysfs_test_add_targets),
+	KUNIT_CASE(damon_sysfs_test_producer_id),
 	{},
 };
 

