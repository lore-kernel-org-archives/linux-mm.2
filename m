Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A886606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IuWPZ1Bf
Received: by kanga.kvack.org (Postfix)
	id 06C016B069E; Fri, 11 Dec 2026 04:24:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01DEE6B069F; Fri, 11 Dec 2026 04:24:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E75A76B06A0; Fri, 11 Dec 2026 04:24:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B335A6B069E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:24:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D5D6A1C435E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:24:36 +0000 (UTC)
X-FDA: 85531166952.02.3439859
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8CE8240009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:24:32 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=IuWPZ1Bf;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796981075;
	b=wHf8IU5LAoxclKNjxyDRUIXqAaQVhTo0PFCp1XB8gUXuN0Ket+zzIxenCBbKpTOkNSpQ0/
	5EgRAwJ2WkTFpHkx+hzoLqLX5vYNT++C9Ji7RFcCU5oxQOPowbNZ4zZsYmLKWwA9wZVhVj
	gv9uMOyKUsucvl+nGL+Mt6cT7ZUpXyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796981075;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=f+m99iP6Cm5LGykJCeZi6zuRMKh7UhQ/4AkixuQ9Akc=;
	b=nOMYZ30CY6gNJ2k1eWYTZBxsy7YG+V8Q/4Ccsib5C54pOv9U9FFY5nzEeirKzACHM0bxSA
	eYDcuKIgU1IQC5JC9iQ5FofZwK5jyB81lBDlE0iZIhFckwTCSKtEYxcDikTaX0Gdu/7LlR
	jBbHM1RZFHK944bQUzxI75hbe1o308I=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=IuWPZ1Bf;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796981064; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=f+m99iP6Cm5LGykJCeZi6zuRMKh7UhQ/4AkixuQ9Akc=;
	b=IuWPZ1Bf2CmfJ+zVh0OryqLMdalyw51AOQhWOsWf2iDehOswn+thUBn1AW0Pkd1uICkD+6dGUetSeHQ+bCKNEQ/19n3TJhFBTMAJ/a2e4sGZtmlwnGMA4cwncl4GdStpO0anCuSvIzuiXV0cmePZppchNtNHl6kmYlegOiZRk90=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R281e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGzG2z3_1796981058;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGzG2z3_1796981058 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:24:21 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: david@kernel.org,
	hughd@google.com,
	ziy@nvidia.com
Cc: liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the kernel command line
Date: Fri, 11 Dec 2026 17:24:07 +0800
Message-ID: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8CE8240009
X-Rspam-User:
X-Stat-Signature: r6hzrdxgm9cei5qatbsi1fbk5cyed51r
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796981072-689140
X-HE-Meta: U2FsdGVkX19JDKcvwuykCy5C0Gu+Zb99u08mypjkQBppJNtLXBdifBbBAQusPOa10FbWsoGG1ZocrZ0DbaUIM2y5r3ROg+14c5xgZwoAIwRQ+XRU5qqinPS9+DfG8P03D4d1n4aGIebRRSHkQmUWMty2jBkkGZMQTgP/4E0/8/odf/CJFYzbYschYZtcjnOtjEKo0y1Y64uH52nRjejDzo00dCslRXuUwr6yIxLrpRtRpro/9DKn5Ji1Q4sOabsbNsHltuc88o16e/pd1+2qkAgA/jAaJzvcVqMwXxSuYrbR7jFsdD7dVCSVj5Xk8rKQoqBg2tFaukkVEp3KzdcTwB+votz2JchpIUQCW8yOa1Wr6OFyjHjGUO0psyecfVK3S1zMNvPJ6aYRnMCObkNawTbi+f92ERGNv8dSDWdzX0VKxgRCRwsynwrXTB0nqZqDp7hC8a9o7b9WjiUVr46xqMmE70EOthuLOBMyt9MyY5PCxKxdArn/WkMEgcDyMv2H0JVE4R0c+be0oMDv4mR/NhQUz76rCF29Gezpmkk+Uy8tbLau8Oq3rEqLP5uOwSdesTm2GFDwxUdWx0NpTxOJG/h1f3L69N5HsRp0Ks4TkCWqCVE8kmlZNn0905jOCNY3JjfOjohRL2uw3+70s/LAgRwxlPmYZYZX/v2vEFUrcu2BFLWXmMdqMlMRwpuV2dTRoZAJyoUOb1/jM7cctOIxfIcmvkmQkCWbJPGm06Go3JHHQB0UF/o9RgTMEC7n8Yz+TT4YTM3EZO1wgUJQzna7pxxxm1QT/RtS9IKZKqbxvu86aebsWuvoHX8//qVoP+28eV8Cs58u26ecQgO9seF+pYalKcu2yEZQrNZCIx1zQOwMvOVCXgHyXk8uNu1kH+l75a4F+mko1kxjYcpqmk3HJjP3J71HvQ4rGG2k24dkjKLW0jFxL7dvqUs5vd2VTy87GVMKx1Bf5IZ021MR0MA
 bqlLjC8d
 shPz9HoAglWTG3TFMWArSLlXwg0v/54d9MGNDSf8DRIwsNhQQ18UtOwX9DsEo4MTWxynGi2mAGuOZJVtzjfsvP6w/Kg7S6M1KcMbS4HQTI7DstbBq0hbNk2iHIO4v+cjxVEwibgmN9CqQ4TJCuDKXuqUkLhyZULyEl84UHYG8ExiP76Iei4gz17nnAEo8TzZFx8fF+FS8tYyx+szytmEbw7+vO5sWfkwcjVV+16xdUAMTnD+05SEpKqU3OLGl1uureBM0h7bJILHWxqOSmvxzaoHD0FpORJyVXLCOyGqx/ClOol1ydKC4ES+b+dfWi7R227WmzsnfGTaHOqivNxWDFyIqzeOtp33lLFQZfqqf9NF4p9fCTjYo+GL+9UCQIAOZyToDLX6kdWuHKTz8iMX9ueEJu7/IGJjNokNrR9DizyUUIZp3htur5qXCSF2A/cqmQU5vHGabtu2e6LAWdwY+sCJR7E4LLgLeEkAovaR772LyxxBJyZnG7/KthA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
options are testing-only configurations and shouldn't be exposed via the
shmem kernel command line.

Additionally, these boot-time settings were already broken: 'deny' was
reset to 'never' by shmem_init(), while 'force' normally failed validation
because huge_shmem_orders_inherit had not yet been initialized.

So drop these debug options from the shmem kernel command line and update
the documentation accordingly. They remain available through the
top-level 'shmem_enabled' interface.

On parsing failure, fall back to 'never' rather than the configured
default, so rejecting 'deny' does not unexpectedly enable huge pages.
Update the documentation to reflect this fallback behavior.

[1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
Changes from v1:
 - Fall back to 'never' instead of the default if parsing fails, per Lorenzo.
 - Add reviewed tag from Barry. Thanks.

Note that this patch was split from a previous patchset [1], and renames
the parameter per Barry's suggestion.

[1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
---
 .../admin-guide/kernel-parameters.txt          |  8 +++++---
 Documentation/admin-guide/mm/transhuge.rst     |  8 +++++---
 mm/shmem.c                                     | 18 ++++++++++--------
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..325c43198157 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7901,16 +7901,18 @@ Kernel parameters
 			for more details.
 
 	transparent_hugepage_shmem= [KNL]
-			Format: [always|within_size|advise|never|deny|force]
+			Format: [always|within_size|advise|never]
 			Can be used to control the hugepage allocation policy for
-			the internal shmem mount.
+			the internal shmem mount. An invalid value falls back to
+			never, regardless of the configured default.
 			See Documentation/admin-guide/mm/transhuge.rst
 			for more details.
 
 	transparent_hugepage_tmpfs= [KNL]
 			Format: [always|within_size|advise|never]
 			Can be used to control the default hugepage allocation policy
-			for the tmpfs mount.
+			for the tmpfs mount. An invalid value falls back to never,
+			regardless of the configured default.
 			See Documentation/admin-guide/mm/transhuge.rst
 			for more details.
 
diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
index b187d618452f..e3e27ddaeade 100644
--- a/Documentation/admin-guide/mm/transhuge.rst
+++ b/Documentation/admin-guide/mm/transhuge.rst
@@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its policy will default to
 Similarly to ``transparent_hugepage``, you can control the hugepage
 allocation policy for the internal shmem mount by using the kernel parameter
 ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
-seven valid policies for shmem (``always``, ``within_size``, ``advise``,
-``never``, ``deny``, and ``force``).
+four valid policies for shmem (``always``, ``within_size``, ``advise``,
+``never``).
 
 Similarly to ``transparent_hugepage_shmem``, you can control the default
 hugepage allocation policy for the tmpfs mount by using the kernel parameter
@@ -401,7 +401,9 @@ four valid policies for tmpfs (``always``, ``within_size``, ``advise``,
 Additionally, Kconfig options are available to set the default hugepage
 policies for shmem (``CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_*``) and tmpfs
 (``CONFIG_TRANSPARENT_HUGEPAGE_TMPFS_HUGE_*``) at build time. Refer to the
-Kconfig help for more details.
+Kconfig help for more details. If either ``transparent_hugepage_shmem`` or
+``transparent_hugepage_tmpfs`` cannot be parsed, its policy falls back to
+``never`` rather than the configured default.
 
 In the same manner as ``thp_anon`` controls each supported anonymous THP
 size, ``thp_shmem`` controls each supported shmem THP size. ``thp_shmem``
diff --git a/mm/shmem.c b/mm/shmem.c
index 61e95d32b769..91564c38a69e 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -675,7 +675,7 @@ static unsigned int shmem_huge_global_enabled(struct inode *inode, pgoff_t index
 	}
 }
 
-static int shmem_parse_huge(const char *str)
+static int shmem_parse_huge(const char *str, bool allow_deny_force)
 {
 	int huge;
 
@@ -690,9 +690,9 @@ static int shmem_parse_huge(const char *str)
 		huge = SHMEM_HUGE_WITHIN_SIZE;
 	else if (!strcmp(str, "advise"))
 		huge = SHMEM_HUGE_ADVISE;
-	else if (!strcmp(str, "deny"))
+	else if (!strcmp(str, "deny") && allow_deny_force)
 		huge = SHMEM_HUGE_DENY;
-	else if (!strcmp(str, "force"))
+	else if (!strcmp(str, "force") && allow_deny_force)
 		huge = SHMEM_HUGE_FORCE;
 	else
 		return -EINVAL;
@@ -5931,7 +5931,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
 	if (count && tmp[count - 1] == '\n')
 		tmp[count - 1] = '\0';
 
-	huge = shmem_parse_huge(tmp);
+	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
 	if (huge == -EINVAL)
 		return huge;
 
@@ -6058,9 +6058,10 @@ static int __init setup_transparent_hugepage_shmem(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge == -EINVAL) {
-		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
+		shmem_huge = SHMEM_HUGE_NEVER;
+		pr_warn("transparent_hugepage_shmem= cannot parse, fallback to never\n");
 		return huge;
 	}
 
@@ -6073,9 +6074,10 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge < 0) {
-		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
+		tmpfs_huge = SHMEM_HUGE_NEVER;
+		pr_warn("transparent_hugepage_tmpfs= cannot parse, fallback to never\n");
 		return huge;
 	}
 
-- 
2.47.3


