Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC926606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nq8HaK/r
Received: by kanga.kvack.org (Postfix)
	id 481F96B0642; Thu, 17 Dec 2026 16:00:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40B9C6B0643; Thu, 17 Dec 2026 16:00:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FA1D6B0645; Thu, 17 Dec 2026 16:00:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D299B6B0642
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:00:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 52EF640467
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:20 +0000 (UTC)
X-FDA: 85554693000.07.8E40739
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf09.hostedemail.com (Postfix) with ESMTP id 79204140020
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Nq8HaK/r";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541218;
	b=CRYNqvl4YnB4OVmGuSofA/PLs6bS9a+Isg0pz5MZJe+GjPhmhHqPgj158a7hiDLQUaO2p4
	thq62n1sT/8Gas279iD3AGIbKQaJBNuzqNGDvkkOv/VaKC3N8LD9fM36S2co8KJaM8JUJA
	O7kBn9W4sdbUWB75EpZti98KsueTpHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
	b=FESKO+25PfP3gLLjrIwKkHuCgIOspdQd8vgrZ+y4RNE+jwRXZY0h3zFINfjVNHhIGmxFQw
	g4rv62r+AnCah04H8+XaM9ngodBZW6WIoFirzMQeYdzKA8/auPezIPkQKBIYxbNQx8SJ+b
	xTn3qPby0k0aWDWObdfEkjgeAk8ybf0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Nq8HaK/r";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-680a99b55a4so491701d50.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541217; x=1798146017; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
        b=Nq8HaK/rPG7F+2a9VQDhwA4U09uUkpD0KeO7mQ5zZsw6uBv+Ach0+v3g8lAbpnKVaC
         vJAs+llNvcwp5q8GNLjiuUgbLUQQMqz/xmzD0ie0UzG5rlxVwqCsHV5TyJuGDfT0I+zL
         hGHQ3O0/jtF8TZQSzKhDwrQWQZ2FWxzRBtXDXO1ke2rgh2yIVygmvhWg2lNHNr1blBw/
         C2nVtVXH06GqGkZQDIWIPvbem24Ug/jjVbB+3t3kR30QgVwMv8JtAympJyMbk0pC8105
         PhRLPYRP3OmHb+otA/l1k8MkhNKE5MBfvS2eyA8JlmxvIaCFKuo1D9SJTTO49ksOg8kr
         zm6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541217; x=1798146017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
        b=EErtcI5PNmIGJBfVrUhpuIEFCePIFvltIkD7f10ky1uVJAbq4CBnIP7IzISsHnO3df
         Fas2njPJ7rDplNIaQaoTb5XHg3brCy/os4sBYm36YkQfU5WWFkBLOSCVTKFmtmyP/bMB
         TPi0iLTvruOuRkX7+D5czYWC76n3TSvb3hJ5P0PPmVXaASV/ZWbsyGMjIVh17+WYm109
         VMKy4uqECV2rfZWMFxs6gw07AIA1DdazbouUQyRTyqX+ElXYIJC2w9W4xLMAjKNSY+dt
         dHrnlaYADGMJvYNxKzs8bivq4+Xa6LC7M8VXNG8FDRJESYRXaG6PZ7F4MDEm+eHXoEcr
         uBTw==
X-Forwarded-Encrypted: i=1; AL+hErGqTMFdSCnAjBCq8IBK6plF/fF9T1ghSWSdSqz/xm1zGq5JYH8wECDalwvmof8kPifzZVG3WAzYJw==@kvack.org
X-Gm-Message-State: AB4q+uHVhLyRXr4TAUfGtjrDeMqbbMQ4gFZ0Pe9LipQk5YcmJuuaOBf0
	Pxqs7uxPmKB48i8Ktrg6rV4OZ+/vQhphpT77UkWQGqJNrqtTsKRu904=
X-Gm-Gg: AZFdTZcyGIEq+XpcXwpKwU8BAIciOi4VBg29P0W/fNX4xmn+BiiAzlE2l14J4w/Dgmc
	fO0IVvIaOXAF3RRqYJpzC4wpDnn7j+aNoMuaqgb4d49QAMGf0JjrGBHM02u5mRifnFV0NdhNbgC
	h26ECKN4Qa4nU0AySxRCRevvfhWnq2uE2wx3vJMZ2yY4f63V+jcmfkkfe3ACmcFaPlmR8G5qc2X
	Qe6v0uQHOjwAsb17eZJrk6ec4KFHuZmlFr3O5zIcZBZF7wm/XjQmx3gBekMzGZh5KrvnJp2jpYv
	MXWYg0qzwgtcfGi7NP1kP0Fl/YPpnjqpu7w9LFr6D0b2U+hYx1VteMMV/Tbgv+9jkcOvPyIwICp
	iEYbuDe//rFcGcZS9pzykRKqiv3HOagmgDh4TksAo4+uigqPNbnwPUsygWFYye1oikUFaaIMu2P
	9aY/hCTXKiLCWkuZyEdkCYMjK1+ClcuKqjlDJCoicfHCHxDiiAmsIH2MRdG4FZdOEJWoslMpE5v
	I+TtFAkZvURYAlndsGxiF1z2dgPTRUqt/mG9g54OhKg33jDVfSoJX+2ky/N4Sibdh+u5Tz9zZi/
	BKwVqmcXdcUI5hc7zkMXsq7GGTdCkwqSZE/ga6EE+s12zSYPDBeYwMmEk4+mdqSkJ18h2jfbWWk
	h/XyYjpuOKXWpAn1tXaYNyp1vZTwY5dyZLsAZq3Q=
X-Received: by 2002:a05:690e:134b:b0:680:a869:9b0a with SMTP id 956f58d0204a3-680bd5bd6e6mr1282261d50.94.1797541217316;
        Thu, 17 Dec 2026 13:00:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:16 -0800 (PST)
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
Subject: [RFC PATCH v5 5/6] mm/damon/sysfs: expose perf_event config and stats under producers
Date: Thu, 17 Dec 2026 13:00:01 -0800
Message-ID: <20261217210002.42911-6-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a85oh1ojy8rxuhsxxtu1pm68ii6gsm96
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 79204140020
X-HE-Tag: 1797541218-855104
X-HE-Meta: U2FsdGVkX18zLxb3RUOGnLM9e7HYvwqN4Tm5Lbo+lAh7+he/YoSXDZ7M7URVdaSv/bgGlScVhyD/XYd8Dav4qr0uvCYtsWUXHi6wyklu+QB68mpr6N9W7KLv8LmD/5JO1kfMedXQHu+vHTKpRPkTFqAF30QqJVqBXvSqtooML6qxZYvANFSCB87Q6Yo6cLXXIZn4FmZcV7bl6CZ9Qm/yzsoQJ8JhsUgbw8CVI6p5uIjPjuZcgCu5HWv5Wyi/vB/U+yTzJoX4L7oyTjcUG+tKJSSIRaMaCUjLETQAN7kjFUh30+LtU23RBWaSScfP2xqAZ62oljU26FTTugCDwMj13XXIdAURSak0p6i31TJqPHMfWmQbkwBBkNv+RXFCn8rDvRC6gaC0/MkPBDND4b4ZajWXnw2l+6SeoOhi1UV0wNHwPL4q2VBi3gyJllnIfAt9lbaGs2uAFn9sJqtPK7JWzBUJFCC5pFFxy+/NVyZB6qim7OD/zLRKADqHIKlga87yiXW0vwlr3JUAk3t7fyHPCXInLHuAf62j/yA+gn7jXZgMhOEJ5d+gbRy9d+G63vJ/xwiSyb3VI7VyHk7fuqhelUqVdoJgbxVAPYLBDTaDDAX82YXGLzT2LQMUA8tEOoi8BfyLuw/j7PrBHUU5CyYQ5TQkMagvdvdL9nfQpP9c+56wzstPBp8X5LNPZD9gKxlZFfHdKlMofyoyCJWmmYd8nBNaQOA/c0MRvPv/gNQVdnqb2h2jfAXvtfaoT8DBb6CdzHSFY0EslzgkavRjbbKHw5D9QNMWoqxyAjuH+D3ZHRGnOXb6e+w5vS7hB/NrD3RHHlGURBFUqUqjMIHiGMxUrqISpD4tt+pRWbeWL1fUgPPYDuJc19SiiqXBuFC8vGq5o9maZNmPBlcWZWf89MdjZ2xgzRqeeP/68KP7JveGQq1U4RMnAL6AFAL1vAmIQ22VEB8+PQ4zufLI3KSU1uf
 GwR59jvR
 8J1uWx02jnIsFPxJYMJ5icBcoXbtooK7rMsUrzucVOg6aK5lzG/TCtyZsx3aAGyJNFjmojqiRtMA7DZD8OF6cWOkSkNvYFcyEd2OW9e1k4cVJ6FxzlJUi3wJkNit3+8uVZcTsLiWhrYKMUgxv/kkT89ZmQZbfxrj81I3Wsm6fPWX1B5m/24C4wYB6BLWm01XVDmyKLNrz3KiC2Rp8+NSnaVDs16wPMK0WBXb6xtWVfc9KmF2DSoT5j+oyY54+VpxH+gVTTihRdYqpUV6NXTXM8YBBTddy8iZsST6hS4bMU3xOFdTBukLNZKFn9KF0QGcTSjovdkuLwgHCAC9nRBFznejwiRQThRcBBdjnQX1OoHufkLqmFsC/x8Rh5prVJoproUuBCasl/7gdTUZfZKI8DckurVFPzactCAb3o9ozNs7Bb0jdv1rFhG2JYE4xT2gbryhsp0N+cj1RN2rjaV7ZkztFlb4FiogdQ8cUh5zkhcOHTrOXF36+zIhVVxw0muKfzbSk9s7ipYhqQYflw+d4U5RKjW4x7ZP5sG3s3cYJ1+RP8EgKo5ThJAui2ujesRB9P8pb6jw3yl34Lve4SCARWWhfjPBUTUJmtSGpn9VgPqlgo5aguy5bQcdJpgsurvJi5XbXAEAEGF9SynB9HyrfDpD2L/onJ5WreV2Z8I+eRpaa8T+Je3bQO5k7LxNkljcoAfpttbDCF6kbc+BYSZvS9oquk0TCojpEzy3KXXQsI+JawnUOtyrP/kwmDSaeK1l9T3o/6VEa/Z3F63HustTXXp1D4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To configure hardware-sampled perf producers through DAMON's existing
reports/producers/<P>/ hierarchy, userspace needs sysfs files for
staging perf_event_attr fields and inspecting runtime producer stats.

Add a perf_event/ subdirectory under each producer directory with
attributes mirroring struct damon_perf_producer_cfg and a read-only
stats file (serialized under damon_sysfs_lock, rejecting edits with
-EBUSY while the producer is enabled).  Manage subdirectory setup and
teardown with producer creation and removal, and document the
attributes in sysfs-kernel-mm-damon.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |  24 ++
 mm/damon/sysfs.c                              | 254 +++++++++++++++++-
 2 files changed, 277 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 5ac010e5d935..41a335537852 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -747,6 +747,30 @@ Description:	A file for requesting actions including enablement and
 		disablement of the producer.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Perf event attributes staged for an 'hw_sample' report
+		producer.  Writable only while the producer is off (-EBUSY
+		otherwise).  Fields mirror struct perf_event_attr, plus
+		'single_instance' (1 to open one counter for a system-wide
+		PMU, 0 for per-online-CPU counters).  Leaving wakeup_events
+		at 0 arms with wakeup_events=1 and watermark=0 so Intel
+		PEBS delivers samples through the overflow handler.
+		Per-CPU mode covers CPUs online at arm time; newly onlined
+		CPUs require disarm and re-arm, while offlined CPUs drop out
+		of cpus_armed.  single_instance mode allocates per-possible-CPU
+		rings so PMU migration across CPUs does not drop samples.
+		Arming requires CONFIG_DAMON_PERF_SOURCE.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/stats
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only summary of hardware sample producer submission,
+		missing-address (no_addr), unmapped-CPU (no_ring), ring
+		drop, high-water-mark, and live armed-CPU (cpus_armed)
+		counters.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index a870c5e8fd6c..1c6f5981c086 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3151,7 +3151,15 @@ static const struct kobj_type damon_sysfs_kdamonds_ktype = {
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
@@ -3159,10 +3167,217 @@ struct damon_sysfs_producer {
 	bool enabled;
 	u64 producer_id;
 	struct damon_addr_range addr_range;
+	struct damon_perf_producer *perf;
+	struct damon_sysfs_perf_event *perf_event;
 };
 
 static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
 
+struct damon_sysfs_perf_event_attr {
+	struct kobj_attribute attr;
+	size_t offset;
+	bool is_u64;
+};
+
+static ssize_t perf_event_attr_show(struct kobject *kobj,
+				    struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pattr->is_u64)
+		len = sysfs_emit(buf, "%llu\n", *(u64 *)field);
+	else
+		len = sysfs_emit(buf, "%u\n", *(u32 *)field);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t perf_event_attr_store(struct kobject *kobj,
+				     struct kobj_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	int err;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pe->producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
+	if (pattr->is_u64)
+		err = kstrtou64(buf, 0, field);
+	else
+		err = kstrtou32(buf, 0, field);
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
+}
+
+static ssize_t stats_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_perf_producer_stats stats;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	damon_perf_producer_get_stats(pe->producer->perf, &stats);
+	mutex_unlock(&damon_sysfs_lock);
+
+	return sysfs_emit(buf,
+			  "submit_ok=%ld submit_busy=%ld submit_inval=%ld no_addr=%ld no_ring=%ld\n"
+			  "ring_dropped=%lu ring_hwm_max=%lu cpus_armed=%d\n",
+			  stats.submit_ok, stats.submit_busy,
+			  stats.submit_inval, stats.no_addr, stats.no_ring,
+			  stats.ring_dropped, stats.ring_hwm_max,
+			  stats.cpus_armed);
+}
+
+static struct damon_sysfs_perf_event_attr damon_sysfs_perf_event_attrs[] = {
+	{
+		.attr = __ATTR(type, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, type),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(config, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config1, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config1),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config2, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config2),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_period, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   sample_period),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(freq, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, freq),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(sample_freq, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, sample_freq),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_phys_addr, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   sample_phys_addr),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(precise_ip, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, precise_ip),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(wakeup_events, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   wakeup_events),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_kernel, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   exclude_kernel),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_hv, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, exclude_hv),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(single_instance, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   single_instance),
+		.is_u64 = false,
+	},
+};
+
+static struct kobj_attribute damon_sysfs_perf_event_stats_attr =
+		__ATTR_RO_MODE(stats, 0400);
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
+	&damon_sysfs_perf_event_attrs[12].attr.attr,
+	&damon_sysfs_perf_event_stats_attr.attr,
+	NULL,
+};
+ATTRIBUTE_GROUPS(damon_sysfs_perf_event_group);
+
+static void damon_sysfs_perf_event_release(struct kobject *kobj)
+{
+	kfree(container_of(kobj, struct damon_sysfs_perf_event, kobj));
+}
+
+static const struct kobj_type damon_sysfs_perf_event_ktype = {
+	.release = damon_sysfs_perf_event_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+	.default_groups = damon_sysfs_perf_event_group_groups,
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
@@ -3175,6 +3390,34 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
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
+				   &producer->kobj, "perf_event");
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
@@ -3354,6 +3597,7 @@ static void damon_sysfs_producers_rm_dirs(
 	int i;
 
 	for (i = 0; i < producers->nr; i++) {
+		damon_sysfs_producer_rm_dirs(producers_arr[i]);
 		kobject_del(&producers_arr[i]->kobj);
 		kobject_put(&producers_arr[i]->kobj);
 	}
@@ -3394,6 +3638,14 @@ static int damon_sysfs_producers_add_dirs(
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
-- 
2.54.0 (Apple Git-157)


