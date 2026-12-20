Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE189606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrkXkYyL
Received: by kanga.kvack.org (Postfix)
	id 2BBA06B05BF; Sun, 20 Dec 2026 14:37:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26CFA6B05C0; Sun, 20 Dec 2026 14:37:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10CF66B05C1; Sun, 20 Dec 2026 14:37:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 87F826B05BF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:57 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 942591A0270
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:56 +0000 (UTC)
X-FDA: 85565371752.03.F7944E9
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	by imf28.hostedemail.com (Postfix) with ESMTP id C1966C000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:54 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HrkXkYyL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795474;
	b=FdxvwNnAjoZ1BwBg0FTOFcFVTaDZXPSVIGc0/hOr/HBagANfW60CkOcyq3acj9WApV7LoP
	dRtRZ7ZhaOnF/ujGcQxUbgfxRWz2mm2WhFLSXnZ6iNanthRahJcRdJsed9BX58+hA7o+zn
	WjSzjZc2EkPiVntlTs2nWIBKUXAF1SM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
	b=3rSC1LBIaB9OuI5voeO6KUkxe7o5clDYFqDUgh8BEQVDONI8czuW14dbbPHqgbCuGK1BRT
	oZOOmCzaakrCjdHlMA61VvTSyXE0rufEwfSxXCfcASDE4xNShPffuiqRp/ZbMfIM3DF1YF
	Fm3Pjk2brfOEANp11qvmA1Kq790+EYY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HrkXkYyL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-680a94ee145so109034d50.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795474; x=1798400274; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
        b=HrkXkYyLl5BTdUwq55CBSTqB8d0ZNv7tV/v5HYCMR+bHRqHTWaw8uzjG6fnqfDp6Ji
         YN/e3XE6ZXOGDavjDKO6HMO0m+AD0L2eamt5xbgvMD0NccRsnhY0wK6oDyGQ0V/WntJN
         HhiDUMinLScUk/+GZbnoTR8OM+UwYUPmX1CncYwWwAz6CvRhdL9c1x5N0rb9JHd/pc+d
         X+d3XHDXR5BbZFLkYki+sfJAU/16pNeNZIM/s7fyUp4yUtrNCfiuX2Vj0dfRDF89RM1K
         LTHl5EnO+/kB41mYB7geVX3bFR+/ToW9xkATiW/QOlAetEk59G3jpB0bOJHmCE7Nnw8U
         LplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795474; x=1798400274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
        b=FDpxwAjec0+1wuKT20KcvMqOlhaVotf8C71F8Hu6e8h3s5gN7hpCUzkRKiVdwuJ+OQ
         vuUKbAYF0ZENWVBcCUDBz/9wT3jaVKbYDlycIOyxxWP8NDyO94ZX5ySfDKIrfQlnfI0q
         VoomWVLyYqvwUJ46H/4FB70ZeN/Zoa4HwMDp7P5qzafhT/dAmG3QQ19fiN2QlYj2NI+A
         yvAqHnPgM8Byyn/cFDA1PAgriuQVKIV2WQM7i9F4DRa7FdMEBFwA+c1zy+YIXDK7sbkZ
         dPpyKTDIgsoTMtQf2dKaWV9LZwh91XsDSOzTOATL6TD4JVzqkFK8M54AeHRWONa+Aivo
         THzA==
X-Forwarded-Encrypted: i=1; AL+hErHL/T5HYrWVHMfNWH4SfuQ6U1tj0YXBplLDbqPivqfQKF0/vF2SBnjyNJyruKWXmfYi+p2ycuSBUQ==@kvack.org
X-Gm-Message-State: AB4q+uFTrXqZvFw8qYtlYioX9xSgcTSOanwWwFW9HLtKzQivf2pNYwdz
	OdSjz6A2Gnilb1v8ijBR+HpkDJEUtGCG5XXrojByHAt7MiLHw0DR3jA=
X-Gm-Gg: AZFdTZenoWbdqFYtY9IMslRo4Tg1BZOMo18MIq/LIainD0k7puZDqT/l95fNruoUevO
	80nH+ZJvZkiQEWhAtr7DJMb1ySPt4+Hf7RMGCb2c8lE6pge0P67QibLxh4yPfiTu6Xkkf6m0PyJ
	T1CR5/t9dGTVJWBIqadaH0Wz4GSLVV/Fmbf+vCWb27jDLzJSmyhlXEOvN3SbHIDQI6WvSqeZPUE
	+2K/LRinQJGNzRZWlo/oNGUldbzyR4lEeuf2/Ptvi+E3BCIvsOrM4v6yt5wwd2rEzy50JMt5svY
	Rt62NApS+q2445OvXycafQb2A0Yoxg0+NeuwJ8+I2TqJJbor6fsTUTB5LRTKK1JVF/pyvHu8FjL
	Fax2uhg79pySpknNnM/cPcSnSIuQ42O4HSX/KfV6SzjrXd4BwNjASXJv1lvidJEoFtRbjpfgPvY
	1a0DWoAyWOGS8draDFFX2s2n779jBZIXe97CxfD9UhUaYiwmsnf1QZLOb+ZpjvgS1afJq9Jr0XQ
	Xqes6/m5I/KuBpVoE/v0px0oybvrEIkocJoWvSeW0HWSdBh3Ejf3XOVaghUDl0SSjjUvZtbWSi8
	Xf3c3dQWQv0p1M8veNLiEJyHbpgYtjYxCUTI31D5VkopqxFeN0BBsYuANNkc8SBw3hEQJry8kLs
	DyXJmh5xo/wWjYnH0
X-Received: by 2002:a05:690e:14c9:b0:681:e141:b0ec with SMTP id 956f58d0204a3-681e141bad9mr1000666d50.117.1797795473316;
        Sun, 20 Dec 2026 11:37:53 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:52 -0800 (PST)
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
Subject: [RFC PATCH v6 6/9] mm/damon/sysfs: add report_made filter_producer_id
Date: Sun, 20 Dec 2026 11:37:30 -0800
Message-ID: <20261220193733.65292-7-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C1966C000B
X-Stat-Signature: 99z6s7bn1kih5t36fytqb9ekj4m9tq1c
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797795474-673326
X-HE-Meta: U2FsdGVkX1/2AbABRKRJWNlq55mJGCc31C7SB5I2+UeXTjAYm0l5Yfj+Iq00tL1NQZdEmFm1n3Xh0jJujuH6KI3T9CHcKnNflCqw4O9BbdHWyaLQXDqjYMRF5mBONS+7kGR+ViToUfHHLEaIK14bXklwqPtRf3eO4dgds/gnTIATcQDjXjTt6xECiujGm02f5ImIRcxrc53hrTmBqYNYqCKPFtqCEx7K6Ha/4ejF/Nr4DSlu2TIcU5XLhX1+KPfpkrnLQ7VeaJnZs344M310dIehu3lg1b4fkXb3un0L+w47OCNg2oZXISYhkelU8omYcb/APLTjER8UFFyN0LhW3bKaNPFpCAJkzx8Q07qdS240yrN09KxMQdfFGnDUCitUt8OdvyfQmcEuQCMzgo51vY5Z8PhfE1k80SO1V87UW3GB+AXPrySsntMEtgdDsNg9aOAZU2mIinVEhge18PpissY65Ia2zUglH1+yaNlsG1Bh5ontoTQl1MsDtc3l3MWtKPsyvbyfRucFoY+Z38XxQ0HhLz6X65rLmJAY6e0wA6bCWg2TFsTnXDXPIM1jo0/Ghy7DsuxI2RT5pPoKyjXzPEvB7ZIObQo2LyOLYOD6No9UzODJMPqhI3t5HW5NxvW18j9eMyxReeAvwLwlmoHkrMZJFNTSX+e42aEXEcur0uJm5Vk075yum32DH5wsXyFogrIXoceWQkBCAxuEWHSjA7XrrTdK7CAcbG8JvsLFi6vHgX8FycT7jacljUCTVw+h8W4PDigSUgMBLPC6UyczdH7uxUIhlkxtYne/n5dIodE5IVrPUzPmxuTrJGpR9C9iNxcdh4ryKwl7HfwYzIQNlWe+fn7fHOMZVZx+NAujrw4vIVDg2NFr+GHUXr5UTXmx6vMsbMjMQkYw+phIHnZ+z8VTjOn+6Smi0NnzJrI1a/lHs+h35vDq6/nzoNvOlxKHOoIsXOWTwFw4H0GbTgk
 ulqLdt76
 Ye8c224DCCdY5tvmbtP09rQ24AtNHfT2G9AR20yZQhN8/LmR4/7Wtco03W4TJ9rAbedxFly3OEz86sLSQGp9sGxk0vQKsX6OnfJO2UZ2Qplv5mPxjPpXjmtfRvSMzo9/kVAxqOPUEQU38B5dZXaDpZ8BOAh+6OQFNEhyNhKIL+JzwapWs/VbPNDLYa5k5yHZplBvSj5HvODssnO0uZ+2kgS9RxaT/9mnKOBzYH8GnqKLghhOUUFPtfsLK/wXLfvQkUujYvxQEtnR+lZq7EBAlhsLux+bUkApxuZLnTm6K9dM1TVcKnbeR+gYXiGlG/MLD1EvJ/rzMH5rWWJbQQCckOPglQH7CENSA0DxpFuHbcECBuHrkFNMRU8hNAitqf5qwmCiA0ogg4AVLva8tWZ4N2K2AFFWfxfL1t+kUHrcA3CQVuovmCks5uwM+uUFqu6CjMKu/Knse4fvEB9iTVAFk0r+KVcYU0Nu24lLFcnIATbQGIUHeZ6uEirp3ApbFLgLeJkyAFEfj25YAR9n/YzD0SrWvngQpg+rdvN8Z3rc8WGlJHl156E7yk9NUeSbPNFnBDgiOHv/HyeSPbzZmvXjJi5zfRA6FQkpYM1qYqEtxVo7BK+IE8KfhBv5KxJNxUUwwo6Tocb4Yiuw29zY3gzUJpYav88bnhSFC0mz9azIASCdAmyoB1LtFh7ajfq5+4UjOdgTYJv/rNPuA5y2Ytqnn8kNrRon5W8pCjjmNqFqQwule/wTS9FTMW2fk8oJnsEkbg7m6PmmrcVYOBy90+Nc1gwtFDxsgZzZoelhX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Probes filtering only on report_type cannot tell
which producer emitted a report in the shared queue.

Add filter_producer_id to report_made probes:
- setting it to zero matches reports from all
  producers of the selected report type
- setting it to a specific producer_id matches
  only that producer
- two matching, allow filters in one probe match
  reports from either producer; separate probes
  match their producers independently

Committing or turning on with a report_made
filter with no filter_report_type set fails with
-EINVAL instead of silently never matching.

Guard filter_report_type and filter_producer_id
access with mutex_trylock; contended access returns
-EBUSY.  Parse filter_producer_id writes before
taking the lock.

Document filter_producer_id and -EBUSY behaviour.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 28 ++++++++-
 mm/damon/sysfs.c                              | 59 ++++++++++++++++++-
 2 files changed, 83 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 70c9e0a3b3c2..95283009813a 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -238,7 +238,33 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
-		reports that this filter is working for.
+		reports that this filter is working for.  Reads and writes
+		can return -EBUSY on damon_sysfs_lock contention; they do
+		not wait for the lock.  There is no default:
+		reading before writing, or committing a
+		'report_made' filter without setting this file,
+		fails with -EINVAL.  Staged filter values take
+		effect when the context is committed by turning
+		the kdamond on or writing commit to state.
+
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing a
+		non-zero integer selects only reports tagged with that
+		monotonic producer_id.  0 matches any producer of the
+		selected report type and is the default.  Staged
+		values take effect at context commit.
+		Reads and writes can return -EBUSY on
+		damon_sysfs_lock contention; they do not wait
+		for the lock.  The staged filter_report_type /
+		filter_producer_id pair is not evaluated until
+		commit, so an actor that writes both files and
+		then commits applies the pair together.  A
+		commit or turn-on by another actor between the
+		two writes applies the intermediate pair, so
+		coordinate multi-file updates with anyone who
+		can commit the context.
 
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 4715fc75a46f..fba7c1fbfc2b 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -978,6 +978,7 @@ struct damon_sysfs_filter {
 	unsigned long range_min;
 	unsigned long range_max;
 	enum damon_report_type report_type;
+	u64 report_producer_id;
 };
 
 static struct damon_sysfs_filter *damon_sysfs_filter_alloc(void)
@@ -1198,16 +1199,22 @@ static ssize_t filter_report_type_show(struct kobject *kobj,
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
 			struct damon_sysfs_filter, kobj);
+	ssize_t len = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
-		if (type_name->type == filter->report_type)
-			return sysfs_emit(buf, "%s\n", type_name->name);
+		if (type_name->type == filter->report_type) {
+			len = sysfs_emit(buf, "%s\n", type_name->name);
+			break;
+		}
 	}
-	return -EINVAL;
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t filter_report_type_store(struct kobject *kobj,
@@ -1218,6 +1225,8 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
@@ -1228,9 +1237,43 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
+static ssize_t filter_producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%llu\n",
+			(unsigned long long)filter->report_producer_id);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t filter_producer_id_store(struct kobject *kobj,
+					struct kobj_attribute *attr,
+					const char *buf, size_t count)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	u64 val;
+	int err = kstrtou64(buf, 0, &val);
+
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	filter->report_producer_id = val;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
+}
+
 static void damon_sysfs_filter_release(struct kobject *kobj)
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
@@ -1261,6 +1304,9 @@ static struct kobj_attribute damon_sysfs_filter_max_attr =
 static struct kobj_attribute damon_sysfs_filter_filter_report_type_attr =
 		__ATTR_RW_MODE(filter_report_type, 0600);
 
+static struct kobj_attribute damon_sysfs_filter_filter_producer_id_attr =
+		__ATTR_RW_MODE(filter_producer_id, 0600);
+
 static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_type_attr.attr,
 	&damon_sysfs_filter_matching_attr.attr,
@@ -1269,6 +1315,7 @@ static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_min_attr.attr,
 	&damon_sysfs_filter_max_attr.attr,
 	&damon_sysfs_filter_filter_report_type_attr.attr,
+	&damon_sysfs_filter_filter_producer_id_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_filter);
@@ -2405,7 +2452,13 @@ static int damon_sysfs_set_filters(struct damon_probe *probe,
 			filter->range_min = sys_filter->range_min;
 			filter->range_max = sys_filter->range_max;
 		} else if (filter->type == DAMON_FILTER_TYPE_REPORT_MADE) {
+			if (sys_filter->report_type == DAMON_REPORT_TYPE_NONE) {
+				damon_destroy_filter(filter);
+				return -EINVAL;
+			}
 			filter->report_type = sys_filter->report_type;
+			filter->report_producer_id =
+				sys_filter->report_producer_id;
 		}
 		damon_add_filter(probe, filter);
 	}

