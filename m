Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 429AC606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snYPyz2G
Received: by kanga.kvack.org (Postfix)
	id 741FC6B0640; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 718A76B063E; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E0256B0642; Thu, 17 Dec 2026 16:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C4D886B063E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:00:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B996A160444
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:17 +0000 (UTC)
X-FDA: 85554692874.02.9E637D8
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf10.hostedemail.com (Postfix) with ESMTP id ECCDAC001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=snYPyz2G;
	spf=pass (imf10.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541216;
	b=coOPrwEOsExWUGWJpwjBvY/eea9vI18JsmWD1lrV/q1boTJVh9ZkKdnBAuyZ4GPQ+1a4Jx
	Ce1Zo1gx83k3F5gI39vKBhvF0jXUzaL7H+e2mOpCXswtVfpyUQiITYi4yQAN2GYiBekqRF
	3p4fDVIyvO+rBl5g5vsEmdGJelrIFPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
	b=FBVLlLbsHmoVVADEMFSdHh6w5/eTF6+ylbEejdR+ntZG8ZgbwvTq/alfzvTJkrkB+Gnbxx
	Ph4Ivdk4O3FUeRhNUJZr1B68nTigHk5jWZd9cbHcW1vlG/rsVcTjXkZi6RWn5iPz/VZSeH
	F2W9i8ereGBtk2z/Ie5xHfDlQLNWH/U=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=snYPyz2G;
	spf=pass (imf10.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso2629017b3.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541215; x=1798146015; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
        b=snYPyz2GmDIKajQ28NOny/bskQuCquCRnqsmkBoWXbHGyceFJrcW5cBOiHHxD+MBtp
         v1sN8o6/+pMsSlenCTnMTvehnKTlNuBRql6lG8iQxp9eZq+zJDZbA61v/DtVLL3CE4xw
         tqdHCLu1TtkYMa7BQyy5Vi6eIAfEJrJYjABWoiRPbnEZBrsiDVPcSQ+vA09j+WH7piAm
         2b5dOj/9HU0fufyI0SpotNuw6Cscw/VZP54AerYTy33A4xZIBrPHD1U3ZgqKOyei3+SU
         ProAhO4KRxNLIskh5wC+ALqO69ZUpkM3es7oOGgy6RyDtXIUWok0/XyXg/oLXRyhFX9F
         Bexg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541215; x=1798146015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
        b=C3xIN7K7wv9BecwSeP9qeqJ6EETI1FoDF/VvoZVn45TztdnKqsgRRkJud3hUNlpCCy
         AG0G6dh6gCWrx0xdmRhX0jwZwluyrXorbMSAfYPO6o0TPpVLjsL2Pbjz1KcqAqmGXHh+
         n5K9eviCrw4PDfrexngcIFA9BqnTreK8nlunXA201UbhaU4AWOnA8yPJh1C/zC9wJxQg
         mq9RgObqEKBrOTovTZRhmhRyGIeyDDCWetSJ6uyjCn+n/qvnUb/w8Gujfi5aD1JRDQB0
         iN5Ng1Pf4FE6ahF3MvLxAAdQRMCbqaxBt3WDZi7OvWUSIIXPobl8eeE2Bi8MwiYMNRz+
         cnig==
X-Forwarded-Encrypted: i=1; AL+hErEPlGz/mE8XL7BIaCijqeUQPW1ENgg1Mvh7xC/MiGVUAnKMu77G/beAiAtR0fQM7xlKTyzVu+rMqw==@kvack.org
X-Gm-Message-State: AB4q+uGRBl3BAA8d1EoVVovfpKqO6kzP9kqucZzEpF6kR99O7Mm+mLmP
	WOQVwZTIxQ0PS0HQapHeayTdW5AXFvfK3zWAvWdX2lv4oY/GolRJEjQ=
X-Gm-Gg: AZFdTZf2t8N1Rlg7bzby8oWuy/bScPHNJdNYHTxkM4fYngt6MFUM19hOPW2qvuj99Ni
	tOvf23tXGqZXINZc0P63DQ+ExSPT665Mupu2B4tTsbBNGX8rtCrVsvt51Vqsf32a1Ez8tR/n9wD
	HSn5znwDlcF1GRoFaHuFbNYg0yBEAWVMu6mHa/h+T5MpD/YdUHogEAy2JcXqgSbVorsnpWmo7eS
	c72t6EVUtl1khidbTdyWxqvY/lqAWfuuXPgeLU8E/ZSny4C0U3f2Nv+fXLVaIFuzAg1Vn6kYMuU
	QGV9w9czWHyYhLiULnSFdNBqqKfNwJVlpr92jGWRFmleGZz6gj/ZQHplsGXlzAfp3SgRmMtNGjw
	NoR84M0cdrmB3jX1IJdszv4fhK0XsH9e9gI+jSkGrR2odDXqAZZkCn8A1u1+p6o+g/cR8QTcGNy
	OLWVIhpmVP1LXs6fhzBm9gBPds23cXNHzw4/JTl774wm5R98lalJ0rxQj0wxd0PkydAvEPHPmP/
	EWyRmQ5TPdbu3a/4oGfvSrSzdof7Pgrq7faTW8KufWAPPII7DC/5yDeqX8YvhzLq/0WvAU466Aq
	DolOPB51GNmB3K/UVKw6sTFxH5MwJUp5zgFiw9A19+iZPD3KiHaKwlOEWqn5176ZY7N++sXJnAq
	G3IQ/JFICuHEw2emjWLiVjDMm+MyxJub2nHmhLXc=
X-Received: by 2002:a05:690c:c0c3:b0:8b4:f7fc:6352 with SMTP id 00721157ae682-8b7d8a2dd0amr12268057b3.69.1797541214847;
        Thu, 17 Dec 2026 13:00:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:14 -0800 (PST)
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
Subject: [RFC PATCH v5 4/6] mm/damon/sysfs: add producer_id and report_made filter_producer_id
Date: Thu, 17 Dec 2026 13:00:00 -0800
Message-ID: <20261217210002.42911-5-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: oughb6xm7ydehb1mc6et58ww6jzqox7f
X-Rspam-User:
X-Rspamd-Queue-Id: ECCDAC001B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541215-954129
X-HE-Meta: U2FsdGVkX18LB9NEK4mK6CheDRyV0POyehFzqrWLVOGWjVpnKFDRY4QJC2sGNy+BGWBSd21HQvFo17zADsoB+NEopXDgBLIc7fd4ENx5bBjmA9Ec/mYWPKul70/EvdgviPfjwWiVPBCHW6kjelI1ITlUBjf8Vv013T5T/JMmPUiFk+t6QBgqd/w1m4tBwsaopZNDVgkiNP0Me2C0bAgYVH0uLR9ppos15Nr2BXSVCg3a69AxsPO44N2EvSzVcfPAXIf0PT/ZJLPRqWwYQyaa4OzRJeDoaomrqj+wsfGhu66Su0/Pm/TSQ/OhEax8ze+qdfS77tBsCigneNTXv845ddPzcJYdU6YoPOCMaxvVU6PWa7c3bB/BD7aya2tBP/KUCWty3nlx8kbh3Roh+dtkc5VHyLJ8Fxv5WgsaxPbsHxUST6EqdgxJqk592Rqcftm+CBpZFLW2hXLMgM9J8kX5GRPwBD4I6g0LDY5gEutVtEVo3XkeiFgpIrPhgJmwZJ442Lp7G3366ro9fhD3E368J7ViayPM6FMMyW+zXjy86+48VO8ThRSw6kqeMKBsM9yOL9GCQj4cYBe26X77px5JF56n3IHljjNph9modeE7kQwy+CpfIve6lK3LYssBNuxj3lwGjb8Hn7dCE94O4FIG2qh2yQfL349DCpLRxA3hqs/sEqdmkuilA2TL+lw36BX04jnXc3lh++drDmbpZIke2IXJNl/9GeQND4g1r4Ab0RiMK9J2CM74WJMYFMnV3NDGH2kCN+2wMrkCxioHfe/KG5eFeRGUubja5ES/u9O01TJO7fqW81biFedW9QUdRfItF21XER+QqqK1O3KD1GNbVMQf2NG76ekNNKa2E/Z5eMXxdIUJ8U3Af4O+WkL4hGFE0MYbC+hWofufa4LTN0oFyY6fJBAwTaf7MwoLfs3LlZHhbG4Upg8cJB7S+snQmc9DJqTGJylqlpebe/dOXCT
 2ZHJuVRM
 xu/dmEQtg5rhPZpJHiekbFxxSLmlusuq7sDwfD+DSb9czs9lcaL6Iyb6d75PcsZxrbfIwSf5ckj90UbVjzUhGP7a0K3EiPM0AXnEWlRGLINWekia9A7db1llpxe8Rev50LLYZdXNzrND+GwzwGuu9fMrdRAC+Tdqxz7C0t2wYdgBuYuJBIJqoMrNRkEf5rGWx6f8+TiKIeHJQVHvX2dqP7wEqfYPxRB0MkIsx9KfD7suJtHwYJcEdQc8hOZ/A4In5g23hfeFL+WQ/MsNBiSozLf2f5DUiXrPaSeLEc9mV8KHzpKF09yBR/C8pMU+Ftj67kbZ9d92UJvWlQOgJggzsB8tAgVRbhzE2jMdveph2uHeXztQZYVKo+aRMcWeHj43vQy2n5dlrqB93sjQ+IHxz1qbkTcRiGvfCl0WDxXLtlyIOoen6Pq5eu90uazItmN8ij+RVlamTtLDe3wFqlsid2/+n2617L+pnggsUIicgioqzx/hDzt/hzfAcTZi7cbgFUfJSOfyTG1I8Gq/62h+bVPF9UTEY7IFd3vACFW6HPRDuVq7TQpzlgA6IGj2Qi1TsFmHf7mnjPTNbiWD1kGxfYuaN7xlbDiB28tcmPdTWBs5/zGZciUGZDRPl4RLkJxDSgUnoFRQqvP6LgP8FvC6xYkYu/6j4QIRuqMVuCzlUYkoZ/PiNHbPyLXQ4VbuV/Ee0iXuCslfgIVaYs4JQN/WA7J5SsMefSGcEKutOtkA0NTSU/oqsOpacyQsjYLKFPg/BjtTZbPynUbgXkdG5MgLRgJvC7JbaZReanjoo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When multiple report producers share the global report queue, probes
filtering only on report_type cannot distinguish which producer emitted
a report, and recreating producer directories could reuse slot indices.

Assign a monotonic non-zero read-only producer_id to each sysfs
producer directory instance, tag submitted user reports with it, and
expose filter_producer_id on report_made probe filters (serialized
under damon_sysfs_lock, with 0 matching any producer).  Document both
attributes in sysfs-kernel-mm-damon.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 17 ++++++
 mm/damon/sysfs.c                              | 56 +++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..5ac010e5d935 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -240,6 +240,16 @@ Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
 		reports that this filter is working for.
 
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing a
+		non-zero integer selects only reports tagged with that
+		monotonic producer_id.  0 matches any producer of the
+		selected report type.  Only physical address ('paddr')
+		operations evaluate this field; virtual address operations
+		ignore it.
+
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
 Contact:	SJ Park <sj@kernel.org>
@@ -717,6 +727,13 @@ Description:	Writing a number 'N' to this file creates the number of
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
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 246a01e831fb..a870c5e8fd6c 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -978,6 +978,7 @@ struct damon_sysfs_filter {
 	unsigned long range_min;
 	unsigned long range_max;
 	enum damon_report_type report_type;
+	u64 report_producer_id;
 };
 
 static struct damon_sysfs_filter *damon_sysfs_filter_alloc(void)
@@ -1235,6 +1236,38 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 	return ret;
 }
 
+static ssize_t filter_producer_id_show(struct kobject *kobj,
+				       struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%llu\n", filter->report_producer_id);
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
@@ -1265,6 +1298,9 @@ static struct kobj_attribute damon_sysfs_filter_max_attr =
 static struct kobj_attribute damon_sysfs_filter_filter_report_type_attr =
 		__ATTR_RW_MODE(filter_report_type, 0600);
 
+static struct kobj_attribute damon_sysfs_filter_filter_producer_id_attr =
+		__ATTR_RW_MODE(filter_producer_id, 0600);
+
 static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_type_attr.attr,
 	&damon_sysfs_filter_matching_attr.attr,
@@ -1273,6 +1309,7 @@ static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_min_attr.attr,
 	&damon_sysfs_filter_max_attr.attr,
 	&damon_sysfs_filter_filter_report_type_attr.attr,
+	&damon_sysfs_filter_filter_producer_id_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_filter);
@@ -2410,6 +2447,8 @@ static int damon_sysfs_set_filters(struct damon_probe *probe,
 			filter->range_max = sys_filter->range_max;
 		} else if (filter->type == DAMON_FILTER_TYPE_REPORT_MADE) {
 			filter->report_type = sys_filter->report_type;
+			filter->report_producer_id =
+				sys_filter->report_producer_id;
 		}
 		damon_add_filter(probe, filter);
 	}
@@ -3118,9 +3157,12 @@ struct damon_sysfs_producer {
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
@@ -3129,9 +3171,19 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	if (!producer)
 		return NULL;
 	producer->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	producer->producer_id = atomic64_inc_return(&damon_sysfs_next_producer_id);
 	return producer;
 }
 
+static ssize_t producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_producer *producer = container_of(kobj,
+			struct damon_sysfs_producer, kobj);
+
+	return sysfs_emit(buf, "%llu\n", producer->producer_id);
+}
+
 static ssize_t report_type_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
@@ -3199,6 +3251,7 @@ static ssize_t producer_state_store(struct kobject *kobj,
 		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
 			return -EINVAL;
 		report.type = DAMON_REPORT_TYPE_USER_REPORT;
+		report.producer_id = producer->producer_id;
 		report.addr_range = producer->addr_range;
 		err = damon_submit_report(&report);
 		if (err)
@@ -3254,6 +3307,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 	kfree(producer);
 }
 
+static struct kobj_attribute damon_sysfs_producer_id_attr =
+		__ATTR_RO_MODE(producer_id, 0400);
 static struct kobj_attribute damon_sysfs_producer_report_type_attr =
 		__ATTR_RW_MODE(report_type, 0600);
 static struct kobj_attribute damon_sysfs_producer_producer_state_type_attr =
@@ -3264,6 +3319,7 @@ static struct kobj_attribute damon_sysfs_producer_addr_end_type_attr =
 		__ATTR_RW_MODE(addr_end, 0600);
 
 static struct attribute *damon_sysfs_producer_attrs[] = {
+	&damon_sysfs_producer_id_attr.attr,
 	&damon_sysfs_producer_report_type_attr.attr,
 	&damon_sysfs_producer_producer_state_type_attr.attr,
 	&damon_sysfs_producer_addr_start_type_attr.attr,
-- 
2.54.0 (Apple Git-157)


