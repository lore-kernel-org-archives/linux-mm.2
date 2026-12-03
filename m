Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E5CB606A33F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uLdzDjgm
Received: by kanga.kvack.org (Postfix)
	id 60E8A6B05C2; Thu,  3 Dec 2026 11:44:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E5E46B05C3; Thu,  3 Dec 2026 11:44:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D4E86B05C4; Thu,  3 Dec 2026 11:44:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 256456B05C2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:35 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9F0DF12063E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:34 +0000 (UTC)
X-FDA: 85503245268.02.7B208F0
Received: from mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	by imf13.hostedemail.com (Postfix) with ESMTP id A479620010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:32 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uLdzDjgm;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.84 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316272;
	b=kx4fZgvavxaajdjAoo7UIGsYKeamITcoeOatbzYMS1vt3Wr7tZsGZGf22gp7TI5j3nnIvC
	8ecyaiAjLgbC+BQyOsr0KRGknMYOihfQFU+caVLYAk9o5Y5u+f6tGnErhoDvr2/8FneHi4
	XQNLtNY/h3rjBregdr29lAIOGNPDFBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316272;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YlF1R+6AcP62NkgLhHlRUUaZz7QgKbeGcWuS0hppSFw=;
	b=Hg18VnNvW8ueI1xutH6wLxXL1sB77w+wOXIJBbcRvOcAbhRWweSgHb1anlt7HGxgO+7qaF
	4PAYcgcUPwCkeIGzjRpTvlPUkQ8BvJQ1TmaaudP8NCIGWw2qSoN0xowFheSgKqcfExUZF2
	BchMwduEAUkeqZrREykoxjLSCRMyI2k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uLdzDjgm;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.84 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GCzih+enEge11+3VjbiboCz37M6ja8C6GeqiBks3UHU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316271; v=1; x=1796921071;
 b=uLdzDjgmH92YW93z0ik+cKDpMgcTUVw1uh+6gA6ikdrBSZ8HCLH71Zx0xQUJDOI/xUA86NRc
 6vVOgx56W5C4bdqCK4nnwqRi4DVdJqiwq/M1KhLQz6qHQQWYoMvpTi1b4+i8pd138tJJNDkj0NM
 9k4o9RVh9B1M16EpX5s2Af9U=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id ddb5a550acac240d;
	Thu, 03 Dec 2026 16:44:31 +0000
X-Mizu-Trace-ID: ddb5a550acac240d
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	corbet@lwn.net,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v8 09/14] mm, swap: let the command line set the xswap device size
Date: Fri,  4 Dec 2026 00:43:31 +0800
Message-ID: <20261203164336.864691-10-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: om86hrfkhwchs36pen7z34eo6ohc83ko
X-Rspam-User:
X-Rspamd-Queue-Id: A479620010
X-HE-Tag: 1796316272-497664
X-HE-Meta: U2FsdGVkX1/BRg/B8lgveGgwu2LmSwR+ZCEkTy0hSwuz5Cya4vIV1xRIVJpqP7akBCEh1DlDDw2PH/uhmy3QUr0NE2aGtE5HZK2tRnj94CKSrOvrDFfeHlDBgbFr1kkAjDGbAKZO1qQ9YAJ9GuB0drzmyXuaCsAG3f2N0kLJEJzVRcMHmkKTEAbQ/GHdhi7EAzIGD+46f816PNaz4aHMQuI7ZR/iNyJN0DVke3IyJ8lEopM59vEfQWNUPcMQEH6T8qvb93kAAJPpHuSRvvKb7Az1XbYtwGESVJP8Ds3SDjz7052MvSZxjNWjfmzRF+XUn13Mx/uPlSSC4tQYw2Ll1f8v2V6un+BQAJiZMV5zKuFWv5Fm6j/uYpmi1kqKxixM3eiH4xpGG1NMdY/yu4tbiMiacmzPtURS1pC+IJRsVaicnYJ1AmNZ9UIS3lLZjexhWu6/qzG+5OcZk2TUM4b7B96qjC4p8yZpzUt+FmI0Qx52h48eTRhfgJMl9OmtLfd0DdNZ5+SI6r2GgEHtJ8pApslwjfQO2tom/q+hjbq6H77gFmD+9xA7hePeuYLOLZxgXwjifE1Oc0wI9rnIYa1Vu5gJYXN0dXtyXM/rXlquk+lY8reCDJl1WfYdbOEG2Z5fiez2n4jPDZyRxFFv/j2DZei3xxfTmezCeH7XljT012eHPAyiElfj9N/Bui2rQxSfALOZvWglZfP7em3S7l1Y6/DN3LEx3mgQ2NkGGhrHi28kXd2f0dGwh3azhTwwsB1oO2/l2eeL+o+r+xQTZxv3OpAxNluZMsj4HEme2ShqUXy+z0IlfEUrUkPt5C11RrjHX6q2Uxtayod6uOoTtN03eprSvcsWh/j1DdBjaOHHgpV9vZVzfXIXvStSVIWPGz5SIXhqBOgj7jYjfUgbv/3k7tFQeRgQZVopTmkb5Z1fhUBO6rMLbovi+vFPNpqDUwv/ZkrK+vwyvBVQOt84Yox
 0yL+btep
 cvUBAnJ6sN14apMF9Y1N+pkDVbXq4GNsKMEdRZ7P0aJzYVFNSQQ4zg6hXaA3ad1j88rvE5fdzUGGzBTvDPa4xwZxXpxbulFfpm9cB/qXfTepNgePptt8XPjsOJaTA/Rxi61xvW/wLf61a+3dJPIawuMkZ2xvT5gTDte5BOj1GtVjPP9PPRvjVKWkrGK+xyvPCbUPOpc2hJHC3eyWOM0B79AJjv/b4zvGylybRLMHUitHxwqy5dijSHQdbgspG4p1+9Qzyc5d6SDjwGSlQmk/qymR387XDpT3LZKpVXrvIjde4Qew+buWVj/Vxux6UJ0aV84PWfJbG6ifPvfbtdSk+2r6FA3PtTffZJQwTVkYbTTrm2ebZTVsUWqtcupOquC0EttzrQVQqgKFtlj3lPJ9oFSmrscEL6+jXTuVselya3MlSzClQiqLlenH+hgIdbEtXS/smYqsIcJ9xL6dP1uU8MDwc9oxO59TK32ogAPacisKdnHdnFaIsQXxaAaosD/kNBGJxoq65okM2wLI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

By default, a new xswap device is 200% of RAM, which is twice RAM.
Add xswap.max= to set the size of devices created after it:

  xswap.max=300%      three times RAM
  xswap.max=8G        eight GiB
  xswap.max=max       the largest size the device can address

The default is fine for most users. But a machine with a lot of RAM
and a small working set can get a SwapTotal much larger than it needs.

The size is resolved at device creation, not at parameter parsing,
because a percentage depends on RAM, which is not known yet when the
parameters are parsed.

An explicit size that is too large or overflows is refused; the default
is clamped instead. A size below one cluster is also refused.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   7 +
 mm/swapfile.c                                 | 135 ++++++++++++++++--
 2 files changed, 130 insertions(+), 12 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..2b0fc585e0c7 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8734,3 +8734,10 @@ Kernel parameters
 				memory, and other data can't be written using
 				xmon commands.
 			off	xmon is disabled.
+
+	xswap.max=	[KNL,SWAP]
+			Maximum size of a new xswap device. The value is a
+			size in bytes with an optional KMGTPE suffix, a
+			percentage of RAM, or "max" for the largest size
+			the device can address.
+			Format: <size>[KMGTPE] | <percent>% | max
diff --git a/mm/swapfile.c b/mm/swapfile.c
index ba899e349e99..6ce5dbb3b103 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -14,6 +14,7 @@
 #include <linux/mman.h>
 #include <linux/slab.h>
 #include <linux/kernel_stat.h>
+#include <linux/overflow.h>
 #include <linux/swap.h>
 #include <linux/vmalloc.h>
 #include <linux/pagemap.h>
@@ -74,6 +75,102 @@ static int xswap_destroy_by_name(const char *name);
 
 /* Serializes create and destroy: at most one xswap device exists. */
 static DEFINE_MUTEX(xswap_ctl_lock);
+
+/*
+ * Size of a new device: xswap.max= if given, otherwise the built-in
+ * default.  A percentage unless bytes is set; "max" asks for the largest
+ * size the device can address.
+ */
+static unsigned int xswap_size_pct = 200;
+static unsigned long xswap_size_bytes;
+static bool xswap_size_max;
+static bool xswap_size_set;	/* xswap.max= was given */
+
+/*
+ * Parse "200%", "2T" or "max".  @str is not modified.
+ */
+static int __init xswap_parse_size(const char *str, const char *what)
+{
+	const char *pct;
+	char buf[16];
+	unsigned int pct_val;
+	unsigned long bytes;
+	char *end;
+
+	pct = strchr(str, '%');
+	if (!strcmp(str, "max")) {
+		xswap_size_max = true;
+		xswap_size_pct = 0;
+		xswap_size_bytes = 0;
+	} else if (pct) {
+		size_t len = pct - str;
+
+		if (pct[1] || !len || len >= sizeof(buf))
+			goto bad;
+		memcpy(buf, str, len);
+		buf[len] = '\0';
+		if (kstrtouint(buf, 0, &pct_val) || !pct_val)
+			goto bad;
+		xswap_size_pct = pct_val;
+		xswap_size_bytes = 0;
+		xswap_size_max = false;
+	} else {
+		bytes = memparse(str, &end);
+		if (*end || bytes < PAGE_SIZE)
+			goto bad;
+		xswap_size_bytes = bytes;
+		xswap_size_pct = 0;
+		xswap_size_max = false;
+	}
+
+	xswap_size_set = true;
+	return 0;
+bad:
+	pr_err("xswap: bad %s=%s\n", what, str);
+	return -EINVAL;
+}
+
+static int __init xswap_max_setup(char *str)
+{
+	xswap_parse_size(str, "xswap.max");
+	return 1;
+}
+__setup("xswap.max=", xswap_max_setup);
+
+/*
+ * The most a device can address, whatever xswap.max= asked for.  An xswap
+ * slot is still a swap entry, so the swap offset limit applies even though
+ * the data never goes through a physical address.
+ */
+static unsigned long xswap_size_limit(void)
+{
+	unsigned long limit = swapfile_maximum_size;
+
+	/* A cluster index is an unsigned int. */
+	if (limit / SWAPFILE_CLUSTER > UINT_MAX)
+		limit = (unsigned long)UINT_MAX * SWAPFILE_CLUSTER;
+
+	return limit;
+}
+
+static unsigned long xswap_size_pages(void)
+{
+	unsigned long long pages;
+
+	if (xswap_size_max)
+		return xswap_size_limit();
+
+	if (xswap_size_bytes)
+		return xswap_size_bytes >> PAGE_SHIFT;
+
+	/* Let xswap_create() refuse a size that does not fit in the type. */
+	if (check_mul_overflow((unsigned long long)totalram_pages(),
+			       (unsigned long long)xswap_size_pct, &pages))
+		return ULONG_MAX;
+
+	return div_u64(pages, 100);
+}
+
 #else /* !CONFIG_XSWAP */
 static inline int xswap_create_by_name(const char *name, int swap_flags)
 {
@@ -4079,13 +4176,15 @@ static int setup_swap_clusters_info(struct swap_info_struct *si,
 
 #ifdef CONFIG_XSWAP
 /*
- * Create the file-less xswap device, sized at twice RAM.  Called from
- * swapon(2) with SWAP_FLAG_XSWAP; there is at most one device per system.
+ * Create the file-less xswap device, sized by xswap.max= or the built-in
+ * default.  Called from swapon(2) with SWAP_FLAG_XSWAP; there is at most
+ * one device per system.
  */
 static int xswap_create(int prio)
 {
 	struct swap_info_struct *si;
-	unsigned long ram, maxpages;
+	unsigned long maxpages;
+	unsigned long limit;
 	unsigned int type;
 	int error;
 
@@ -4093,6 +4192,26 @@ static int xswap_create(int prio)
 	if (!zswap_is_enabled())
 		return -EOPNOTSUPP;
 
+	/*
+	 * Refuse an explicitly requested size the device cannot address;
+	 * clamp the default size, which nobody asked for.
+	 */
+	limit = xswap_size_limit();
+	maxpages = xswap_size_pages();
+	if (xswap_size_set && maxpages > limit) {
+		pr_err("xswap: xswap.max is larger than the device can address\n");
+		return -EINVAL;
+	}
+	maxpages = min(maxpages, limit);
+	/*
+	 * Below one cluster, si->max is not cluster-aligned and a slot in
+	 * the only cluster would be past the end of the device.
+	 */
+	if (maxpages < SWAPFILE_CLUSTER) {
+		pr_err("xswap: the configured size is smaller than one cluster\n");
+		return -EINVAL;
+	}
+
 	mutex_lock(&xswap_ctl_lock);
 
 	spin_lock(&swap_lock);
@@ -4116,16 +4235,8 @@ static int xswap_create(int prio)
 	INIT_WORK(&si->discard_work, swap_discard_work);
 	INIT_WORK(&si->reclaim_work, swap_reclaim_work);
 
-	ram = totalram_pages();
-	maxpages = min_t(unsigned long, ram * 2, swapfile_maximum_size);
-	/* A cluster index is an unsigned int, so cap the cluster count. */
-	if (maxpages / SWAPFILE_CLUSTER > UINT_MAX)
-		maxpages = (unsigned long)UINT_MAX * SWAPFILE_CLUSTER;
 	/* Cluster-aligned, so no cluster holds a slot past si->max. */
-	if (maxpages > SWAPFILE_CLUSTER)
-		maxpages = rounddown(maxpages, SWAPFILE_CLUSTER);
-	if (maxpages < 2)
-		maxpages = 2;
+	maxpages = rounddown(maxpages, SWAPFILE_CLUSTER);
 
 	si->bdev = NULL;
 	si->swap_file = NULL;
-- 
2.54.0


