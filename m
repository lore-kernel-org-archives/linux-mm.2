Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80433606A688
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wKO5AIzo
Received: by kanga.kvack.org (Postfix)
	id 7BDE56B05B0; Thu, 31 Dec 2026 05:51:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76DF96B05B1; Thu, 31 Dec 2026 05:51:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65D346B05B2; Thu, 31 Dec 2026 05:51:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D91B16B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:51:05 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4A0D1160270
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:51:05 +0000 (UTC)
X-FDA: 85603960890.24.6A6DDE5
Received: from out-214.mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1FE0F40009
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:51:02 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wKO5AIzo;
	spf=pass (imf01.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.214 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798714263;
	b=01mQZ84zGA2fKpSF/Hfh+IEOFbfdLmpz98cJgQ+ssy7xQYaG5dV2HZmU82O3qdTtbSE3Bi
	0VCj2AIdxmLnzJ9rryok148PvpLoPnBHzECrtEBXNIODeruB1pNT8S4ZezHN3yLaowrz85
	QRGeFK/EOMioVInpne3d1lW9pH2DSGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798714263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=+Ys2eugHg42R36v62PnUpvG2VxzSKsbkhPENkVfioaI=;
	b=PX3/YR8pMjOVYca122ZUXeLDgLoe9CWBYsAZcolt4XdWCxRZKwqdw9YUs+8ecBF+6ZirJt
	TsuDcqI/QD8DckiMYR2wKS1lLTeeVT9tu021SzV4U7TJlroQFtNGuqQl0DVPwyvL41DK4B
	/9Vy05POqQkMbyYec3MOFSfpC0QUQXA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wKO5AIzo;
	spf=pass (imf01.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.214 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=iMYN8x9rJUtnEjqJbm3t/336EAW9VkV0H/VEJ5l5KdM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798714261; v=1; x=1799319061;
 b=wKO5AIzoJ/7evu21Hrf6V5egdTkgpHOsadttGOtIJMScAUqzpdMhxgo03QuLUfwKKmb+ip8u
 SFzoGcnymJvbyLqcejL1GLPKKKtlqknpfw3bLJDir/voupmIP3XDkRMNzcAYektaVbDOqxicoLV
 qZrl6p+HLjktnRksARPOs6Ws=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 6c576c79e602586c;
	Thu, 31 Dec 2026 10:51:01 +0000
X-Mizu-Trace-ID: 6c576c79e602586c
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: Andrew Morton <akpm@linux-foundation.org>,
	yang.yang29@zte.com.cn,
	bsingharora@gmail.com
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Xu Xin (vivo)" <xu.xin@linux.dev>
Subject: [PATCH] delayacct: support per-type delay accounting via bitmap sysctl
Date: Thu, 31 Dec 2026 18:50:45 +0800
Message-Id: <20261231105045.6232-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3frc1e8ojaz75rwres9mt1bmrgzyw99f
X-Rspam-User:
X-Rspamd-Queue-Id: 1FE0F40009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798714262-442942
X-HE-Meta: U2FsdGVkX1+v3aVuchBEPC8D5XebXIDg/H5aQkv06eL8+HHkIU0GTp0W7TbVABelrYti2TBoF+EsIAlnYfu6FmXGYZ01PN8JWMrumGERQ0Weqmf2qKpeImSBIBCa6V3CgUGgBZyreZlG4TTm/T1oH6QLuWaHD8BJOwECBOriz5RWYgFYf6kDJTsS+C1TBhsny1Oz1pEy7JAdyTZ9Vl+55S9LlKTyRhTr161aM/ORGQ9A6c/se12/lXJTlOciUJjwp1hcfNT5KFoQHRfvOqZ4wlkkCgMRBss924sdp5u2cM13O1PEOCni2vQIuNcpaAt7U2sHLVW3EJoIsO26XJqilsN0djn4zD432fUZusTE0zrnI7tcSHZ28DhjvsyzVws29WfXd3F9Bm6MrQzlpaLIl436nnEIVXwZQAWjVDrFeEpWQUf2i9GL8KgMl1EuiG4SK4clm0nZNXtoWUGbQfRV8BjacIWCgEadEPzJwzt1NH+QZCEO00gL8lN0mnU0PoqQEJ0k7jY0yg0FtzCWYL7wTxcZR1L+QPmVLdMLN7mGmHfiKiPupjG0UNeai7BWYmnLAVNJ7awaH6LPYOoA7FXXTIhrThaNojCwVeXMZ3HZlx/zfyMyKeEaMDQhCOmpkc+Et5jSAYB3qnqqmiXk3D72kU5xHKw8USHn2ILHVv0WvRPA/jfXsznrAFV7ec07lUoqW1JHpW83x/WQXcikp4lT/XCPLCWI+ts3RYwHjkY6AhtuUL2Gqlf3F1DEB9hL8kZJ/vVSZTpZLpeBGEU+Z2rzVR0y1374ta/tO2YmzNYf6RaXoKUMG9egTayQOnaaYPa+W0gilgsiw8iA3TcXPWaFq/TRwrINh+iQs7OR32DgbFsV+iHVbdew+JuCH291ILGoa5XGHlvdMHcqzQBOX0+ge4kZifMLAT1AFMjbbXrdRZfYX3q9Z7DrsLpYHnCF4R0XmL6bfrvCQx83M2gunF1
 mZ3qpMeK
 7FGNwcWByKo4SMnCp0SuaC9QBKP+fVMPwHruudcIszKfPtCVwqkmIHairuYOGzF713UBF42wP4/skXzFbluSFVfJRKWRTN5sCrYfxoMmBIRzRxA1pWR9mFfwtkaYz68qxc0y9n6fV73eDSm8bb1xxIQPRqq2V2tKc00zNeBBKRMyg+VwCjUbwTtJveo2oHn1OLQyCRtrPMIhcSHP8LqWmj/QCLXQyBKlDuNIiN/a81uRrKY6AKjYDLyo5gG+FqPpcs9JWHvMUmG3fzxQxN4NyYwZ7eEfXzr1YuHTBqHLX8g6KtugTjjwIZyghUQHVaJKFyX0Cnf403MfWCrI2Wtn5VBYx5JuG/e+B5Z2+pFsmLmACANuKYYagsNu74w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Currently /proc/sys/kernel/task_delayacct is a boolean switch: once
enabled, all delay types (blkio, swapin, freepages, thrashing, compact,
wpcopy and irq) are accounted unconditionally.  This all-or-nothing
behavior is unfriendly to latency-sensitive or performance-critical
systems: users who only care about one or a few delay types still pay
the accounting overhead of every type, while disabling it completely
loses the visibility they need.

Extend /proc/sys/kernel/task_delayacct from a boolean switch to an
8-bit bitmap so latency-sensitive systems can account only the delay
types they care about. Bit 0 (value 1) keeps the legacy semantics and
enables all delay types (bits 1-7, 0xfe); combining bit 0 with other
bits is rejected with -EINVAL. Bits 1-7 select blkio, swapin,
freepages, thrashing, compact, wpcopy and irq individually (valid
combinations 0..254).

Backward compatibility is preserved: the existing 0/1 semantics are
unchanged.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 Documentation/admin-guide/sysctl/kernel.rst |  25 ++++-
 include/linux/delayacct.h                   |  38 ++++---
 kernel/delayacct.c                          | 111 +++++++++++++++++---
 3 files changed, 141 insertions(+), 33 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..cae158c5f0aa 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1263,9 +1263,28 @@ task_delayacct
 ===============
 
 Enables/disables task delay accounting (see
-Documentation/accounting/delay-accounting.rst. Enabling this feature incurs
-a small amount of overhead in the scheduler but is useful for debugging
-and performance tuning. It is required by some tools such as iotop.
+Documentation/accounting/delay-accounting.rst). The value is a bitmap
+selecting which delay types are accounted:
+
+======  ================  ==========================================
+Bit     Value             Delay type
+======  ================  ==========================================
+0       0x01              Legacy ``all``: expands to bits 1-7 (0xfe)
+1       0x02              wait for synchronous block I/O completion
+2       0x04              swapping in pages
+3       0x08              memory reclaim
+4       0x10              thrashing
+5       0x20              direct compact
+6       0x40              write-protect copy
+7       0x80              IRQ/SOFTIRQ
+======  ================  ==========================================
+
+Valid values are 0 to 255 (0xff). Writing 1 retains the original behavior
+of enabling all delay types; reading back returns the expanded mask (0xfe).
+Bit 0 cannot be combined with other bits, so values such as 3 or 255 are
+rejected with ``-EINVAL``. Enabling this feature incurs a small amount
+of overhead in the scheduler but is useful for debugging and performance
+tuning. It is required by some tools such as iotop.
 
 sched_schedstats
 ================
diff --git a/include/linux/delayacct.h b/include/linux/delayacct.h
index ecb06f16d22c..b864dce1987a 100644
--- a/include/linux/delayacct.h
+++ b/include/linux/delayacct.h
@@ -85,8 +85,14 @@ struct task_delay_info {
 #include <linux/jump_label.h>
 
 #ifdef CONFIG_TASK_DELAY_ACCT
-DECLARE_STATIC_KEY_FALSE(delayacct_key);
-extern int delayacct_on;	/* Delay accounting turned on/off */
+DECLARE_STATIC_KEY_FALSE(delayacct_blkio_key);
+DECLARE_STATIC_KEY_FALSE(delayacct_swapin_key);
+DECLARE_STATIC_KEY_FALSE(delayacct_freepages_key);
+DECLARE_STATIC_KEY_FALSE(delayacct_thrashing_key);
+DECLARE_STATIC_KEY_FALSE(delayacct_compact_key);
+DECLARE_STATIC_KEY_FALSE(delayacct_wpcopy_key);
+DECLARE_STATIC_KEY_FALSE(delayacct_irq_key);
+extern unsigned int delayacct_enabled_mask;	/* Enabled delay accounting types */
 extern struct kmem_cache *delayacct_cache;
 extern void delayacct_init(void);
 
@@ -112,7 +118,7 @@ static inline void delayacct_tsk_init(struct task_struct *tsk)
 {
 	/* reinitialize in case parent's non-null pointer was dup'ed*/
 	tsk->delays = NULL;
-	if (delayacct_on)
+	if (delayacct_enabled_mask)
 		__delayacct_tsk_init(tsk);
 }
 
@@ -128,7 +134,7 @@ static inline void delayacct_tsk_free(struct task_struct *tsk)
 
 static inline void delayacct_blkio_start(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_blkio_key))
 		return;
 
 	if (current->delays)
@@ -137,7 +143,7 @@ static inline void delayacct_blkio_start(void)
 
 static inline void delayacct_blkio_end(struct task_struct *p)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_blkio_key))
 		return;
 
 	if (p->delays)
@@ -153,7 +159,7 @@ static inline __u64 delayacct_blkio_ticks(struct task_struct *tsk)
 
 static inline void delayacct_freepages_start(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_freepages_key))
 		return;
 
 	if (current->delays)
@@ -162,7 +168,7 @@ static inline void delayacct_freepages_start(void)
 
 static inline void delayacct_freepages_end(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_freepages_key))
 		return;
 
 	if (current->delays)
@@ -171,7 +177,7 @@ static inline void delayacct_freepages_end(void)
 
 static inline void delayacct_thrashing_start(bool *in_thrashing)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_thrashing_key))
 		return;
 
 	if (current->delays)
@@ -180,7 +186,7 @@ static inline void delayacct_thrashing_start(bool *in_thrashing)
 
 static inline void delayacct_thrashing_end(bool *in_thrashing)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_thrashing_key))
 		return;
 
 	if (current->delays)
@@ -189,7 +195,7 @@ static inline void delayacct_thrashing_end(bool *in_thrashing)
 
 static inline void delayacct_swapin_start(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_swapin_key))
 		return;
 
 	if (current->delays)
@@ -198,7 +204,7 @@ static inline void delayacct_swapin_start(void)
 
 static inline void delayacct_swapin_end(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_swapin_key))
 		return;
 
 	if (current->delays)
@@ -207,7 +213,7 @@ static inline void delayacct_swapin_end(void)
 
 static inline void delayacct_compact_start(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_compact_key))
 		return;
 
 	if (current->delays)
@@ -216,7 +222,7 @@ static inline void delayacct_compact_start(void)
 
 static inline void delayacct_compact_end(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_compact_key))
 		return;
 
 	if (current->delays)
@@ -225,7 +231,7 @@ static inline void delayacct_compact_end(void)
 
 static inline void delayacct_wpcopy_start(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_wpcopy_key))
 		return;
 
 	if (current->delays)
@@ -234,7 +240,7 @@ static inline void delayacct_wpcopy_start(void)
 
 static inline void delayacct_wpcopy_end(void)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_wpcopy_key))
 		return;
 
 	if (current->delays)
@@ -243,7 +249,7 @@ static inline void delayacct_wpcopy_end(void)
 
 static inline void delayacct_irq(struct task_struct *task, u32 delta)
 {
-	if (!static_branch_unlikely(&delayacct_key))
+	if (!static_branch_unlikely(&delayacct_irq_key))
 		return;
 
 	if (task->delays)
diff --git a/kernel/delayacct.c b/kernel/delayacct.c
index ea1424524654..90b61ac74ab6 100644
--- a/kernel/delayacct.c
+++ b/kernel/delayacct.c
@@ -14,6 +14,26 @@
 #include <linux/delayacct.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
+
+/*
+ * Bitmap of delay accounting types, used by /proc/sys/kernel/task_delayacct.
+ *
+ * Bit 0 (DELAYACCT_ALL) is the legacy "enable everything" bit. Writing 1 is
+ * equivalent to enabling all delay types (DELAYACCT_MASK_ALL), preserving
+ * the original 0/1 sysctl semantics.
+ */
+#define DELAYACCT_ALL		BIT(0)	/* legacy: enable all delay types */
+#define DELAYACCT_BLKIO		BIT(1)
+#define DELAYACCT_SWAPIN	BIT(2)
+#define DELAYACCT_FREEPAGES	BIT(3)
+#define DELAYACCT_THRASHING	BIT(4)
+#define DELAYACCT_COMPACT	BIT(5)
+#define DELAYACCT_WPCOPY	BIT(6)
+#define DELAYACCT_IRQ		BIT(7)
+
+#define DELAYACCT_MASK_ALL	GENMASK(7, 1)
+#define DELAYACCT_MAX		(DELAYACCT_MASK_ALL | DELAYACCT_ALL)
 
 #define UPDATE_DELAY(type) \
 do { \
@@ -29,24 +49,80 @@ do { \
 	d->type##_count += tsk->delays->type##_count; \
 } while (0)
 
-DEFINE_STATIC_KEY_FALSE(delayacct_key);
-int delayacct_on __read_mostly;	/* Delay accounting turned on/off */
+static DEFINE_MUTEX(delayacct_sysctl_mutex);
+
+DEFINE_STATIC_KEY_FALSE(delayacct_blkio_key);
+DEFINE_STATIC_KEY_FALSE(delayacct_swapin_key);
+DEFINE_STATIC_KEY_FALSE(delayacct_freepages_key);
+DEFINE_STATIC_KEY_FALSE(delayacct_thrashing_key);
+DEFINE_STATIC_KEY_FALSE(delayacct_compact_key);
+DEFINE_STATIC_KEY_FALSE(delayacct_wpcopy_key);
+DEFINE_STATIC_KEY_FALSE(delayacct_irq_key);
+unsigned int delayacct_enabled_mask __read_mostly;	/* Enabled delay types */
 struct kmem_cache *delayacct_cache;
 
-static void set_delayacct(bool enabled)
+struct delayacct_key_map {
+	unsigned int bit;
+	struct static_key_false *key;
+};
+
+static const struct delayacct_key_map delayacct_keys[] = {
+	{ DELAYACCT_BLKIO,     &delayacct_blkio_key },
+	{ DELAYACCT_SWAPIN,    &delayacct_swapin_key },
+	{ DELAYACCT_FREEPAGES, &delayacct_freepages_key },
+	{ DELAYACCT_THRASHING, &delayacct_thrashing_key },
+	{ DELAYACCT_COMPACT,   &delayacct_compact_key },
+	{ DELAYACCT_WPCOPY,    &delayacct_wpcopy_key },
+	{ DELAYACCT_IRQ,       &delayacct_irq_key },
+};
+
+static void set_delayacct(unsigned int state)
 {
-	if (enabled) {
-		static_branch_enable(&delayacct_key);
-		delayacct_on = 1;
-	} else {
-		delayacct_on = 0;
-		static_branch_disable(&delayacct_key);
+	unsigned int new_mask, diff;
+	int i;
+
+	if (state & DELAYACCT_ALL)
+		new_mask = DELAYACCT_MASK_ALL;
+	else
+		new_mask = state & DELAYACCT_MASK_ALL;
+
+	mutex_lock(&delayacct_sysctl_mutex);
+	if (new_mask == delayacct_enabled_mask)
+		goto unlock;
+
+	/*
+	 * Publish the new mask before enabling keys so that tasks forked from
+	 * now on get a task_delay_info to account into.  When disabling, clear
+	 * it only after the keys are off.
+	 */
+	diff = new_mask ^ delayacct_enabled_mask;
+	if (new_mask)
+		delayacct_enabled_mask = new_mask;
+
+	/* Only flip the static keys whose bit actually changed. */
+	for (i = 0; i < ARRAY_SIZE(delayacct_keys); i++) {
+		unsigned int bit = delayacct_keys[i].bit;
+
+		if (!(diff & bit))
+			continue;
+
+		if (new_mask & bit)
+			static_branch_enable(delayacct_keys[i].key);
+		else
+			static_branch_disable(delayacct_keys[i].key);
 	}
+
+	if (!new_mask)
+		delayacct_enabled_mask = 0;
+unlock:
+	mutex_unlock(&delayacct_sysctl_mutex);
 }
 
+static bool delayacct_boot_enable;
+
 static int __init delayacct_setup_enable(char *str)
 {
-	delayacct_on = 1;
+	delayacct_boot_enable = true;
 	return 1;
 }
 __setup("delayacct", delayacct_setup_enable);
@@ -54,15 +130,18 @@ __setup("delayacct", delayacct_setup_enable);
 void delayacct_init(void)
 {
 	delayacct_cache = KMEM_CACHE(task_delay_info, SLAB_PANIC|SLAB_ACCOUNT);
+	if (delayacct_boot_enable)
+		set_delayacct(DELAYACCT_ALL);
 	delayacct_tsk_init(&init_task);
-	set_delayacct(delayacct_on);
 }
 
 #ifdef CONFIG_SYSCTL
+static const int delayacct_max = DELAYACCT_MAX;
+
 static int sysctl_delayacct(const struct ctl_table *table, int write, void *buffer,
 		     size_t *lenp, loff_t *ppos)
 {
-	int state = delayacct_on;
+	int state = delayacct_enabled_mask;
 	struct ctl_table t;
 	int err;
 
@@ -74,8 +153,12 @@ static int sysctl_delayacct(const struct ctl_table *table, int write, void *buff
 	err = proc_dointvec_minmax(&t, write, buffer, lenp, ppos);
 	if (err < 0)
 		return err;
-	if (write)
+	if (write) {
+		/* BIT(0) is the legacy "all" value and cannot be combined. */
+		if ((state & DELAYACCT_ALL) && state != DELAYACCT_ALL)
+			return -EINVAL;
 		set_delayacct(state);
+	}
 	return err;
 }
 
@@ -87,7 +170,7 @@ static const struct ctl_table kern_delayacct_table[] = {
 		.mode           = 0644,
 		.proc_handler   = sysctl_delayacct,
 		.extra1         = SYSCTL_ZERO,
-		.extra2         = SYSCTL_ONE,
+		.extra2         = (void *)&delayacct_max,
 	},
 };
 
-- 
2.34.1


