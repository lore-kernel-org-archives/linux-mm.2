Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C29D3606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuE+lQdY
Received: by kanga.kvack.org (Postfix)
	id 8AE846B05BC; Sun, 20 Dec 2026 14:37:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 886A56B05BE; Sun, 20 Dec 2026 14:37:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 726A16B05BF; Sun, 20 Dec 2026 14:37:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B3486B05BC
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:51 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7D08514122C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:50 +0000 (UTC)
X-FDA: 85565371500.02.402A3F3
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9037A140005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:48 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GuE+lQdY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795468;
	b=jsIKIB8uigEqS0INsBJfFZVAyWieKx0kpbLsjF4FT1YX6E36EheQb6YzE19hPZtOXD0/+e
	/Nf34OutbMkDOOkptdAfOOItz7E3nevwJPYlwbj8z3t9IGwdYVW+XG0w1HjWujTTDw678B
	3oK8K1VPBnZsxaJ2JiXUe41nuQEEMDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795468;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HCfMMYqypx248yNaa0UbGofXLoh1TkZu0xkdjhAZou0=;
	b=VQmInjZz+SCFcBYruxXdAa0VKribwmRvwv+XdFl4SYsemuu5R2AfvukKTYym0ucGrwUmva
	id9TQlVstFGzoUHITvwfxvxpor/ne5iu3dscvubwkEGLQYtox1PNQVmW7ayyd3gOz+XmIw
	UGq86Zei3ZUgD8lVxzOzdFcX4evo00E=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GuE+lQdY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d5b5b981so99779d50.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795468; x=1798400268; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HCfMMYqypx248yNaa0UbGofXLoh1TkZu0xkdjhAZou0=;
        b=GuE+lQdYBLbQ7oVDoWDiOqbTHbp7wOz/nIRR7KKheHf1S/d9iOQZ/Ya+WGL7Qnmn0z
         i9+LT6/CtP4zP6q5zv8B60JMTYne6nGMiwwnnSC4Qi+kj0KyVg4lpU0T+09xDq3kLoeD
         lU7yveLEgwHjbA27nWKbS+AlZhxVXSZ6hqibq64hfaHPSn/72ejY4+j/iclsYfQgJp3V
         DnQc3twA+9db04GyHwOn9eO6d4IWjDEP5yX4FLYRkZU2x01rKbMu7yOWI8w0uefbnD0e
         s2QyF/S76BMTxBRcFknBA1ZiDP+U/j4CyIG+WpYQyB69yUWsZoBnU0/TTChs5RrZZe24
         Z7xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795468; x=1798400268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HCfMMYqypx248yNaa0UbGofXLoh1TkZu0xkdjhAZou0=;
        b=x2cbmLndjnT32WZgQNMcWrd58CvDzzc/BifyhyeKoC8KgkQcbkaTIWYhRXlIQ8A1Qt
         +4T2gj3fUceDrywo0Je+vTZiJ3tRDkDNPzkzZ1pTX8aLfV7wKqv2V+wQTfJGkZTpXNah
         xvtgUD+YbP6Ban734CTH43Zo/Qkj3V3Dbabm4c/2yqfwr2C88pPbOpy4TINx9Fruaklp
         gebrzyg8CdSoSoRGr3YsL5DhXcyZm1LcMRQ3jsIg5zBudTEvvQRskBrLO+vNyGK/Ud4o
         fIjNwUyiOf9IYSIYfrBq2ZiFTAy6k/6EjtdCnmDO7W7kJMKmO3kBwfeZM4Uo4k1j0Cw0
         w2hA==
X-Forwarded-Encrypted: i=1; AL+hErGG++YdGGr+r80z1GK3B+kqMExnZx0WhNS7YSvgtWhBbQM+exJvnINP+wnPnKX9jfhrlBgUoCpnXQ==@kvack.org
X-Gm-Message-State: AB4q+uE6AIM3s3CMew/q8tasI9EemN85L3xnraCSgRJHlyy7oBB8jiZL
	AWQLtZKXWbkVEiO4I3kjEigiAEb02Tdt/NRmspnsCYnaS+t4TjHJqMg=
X-Gm-Gg: AZFdTZfLnVP/PJnLOMrtSZZ11Y8/zRdYHdQUEhiROs9/KuxA40EjNDDGRBkZE2j+qI/
	puEulXzOKAR7Iis+6RA8yrHcRyP7GYzzV6pMY8f7VJUdU7dNZmtKVgth8Hd4XzqBTw/0VCcqhUg
	SBTTge147DHhXVs8M1pZeaCZ2zvh0Luu1KXJ5hU7DRH4NM2bBv38LvYkn2ikzBqiS0XDHPSM9zd
	sTNln7CRA+6+d99pELjM1sXeaPhW9Cbc1m0T0RIBOxStFGKD5/WXdWL/Aw0w4FF4ks5u9NIiCuG
	h1UM657HkMayiRk98E9p+nH22Aj+soY8YPbzXIy1wOSkcuW9I8uWYZfIC67oNP6cwm8tU1FSXm3
	9mppzT6Nr6QSRXGn0Y4l8sLrl5G/g/rEsFV0neWGNHb3oFe+YPM6RPPyWedrul06IZv+lug8S+y
	ZNyEHHXDfezuSw83lMWLT4LC7Am6XszXbpxKE/B6vFRdlI3HadC5HN2Elagrhx2k6EGCNzKkQno
	zAAR31hl1FjKeOasEtJoKkuc+ngDYuuQD7d4i+YFkMqp8+uzQenGx7VxDhoKds8/ynmm36UJSJO
	Mg8d+xCcPeiYHa9DLduWlZYB2qPBRwECbVr03LLItpcaCqSNpdbUnO4eLjMlcOKO3pl+mM7fytr
	DyBA7ZVz1RtS8bWKbGA==
X-Received: by 2002:a05:690e:458b:20b0:680:c48e:4ccf with SMTP id 956f58d0204a3-681da762bdcmr707478d50.31.1797795467588;
        Sun, 20 Dec 2026 11:37:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:47 -0800 (PST)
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
Subject: [RFC PATCH v6 4/9] mm/damon: add perf physical address sample producer
Date: Sun, 20 Dec 2026 11:37:28 -0800
Message-ID: <20261220193733.65292-5-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9037A140005
X-Stat-Signature: fqrj1zctzh11ert3xqkbayhpjzb8brqq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797795468-465618
X-HE-Meta: U2FsdGVkX1/RXVNnmWjrC4S5YK/Q6IHch9eVoMDALsLPcvI1g6OvL0qftdtjTEbMoVo7h9bslDc3CEzha6j7voglGPTWWcWM7mKiU+6/KyPM6QP7YC2WRLhouPkLmj1zABFFj2bqm7+PRilVPY9dX/JZcjkFbgc2y7McHZfu8oseOrlVM21q+Bul/j2lJGLErFs73skSY58/1CKkksCcp/wTJaDftdY4GdZywLScXK8+aDeSMrWh6YN4qPf1fvNxEaMgxuY0wznRGRKj057OH8TXKiZSGzwzoMwEGZYOAM0CHLXmm7fwG/zQrlNaDZNuZeFG/2E1bAO6EhfaDR1B9/1Z5HX6zR5QR3oieiAupWXTvUgGhG7BT9gLJuRLAzXeru+LgN351O2qEKN3B44h6tvGC/dGCMlumOCNd21VWiiw8+oKw/zADwzcCObxqOoDU+aFOgFVtpF+Ud0Um5AxbUoNyDe8gFBsALbUddxYLtsOEdVQoU6lCxLlPkrRM3jHXFd9jr0InL/OgSrLDdmzJszgTzDvMqo2Agnd48PNf0sv+q/sFfEQuwZZ3VDRUbXs5dkMq7wLTpPFC0q3/UOqG2rnnuZukzkXVQlynomrkbkk0DQarixFmvc1jcoLDVraXeUVHVqVdUpVXGr5LWUOMEvClkQrcWy4Jzgcb4Z5RqzCdppDyvm2FhBzaviJFHU89eWwrwKKlKe10AZJnNMEHro3nrtzpNVHv4oOnx/neAP2fNiwmYE7oQX5IJ2LsQZwdbEkyVipQfl+Ku0HNY7GhQI/N/zRhntuPuFjpmFuFbvmQT0ZzXaN/0Cf+iPAwlO950rzr8Ptzbzs6VcwiK6aeZx6uqTqzko0QptHx3MVp6FClqcSi3dr/QuPkC+xlnrdxNlzF/bfyIFeWA+WBKVttmmMImiAoR0eEdtY73W16jONkMc/+g9P906JqTdl2p00HK+ooEND8VhwfcsO6uR
 wXO6GEdI
 7hl9/mDOQ1UsH3avSzOT+rFOa9ZiBjbWBVrthQidHR0Nz3cIKdpsjyTCc4/7BugFJXAwB+zPgW4xtq/GTFgyfZmoBHW3/IG6clsG2RAf8JjbrZw2sBnYLUUky5FE1zHKPekqjsnG2hjcjjSZHRP4lM8FB0dO9skWu8RpOLQpajhVAc3T7djHafiR42myZnuTIAfmcBlm7Jf2fJF14WRYqP0uKUf41dD65D/M1EXQYkgqjnikzX65LsAWgUDUaq4zJ2j12QDFN+vhHB0O7eJuZ2nybV1te3XjD+6FeZ+VIyE81UAv3dNoTVQlUs8lPgyCGVXHdCTRtBBsLYtSJHUShIXtLlz40iC8OxYJug2Mdmb2+6OgiVCscQeAUAaSdAFYJ26y405GHGmXxXRp5VcD9IDMRT6RWaaXlO4czZUwZ9U6qiGAVbwD4a/Kok9sCcFdN1tNJ99LueFsxxEZ6kQ5+1KuqokNWMnyvzKG1ou/34QKyWLUqUf0ihMqDC0VhNS09wSHRmqNbPL/MhOc5zHmCBqdCcNeP4b1yz+6jKlpCFc+N1Hivs0aRHHZVJxh9EDAsxCpdDuxS0YcSylVE12fUe0oIAPXMejJEIkCljRTN1p+wiDWCAelhc2m0gkQNoxkupk/edmHmdQYdATulzrOHPXSmYbKXX8ZbbIuCd/s2X2DHQErJI8+p7tWqflribPDXyaOVOp2EdOR/qUu5nzUf7wwe4HY+dGrTPyaeD4bW0xb2dOyv7Fy2fIhL8xCWmlLMaMLwGwRhtq/zHgY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Collect hardware or software perf samples and feed
physical addresses to the DAMON report queue.

Samples are queued without sleeping in overflow
context:
- collect overflow samples in per-CPU rings
- allocate rings for all possible CPUs, so a
  migrated or redirected overflow still lands
  in a ring
- keep only the physical address per ring entry
- submit producer-tagged page ranges from
  process context
- drop and count nested overflows

CPU coverage follows the selected PMU:
- skip CPUs rejecting the event, including
  scoped or redirected events in per-CPU mode
- hybrid PMU subsets may reject some CPUs;
  arming succeeds if another CPU accepts
- in per-CPU mode, open an event when a
  supported CPU comes online and release it
  when it goes offline
- single-instance mode opens one event for
  system-wide PMUs
- roll back opened events on other errors
- fail if no CPU accepts the event

Adapts Akinobu Mita's producer for configurable
PMUs.  Add KUnit tests.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/damon.h                |  84 ++++
 mm/damon/Kconfig                     |  21 +
 mm/damon/Makefile                    |   1 +
 mm/damon/perf_producer.c             | 657 +++++++++++++++++++++++++++
 mm/damon/perf_producer.h             |  50 ++
 mm/damon/tests/.kunitconfig          |   5 +
 mm/damon/tests/perf-producer-kunit.h | 149 ++++++
 7 files changed, 967 insertions(+)
 create mode 100644 mm/damon/perf_producer.c
 create mode 100644 mm/damon/perf_producer.h
 create mode 100644 mm/damon/tests/perf-producer-kunit.h

diff --git a/include/linux/damon.h b/include/linux/damon.h
index cca4d5ac8c0c..5303a4543edf 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -6,6 +6,7 @@
 #ifndef _DAMON_H_
 #define _DAMON_H_
 
+#include <linux/errno.h>
 #include <linux/math64.h>
 #include <linux/memcontrol.h>
 #include <linux/mutex.h>
@@ -500,6 +501,7 @@ struct damos_filter {
 };
 
 struct damon_ctx;
+struct damon_perf_producer;
 struct damos;
 
 /**
@@ -1279,6 +1281,88 @@ static inline unsigned long damon_sz_region(struct damon_region *r)
 
 #ifdef CONFIG_DAMON
 
+/*
+ * perf_event_attr snapshot for a producer.  sample_period is
+ * used when freq is 0, sample_freq when freq is 1, and
+ * single_instance opens one counter for a system-wide PMU.
+ */
+struct damon_perf_producer_cfg {
+	u32 type;
+	u64 config;
+	u64 config1;
+	u64 config2;
+	u64 sample_period;
+	u64 sample_freq;
+	u32 freq;
+	u32 precise_ip;
+	u32 wakeup_events;
+	u32 exclude_kernel;
+	u32 exclude_hv;
+	u32 single_instance;
+};
+
+/**
+ * struct damon_perf_producer_stats - Runtime counters for a perf producer.
+ * @submit_ok:		Reports accepted by damon_submit_report().
+ * @submit_busy:	Reports dropped on a busy report queue
+ *			(-EBUSY).
+ * @submit_inval:	Reports rejected with other errors.
+ * @no_addr:		Overflow samples with no physical address, a zero
+ *			physical address, or an address greater than
+ *			U64_MAX - PAGE_SIZE.
+ * @ring_dropped:	Samples dropped because a per-CPU ring was full or
+ *			its writer was busy with a nested overflow.
+ * @ring_hwm_max:	Peak per-CPU ring occupancy.
+ * @cpus_armed:		Attached perf events in inactive or
+ *			active state.
+ */
+struct damon_perf_producer_stats {
+	u64 submit_ok;
+	u64 submit_busy;
+	u64 submit_inval;
+	u64 no_addr;
+	u64 ring_dropped;
+	u64 ring_hwm_max;
+	int cpus_armed;
+};
+
+/*
+ * Callers serialize operations on a producer and keep it alive
+ * across get_stats().  Arm and disarm may sleep.  Release
+ * disarm needs no serialization: the perf_event child's parent
+ * reference and kernfs deactivation (draining in-progress
+ * accesses, blocking new ones) exclude racing accesses.
+ */
+#ifdef CONFIG_DAMON_PERF_SOURCE
+int damon_perf_producer_arm(struct damon_perf_producer **prod,
+			const struct damon_perf_producer_cfg *cfg,
+			u64 producer_id);
+void damon_perf_producer_disarm(struct damon_perf_producer **prod);
+int damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+		struct damon_perf_producer_stats *stats);
+#else
+static inline int
+damon_perf_producer_arm(struct damon_perf_producer **prod,
+			const struct damon_perf_producer_cfg *cfg,
+			u64 producer_id)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void
+damon_perf_producer_disarm(struct damon_perf_producer **prod)
+{
+}
+
+static inline int
+damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+		struct damon_perf_producer_stats *stats)
+{
+	memset(stats, 0, sizeof(*stats));
+	return 0;
+}
+#endif
+
 struct damon_prep *damon_new_prep(enum damon_prep_action action);
 void damon_add_prep(struct damon_probe *p, struct damon_prep *prep);
 
diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 819cc94accf5..08cc4980f305 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -153,4 +153,25 @@ config DAMON_ACMA
 	  min/max memory for the system and maximum memory pressure stall time
 	  ratio.
 
+config DAMON_PERF_SOURCE
+	bool "Perf hardware sample producer"
+	depends on DAMON && PERF_EVENTS
+	help
+	  This builds the perf-based hardware memory access sample producer
+	  for DAMON.  It collects physical memory access samples from
+	  configured perf events and submits them to the DAMON report queue
+	  for use with physical-address monitoring probes.
+
+config DAMON_PERF_SOURCE_KUNIT_TEST
+	bool "KUnit tests for DAMON perf sample producer" if !KUNIT_ALL_TESTS
+	depends on DAMON_PERF_SOURCE && KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  This builds the DAMON perf sample producer KUnit test suite.
+
+	  For more information on KUnit and unit tests in general, please refer
+	  to the KUnit documentation.
+
+	  If unsure, say N.
+
 endmenu
diff --git a/mm/damon/Makefile b/mm/damon/Makefile
index 22494754f41e..0d5343afd2e8 100644
--- a/mm/damon/Makefile
+++ b/mm/damon/Makefile
@@ -9,3 +9,4 @@ obj-$(CONFIG_DAMON_RECLAIM)	+= modules-common.o reclaim.o
 obj-$(CONFIG_DAMON_LRU_SORT)	+= modules-common.o lru_sort.o
 obj-$(CONFIG_DAMON_STAT)	+= modules-common.o stat.o
 obj-$(CONFIG_DAMON_ACMA)	+= modules-common.o acma.o
+obj-$(CONFIG_DAMON_PERF_SOURCE)	+= perf_producer.o
diff --git a/mm/damon/perf_producer.c b/mm/damon/perf_producer.c
new file mode 100644
index 000000000000..94b1a41e0873
--- /dev/null
+++ b/mm/damon/perf_producer.c
@@ -0,0 +1,657 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Collect physical memory access samples from perf for DAMON. */
+#define pr_fmt(fmt) "damon-perf-producer: " fmt
+
+#include <linux/atomic.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/cred.h>
+#include <linux/damon.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#include <linux/list.h>
+#include <linux/mutex.h>
+#include <linux/percpu.h>
+#include <linux/perf_event.h>
+#include <linux/rcupdate.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include "perf_producer.h"
+
+static u64 damon_perf_producer_sample_addr(const struct perf_sample_data *data)
+{
+	if (!(data->sample_flags & PERF_SAMPLE_PHYS_ADDR) ||
+		data->phys_addr > U64_MAX - PAGE_SIZE)
+		return 0;
+	return data->phys_addr;
+}
+
+static void damon_perf_producer_perf_overflow(
+		struct perf_event *event,
+		struct perf_sample_data *data, struct pt_regs *regs)
+{
+	struct damon_perf_producer *p = event->overflow_handler_context;
+	struct damon_perf_producer_ring *r;
+	u64 phys;
+	unsigned int head, next, tail, used;
+
+	if (!p || !p->rings)
+		return;
+
+	/*
+	 * Populate derived sample fields such as PERF_SAMPLE_PHYS_ADDR (for
+	 * PMUs like Intel PEBS that provide linear addresses).
+	 */
+	perf_prepare_sample(data, event, regs);
+
+	phys = damon_perf_producer_sample_addr(data);
+	if (!phys) {
+		atomic64_inc(&p->no_addr);
+		return;
+	}
+
+	r = p->rings[smp_processor_id()];
+	if (!r)
+		return;
+	if (atomic_cmpxchg_acquire(&r->writer, 0, 1)) {
+		atomic64_inc(&r->dropped);
+		return;
+	}
+	head = r->head;
+	next = (head + 1) % DAMON_PERF_PRODUCER_RING_SIZE;
+	/* Pairs with the smp_store_release(&r->tail) in the drain path. */
+	tail = smp_load_acquire(&r->tail);
+	if (next == tail) {
+		atomic64_inc(&r->dropped);
+		goto out;
+	}
+	r->phys_addrs[head] = phys;
+	/* Pairs with the smp_load_acquire(&r->head) in the drain path. */
+	smp_store_release(&r->head, next);
+
+	used = (next - tail) % DAMON_PERF_PRODUCER_RING_SIZE;
+	if (used > r->hwm)
+		WRITE_ONCE(r->hwm, used);
+out:
+	atomic_set_release(&r->writer, 0);
+}
+
+static unsigned long
+	damon_perf_producer_drain_one_cpu(struct damon_perf_producer *p,
+			int cpu)
+{
+	struct damon_perf_producer_ring *r = p->rings[cpu];
+	unsigned int head, tail;
+	unsigned long drained = 0;
+
+	if (!r)
+		return 0;
+
+	/* Pairs with the smp_store_release(&r->head) in the overflow path. */
+	head = smp_load_acquire(&r->head);
+	tail = r->tail;
+
+	while (tail != head) {
+		u64 start = round_down(r->phys_addrs[tail], PAGE_SIZE);
+		struct damon_report report = {
+			.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+			.producer_id = p->producer_id,
+			.addr_range = {
+				.start = start,
+				.end = start + PAGE_SIZE,
+			},
+		};
+		int rc = damon_submit_report(&report);
+
+		if (rc == 0)
+			atomic64_inc(&p->submit_ok);
+		else if (rc == -EBUSY)
+			atomic64_inc(&p->submit_busy);
+		else
+			atomic64_inc(&p->submit_inval);
+
+		tail = (tail + 1) % DAMON_PERF_PRODUCER_RING_SIZE;
+		drained++;
+		if (!(drained % DAMON_PERF_PRODUCER_DRAIN_BATCH)) {
+			/* Pairs with the producer's acquire load of tail. */
+			smp_store_release(&r->tail, tail);
+			cond_resched();
+		}
+	}
+	/* Pairs with the smp_load_acquire(&r->tail) in the overflow path. */
+	smp_store_release(&r->tail, tail);
+	return drained;
+}
+
+static void damon_perf_producer_drain_work_fn(struct work_struct *work)
+{
+	struct damon_perf_producer *p =
+		container_of(to_delayed_work(work),
+			struct damon_perf_producer, drain_work);
+	int cpu;
+
+	for_each_possible_cpu(cpu)
+		damon_perf_producer_drain_one_cpu(p, cpu);
+
+	if (READ_ONCE(p->armed))
+		schedule_delayed_work(&p->drain_work,
+				msecs_to_jiffies(DAMON_PERF_PRODUCER_DRAIN_INTERVAL_MS));
+}
+
+static void damon_perf_producer_free_rings(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	if (!p->rings)
+		return;
+	for_each_possible_cpu(cpu)
+		kvfree(p->rings[cpu]);
+	kfree(p->rings);
+	p->rings = NULL;
+}
+
+static int damon_perf_producer_alloc_rings(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	p->rings = kcalloc(nr_cpu_ids, sizeof(*p->rings), GFP_KERNEL);
+	if (!p->rings)
+		return -ENOMEM;
+
+	/*
+	 * Events can migrate (single-instance or redirected),
+	 * so allocate a ring for every possible CPU.
+	 */
+	for_each_possible_cpu(cpu) {
+		p->rings[cpu] = kvzalloc_node(sizeof(*p->rings[cpu]),
+					GFP_KERNEL, cpu_to_node(cpu));
+		if (!p->rings[cpu]) {
+			damon_perf_producer_free_rings(p);
+			return -ENOMEM;
+		}
+	}
+	return 0;
+}
+
+static void damon_perf_producer_release_events(struct damon_perf_producer *p)
+{
+	int cpu;
+
+	if (!p->events)
+		goto out_free_gens;
+	for_each_possible_cpu(cpu) {
+		struct perf_event *e = p->events[cpu];
+
+		if (!e)
+			continue;
+		WRITE_ONCE(p->events[cpu], NULL);
+		perf_event_release_kernel(e);
+	}
+	kfree(p->events);
+	p->events = NULL;
+out_free_gens:
+	kfree(p->event_gens);
+	p->event_gens = NULL;
+}
+
+static int
+damon_perf_producer_validate_cfg(const struct damon_perf_producer_cfg *cfg)
+{
+	if (cfg->freq > 1 ||
+		cfg->precise_ip > 3 || cfg->exclude_kernel > 1 ||
+		cfg->exclude_hv > 1 || cfg->single_instance > 1)
+		return -EINVAL;
+	if (cfg->freq) {
+		if (!cfg->sample_freq ||
+		cfg->sample_freq > sysctl_perf_event_sample_rate)
+			return -EINVAL;
+	} else {
+		if (cfg->sample_period < DAMON_PERF_PRODUCER_MIN_SAMPLE_PERIOD ||
+		(cfg->sample_period & (1ULL << 63)))
+			return -EINVAL;
+	}
+	return 0;
+}
+
+static void damon_perf_producer_init_attr(
+		struct perf_event_attr *attr,
+		const struct damon_perf_producer_cfg *cfg)
+{
+	memset(attr, 0, sizeof(*attr));
+	attr->size = sizeof(*attr);
+	attr->type = cfg->type;
+	attr->config = cfg->config;
+	attr->config1 = cfg->config1;
+	attr->config2 = cfg->config2;
+	if (cfg->freq) {
+		attr->freq = 1;
+		attr->sample_freq = cfg->sample_freq;
+	} else {
+		attr->sample_period = cfg->sample_period;
+	}
+	attr->sample_type = PERF_SAMPLE_PHYS_ADDR;
+	attr->precise_ip = cfg->precise_ip;
+	/*
+	 * Ensure wakeup_events >= 1 with watermark = 0 so Intel PEBS does not
+	 * enable PERF_X86_EVENT_LARGE_PEBS and bypass the overflow handler
+	 * via direct perf_event_output().
+	 */
+	attr->watermark = 0;
+	attr->wakeup_events = cfg->wakeup_events ? : 1;
+	attr->exclude_kernel = cfg->exclude_kernel;
+	attr->exclude_hv = cfg->exclude_hv;
+	attr->disabled = 1;
+}
+
+/*
+ * Armed producers, for CPU hotplug handling.  Callbacks run under
+ * the hotplug write lock; perf creation and release can take the
+ * read side through static keys.  Record the desired CPU set in
+ * callbacks and reconcile it in work outside hotplug locks.
+ * Reconciliation holds damon_perf_producers_lock; callbacks never
+ * take it.
+ *
+ * Perf detaches a per-CPU event when its CPU goes offline and
+ * does not reinstall it when the CPU returns, so a non-null slot
+ * is not proof of attachment after an offline/online cycle that
+ * the desired mask coalesces.  The offline callback therefore
+ * also bumps a per-CPU generation; an event records the
+ * generation it was opened in, and reconciliation replaces a
+ * wanted event from an older generation.
+ */
+static LIST_HEAD(damon_perf_producers);
+static DEFINE_MUTEX(damon_perf_producers_lock);
+static DEFINE_MUTEX(damon_perf_producer_cpuhp_lock);
+static bool damon_perf_producer_cpuhp_registered;
+static cpumask_t damon_perf_producer_desired_cpus;
+static cpumask_t damon_perf_producer_reconcile_cpus;
+static DEFINE_SPINLOCK(damon_perf_producer_desired_lock);
+static DEFINE_PER_CPU(unsigned int, damon_perf_producer_cpu_gen);
+
+static void damon_perf_producer_reconcile_work_fn(struct work_struct *work);
+static DECLARE_WORK(damon_perf_producer_reconcile_work,
+		damon_perf_producer_reconcile_work_fn);
+
+static bool damon_perf_producer_cpu_desired(int cpu, unsigned int *gen)
+{
+	bool desired;
+
+	spin_lock(&damon_perf_producer_desired_lock);
+	desired = cpumask_test_cpu(cpu, &damon_perf_producer_desired_cpus);
+	*gen = per_cpu(damon_perf_producer_cpu_gen, cpu);
+	spin_unlock(&damon_perf_producer_desired_lock);
+	return desired;
+}
+
+static unsigned int damon_perf_producer_cpu_generation(int cpu)
+{
+	unsigned int gen;
+
+	spin_lock(&damon_perf_producer_desired_lock);
+	gen = per_cpu(damon_perf_producer_cpu_gen, cpu);
+	spin_unlock(&damon_perf_producer_desired_lock);
+	return gen;
+}
+
+/*
+ * Open one disabled event for @cpu.  Scoped or redirected
+ * events are rejected in per-CPU mode.  A CPU that hotplug no
+ * longer wants is skipped: opening it now could create an
+ * event perf is about to detach, in the current generation.
+ */
+static int damon_perf_producer_open_one(struct damon_perf_producer *p,
+					int cpu)
+{
+	struct perf_event *event;
+	unsigned int gen;
+
+	if (!damon_perf_producer_cpu_desired(cpu, &gen))
+		return -ENODEV;
+	event = perf_event_create_kernel_phys_counter(
+			&p->attr, cpu,
+			damon_perf_producer_perf_overflow, p);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+	if (!p->single_instance &&
+		(READ_ONCE(event->cpu) != cpu ||
+		(event->event_caps & PERF_EV_CAP_READ_SCOPE))) {
+		perf_event_release_kernel(event);
+		return -EOPNOTSUPP;
+	}
+	p->event_gens[cpu] = gen;
+	WRITE_ONCE(p->events[cpu], event);
+	return 0;
+}
+
+static bool damon_perf_producer_skip_err(int err)
+{
+	return err == -ENOENT || err == -ENODEV || err == -EINVAL ||
+		err == -EOPNOTSUPP;
+}
+
+static int damon_perf_producer_open_events(struct damon_perf_producer *p)
+{
+	int cpu, count = 0, err = -ENODEV;
+	bool invalid = false, unsupported = false;
+
+	/*
+	 * Open on CPUs online at scan time.  Hotplug
+	 * reconciliation after list insertion catches CPUs that
+	 * change state meanwhile.
+	 */
+	for_each_possible_cpu(cpu) {
+		if (!cpu_online(cpu))
+			continue;
+		err = damon_perf_producer_open_one(p, cpu);
+		if (err) {
+			if (err == -EINVAL)
+				invalid = true;
+			else if (err == -EOPNOTSUPP)
+				unsupported = true;
+			else if (!damon_perf_producer_skip_err(err))
+				return err;
+			continue;
+		}
+		count++;
+		if (p->single_instance)
+			break;
+	}
+	if (count)
+		return count;
+	if (invalid)
+		return -EINVAL;
+	if (unsupported)
+		return -EOPNOTSUPP;
+	return err;
+}
+
+static void damon_perf_producer_reconcile_one(struct damon_perf_producer *p,
+		const cpumask_t *desired)
+{
+	int cpu;
+
+	if (p->single_instance)
+		return;
+	for_each_possible_cpu(cpu) {
+		struct perf_event *event = READ_ONCE(p->events[cpu]);
+		bool want = cpumask_test_cpu(cpu, desired);
+
+		/*
+		 * A wanted event from before the CPU's last offline
+		 * transition was detached by perf and will not be
+		 * reinstalled; replace it instead of keeping a
+		 * pointer that enable would only mark inactive.
+		 */
+		if (want && event &&
+		    p->event_gens[cpu] !=
+		    damon_perf_producer_cpu_generation(cpu)) {
+			WRITE_ONCE(p->events[cpu], NULL);
+			perf_event_release_kernel(event);
+			event = NULL;
+		}
+		if (want && !event) {
+			const struct cred *old_cred;
+			unsigned int gen;
+			int err;
+
+			/* Reopen under the arming writer's credentials. */
+			old_cred = override_creds(p->cred);
+			err = damon_perf_producer_open_one(p, cpu);
+			revert_creds(old_cred);
+			if (err) {
+				if (!damon_perf_producer_skip_err(err))
+					pr_warn_ratelimited("producer %llu: cpu %d open failed %d\n",
+						(unsigned long long)p->producer_id,
+						cpu, err);
+				continue;
+			}
+			perf_event_enable(p->events[cpu]);
+			/*
+			 * A transition that landed while opening may
+			 * have detached the new event again; run once
+			 * more so the generation check above replaces
+			 * it instead of leaving silent coverage loss.
+			 */
+			if (!damon_perf_producer_cpu_desired(cpu, &gen) ||
+			    gen != p->event_gens[cpu])
+				schedule_work(&damon_perf_producer_reconcile_work);
+		} else if (!want && event) {
+			WRITE_ONCE(p->events[cpu], NULL);
+			perf_event_release_kernel(event);
+		}
+	}
+}
+
+static void damon_perf_producer_reconcile_work_fn(struct work_struct *work)
+{
+	struct damon_perf_producer *p;
+
+	spin_lock(&damon_perf_producer_desired_lock);
+	cpumask_copy(&damon_perf_producer_reconcile_cpus,
+			&damon_perf_producer_desired_cpus);
+	spin_unlock(&damon_perf_producer_desired_lock);
+
+	mutex_lock(&damon_perf_producers_lock);
+	list_for_each_entry(p, &damon_perf_producers, list)
+		damon_perf_producer_reconcile_one(p,
+				&damon_perf_producer_reconcile_cpus);
+	mutex_unlock(&damon_perf_producers_lock);
+}
+
+
+static int damon_perf_producer_cpu_online(unsigned int cpu)
+{
+	spin_lock(&damon_perf_producer_desired_lock);
+	cpumask_set_cpu(cpu, &damon_perf_producer_desired_cpus);
+	spin_unlock(&damon_perf_producer_desired_lock);
+	schedule_work(&damon_perf_producer_reconcile_work);
+	return 0;
+}
+
+static int damon_perf_producer_cpu_offline(unsigned int cpu)
+{
+	spin_lock(&damon_perf_producer_desired_lock);
+	cpumask_clear_cpu(cpu, &damon_perf_producer_desired_cpus);
+	per_cpu(damon_perf_producer_cpu_gen, cpu)++;
+	spin_unlock(&damon_perf_producer_desired_lock);
+	schedule_work(&damon_perf_producer_reconcile_work);
+	return 0;
+}
+
+static int damon_perf_producer_register_cpuhp(void)
+{
+	int err = 0;
+
+	/*
+	 * Registration invokes the online callback for online CPUs,
+	 * recording them in the desired set.
+	 */
+	mutex_lock(&damon_perf_producer_cpuhp_lock);
+	if (!damon_perf_producer_cpuhp_registered) {
+		err = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
+					"mm/damon:perf-producer:online",
+					damon_perf_producer_cpu_online,
+					damon_perf_producer_cpu_offline);
+		if (err > 0)
+			err = 0;
+		if (!err)
+			damon_perf_producer_cpuhp_registered = true;
+	}
+	mutex_unlock(&damon_perf_producer_cpuhp_lock);
+	return err;
+}
+
+int damon_perf_producer_arm(struct damon_perf_producer **prod,
+			const struct damon_perf_producer_cfg *cfg,
+			u64 producer_id)
+{
+	struct damon_perf_producer *p;
+	int cpu, armed, err;
+
+	if (*prod)
+		return -EBUSY;
+
+	err = damon_perf_producer_validate_cfg(cfg);
+	if (err)
+		return err;
+
+	p = kzalloc_obj(*p, GFP_KERNEL);
+	if (!p)
+		return -ENOMEM;
+
+	p->producer_id = producer_id;
+	p->cred = get_current_cred();
+	p->single_instance = !!cfg->single_instance;
+	damon_perf_producer_init_attr(&p->attr, cfg);
+	INIT_DELAYED_WORK(&p->drain_work, damon_perf_producer_drain_work_fn);
+
+	p->events = kcalloc(nr_cpu_ids, sizeof(*p->events), GFP_KERNEL);
+	if (!p->events) {
+		err = -ENOMEM;
+		goto err_free_p;
+	}
+	p->event_gens = kcalloc(nr_cpu_ids, sizeof(*p->event_gens),
+				GFP_KERNEL);
+	if (!p->event_gens) {
+		err = -ENOMEM;
+		goto err_release;
+	}
+
+	err = damon_perf_producer_alloc_rings(p);
+	if (err)
+		goto err_release;
+	err = damon_perf_producer_register_cpuhp();
+	if (err)
+		goto err_release;
+	/*
+	 * Open outside CPU hotplug locks: perf creation can take
+	 * the hotplug read lock through static keys.  Reconciliation
+	 * after list insertion catches CPUs that changed state
+	 * while opening.
+	 */
+	armed = damon_perf_producer_open_events(p);
+	if (armed < 0) {
+		err = armed;
+		goto err_release;
+	}
+	WRITE_ONCE(p->armed, true);
+	for_each_possible_cpu(cpu) {
+		if (p->events[cpu])
+			perf_event_enable(p->events[cpu]);
+	}
+	mutex_lock(&damon_perf_producers_lock);
+	list_add(&p->list, &damon_perf_producers);
+	mutex_unlock(&damon_perf_producers_lock);
+	schedule_work(&damon_perf_producer_reconcile_work);
+	schedule_delayed_work(&p->drain_work,
+			msecs_to_jiffies(DAMON_PERF_PRODUCER_DRAIN_INTERVAL_MS));
+
+	*prod = p;
+	pr_debug("producer %llu armed on %d CPUs (type=%u config=0x%llx)\n",
+		(unsigned long long)producer_id, armed, cfg->type,
+		(unsigned long long)cfg->config);
+	return 0;
+
+err_release:
+	damon_perf_producer_release_events(p);
+	/* Quiesce in-flight overflow handlers before freeing. */
+	synchronize_rcu();
+	damon_perf_producer_free_rings(p);
+err_free_p:
+	put_cred(p->cred);
+	kfree(p);
+	return err;
+}
+
+void damon_perf_producer_disarm(struct damon_perf_producer **prod)
+{
+	struct damon_perf_producer *p = *prod;
+	int cpu;
+
+	if (!p)
+		return;
+	*prod = NULL;
+	WRITE_ONCE(p->armed, false);
+	/*
+	 * List removal under lock excludes reconciliation, which
+	 * holds the lock while creating and releasing events.
+	 * Stats serialize explicit disarm via damon_sysfs_lock;
+	 * release disarm cannot race stats (kobject/kernfs lifetime).
+	 */
+	mutex_lock(&damon_perf_producers_lock);
+	list_del(&p->list);
+	mutex_unlock(&damon_perf_producers_lock);
+	damon_perf_producer_release_events(p);
+	/*
+	 * Release removes events from their contexts, but an
+	 * overflow handler may already be running (software
+	 * events under rcu_read_lock(), hardware in NMI).
+	 * Wait a grace period before draining/freeing rings.
+	 */
+	synchronize_rcu();
+	/* Stop drain work before the final drain and freeing. */
+	disable_delayed_work_sync(&p->drain_work);
+	if (p->rings) {
+		for_each_possible_cpu(cpu)
+			damon_perf_producer_drain_one_cpu(p, cpu);
+		damon_perf_producer_free_rings(p);
+	}
+	put_cred(p->cred);
+	kfree(p);
+}
+
+int damon_perf_producer_get_stats(struct damon_perf_producer *prod,
+		struct damon_perf_producer_stats *stats)
+{
+	int cpu;
+
+	memset(stats, 0, sizeof(*stats));
+	if (!prod)
+		return 0;
+	/*
+	 * Trylock against hotplug reconciliation so damon_sysfs_lock
+	 * holders never block behind it.  Caller keeps @prod alive.
+	 */
+	if (!mutex_trylock(&damon_perf_producers_lock))
+		return -EBUSY;
+	stats->submit_ok = atomic64_read(&prod->submit_ok);
+	stats->submit_busy = atomic64_read(&prod->submit_busy);
+	stats->submit_inval = atomic64_read(&prod->submit_inval);
+	stats->no_addr = atomic64_read(&prod->no_addr);
+	if (prod->events) {
+		for_each_possible_cpu(cpu) {
+			struct perf_event *e = READ_ONCE(prod->events[cpu]);
+
+			/*
+			 * A detached event can be inactive after a
+			 * hotplug cycle or a failed single-instance
+			 * migration; count only attached events.
+			 */
+			if (e && READ_ONCE(e->state) >= PERF_EVENT_STATE_INACTIVE &&
+			    (READ_ONCE(e->attach_state) & PERF_ATTACH_CONTEXT))
+				stats->cpus_armed++;
+		}
+	}
+	if (!prod->rings)
+		goto out_unlock;
+	for_each_possible_cpu(cpu) {
+		struct damon_perf_producer_ring *r = prod->rings[cpu];
+		unsigned int hwm;
+
+		if (!r)
+			continue;
+		hwm = READ_ONCE(r->hwm);
+		stats->ring_dropped += atomic64_read(&r->dropped);
+		if (hwm > stats->ring_hwm_max)
+			stats->ring_hwm_max = hwm;
+	}
+out_unlock:
+	mutex_unlock(&damon_perf_producers_lock);
+	return 0;
+}
+
+#include "tests/perf-producer-kunit.h"
diff --git a/mm/damon/perf_producer.h b/mm/damon/perf_producer.h
new file mode 100644
index 000000000000..6d4c609b137d
--- /dev/null
+++ b/mm/damon/perf_producer.h
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _DAMON_PERF_PRODUCER_H
+#define _DAMON_PERF_PRODUCER_H
+
+#include <linux/atomic.h>
+#include <linux/cache.h>
+#include <linux/cpumask.h>
+#include <linux/cred.h>
+#include <linux/damon.h>
+#include <linux/list.h>
+#include <linux/perf_event.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#define DAMON_PERF_PRODUCER_RING_SIZE		4096
+#define DAMON_PERF_PRODUCER_DRAIN_BATCH		256
+#define DAMON_PERF_PRODUCER_DRAIN_INTERVAL_MS	20
+#define DAMON_PERF_PRODUCER_MIN_SAMPLE_PERIOD	1000ULL
+
+/*
+ * Each CPU publishes entries to its own ring. Nested overflows drop the
+ * new sample while its writer is busy. drain_work consumes published slots.
+ */
+struct damon_perf_producer_ring {
+	u64 phys_addrs[DAMON_PERF_PRODUCER_RING_SIZE];
+	unsigned int head;
+	unsigned int hwm;
+	atomic_t writer;
+	atomic64_t dropped;
+	unsigned int tail ____cacheline_aligned_in_smp;
+};
+
+struct damon_perf_producer {
+	struct list_head list;
+	u64 producer_id;
+	struct perf_event_attr attr;
+	const struct cred *cred;
+	struct perf_event **events;
+	unsigned int *event_gens;
+	struct damon_perf_producer_ring **rings;
+	struct delayed_work drain_work;
+	bool armed;
+	bool single_instance;
+	atomic64_t submit_ok;
+	atomic64_t submit_busy;
+	atomic64_t submit_inval;
+	atomic64_t no_addr;
+};
+
+#endif /* _DAMON_PERF_PRODUCER_H */
diff --git a/mm/damon/tests/.kunitconfig b/mm/damon/tests/.kunitconfig
index 9279f0c82be7..743e61f68775 100644
--- a/mm/damon/tests/.kunitconfig
+++ b/mm/damon/tests/.kunitconfig
@@ -18,5 +18,10 @@ CONFIG_SYSFS=y
 CONFIG_DAMON_SYSFS=y
 CONFIG_DAMON_SYSFS_KUNIT_TEST=y
 
+# for DAMON perf sample producer
+CONFIG_PERF_EVENTS=y
+CONFIG_DAMON_PERF_SOURCE=y
+CONFIG_DAMON_PERF_SOURCE_KUNIT_TEST=y
+
 # enable DAMON_DEBUG_SANITY to catch any bug
 CONFIG_DAMON_DEBUG_SANITY=y
diff --git a/mm/damon/tests/perf-producer-kunit.h b/mm/damon/tests/perf-producer-kunit.h
new file mode 100644
index 000000000000..17383c1b2724
--- /dev/null
+++ b/mm/damon/tests/perf-producer-kunit.h
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * DAMON Perf Sample Producer Unit Tests
+ */
+
+#ifdef CONFIG_DAMON_PERF_SOURCE_KUNIT_TEST
+
+#ifndef _DAMON_PERF_PRODUCER_TEST_H
+#define _DAMON_PERF_PRODUCER_TEST_H
+
+#include <kunit/test.h>
+
+static void damon_perf_producer_test_validate_cfg(struct kunit *test)
+{
+	struct damon_perf_producer_cfg cfg = {
+		.sample_period = DAMON_PERF_PRODUCER_MIN_SAMPLE_PERIOD,
+	};
+
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg), 0);
+
+	/* Period rails: minimum and the reserved top bit. */
+	cfg.sample_period = DAMON_PERF_PRODUCER_MIN_SAMPLE_PERIOD - 1;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.sample_period = (1ULL << 63) | 1000;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.sample_period = (1ULL << 63) - 1;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg), 0);
+
+	/* Boolean and precise_ip rails. */
+	cfg.freq = 2;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.freq = 0;
+	cfg.precise_ip = 4;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.precise_ip = 3;
+	cfg.exclude_kernel = 2;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.exclude_kernel = 1;
+	cfg.exclude_hv = 2;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.exclude_hv = 1;
+	cfg.single_instance = 2;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.single_instance = 1;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg), 0);
+
+	/* Frequency mode ignores the period, bounds the frequency. */
+	cfg.freq = 1;
+	cfg.sample_period = 0;
+	cfg.sample_freq = 0;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+	cfg.sample_freq = sysctl_perf_event_sample_rate;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg), 0);
+	cfg.sample_freq = sysctl_perf_event_sample_rate + 1;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_validate_cfg(&cfg),
+			-EINVAL);
+}
+
+static void damon_perf_producer_test_init_attr(struct kunit *test)
+{
+	struct damon_perf_producer_cfg cfg = {
+		.type = PERF_TYPE_SOFTWARE,
+		.config = PERF_COUNT_SW_PAGE_FAULTS_MIN,
+		.sample_period = 1009,
+		.precise_ip = 2,
+		.exclude_kernel = 1,
+	};
+	struct perf_event_attr attr;
+
+	damon_perf_producer_init_attr(&attr, &cfg);
+	KUNIT_EXPECT_EQ(test, attr.size, (u32)sizeof(attr));
+	KUNIT_EXPECT_EQ(test, attr.type, (u32)PERF_TYPE_SOFTWARE);
+	KUNIT_EXPECT_EQ(test, attr.sample_period, 1009ULL);
+	KUNIT_EXPECT_EQ(test, attr.sample_type,
+			(u64)PERF_SAMPLE_PHYS_ADDR);
+	KUNIT_EXPECT_EQ(test, (unsigned int)attr.precise_ip, 2U);
+	KUNIT_EXPECT_EQ(test, (unsigned int)attr.exclude_kernel, 1U);
+	KUNIT_EXPECT_EQ(test, (unsigned int)attr.disabled, 1U);
+	KUNIT_EXPECT_EQ(test, (unsigned int)attr.watermark, 0U);
+	/* Zero wakeup_events arms as one sample per wakeup. */
+	KUNIT_EXPECT_EQ(test, attr.wakeup_events, 1U);
+
+	cfg.freq = 1;
+	cfg.sample_freq = 100;
+	cfg.wakeup_events = 7;
+	damon_perf_producer_init_attr(&attr, &cfg);
+	KUNIT_EXPECT_EQ(test, (unsigned int)attr.freq, 1U);
+	KUNIT_EXPECT_EQ(test, attr.sample_freq, 100ULL);
+	KUNIT_EXPECT_EQ(test, attr.wakeup_events, 7U);
+}
+
+static void damon_perf_producer_test_helpers(struct kunit *test)
+{
+	struct perf_sample_data data = {};
+
+	/* Only the per-CPU skip errors are skipped. */
+	KUNIT_EXPECT_TRUE(test, damon_perf_producer_skip_err(-ENOENT));
+	KUNIT_EXPECT_TRUE(test, damon_perf_producer_skip_err(-ENODEV));
+	KUNIT_EXPECT_TRUE(test, damon_perf_producer_skip_err(-EINVAL));
+	KUNIT_EXPECT_TRUE(test,
+			damon_perf_producer_skip_err(-EOPNOTSUPP));
+	KUNIT_EXPECT_FALSE(test, damon_perf_producer_skip_err(-EPERM));
+	KUNIT_EXPECT_FALSE(test, damon_perf_producer_skip_err(-EACCES));
+	KUNIT_EXPECT_FALSE(test, damon_perf_producer_skip_err(-ENOMEM));
+	KUNIT_EXPECT_FALSE(test, damon_perf_producer_skip_err(-EBUSY));
+
+	/* Samples need a usable physical address. */
+	data.phys_addr = PAGE_SIZE;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_sample_addr(&data),
+			0ULL);
+	data.sample_flags = PERF_SAMPLE_PHYS_ADDR;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_sample_addr(&data),
+			(u64)PAGE_SIZE);
+	data.phys_addr = 0;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_sample_addr(&data),
+			0ULL);
+	data.phys_addr = U64_MAX - PAGE_SIZE + 1;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_sample_addr(&data),
+			0ULL);
+	data.phys_addr = U64_MAX - PAGE_SIZE;
+	KUNIT_EXPECT_EQ(test, damon_perf_producer_sample_addr(&data),
+			U64_MAX - PAGE_SIZE);
+}
+
+static struct kunit_case damon_perf_producer_test_cases[] = {
+	KUNIT_CASE(damon_perf_producer_test_validate_cfg),
+	KUNIT_CASE(damon_perf_producer_test_init_attr),
+	KUNIT_CASE(damon_perf_producer_test_helpers),
+	{},
+};
+
+static struct kunit_suite damon_perf_producer_test_suite = {
+	.name = "damon-perf-producer",
+	.test_cases = damon_perf_producer_test_cases,
+};
+
+kunit_test_suite(damon_perf_producer_test_suite);
+
+#endif /* _DAMON_PERF_PRODUCER_TEST_H */
+
+#endif /* CONFIG_DAMON_PERF_SOURCE_KUNIT_TEST */

