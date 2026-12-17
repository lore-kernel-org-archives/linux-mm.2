Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FFD0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3v/2zbU
Received: by kanga.kvack.org (Postfix)
	id 7218F6B0643; Thu, 17 Dec 2026 16:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67C3D6B0646; Thu, 17 Dec 2026 16:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 543F26B0647; Thu, 17 Dec 2026 16:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 25F246B0643
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:00:23 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9EE15A7FF9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:22 +0000 (UTC)
X-FDA: 85554693084.11.02FF5D0
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	by imf25.hostedemail.com (Postfix) with ESMTP id 928FFA001F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:20 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="V3v/2zbU";
	spf=pass (imf25.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.137 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541220;
	b=odCrx084u+DHbaD3pJf4XAWLDcXnlhQFh/4rnojKuxAE0waZCZJcFKAt59wU+SR03vDZo6
	1c7oP94mD7GICZQ+qAUpeg9aCF+iUwkEwwk+tkTwzzo5eZUZWYKn0Q5Asb8gRsQLRiaKMk
	CY13FL7FEt9xzK8x0/R93WnCGCMukSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
	b=uR6hzL5oLhpTT0PDUtH0Vv7uM8Dm8ev2I1o5WLedG7huCGhU3fNGzFCrQHao5Fk4vvZxAx
	Tf8+QSjMk+6ilq9d5FFR0gbobft/ioprs2vJZSBxOsxO5RuwKSMBttkkXwz4lFW8FpJiPl
	AlXWAZrcP2f2mewh6vuBv5Nk9jTZuwc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="V3v/2zbU";
	spf=pass (imf25.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.137 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso2909567b3.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541219; x=1798146019; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
        b=V3v/2zbUEuIpxsvu/4jM7tZAaXyIJuihbqDp2ySQqqhUrmJMC6buF5PE6otitjf+nz
         uymi0ihrorW61oQoF0EELZsYSKziQNYeNhJwnrJ5pBunspkkodOeclgTgkEHVbmWIIJR
         9PjUnNqYNy/9tlUe/ZNEuRmCwuhZUX0di68jTaF5MmnOu8rrisTVjwuI/dUE5tcyVKon
         XNGP35cZonu/FzX1otwd+1o3l+p0sGKp4gDO/lFCPff8IV1EbbahCO4VAcywwvAaO2HG
         QfirOC5PPcUO5Np9qDmwnornyA7itQaAXZuqq1j+IXeiSsqKl+z9Bvbn87DhdpZqzqms
         AjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541219; x=1798146019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
        b=kN2cHkrY/o5fXrJJHMqw5iy0aap93mhDbLEHf0tYy+brx+x9pPt596Zr+G/UdJ4D7X
         8MvcbTVKAc/D+0hWoLxK2gOjjMdneLMccE6tzd01/Nf/yB2/a1ajosevsoDAs9NOPJmt
         3KEZHUvA5tdSCZoxdCgpf849po14llMXvZrSqecowMicQLANTOnIuaCqxGaB8lskiWlI
         vj9ZCHGNVPPgE6xy+zibfVTZhH3VFsTA0YMt3K2uZU0JezsR8GbN0OaQEPR5fs0AFfrX
         hZuB3jKp9Vy7TaEavQmlM8Va9iZRIc1P9G+VQbARijZx/Me/iUhh+JTm0TPaClwePzxq
         ObKA==
X-Forwarded-Encrypted: i=1; AL+hErFv77qRdTJFiBT7gbHp/zGuQ6cRgRVMoa5KIOxz5Nru5rGblW6LMA1ZZ19/JNYkdH6mpx7i66oQKQ==@kvack.org
X-Gm-Message-State: AB4q+uE1Q5nm4UGmDJbQprD8WQZGuUi+FvfFXSXGxsFzomv7R7/g2fMJ
	EMP7A7+Kwl9HcLMAUxX/C8CM3u9WqNHA+GpDsIfQp89uK0YdNLAionk=
X-Gm-Gg: AZFdTZffXbCYzRhG0B0Whl9s9PFCqanFZ5rxIesR4h1yQLGbpKvTUG72EsT03ui6Z1f
	TpLWEk4GTnZW2uXt/zDlhV0D1z+ZDiRaHgS4RZxzRj3daOxC1376s1qAzbTNUN1aDbdy79CDmzo
	CrTeW69op564Y8bNy+wgcJygEkfkMyMpyrgOmm9c3EJNCw2PL3Z95B3+SPIvX8NWLQLNM+MTdq9
	K+B0cRYfeIt6gwtQEatwXffiHExFelX51Nz3vpdqEgg3CyhZ5FQ5DcXOaBq+37oYqmqCl2H+DW4
	ZoSikZUC5AVc+1uilr0ISCvoiq+2giLmYoGwrSBknopnYykrs6EIWe09f/CKa8lJK0Kef8x1s8k
	dhokVUGuN6DhVTHyFj9G5+IlFJsZ3wOr4AusWZZNA4pljaqzbdygUHWgAsb0ijQe1GMY+S+Qazt
	pyirrwotsPkGXOfMyAagrywMq5qpWKpa7hOgcVLuc1Aiux0GP0mSdh2gaeHncvRNHAj/4wjmEKO
	QPSTU28O8ktM2fwQbDNXpU/1I0Y9mlby2y03dO4u/CydyIPLy+PzKyvjaxIjnMC41QLS9zvILgd
	r04Apohjjuhwzrs3RBX0EsTE1QZoSoBhZbbOTn1CYgXj1pq14vTjodi0XWO00iflmvROB6Gbp+B
	/wXv79lLJyr1WRbfUGw==
X-Received: by 2002:a05:690c:a855:10b0:8b4:ccfc:e38b with SMTP id 00721157ae682-8b7d89b26famr9725087b3.24.1797541219385;
        Thu, 17 Dec 2026 13:00:19 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:18 -0800 (PST)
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
Subject: [RFC PATCH v5 6/6] mm/damon/sysfs: arm and disarm hw_sample perf producers
Date: Thu, 17 Dec 2026 13:00:02 -0800
Message-ID: <20261217210002.42911-7-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: htc1qys1abcocwqgmn1m5wdd7zaf3cjj
X-Rspam-User:
X-Rspamd-Queue-Id: 928FFA001F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541220-317023
X-HE-Meta: U2FsdGVkX1+JDs7JatveGUa/NhIvNVM9QAhabATLqDuV6ziYL6ixfzNdiBD/uxcwqJN4ykTARNQDnvc5Wz0mYQrVSwWWlJ9WZEVVY/Ek2YVvhc/YZHos75kmNsp4eJJohhdT6RRj3X4ecsIR699buc0rINbDzTIItZxwB6/zEoIBSEwvYLzqicrWZ3E1wUCI1R6nbydi9WaDx37/YEdaMEwRnple6dO0IAitpj0qmVWP30gINQsUn5BsyN7LfNh3YXNFJ10X4HFAsThEuRBzU/PgHP3Ompm72VaKILwar3NeEXFsKtXY+HABdbOJl+LN+Q0JYUSYetGp1yrA3NDvSL7yh1QMFY9G4xivjkU9oMXIrWlAMQvFFSWF3TIlaMto2nfW+CWqpuRfpw390j9YOmW7E2KFqgb2zKkC7d4zTh5YRqN2McRTzboe2hSmpvS2h6RLpybAOc/xRhRiOPh/EpHS2rRfFtl6n/iAh/EeqTa4HyNE+kHtDrRCPLTWXWoRIHSXrjFU6kfJv7cEVQZnUmsPKgBssTpnBVhZ3lUn/uC5lOn5WR4wrrcIBvCLtn6h6ZLKQHM8UmAxltUs8YDdppThJ3lbPYFx15tUcbCxTM138wAhFlTeLACI7hhM3HL2IAUcOc9UzN15TxpkX7q5L6YHBzLGyYIaGrqQlDyEbFhd22ro045fIkR2oPy66NyIXG2SEDX5MYUWS04jniewXALXELuAMY+TNqj5AlnwEOluFraZ3kgqwI56Hg8sfTqU6SQaK1sWZIoq3RF4WbqwIVfgmliTKEDReZ3qyWzOmaGLreUKqHrR3F810MEggfN9nZ6Sh7kk/5qJJpjbUEb39nREzGQigxZTqkcJ+1Z8OQ/gLmoANsSmGBlg0lDc65PwvrKlfMZAxF7Xp6xB/nqE5STo8SPOCzvYRbJvjS2Su7vauWOs0SdS4Q5UI3WZhdZFNI1u6XL/40wx7ImG1Sq
 YBNPbe6Z
 S5OMC6/NEZe80RzZikQ9spuP6I0FQUrSQJkax+2OkliTK8/d8IRN5RoQb218Bew3rfHIrhziKd9pPnRDCKKQxrnWzGZLoSkVSZWF05tE+dDy3DcH86OSnWOWToL9Uo7LYazXkYL86B3/kd5GIofYiboBqXpzuOpeY+zRUgqsTiwKJFBn2zvLAuNNtRi2CmQ8fYfk69OH7z432RCMLpAVG+szCEhCribuq6GssjpnPIwq1EvWpmHhFKmY9uxFdnbkKUAqms9Iy3wvfPWEOHRS7ZgIEjRBlTxGMhtDHFE9n+R9nrKLHOckIAU5gFxEUCPeGzheWvNBdRVNj41MdX5HDhmDRW6SjxW1sDiTu9u/uNyJx0kvUSkY/RHz2oRkhY76X/ps8SPB2rosXUJUqjzco6yrDcWNnQIvKL/a9hRYYjLdKVDudzTsqxIi6GjKqUq5zF/i5e2s87R4O5K4lmxgsHPCr1K7fBhBX1v+oTPj/CncWBmCQ5mMBz66tuvm6dQs0gM+w290v9uyZnX7rkufxbfpJDGQk/QoMcBkv3qiYVhWQaPQNrhludld1LsA6m9zdZ4XWFwReoEdW251iH3roh4Oo2hceuPX8XLLHmZ8ud2iXW5DNtJNkw7aRkeb6DTCqhudWRcR+oI6bPkpQaH11QU67PvB2xej88scYo0n7oFfChafBsTrw3+V5Gh4DRY3iwEMzbKStov91ECjGs9Veq+TezuvAvQKB/cPfVpBCmTmndbL2sLV/VvzUwG61XrVt2gKW5rY4BEs74YKl94nZwOHAwA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With perf_event configuration staged under reports/producers/<P>/,
sysfs needs to select hw_sample on report_type and arm or disarm the
perf producer safely without racing against config edits or directory
resizes.

Allow hw_sample in report_type_store() (serialized under
damon_sysfs_lock and rejecting changes with -EBUSY while enabled), wire
producer_state_store() on/off to damon_perf_producer_arm() and
damon_perf_producer_disarm(), disarm on producer release, and reject
nr_producers resizes with -EBUSY while any hw_sample producer is armed.
Update ABI documentation in sysfs-kernel-mm-damon.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 14 +++-
 mm/damon/sysfs.c                              | 76 +++++++++++++++----
 2 files changed, 70 insertions(+), 20 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 41a335537852..70b63acbbfec 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -725,7 +725,8 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
-		named '0' to 'N-1' under the 'producers/' directory.
+		named '0' to 'N-1' under the 'producers/' directory.  Returns
+		-EBUSY while any hardware sample producer is armed.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
 Date:		Dec 2026
@@ -738,13 +739,18 @@ What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing to and reading from this file sets and gets the type of
-		the reports the producer will generate and submit.
+		the reports the producer will generate and submit ('user_report'
+		or 'hw_sample').  Returns -EBUSY while the producer is on.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
-Description:	A file for requesting actions including enablement and
-		disablement of the producer.  Refer to
+Description:	A file for requesting actions including enablement ('on') and
+		disablement ('off') of the producer, plus 'submit' for
+		'user_report'.  For 'hw_sample', writing 'on' arms the staged
+		perf_event configuration (returning -EOPNOTSUPP when
+		CONFIG_DAMON_PERF_SOURCE is disabled) and 'off' disarms and
+		drains it.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 1c6f5981c086..b1293424a5f6 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3452,18 +3452,23 @@ static ssize_t report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
-			if (type_name->type != DAMON_REPORT_TYPE_USER_REPORT)
-				break;
 			producer->report_type = type_name->type;
 			ret = count;
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
@@ -3482,27 +3487,46 @@ static ssize_t producer_state_store(struct kobject *kobj,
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
+		if (producer->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			struct damon_perf_producer_cfg *cfg =
+				&producer->perf_event->cfg;
+
+			if (producer->enabled || producer->perf)
+				err = -EBUSY;
+			else
+				err = damon_perf_producer_arm(&producer->perf,
+							      cfg,
+							      producer->producer_id);
+			if (!err)
+				producer->enabled = true;
+		} else {
+			producer->enabled = true;
+		}
 	} else if (sysfs_streq(buf, "off")) {
+		damon_perf_producer_disarm(&producer->perf);
 		producer->enabled = false;
 	} else if (sysfs_streq(buf, "submit")) {
-		if (!producer->enabled)
-			return -EINVAL;
-		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
-			return -EINVAL;
-		report.type = DAMON_REPORT_TYPE_USER_REPORT;
-		report.producer_id = producer->producer_id;
-		report.addr_range = producer->addr_range;
-		err = damon_submit_report(&report);
-		if (err)
-			return err;
+		if (!producer->enabled ||
+		    producer->report_type != DAMON_REPORT_TYPE_USER_REPORT) {
+			err = -EINVAL;
+		} else {
+			report.type = DAMON_REPORT_TYPE_USER_REPORT;
+			report.producer_id = producer->producer_id;
+			report.addr_range = producer->addr_range;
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
@@ -3547,6 +3571,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+
+	damon_perf_producer_disarm(&producer->perf);
 	kfree(producer);
 }
 
@@ -3606,12 +3632,30 @@ static void damon_sysfs_producers_rm_dirs(
 	producers->producers_arr = NULL;
 }
 
+static bool damon_sysfs_producers_busy(struct damon_sysfs_producer **producers,
+				       int nr_producers)
+{
+	int i;
+
+	for (i = 0; i < nr_producers; i++) {
+		if (producers[i]->perf ||
+		    (producers[i]->report_type == DAMON_REPORT_TYPE_HW_SAMPLE &&
+		     producers[i]->enabled))
+			return true;
+	}
+	return false;
+}
+
 static int damon_sysfs_producers_add_dirs(
 		struct damon_sysfs_producers *producers, int nr_producers)
 {
 	struct damon_sysfs_producer **producers_arr, *producer;
 	int err, i;
 
+	if (damon_sysfs_producers_busy(producers->producers_arr,
+				       producers->nr))
+		return -EBUSY;
+
 	damon_sysfs_producers_rm_dirs(producers);
 	if (!nr_producers)
 		return 0;
-- 
2.54.0 (Apple Git-157)


