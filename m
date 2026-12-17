Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C01C6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLLw0azY
Received: by kanga.kvack.org (Postfix)
	id EDEAE6B05E0; Thu, 17 Dec 2026 15:58:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB5C46B05E1; Thu, 17 Dec 2026 15:58:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA5F56B05E2; Thu, 17 Dec 2026 15:58:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A9DBC6B05E0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 411244045A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:51 +0000 (UTC)
X-FDA: 85554689262.08.DCB90D8
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6EB0E2000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bLLw0azY;
	spf=pass (imf31.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541129;
	b=iTqehZuqOAQV2MS6Q1J9xLfvw82P7vE8EZ95EwNT7N9GyudTSLm5YcfItX3WJG5Z7PRrBP
	eNpCqdi19QeX6KmIeguQIu8RQkLXBoS4oX5K8GytMzzXqpz0Bo1sVUWDKIXlFnv4djtPl+
	DM1VuNUg9ZcdQSPGR6tVb/bSIPUS/d4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
	b=N8RdykdZAextRWeBAeTh1wJkAYYin7FeawmXJsdj4GoIma1T9sun64XB4kzTRzBMn0UU5M
	rJrQ+ntZNVxPUjFvTF6q+nqLhE6u2i/k2Si5kkCQzmkyQj5u6TsPnk0iF0nnLkR1862HtA
	dlGobFKtRJr5IJS5TnUpMeCmHCJfsug=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bLLw0azY;
	spf=pass (imf31.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67dadb25d08so424856d50.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541128; x=1798145928; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
        b=bLLw0azYK/sphCHFVrahqhju0VyNq9ymaeICRrKeJKOtNe68f+/q/qfaNOKx+XYtV1
         tAW6vOTwoVWIHK0mubAh6jSremYQ6JeNki+PLWShUSNDmRlyt2QX7cY99JtlAEtYuIcZ
         TIFttkdsOhyQNzYNYW9BQeeU9k+QtmTtvW9K7pi3R5E5D5UeMFP7dLUJOPHJOJ8RKwzI
         MAk+yy28fMP4CGYbGbVE/qhG/HhV5LamKXOZ1YZtSECn9sEjtGQbtRnxFjlmLOWCuhrO
         nhPbEx2Ac2Jp6zCVz7h40k+JNpUkb2x3aWD1eP+ClIqMyBKOgs3OpX90n6ZFwdpLwarh
         fzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541128; x=1798145928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
        b=I9O+jJilfSEBOfECjRFIXWmajUDOVIrLyrdRi6lt6hWvZj+ckLMIxnObtRZs72o8CD
         7U8RQE1o9sdfb934+BPNGQYCA6r/35tQ6qgptJFTqjWZTait64QC244ewn2zD8Z2cUa3
         Jj6Jt8P5YeERw9/8qPnJu1qV3BbWV4p0kDdtMP9Of9p2Tew+fh3rZ0Ueqa7+GtJKpnp0
         3n3YoenAIlZ0QK2778msKT+9LhsFNqr2Z41TQlRDCuh/3kV4/zs+7XsKSjzsZ02jt9oG
         iyl/GKyg2ClQDFNZnYzBMNkDLJGmm+PqboWYHlcV7gYl+435yL2GIl2RLfGO+DouR+8X
         JR9Q==
X-Forwarded-Encrypted: i=1; AL+hErHFUyUrK/BZcxC8c4wAa68Av41FxYxswTbzVd4PQKNRG+zlx0CjlPj2k07ca1iIOJkM3zPYjxPo6A==@kvack.org
X-Gm-Message-State: AB4q+uFLjWJqN7BSma4xOeOx/1TEgigIw6qYlitSloEFrYuu2XLv5AI5
	ME74M9qJoyqEeWqO+a+opXiYSi+DjYzCAEMmFqYpZ4/BsxOzaGu5He0=
X-Gm-Gg: AZFdTZcTiab41ARxxwSR/8nRIyF7/kbBn64rrJUHBjohX4Qzfuayd23dTtShcVaCki2
	CnDxu+zwnBMiRdT3DU9Vb9vPmZzJM0fKoM04u2fzn0KstNdSNbGEdTofaH8D5soydjjRhLxHw5C
	SZaA2SfjqZZsSTwrAdvJHnZUZJOX4Ol8X8r5ncMlAAYBtT9tdKARGBCCbmkGf/UaHIbKQzakVaX
	vYwEJOu0RneVOZSubOMDllQsT0Aas4OcC0ddGeBX4jOn9Gg6OWy8VnNiRZoCcaGflwpzWR+pITS
	9VcbMqlHM9YFZRaYodFW95fv7Wpfw5Qw9TRTeIjwFkWJPDD8f1Gdynhf6b1kuy4N5J1zQtIF97o
	aDzGC0JPzvft/Q8wX/7OgdGoMoJcUOVJFgIOMjHtjVE9dhSBwFixk5XhmudKFzOR1+DT0tvWCT+
	adaCzALK0GWc7UYLL6uxGWduPCcnAGdInRQnyi6PeRS+OeqQZpK9kotSDJGibt9tudSn8UwVTfN
	0x389fppNXOuzHxKprTHL8c8VLb/8HaEZQk5rts/Fyu0IhMdagMyBD/OYyzTY7foTWAwzB+MWij
	5kOenDibE9Rucpm31CDHEZ2TJiPa5ERo4V02yek+85wuPozDhng2p0Uh08SL0mKUJYGhvZJJ10s
	HYMgRCJZgK4EMZQHkoA==
X-Received: by 2002:a05:690e:1c09:b0:680:a2b9:521 with SMTP id 956f58d0204a3-680bd5ba6c9mr1102220d50.60.1797541128345;
        Thu, 17 Dec 2026 12:58:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 12:58:42 -0800
Message-ID: <20261217205845.42772-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6EB0E2000F
X-Rspam-User:
X-Stat-Signature: yie9xnt488inks5p4szpxzamy7e64hnw
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797541129-967833
X-HE-Meta: U2FsdGVkX18roKakzeg+KFLAgAc/rCDVojxZJzugEl3H6gXcknOmiIbJjRYUUC0qBpBiS1vP/hObPkht5DlnSrOTGX3eX/R7gQRiLc6+nLrNedt7uuANi4XEfbTT1JnLpMGd5EbGl0U0T6YYelEw1mu3EYQoYMRhrPJCxE0Lw7B+fLubUTeo6W+4yo55r9m4CWx64wRwY9N9/q2A6PfYofxoWBLLEvgBQqFcHzSFVn+zzNYKEFBc3Yo9ZqL1lqdqsnK6IxPFijLFUU2gXlbPlOAsedDolxt1QNmczPMvdn2gx7Zt3QvK3tyEGCrDipar4rdueusKeal15BaU3DrZHakUtt9HxUMrTLid9AKNZuqB8ZcuBeiHYWp1WoNTa8WgfM8lgs2YRqmMzuMDNiDKQyWisHjFJg2IeIzYrnq2/0w8v8iDT4+hb+h+9RUz+yogKjXj2pq5lMPNmc/NyTAZk+DEB3Ge7JKF0bcZBn+EOhiwFOeqlmKSiUI7RuJRligSlr2xRzf/XNnufdK8EYQj9RjaowxvBEMwqKd5nUzbYBakU5gxvsSbzQ71HbfcFcolagkCuu9KA+SQcXYI3/ErUR6+5kAP5/3qpCvWdPpbj+sgMUT7AFJc90CXg6Bb2T0Zxe+hbhYvBR6H6YJ6EJMC4es8iSNnSwP3BA05pa9myHHsaU1VyST69FeOcJD/fjsiz3+bl5gqeDlOPKlEGu55tLJrVk0P2gn89KHHBjKx0X8SCgka2gE6WaUrcO6bY0E5TLIZjlzfjUyAlb/AvFyR07PoH5L6GxUjqvZDlytB0GF7lr7aPJsZ7rQHyYZqxq/VxlojcsH+4GV2hUsT90aGYxC0I3fyhw1BQnnBpytTmXM9s2CMx8czrlwRKmpjUP3/6UCqfUfF9012A4l0W5uOBFJYmD9VvXSiLP5AR+sC4QsHpydn3uel7VPBpsxW5/dOzDohOCT2VkMJrzxlVku
 g1GK9Bnq
 Rq5T486SWt+xHLri3n/9ItcT+H4ZKN9OgEQMItDLlLSV4ysp+tIBTgbiwkPb30Px995j2uuAdI8te25NEMmMtooWZ63Xg7DGi1ujnyq088YvL2uR5umwxT07VoJnKfawkgNV1LQ1kJy3PXJiWqtPJKP8UNFCsF6klY6jylD2Mrr34fmj//0XC/CH1yCbGjTG6R4nnOeawBg+JtLa5clyax6pZoay/Hct/42ipcm3tqIAp9gabMtWUHysBcsGC5HPF92HToqaUzEbaoTi7hrtftfc2aIADUn41h9SrGpZQGvxHUhhMw9z3IhcNpbez4+iF8e+O4EUwnUVYC9/lq6tWGbCVRTZF1or76K3hWfkD79jQnzq+2Ij+TVZXmGeNp13RdKbeirDUckUun+R8jqy+QwQg8YYBgi3NNyP1YI7mfme22XQuRMlViA+kiaI9Vayhv8/PzLjolvC8DyIyPtIxKB7/MYNOahB3gFto70bL0GVvRIL4P48cW9UWhncl3RBMIjjvDGfdd79hxUOLHX3ESxWKyE0MSv1vZi6R1YgawfvvzBOv0Rf7kYRU523ayHYzHxkAJ29q0WmjrGsOQMCob0mbbP3Jca5lLyDMw0Tn2dOzo2n/QswHNunu4xBLvbUcvjEvk9UZTXr4iK0+r5SfaTjnDg+b1lwq8oXUKt0qvpLx2jze66NeqKDhoV7UJQBX6S1yaQ/Dl7sstGGafDjkdcOvYGdJhQa6aTmFwX4AdXjOkp08dE+c7aM7V0YeFYSFexLL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report producers receive -EBUSY if the global report queue is locked,
but users cannot inspect how often this occurs.  Successful submissions
can also overwrite older reports; that is a different condition.

Count busy submissions and expose the global count through the
owner-read-only (0400) reports/nr_dropped sysfs file, matching adjacent
DAMON admin stat files.  Document the file in the DAMON sysfs ABI and
usage guide and verify its existence and mode in the sysfs selftest.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/ABI/testing/sysfs-kernel-mm-damon | 10 ++++++++++
 Documentation/admin-guide/mm/damon/usage.rst    | 13 +++++++++++++
 include/linux/damon.h                           |  1 +
 mm/damon/core.c                                 | 16 +++++++++++++++-
 mm/damon/sysfs.c                                | 10 ++++++++++
 tools/testing/selftests/damon/sysfs.sh          |  1 +
 6 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..1996310df3a5 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -745,3 +745,13 @@ Description:	Writing an integer to and reading from this file sets and gets
 		the end address of the report to manually generate and submit,
 		depending on the type of the report producer.  Note that the
 		end address is exclusive.
+
+What:		/sys/kernel/mm/damon/admin/reports/nr_dropped
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Reading returns the number of report submissions rejected with
+		-EBUSY because the global report queue was locked.  The counter
+		is global, starts at zero at boot, and wraps at ULONG_MAX.
+		It excludes reports overwritten by later successful submissions
+		and invalid submissions rejected with -EINVAL.  It is
+		owner-read-only (mode 0400).
diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 9312db5973ae..ea4aa0c65fed 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -740,6 +740,19 @@ Please note that it's highly recommended to use user space tools like `damo
 <https://github.com/damonitor/damo>`_ rather than manually reading and writing
 the files as above.  Above is only for an example.
 
+.. _damon_usage_sysfs_reports:
+
+reports/
+--------
+
+Under the ``admin/`` directory, ``reports/`` directory exists.  In this
+directory, ``nr_dropped`` file and ``producers/`` directory exist.
+
+Reading ``nr_dropped`` returns the number of report submissions rejected with
+``-EBUSY`` because the global report queue was locked.  It is owner-read-only
+and excludes both reports overwritten by later successful submissions and
+invalid submissions rejected with ``-EINVAL``.
+
 .. _damon_usage_sysfs_reports_producers:
 
 reports/producers/
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99ae4a05ee05..c44562f356ce 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -1203,6 +1203,7 @@ int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
 int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control);
 
 int damon_submit_report(struct damon_report *report);
+unsigned long damon_report_drops_count(void);
 bool damon_report_exist(enum damon_report_type report_type,
 		struct damon_addr_range *addr_range,
 		unsigned long jiffies_old);
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..a80fd1425d94 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2348,6 +2348,7 @@ int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control)
  * struct damon_report_queue - &struct damon_report queue.
  *
  * @lock:	Represent if this queue is being used by someone.
+ * @drops:	Number of submissions rejected because the queue was busy.
  * @tail:	Tail of the queue.
  * @size:	Size of the queue.
  * @nr_reports:	Number of reports stored in the queue.
@@ -2355,6 +2356,7 @@ int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control)
  */
 struct damon_report_queue {
 	atomic_t lock;
+	atomic_long_t drops;
 	unsigned int tail;
 	unsigned int size;
 	unsigned int nr_reports;
@@ -2379,8 +2381,10 @@ int damon_submit_report(struct damon_report *report)
 	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
-	if (lock_old_val)
+	if (lock_old_val) {
+		atomic_long_inc(&queue->drops);
 		return -EBUSY;
+	}
 
 	if (queue->tail == queue->size)
 		queue->tail = 0;
@@ -2393,6 +2397,16 @@ int damon_submit_report(struct damon_report *report)
 	return 0;
 }
 
+/**
+ * damon_report_drops_count() - Read the number of busy report submissions.
+ *
+ * Return: Number of submissions rejected with -EBUSY since boot.
+ */
+unsigned long damon_report_drops_count(void)
+{
+	return (unsigned long)atomic_long_read(&damon_report_queue.drops);
+}
+
 /**
  * damon_report_exist() - Find if a report of a given condition exists.
  *
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 2273b9645d5b..81a8cebd3750 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3398,7 +3398,17 @@ static void damon_sysfs_reports_release(struct kobject *kobj)
 	kfree(container_of(kobj, struct damon_sysfs_reports, kobj));
 }
 
+static ssize_t nr_dropped_show(struct kobject *kobj,
+			       struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", damon_report_drops_count());
+}
+
+static struct kobj_attribute damon_sysfs_reports_nr_dropped_attr =
+		__ATTR_RO_MODE(nr_dropped, 0400);
+
 static struct attribute *damon_sysfs_reports_attrs[] = {
+	&damon_sysfs_reports_nr_dropped_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_reports);
diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..8a090b73c4e1 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -558,6 +558,7 @@ test_reports()
 {
 	reports_dir=$1
 	ensure_dir "$reports_dir" "exist"
+	ensure_file "$reports_dir/nr_dropped" "exist" "400"
 	test_producers "$reports_dir/producers"
 }
 

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1


