Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBDB5606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g3eXw3d+
Received: by kanga.kvack.org (Postfix)
	id 009166B05BE; Sun, 29 Nov 2026 10:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED54F6B05BF; Sun, 29 Nov 2026 10:09:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEA526B05C0; Sun, 29 Nov 2026 10:09:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B07F56B05BE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:05 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 408DCC0894
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:09:05 +0000 (UTC)
X-FDA: 85488489450.02.8730B5E
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2A2C71C000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:09:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=g3eXw3d+;
	spf=pass (imf18.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.117 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964943;
	b=evIFHX7E4/6q4w9X+P+6SgNN/nYvV8OHutj2BicswoSLfMCAXTUphXtQhLq1U3PvaCPg9g
	fN+aZQ/qHCaKxbkSQeYvNoAMBs1Z1MnTHq0m5h513M3IkU2vP1pUI9OubMVjMnRfVdYQZ/
	vwdCpJw05wAZ4qIbhQL3tFjIEQ71ko0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YlF1R+6AcP62NkgLhHlRUUaZz7QgKbeGcWuS0hppSFw=;
	b=e/QgiMLDqTRn+4xcbv1uGWj7OeYvUc894kZ9zTTthGATQr7/EaldfkVHQDjC6iC7Slmy1v
	3f7ZNi5o/2hvdNRGShokPrWnI5WDr0+IbFDRqQfCxELYt2pIjf1whhngEL3R0kWvKKYQci
	9vqFU8QFLVw8jPgf81q39gmBA3CStbY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=g3eXw3d+;
	spf=pass (imf18.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.117 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GCzih+enEge11+3VjbiboCz37M6ja8C6GeqiBks3UHU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964941; v=1; x=1796569741;
 b=g3eXw3d+47uXWWmLZwtQR7fDoKsLaBo/F2TD0dp2qaWM1MZnmqsP/NLuebx+OH+t1uhXk4Xd
 HvaTXctusOnr5GiL3MeXxJkaSVWZ/eN32WjZ7+pMM/fFXtFKWhsdiLWFUBx/V7oe9RTXv/dx2ov
 pn1rAGMRyju13LABhWgqcYcU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id f894ccaba9c84365;
	Sun, 29 Nov 2026 15:09:01 +0000
X-Mizu-Trace-ID: f894ccaba9c84365
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 09/14] mm, swap: let the command line set the xswap device size
Date: Sun, 29 Nov 2026 23:07:50 +0800
Message-ID: <20261129150755.191662-10-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2A2C71C000A
X-Stat-Signature: yaa9tmqg1ecqq65b9buoyzk6dwboqhkq
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795964942-346075
X-HE-Meta: U2FsdGVkX18lqnxXd7si5xyPao0BmtPfmzn1WksA+s9zk84SFBU82F+zmUIKUVPPURMzaxZMpVKvuvBxXeBu3l7FGKLtdiTmLC5SilQ7rw19shwwkRwSBdHXCeth68+jT3/d4sbGQvbLlQXFXrd5RUpFRDRIu1wqIQZ4PVnqSmvu8mWuovT8fKIUeTyPg1OULTkyNQL/2Pz7EVQiU+DKt6F5PiVSCscRavKs5SKLymts5TQaG6xZp1s2i1ipKwqQlF37aknRusGjhVUSNqZFRzLrlkkj5paVQ+tHKB0rXBkUyaJngcyb2wwlji/pXdzo5xapdL2AzygXHgJNkxCWAo7yDFytcKCwcLbnRn9q/ih2sLZv4KYCvyRFRfOELo2+KbRaRYe475P6d191vt7R1GxMHF+BtwUUAjVFGng4ohLwmfr7vhGb4YVYyxm3rWNoS0qnxWS2JimmQ/ph2wzKh+myYZ0TJD2oP6DVFwQKQjEiiRJLc0hLWvwFvmtXnW9Gf8tK6wKuepb89td8Hpp+J81SUS+R8TacEhhUCDR9tr62wNi8UjQe6W4U8JdAk8fFeaibONZzZ1kLO8+BkRs3rQenH2Z1dEw159WTPCfmWY+Hn+JmtU6hQVcDsRyw/HDtssR8z2YIyFM5XVgtXnKlWowTRDAO3cTBxNPWlBVH6Fe9u05jj9MRmps4vlaWXppAGtzivcYx3YIBuThjYxy2IVaJuWwLuTsCslUB7CGsTO7Kir7C5D8iGAx10uPO0afAIvdBZpl9I6UBHBH6rB7kbwah7OVnFdO8OQXMITwpKR1COMDwbKzpTyiep0uN8Pove2kb0BPnzhjMYHog7KnD7TS+ZUJ1CXZqxaPYclYnRz3l102vWE5A4yWDzkEr475utF11H4cjLLBh5YVq94if404NoshGvh8EYU90I1OPP1tXMVAGRRwvOvuqNa+m/8wmHmQ9xc0VkfqwQ75pSYc
 DuFOsM+B
 AFyXRZr00azf+siUYS/4G9Ly4z4vgafuakR9KvQlO7Bz1KTMZ9BzYOgwQbck51RDAOjg9ycckZPly12tTsvVBStaywEtY/I9gqA0RyYYtA3Qw8uNGpY/7QAd9PunYptdzxq62tNp4ltu9qA6QGJFijDGzOwrDns6E/YKDfDHktPYJ9B79RmZ9kO0oNvZTVdtLZIJBWJHoXwu7V8ykcRFIm6xVmF3+L288POxLQloH/0/A/Hv0rLKFqKnCMDCxY378/gul5lDvTMgRqKs0mor3mPv3ozJFhfZwDD0P2839oCrUe5q07cxTibegpK0foid7Ii9psgM8TwZW6fXsxvRFV5t4nL8Hd7G3DbxUBV1s8to++WWQWvrz5elj54sGOWt+5KWQWi6N7d+DbOOZoRruF1XBSzDrQ/pjgIXWgYmOs4U0QOIcQGRxf6zaW6zufmmOf5Y/J/pm/f6t7V0pOskKaCacCLzjgRwOr1CLjuMCGtVcgl2SrtD4CmdPH5K3L0ifcbbalTQzR6WPbMo=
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


