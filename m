Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42766606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azuMsDze
Received: by kanga.kvack.org (Postfix)
	id 973376B05C1; Sun, 20 Dec 2026 14:38:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9234F6B05C2; Sun, 20 Dec 2026 14:38:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EB036B05C3; Sun, 20 Dec 2026 14:38:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0A2756B05C1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:59 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2EDAA1A0270
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:59 +0000 (UTC)
X-FDA: 85565371878.07.51675D0
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5B5C52000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:57 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=azuMsDze;
	spf=pass (imf31.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.129 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795477;
	b=qeiMPWkP40EYZLWUP+FUd3LOnglLgx3LLEj4V39a1OsbhXZtjh10CEHdkUcXbJwoQgb8z9
	nhnvW2MfHYwRQdlC7sAJ+G8GlmMKit6QYNCp3OubvwNBPM83Csx1/Wjsx3t1/c+WTPqShP
	HQeNUjrKIpYYGFj5qGuvsL35MlGRG4c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qua0B5PmwKF9KYcUbSS9PmVeph4Z998FZZwj5RszcBU=;
	b=fQRd5mxL7fmGxLoMTyK00xm3ifVUZgpu2aI5flKeqssSKMe5edjU3oQlus3JFUp/5u5fPM
	x9Vu8l4xNbyWRFnvkb3wUQeBMeKN5vhFXNJYVR9C3M/fOo3DwcRNB0KSQ0n7EOCvIecTW0
	jRx8HI0iSfDFoSMdXPV2YkWdmlekMB8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=azuMsDze;
	spf=pass (imf31.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.129 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f1.google.com with SMTP id 956f58d0204a3-6800aa7dbd4so984102d50.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795476; x=1798400276; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qua0B5PmwKF9KYcUbSS9PmVeph4Z998FZZwj5RszcBU=;
        b=azuMsDzeoA2yNJg/9M6TVVmo/Al9sACYT/8djrTKPdkWkHtfRY7a7LaK/GthdJqe7j
         A1Aumx4bwaaXBgJlWJtvgNOYqQ/HwiI6Rw9MCmmKAhTtNJrkisU7Y/mYn3j/W7J6YHF3
         Ubb0L4XtwxNl0PZYLhleDcCpEBpfoHLop+hSPPsrtmrDnIaWc1plcDh4K8NmZ186AgT7
         WDAjytSg97/UeVqRGnJUgUhMWJ0icO7DwHdRN81oeyQX236szl7VDDBK10X2NzHDe8ew
         CZNzYppvied4yWwAmr3NtLZVEQF5EV3hRWXp9ZUV2/uUnBjtH2rjjRub8Xjdox7l4nXZ
         IbXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795476; x=1798400276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qua0B5PmwKF9KYcUbSS9PmVeph4Z998FZZwj5RszcBU=;
        b=FluEr6Kb9eJgZpEzEel22tTea6CMba5CHMghXE4mCdWaX50c0TDrPtjrQDsTkXgafd
         ltad/1GosOd+sPER+XYa2CMW3WsI/QxLSnjpJFM/lgCAmA9+Qo9n8f8H2fjZZxnEWsQH
         bMta7IF1i/ZXc2jybEkEdQJd8U7kncpLBtXvZr2rqrdsN0uhLGrda2PSGD2l8nb1nW21
         JRcXokOgHogVtEQcJCZ3mqHo1MCWb6YMdO1v5ZC5dwvU1eM7m0zVEG2fdt2voVMdSCxX
         Ex4AUvKQz/Y83YV8vZlNMJlaFIzupOypw9Sw8QcGC4SCFSxmKeVy7wgypcgQ0cN2RYDZ
         7iuw==
X-Forwarded-Encrypted: i=1; AL+hErFJBNkBVKTLMiK3bmUh1M4EP1v5QHLjcu3oCnrUotc6o22njhlg8179tnQFbPOM+YCx38ZeodjFbA==@kvack.org
X-Gm-Message-State: AB4q+uHPaITzLvkFAGlLG6ZwaZ8Rif6BIELF0CFXQBzP2KyrOSQI6OxJ
	aJL3nwEP5vwFShqZfSnJrgqNsChRvnVtXLMRa865/49ZTOGig6RZvKc=
X-Gm-Gg: AZFdTZdDdcHpjB2BxEIzQPgTyDcvnJXhNZkOb4S4F32EZUfnGDdgNcvWdvlTHzfupx+
	ltgkd0yJNaMlfeOCfT58oy3ed4UN2B1hnDYZPahkxRq6zQvxtGihf2fPnTuefiAUXcq6Xm0lwd6
	OqrlK4qWsTCZPnNL3tQC5qX1qzjJU3e84QUSKW+0tnzyocTehlLk+nOkvlW3UhLNSeE5OOYNXYk
	JiqIoYOZEwIohV7adD71I/GR1z6lG35UD3oqC+2uoV+Uk4q81mQEGQ92HEGYXLrCLGocCueknCw
	gsv68yd3vRXlRAjmSBwtrddNSljO94zbZ+TLY+ALAjEaW+f7UKJl+jr5kqWq+kmAT9mJMS5vkcT
	IldEpkkvNOHj7MEP8HX0uYUQXSioALGFZUvdScLqgWtw74RQ/4Ya0Wghv6kOhJx8gap1FdD3ZQy
	1vVmjOdborLnuQR2c5rzv33nacDJq9MSJPA0aVnsGfQk+++L8yBoBdhBme0eU3MKN+8gGQ8n18f
	SsQa7uc43NGnFBRKzwvtOt04oj/dSzSThSp1IbQYmdxqV+cxPebQetnFfZMgd3UdhZmZ8iv/s97
	xSkDJi3fCHKQ7fc6H2gq39njc/2TGWzbVOC1a1+Fpey7Eq1cR4GjJO6sCRpGyXKrsb9neZ5w/t7
	8HjJzfaJqqI+RY5CuqPY=
X-Received: by 2002:a05:690e:13ca:b0:681:da56:dc47 with SMTP id 956f58d0204a3-681da56de7cmr1867852d50.78.1797795476199;
        Sun, 20 Dec 2026 11:37:56 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:55 -0800 (PST)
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
Subject: [RFC PATCH v6 7/9] mm/damon/sysfs: expose perf_event config and stats under producers
Date: Sun, 20 Dec 2026 11:37:31 -0800
Message-ID: <20261220193733.65292-8-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5B5C52000B
X-Rspam-User:
X-Stat-Signature: iphnefzms9etsssz3q6itowmoeqrnijf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797795477-68317
X-HE-Meta: U2FsdGVkX1/preuknKEKDLLEv/rPWJIYblfuIFzi8hjuZgr+TSFtHrsFGDk/6omEjOj5U4nqZh6Qc8XudijZMObRDy2rJzqVRkSoIWaxsJyzgs9XSu0pU8CnI+wqZ3WKnr93llitGeUUQwbZaAMqjfH5NfgucCJs15sj4IYjfA2/aE/VWhviZsXRP23Y5/lRgfPVKrfrSaPnO9yxENQEx/VqkjN3iLivxjx3p0DunD4PhdOco2dga7ROkvSSDrbXKGEhWctf0Z8AgbpljSxZ2HVDofHUBFzuPio43ScUh11CvPvEQLZI3VmhwCR/kdvhKnhm0ljNJw/mjIctXSePKn5+YF+/8Tka3DuQCG1kppM1OttwmZcTcvIuD+1kEVzW+OjB01oHD9f/2S+PgG1CGR/B41m0OmVDsPFuOGNxqrVoDZ5VCbQLyDNftvzFbPLG+FkVEVsr53BPHLONibirYhvkvYdeBIKISSJQtcUu8zRWCDVEwIOfn1PsOUHX1Rz/VwkVNkaLYN0jamHqLpFKTB2h5lEo6HLFpxUtZAneY8a9hfKAv9gfO3YdvFGH/p1nHR2dcoP6ivoExAdRuGFrd+BNTp4u+zpDyl32rHo+Kkb6jBKgoCND0G6xCbFYx1gwyd6sS1V6uWQKtmjgScSIqxQPFdayE/P/HK1oSbWHpoKKkeegXZN62OxYIaNCqyggJidy0oMrtxODG9VYVEidxQW9+yKVpZW9UVhHWFFSulyWpd8Ug+Wce2RE+Bt+2fefN9CqLJ2Ef5BfnnXt+lz09ypo6bltJar7EW63g2tucxZhae5xMdmKbEjtwBSNS7iTtjRqpNva9pXqeYHL/uhaRcWQIxmsUcRMwSyrDJUZRnfLOQxh2XaHw/mneTCtoAxjVGbmGgk+w9dXYAqAwvGGl3GDLZwIvLFXyQzp8ZAoiwUn7xOZZCjOXeCxZSUjhGvvLSIeDvBaarmDChM6WMi
 p6BiXbDK
 psTdJwYUySSK7FGLjYbXdpgTbuqFN9ASORieYeI2IWZeN7dwW7qKwU8l4pkWl2r7ULuibQl8gzjM3V2oWfAw2MIyXbylXeRcXIdT2stlQRASGH51zL0FOwtzOEkKsazTLhzhOnBeSEUGbJouTvM6NvelPajWLnhWSY9wxzquu9Z2Rce5g4vzXPpvbyuYtw4eOrsh8grFebc3kF+ZAGKF4ULk0VgPEjnLKcSr4CaOsQJe5T2YnzXhkTHOeoY0w0pr2oAMBeyG47qZboBbBIIZTyIIdIYmFSI2inPBFAUnvtwyo/uFMGQKU7w3vDRjROqhtH9eWPCG8HwATWlyk6EON94+IK7MoA4z6JFxcUMBeiRZVvrHT7Xi+eKl67B8oAiCLIT1FmCnaaPg4JtAB+QvfhwKPB95pf7FO+mI/2CVA2Nk4f8+/Yp9KdRPzHs2Nycswi2DyN/rlGoP2ECHCHMEI3AjtoSyYGOnLqE877qRqhRUTA9ZNg8/m6RPM3dy37McN+3iycofmFPKJGFZBJhnBEMKG3rOfH8wE0xisIe4Vvlt0C2dYMb/y04rwKeavLfZBi2cLiKDHdqKhiQWMZQccNX0ca4QKK2fYXniR3u9WeQKR5gMmfp74W2z3wgMMdA2pQAf4O6H+W1hFBzkXPxYS7Rq7hLFxF+o9Cjq/Tk1tcpgitUjdz4veMP3k0GzM6s/Tl6X0vgkD5y2wxI3w36o1PKDyZ7ukd/eOnBl74rq4N5X0fqorQD5ozhP3qBD7oo+vqd2FwI2osy5qZ+LpqLUz57zNza6vtr3aghACrbOclPhTMndwdi9eBKi5hGPVNGgagW4SYMyQPDKf1a1cEqtoo9PKaA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace needs to stage perf producer config
under reports/producers/<P>/ and read stats.

Add perf_event/ config files per producer.
Add read-only stats, one counter per file.
Reject config changes while enabled with -EBUSY.
Stats reads return -EBUSY on lock contention.

Type and software config accept human-readable names.
sample_period_events carries its unit.
Arming is left to the next patch.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |  51 ++-
 mm/damon/sysfs.c                              | 351 +++++++++++++++++-
 mm/damon/tests/sysfs-kunit.h                  | 250 +++++++++++++
 3 files changed, 650 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 95283009813a..99d49826234e 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -240,7 +240,8 @@ Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
 		reports that this filter is working for.  Reads and writes
 		can return -EBUSY on damon_sysfs_lock contention; they do
-		not wait for the lock.  There is no default:
+		not wait for the lock.  Only 'user_report' is accepted;
+		other values return -EINVAL.  There is no default:
 		reading before writing, or committing a
 		'report_made' filter without setting this file,
 		fails with -EINVAL.  Staged filter values take
@@ -775,6 +776,54 @@ Description:	A file for requesting actions including enablement and
 		lock.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period_events,freq,sample_freq,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Perf event attributes staged for an 'hw_sample' report
+		producer.  All staged fields are initially zero, so type
+		initially reads 'hardware' (PERF_TYPE_HARDWARE is 0) and
+		the other fields read 0.  Writes require the producer to
+		be off and return -EBUSY while it is on.  Reads and
+		writes can return -EBUSY on
+		damon_sysfs_lock contention; they do not wait for the
+		lock.  Numeric input accepts base prefixes; values are
+		unsigned 32-bit integers except config, config1, config2,
+		sample_period_events and sample_freq, which are unsigned
+		64-bit integers.
+
+		type also accepts hardware, software and raw.  When the
+		staged type is software, config also accepts page-faults,
+		minor-faults and major-faults.  Reads return a name when
+		the staged value has one under the currently staged type,
+		otherwise a decimal number; in particular, whether config
+		reads as a page-fault name depends on the type staged at
+		read time, not only on the type staged when config was
+		written.  Set type before config so that a config name is
+		interpreted under the intended type.  Changing type does
+		not reset config or other staged fields.  Device PMU types
+		and config encodings are PMU-specific.  For a hybrid PMU
+		with type hardware (0) or hw_cache (3), config[63:32] is
+		the PMU type ID (see
+		/sys/bus/event_source/devices/<pmu>/type) and config[31:0]
+		is the event encoding (for hw_cache, the
+		cache/op/result encoding); PMU type 0 means raw.  Alternatively,
+		stage the PMU type ID directly in type.  config1 and
+		config2 are passed to perf unchecked.
+
+		Staging rejects unknown names and values that do not fit
+		the field width, but does not validate the staged
+		combination; semantic validation happens when the
+		producer is armed.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/stats/{submit_ok,submit_busy,submit_inval,no_addr,ring_dropped,ring_hwm_max,cpus_armed}
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only unsigned 64-bit statistics for the
+		producer's perf event.
+		Reads return zero while the producer is off, and can
+		return -EBUSY on lock contention; they do not
+		wait for the lock.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index fba7c1fbfc2b..8699e2a45a02 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3,6 +3,7 @@
  * DAMON sysfs Interface
  */
 
+#include <linux/perf_event.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 
@@ -3161,7 +3162,15 @@ static const struct kobj_type damon_sysfs_kdamonds_ktype = {
 	.default_groups = damon_sysfs_kdamonds_groups,
 };
 
-/* producer dir */
+/* producer perf_event dir */
+
+struct damon_sysfs_producer;
+
+struct damon_sysfs_perf_event {
+	struct kobject kobj;
+	struct damon_sysfs_producer *producer;
+	struct damon_perf_producer_cfg cfg;
+};
 
 struct damon_sysfs_producer {
 	struct kobject kobj;
@@ -3169,10 +3178,313 @@ struct damon_sysfs_producer {
 	bool enabled;
 	u64 producer_id;
 	struct damon_addr_range addr_range;
+	struct damon_perf_producer *perf_producer;
+	struct damon_sysfs_perf_event *perf_event;
 };
 
 static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
 
+struct damon_sysfs_perf_event_attr {
+	struct kobj_attribute attr;
+	size_t offset;
+	bool is_u64;
+};
+
+static const char * const perf_type_names[] = {
+	[PERF_TYPE_HARDWARE] = "hardware",
+	[PERF_TYPE_SOFTWARE] = "software",
+	[PERF_TYPE_RAW] = "raw",
+};
+
+static const char * const perf_sw_fault_names[] = {
+	[PERF_COUNT_SW_PAGE_FAULTS] = "page-faults",
+	[PERF_COUNT_SW_PAGE_FAULTS_MIN] = "minor-faults",
+	[PERF_COUNT_SW_PAGE_FAULTS_MAJ] = "major-faults",
+};
+
+static const char * const *perf_event_names(struct damon_sysfs_perf_event *pe,
+					size_t offset, size_t *count)
+{
+	if (offset == offsetof(struct damon_perf_producer_cfg, type)) {
+		*count = ARRAY_SIZE(perf_type_names);
+		return perf_type_names;
+	}
+	if (offset == offsetof(struct damon_perf_producer_cfg, config) &&
+		pe->cfg.type == PERF_TYPE_SOFTWARE) {
+		*count = ARRAY_SIZE(perf_sw_fault_names);
+		return perf_sw_fault_names;
+	}
+	*count = 0;
+	return NULL;
+}
+
+static ssize_t perf_event_attr_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	const char * const *names;
+	size_t nr_names;
+	u64 value;
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	names = perf_event_names(pe, pattr->offset, &nr_names);
+	value = pattr->is_u64 ? *(u64 *)field : *(u32 *)field;
+	if (value < nr_names && names[value])
+		len = sysfs_emit(buf, "%s\n", names[value]);
+	else if (pattr->is_u64)
+		len = sysfs_emit(buf, "%llu\n",
+				(unsigned long long)*(u64 *)field);
+	else
+		len = sysfs_emit(buf, "%u\n", *(u32 *)field);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t perf_event_attr_store(struct kobject *kobj,
+				struct kobj_attribute *attr,
+				const char *buf, size_t count)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	const char * const *names;
+	size_t nr_names, i;
+	int err = 0;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pe->producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
+	names = perf_event_names(pe, pattr->offset, &nr_names);
+	for (i = 0; i < nr_names; i++) {
+		if (names[i] && sysfs_streq(buf, names[i])) {
+			if (pattr->is_u64)
+				*(u64 *)field = i;
+			else
+				*(u32 *)field = i;
+			goto out;
+		}
+	}
+	if (pattr->is_u64)
+		err = kstrtou64(buf, 0, field);
+	else
+		err = kstrtou32(buf, 0, field);
+out:
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
+}
+
+static int damon_sysfs_read_perf_stats(struct kobject *kobj,
+				struct damon_perf_producer_stats *stats)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	int err;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	/*
+	 * damon_sysfs_lock serializes against explicit disarm;
+	 * the child's parent reference and kernfs deactivation
+	 * exclude release disarm.  get_stats() trylocks the
+	 * producers lock, so this never waits behind hotplug.
+	 */
+	err = damon_perf_producer_get_stats(
+			pe->producer->perf_producer, stats);
+	mutex_unlock(&damon_sysfs_lock);
+	return err;
+}
+
+static struct damon_sysfs_perf_event_attr damon_sysfs_perf_event_attrs[] = {
+	{
+		.attr = __ATTR(type, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, type),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(config, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config1, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config1),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config2, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config2),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_period_events, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				sample_period),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(freq, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, freq),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(sample_freq, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, sample_freq),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(precise_ip, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, precise_ip),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(wakeup_events, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				wakeup_events),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_kernel, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				exclude_kernel),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_hv, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, exclude_hv),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(single_instance, 0600, perf_event_attr_show,
+			perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				single_instance),
+		.is_u64 = false,
+	},
+};
+
+#define DAMON_SYSFS_PERF_STAT(_name, _fmt) \
+static ssize_t _name##_show(struct kobject *kobj, \
+		struct kobj_attribute *attr, char *buf) \
+{ \
+	struct damon_perf_producer_stats stats; \
+	int err = damon_sysfs_read_perf_stats(kobj, &stats); \
+\
+	return err ? err : sysfs_emit(buf, _fmt "\n", \
+				(unsigned long long)stats._name); \
+}
+
+DAMON_SYSFS_PERF_STAT(submit_ok, "%llu")
+DAMON_SYSFS_PERF_STAT(submit_busy, "%llu")
+DAMON_SYSFS_PERF_STAT(submit_inval, "%llu")
+DAMON_SYSFS_PERF_STAT(no_addr, "%llu")
+DAMON_SYSFS_PERF_STAT(ring_dropped, "%llu")
+DAMON_SYSFS_PERF_STAT(ring_hwm_max, "%llu")
+DAMON_SYSFS_PERF_STAT(cpus_armed, "%llu")
+
+static struct kobj_attribute damon_sysfs_perf_event_submit_ok =
+	__ATTR_RO_MODE(submit_ok, 0400);
+static struct kobj_attribute damon_sysfs_perf_event_submit_busy =
+	__ATTR_RO_MODE(submit_busy, 0400);
+static struct kobj_attribute damon_sysfs_perf_event_submit_inval =
+	__ATTR_RO_MODE(submit_inval, 0400);
+static struct kobj_attribute damon_sysfs_perf_event_no_addr =
+	__ATTR_RO_MODE(no_addr, 0400);
+static struct kobj_attribute damon_sysfs_perf_event_ring_dropped =
+	__ATTR_RO_MODE(ring_dropped, 0400);
+static struct kobj_attribute damon_sysfs_perf_event_ring_hwm_max =
+	__ATTR_RO_MODE(ring_hwm_max, 0400);
+static struct kobj_attribute damon_sysfs_perf_event_cpus_armed =
+	__ATTR_RO_MODE(cpus_armed, 0400);
+
+static struct attribute *damon_sysfs_perf_event_stats_attrs[] = {
+	&damon_sysfs_perf_event_submit_ok.attr,
+	&damon_sysfs_perf_event_submit_busy.attr,
+	&damon_sysfs_perf_event_submit_inval.attr,
+	&damon_sysfs_perf_event_no_addr.attr,
+	&damon_sysfs_perf_event_ring_dropped.attr,
+	&damon_sysfs_perf_event_ring_hwm_max.attr,
+	&damon_sysfs_perf_event_cpus_armed.attr,
+	NULL,
+};
+
+static struct attribute *damon_sysfs_perf_event_group_attrs[] = {
+	&damon_sysfs_perf_event_attrs[0].attr.attr,
+	&damon_sysfs_perf_event_attrs[1].attr.attr,
+	&damon_sysfs_perf_event_attrs[2].attr.attr,
+	&damon_sysfs_perf_event_attrs[3].attr.attr,
+	&damon_sysfs_perf_event_attrs[4].attr.attr,
+	&damon_sysfs_perf_event_attrs[5].attr.attr,
+	&damon_sysfs_perf_event_attrs[6].attr.attr,
+	&damon_sysfs_perf_event_attrs[7].attr.attr,
+	&damon_sysfs_perf_event_attrs[8].attr.attr,
+	&damon_sysfs_perf_event_attrs[9].attr.attr,
+	&damon_sysfs_perf_event_attrs[10].attr.attr,
+	&damon_sysfs_perf_event_attrs[11].attr.attr,
+	NULL,
+};
+
+static const struct attribute_group damon_sysfs_perf_event_cfg_group = {
+	.attrs = damon_sysfs_perf_event_group_attrs,
+};
+
+static const struct attribute_group damon_sysfs_perf_event_stats_group = {
+	.name = "stats",
+	.attrs = damon_sysfs_perf_event_stats_attrs,
+};
+
+static const struct attribute_group *damon_sysfs_perf_event_groups[] = {
+	&damon_sysfs_perf_event_cfg_group,
+	&damon_sysfs_perf_event_stats_group,
+	NULL,
+};
+
+static void damon_sysfs_perf_event_release(struct kobject *kobj)
+{
+	kfree(container_of(kobj, struct damon_sysfs_perf_event, kobj));
+}
+
+static const struct kobj_type damon_sysfs_perf_event_ktype = {
+	.release = damon_sysfs_perf_event_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+	.default_groups = damon_sysfs_perf_event_groups,
+};
+
+static struct damon_sysfs_perf_event *
+damon_sysfs_perf_event_alloc(struct damon_sysfs_producer *producer)
+{
+	struct damon_sysfs_perf_event *pe;
+
+	pe = kzalloc_obj(*pe);
+	if (!pe)
+		return NULL;
+	pe->producer = producer;
+	return pe;
+}
+
+/* producer dir */
+
 static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 {
 	struct damon_sysfs_producer *producer;
@@ -3186,6 +3498,34 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	return producer;
 }
 
+static int damon_sysfs_producer_add_dirs(struct damon_sysfs_producer *producer)
+{
+	struct damon_sysfs_perf_event *pe;
+	int err;
+
+	pe = damon_sysfs_perf_event_alloc(producer);
+	if (!pe)
+		return -ENOMEM;
+
+	err = kobject_init_and_add(&pe->kobj, &damon_sysfs_perf_event_ktype,
+				&producer->kobj, "perf_event");
+	if (err) {
+		kobject_put(&pe->kobj);
+		return err;
+	}
+	producer->perf_event = pe;
+	return 0;
+}
+
+static void damon_sysfs_producer_rm_dirs(struct damon_sysfs_producer *producer)
+{
+	if (!producer->perf_event)
+		return;
+	kobject_del(&producer->perf_event->kobj);
+	kobject_put(&producer->perf_event->kobj);
+	producer->perf_event = NULL;
+}
+
 static ssize_t producer_id_show(struct kobject *kobj,
 				struct kobj_attribute *attr, char *buf)
 {
@@ -3398,6 +3738,7 @@ static void damon_sysfs_producers_rm_dirs(
 	int i;
 
 	for (i = 0; i < producers->nr; i++) {
+		damon_sysfs_producer_rm_dirs(producers_arr[i]);
 		kobject_del(&producers_arr[i]->kobj);
 		kobject_put(&producers_arr[i]->kobj);
 	}
@@ -3438,6 +3779,14 @@ static int damon_sysfs_producers_add_dirs(
 			return err;
 		}
 
+		err = damon_sysfs_producer_add_dirs(producer);
+		if (err) {
+			kobject_del(&producer->kobj);
+			kobject_put(&producer->kobj);
+			damon_sysfs_producers_rm_dirs(producers);
+			return err;
+		}
+
 		producers_arr[i] = producer;
 		producers->nr++;
 	}
diff --git a/mm/damon/tests/sysfs-kunit.h b/mm/damon/tests/sysfs-kunit.h
index af2ca74ee5dc..9dfd22a8fe73 100644
--- a/mm/damon/tests/sysfs-kunit.h
+++ b/mm/damon/tests/sysfs-kunit.h
@@ -103,6 +103,254 @@ static void damon_sysfs_test_add_targets(struct kunit *test)
 	kfree(sysfs_target);
 }
 
+
+static void damon_sysfs_test_perf_event_names(struct kunit *test)
+{
+	struct damon_sysfs_perf_event pe = {};
+	const char * const *names;
+	size_t count;
+
+	names = perf_event_names(&pe,
+			offsetof(struct damon_perf_producer_cfg, type),
+			&count);
+	KUNIT_EXPECT_EQ(test, count, ARRAY_SIZE(perf_type_names));
+	KUNIT_EXPECT_STREQ(test, names[PERF_TYPE_SOFTWARE], "software");
+	pe.cfg.type = PERF_TYPE_SOFTWARE;
+	names = perf_event_names(&pe,
+			offsetof(struct damon_perf_producer_cfg, config),
+			&count);
+	KUNIT_EXPECT_STREQ(test, names[PERF_COUNT_SW_PAGE_FAULTS_MIN],
+			"minor-faults");
+	pe.cfg.type = PERF_TYPE_RAW;
+	names = perf_event_names(&pe,
+			offsetof(struct damon_perf_producer_cfg, config),
+			&count);
+	KUNIT_EXPECT_EQ(test, count, 0UL);
+	KUNIT_EXPECT_NULL(test, names);
+}
+
+static ssize_t damon_sysfs_test_perf_store(
+		struct damon_sysfs_perf_event *pe, int idx,
+		const char *buf)
+{
+	struct kobj_attribute *attr =
+		&damon_sysfs_perf_event_attrs[idx].attr;
+
+	return perf_event_attr_store(&pe->kobj, attr, buf,
+			strlen(buf));
+}
+
+static ssize_t damon_sysfs_test_perf_show(
+		struct damon_sysfs_perf_event *pe, int idx, char *buf)
+{
+	struct kobj_attribute *attr =
+		&damon_sysfs_perf_event_attrs[idx].attr;
+
+	return perf_event_attr_show(&pe->kobj, attr, buf);
+}
+
+/* Indices into damon_sysfs_perf_event_attrs[]. */
+#define DAMON_SYSFS_TEST_PERF_TYPE	0
+#define DAMON_SYSFS_TEST_PERF_CONFIG	1
+#define DAMON_SYSFS_TEST_PERF_PERIOD	4
+#define DAMON_SYSFS_TEST_PERF_FREQ	5
+#define DAMON_SYSFS_TEST_PERF_NR_ATTRS	12
+
+static void damon_sysfs_test_perf_event_staging(struct kunit *test)
+{
+	struct damon_sysfs_producer producer = {};
+	struct damon_sysfs_perf_event pe = { .producer = &producer };
+	/* sysfs_emit() requires a page-aligned buffer. */
+	char *buf = (char *)__get_free_page(GFP_KERNEL);
+
+	if (!buf)
+		kunit_skip(test, "buf alloc fail");
+
+	/* Defaults and numeric round trips. */
+	KUNIT_EXPECT_GT(test, damon_sysfs_test_perf_show(
+			&pe, DAMON_SYSFS_TEST_PERF_TYPE, buf), 0);
+	KUNIT_EXPECT_STREQ(test, buf, "hardware\n");
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_PERIOD, "1009\n"),
+			(ssize_t)5);
+	KUNIT_EXPECT_EQ(test, pe.cfg.sample_period, 1009ULL);
+	KUNIT_EXPECT_GT(test, damon_sysfs_test_perf_show(
+			&pe, DAMON_SYSFS_TEST_PERF_PERIOD, buf), 0);
+	KUNIT_EXPECT_STREQ(test, buf, "1009\n");
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_FREQ, "1\n"),
+			(ssize_t)2);
+	KUNIT_EXPECT_EQ(test, pe.cfg.freq, 1U);
+
+	/* Every remaining staging attribute round-trips. */
+	{
+		static const struct {
+			int idx;
+			const char *input;
+			const char *output;
+		} attrs[] = {
+			{ 2, "11\n", "11\n" },	/* config1 */
+			{ 3, "22\n", "22\n" },	/* config2 */
+			{ 6, "100\n", "100\n" },	/* sample_freq */
+			{ 7, "2\n", "2\n" },		/* precise_ip */
+			{ 8, "7\n", "7\n" },		/* wakeup_events */
+			{ 9, "1\n", "1\n" },		/* exclude_kernel */
+			{ 10, "1\n", "1\n" },	/* exclude_hv */
+			{ 11, "1\n", "1\n" },	/* single_instance */
+		};
+		int i;
+
+		KUNIT_EXPECT_EQ(test,
+				ARRAY_SIZE(damon_sysfs_perf_event_attrs),
+				(size_t)DAMON_SYSFS_TEST_PERF_NR_ATTRS);
+		for (i = 0; i < ARRAY_SIZE(attrs); i++) {
+			KUNIT_EXPECT_EQ(test,
+				damon_sysfs_test_perf_store(
+					&pe, attrs[i].idx, attrs[i].input),
+				(ssize_t)strlen(attrs[i].input));
+			KUNIT_EXPECT_GT(test,
+				damon_sysfs_test_perf_show(
+					&pe, attrs[i].idx, buf), 0);
+			KUNIT_EXPECT_STREQ(test, buf, attrs[i].output);
+		}
+		KUNIT_EXPECT_EQ(test, pe.cfg.config1, 11ULL);
+		KUNIT_EXPECT_EQ(test, pe.cfg.config2, 22ULL);
+		KUNIT_EXPECT_EQ(test, pe.cfg.sample_freq, 100ULL);
+		KUNIT_EXPECT_EQ(test, pe.cfg.precise_ip, 2U);
+		KUNIT_EXPECT_EQ(test, pe.cfg.wakeup_events, 7U);
+		KUNIT_EXPECT_EQ(test, pe.cfg.exclude_kernel, 1U);
+		KUNIT_EXPECT_EQ(test, pe.cfg.exclude_hv, 1U);
+		KUNIT_EXPECT_EQ(test, pe.cfg.single_instance, 1U);
+	}
+
+	/* Name-to-value parsing and readback. */
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_TYPE, "software\n"),
+			(ssize_t)9);
+	KUNIT_EXPECT_EQ(test, pe.cfg.type, (u32)PERF_TYPE_SOFTWARE);
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_CONFIG,
+			"minor-faults\n"), (ssize_t)13);
+	KUNIT_EXPECT_EQ(test, pe.cfg.config,
+			(u64)PERF_COUNT_SW_PAGE_FAULTS_MIN);
+	KUNIT_EXPECT_GT(test, damon_sysfs_test_perf_show(
+			&pe, DAMON_SYSFS_TEST_PERF_CONFIG, buf), 0);
+	KUNIT_EXPECT_STREQ(test, buf, "minor-faults\n");
+
+	/* Config readback uses the type staged at read time. */
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_TYPE, "raw\n"),
+			(ssize_t)4);
+	KUNIT_EXPECT_GT(test, damon_sysfs_test_perf_show(
+			&pe, DAMON_SYSFS_TEST_PERF_CONFIG, buf), 0);
+	KUNIT_EXPECT_STREQ(test, buf, "5\n");
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_TYPE, "software\n"),
+			(ssize_t)9);
+	KUNIT_EXPECT_GT(test, damon_sysfs_test_perf_show(
+			&pe, DAMON_SYSFS_TEST_PERF_CONFIG, buf), 0);
+	KUNIT_EXPECT_STREQ(test, buf, "minor-faults\n");
+
+	/* Unknown names are rejected, values unchanged. */
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_TYPE, "bogus\n"),
+			(ssize_t)-EINVAL);
+	KUNIT_EXPECT_EQ(test, pe.cfg.type, (u32)PERF_TYPE_SOFTWARE);
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_CONFIG, "bogus\n"),
+			(ssize_t)-EINVAL);
+	KUNIT_EXPECT_EQ(test, pe.cfg.config,
+			(u64)PERF_COUNT_SW_PAGE_FAULTS_MIN);
+
+	/* Values wider than the field are rejected. */
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_FREQ,
+			"4294967296\n"), (ssize_t)-ERANGE);
+	KUNIT_EXPECT_EQ(test, pe.cfg.freq, 1U);
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_PERIOD,
+			"18446744073709551616\n"), (ssize_t)-ERANGE);
+	KUNIT_EXPECT_EQ(test, pe.cfg.sample_period, 1009ULL);
+
+	/* Config writes while enabled return -EBUSY. */
+	producer.enabled = true;
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_PERIOD, "2000\n"),
+			(ssize_t)-EBUSY);
+	KUNIT_EXPECT_EQ(test, pe.cfg.sample_period, 1009ULL);
+	producer.enabled = false;
+
+	/* All stats read zero while off (no perf producer). */
+	{
+		static ssize_t (* const shows[])(struct kobject *,
+			struct kobj_attribute *, char *) = {
+			submit_ok_show, submit_busy_show,
+			submit_inval_show, no_addr_show,
+			ring_dropped_show, ring_hwm_max_show,
+			cpus_armed_show,
+		};
+		int i;
+
+		for (i = 0; i < ARRAY_SIZE(shows); i++) {
+			KUNIT_EXPECT_GT(test, shows[i](&pe.kobj, NULL,
+							buf), 0);
+			KUNIT_EXPECT_STREQ(test, buf, "0\n");
+		}
+	}
+
+	/* Contended damon_sysfs_lock returns -EBUSY. */
+	mutex_lock(&damon_sysfs_lock);
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_show(
+			&pe, DAMON_SYSFS_TEST_PERF_TYPE, buf),
+			(ssize_t)-EBUSY);
+	KUNIT_EXPECT_EQ(test, damon_sysfs_test_perf_store(
+			&pe, DAMON_SYSFS_TEST_PERF_PERIOD, "2000\n"),
+			(ssize_t)-EBUSY);
+	KUNIT_EXPECT_EQ(test, submit_ok_show(&pe.kobj,
+			&damon_sysfs_perf_event_submit_ok, buf),
+			(ssize_t)-EBUSY);
+	mutex_unlock(&damon_sysfs_lock);
+	KUNIT_EXPECT_EQ(test, pe.cfg.sample_period, 1009ULL);
+
+	/* filter_producer_id round trip and rejection. */
+	{
+		struct damon_sysfs_filter filter = {};
+
+		KUNIT_EXPECT_GT(test, filter_producer_id_show(
+				&filter.kobj, NULL, buf), 0);
+		KUNIT_EXPECT_STREQ(test, buf, "0\n");
+		KUNIT_EXPECT_EQ(test, filter_producer_id_store(
+				&filter.kobj, NULL, "42\n", 3),
+				(ssize_t)3);
+		KUNIT_EXPECT_EQ(test, filter.report_producer_id, 42ULL);
+		KUNIT_EXPECT_GT(test, filter_producer_id_show(
+				&filter.kobj, NULL, buf), 0);
+		KUNIT_EXPECT_STREQ(test, buf, "42\n");
+		KUNIT_EXPECT_LT(test, filter_producer_id_store(
+				&filter.kobj, NULL, "bogus\n", 6), 0);
+		KUNIT_EXPECT_EQ(test, filter.report_producer_id, 42ULL);
+	}
+
+	/* producer_id show reports the assigned ID. */
+	producer.producer_id = 7;
+	KUNIT_EXPECT_GT(test, producer_id_show(&producer.kobj, NULL,
+			buf), 0);
+	KUNIT_EXPECT_STREQ(test, buf, "7\n");
+
+	/* submit requires an enabled user_report producer. */
+	producer.enabled = false;
+	producer.report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	KUNIT_EXPECT_EQ(test, producer_state_store(&producer.kobj,
+			NULL, "submit\n", 7), (ssize_t)-EINVAL);
+	producer.enabled = true;
+	producer.report_type = DAMON_REPORT_TYPE_HW_SAMPLE;
+	KUNIT_EXPECT_EQ(test, producer_state_store(&producer.kobj,
+			NULL, "submit\n", 7), (ssize_t)-EINVAL);
+	KUNIT_EXPECT_EQ(test, producer_state_store(&producer.kobj,
+			NULL, "bogus\n", 6), (ssize_t)-EINVAL);
+	free_page((unsigned long)buf);
+}
+
 static void damon_sysfs_test_producer_id(struct kunit *test)
 {
 	struct damon_sysfs_producer *p1, *p2;
@@ -136,6 +384,8 @@ static void damon_sysfs_test_producer_id(struct kunit *test)
 static struct kunit_case damon_sysfs_test_cases[] = {
 	KUNIT_CASE(damon_sysfs_test_add_targets),
 	KUNIT_CASE(damon_sysfs_test_producer_id),
+	KUNIT_CASE(damon_sysfs_test_perf_event_names),
+	KUNIT_CASE(damon_sysfs_test_perf_event_staging),
 	{},
 };
 

