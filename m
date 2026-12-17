Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A8E606A682
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LvGnXQvM
Received: by kanga.kvack.org (Postfix)
	id 357486B05B9; Thu, 17 Dec 2026 03:57:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E0586B05BA; Thu, 17 Dec 2026 03:57:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A7CD6B05BB; Thu, 17 Dec 2026 03:57:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F026F6B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:57:21 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9AAF71C1CFD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:20 +0000 (UTC)
X-FDA: 85552871040.28.72E1A38
Received: from mta0.migadu.com (out-143.mta0.migadu.com [91.218.175.143])
	by imf02.hostedemail.com (Postfix) with ESMTP id E478B8000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:16 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LvGnXQvM;
	spf=pass (imf02.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.143 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497839;
	b=tc6mc9uqN0SqMFl/wpfI3S/UALlI8Hoky6DBptm9YnD9IeUqISp/wXr5AtE53aEmMs/7sp
	ArcR7Z/Izu4Spx43z5BfSl3sGCM1MF+3gEd/WfE0D7YaADVeQoT/FhKBe0qXWXtv8MND2v
	fTu5GAYWxBtlXId2wwv0+xPsXUmNhsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ijSsCyPslQ/cK0ahTOEmlwEgYyYY2LWpL0jYi5RMCDU=;
	b=M0/J6nQn/XnvOJfQEKaBDZObHxuCNUy1weh4HBMv6hFV0imxdIDitoBWd6f5KbZuP2b0nc
	jqk8WFXtJl41F5q690HnVyEZ3o+HN0uLh63IZAmXCVf9EGRVBkWDbIrjUS3NyIWmUt8hKU
	Tk1GCo34ZYsv20Cr6a2HsA2SP0vIvn8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LvGnXQvM;
	spf=pass (imf02.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.143 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hwzAILLGPTuZAPrFZRu3yrD9nI9dkrbgBGO18qJd+js=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797497835; v=1; x=1798102635;
 b=LvGnXQvMm7DnP8rnA58Y1H/0pCQMDzQtN2bJoeuHiRr6aXrg0iLYojIXUJEw7JyrgYVUczDV
 WWoJVTXNSuTneXzpoDqchmuWe2zITeBmWwbX80ftzfhMGcWO1i82xgHAFosTxQ1i5knqngmuHKb
 RcSYwxNLz+7GatJPsoXfexVE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0e78a68d6332c051;
	Thu, 17 Dec 2026 08:57:15 +0000
X-Mizu-Trace-ID: 0e78a68d6332c051
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Thu, 17 Dec 2026 03:57:10 -0500
Subject: [PATCH] lsm: skip the vm_enough_memory hooks outside
 OVERCOMMIT_NEVER
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
X-B4-Tracking: v=1; b=H4sIAOWjI2sC/x3MywqDMBBG4VeRWTvgBDHSVyldePmNAyYpiUqL+
 O4NXX6Lcy7KSIpMj+qihFOzxlAgdUXTOgQH1rmYTGM6MWJ5wbDzlj2fnhHi4Vb28DF9eWxkRD8
 bK11LpX8nLPr5v5+v+/4B1Um+AGsAAAA=
To: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 linux-security-module@vger.kernel.org, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E478B8000C
X-Stat-Signature: rc333dqxdd643kfsxt9nbfpuoqbcumr1
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797497836-329079
X-HE-Meta: U2FsdGVkX1/J/8G/PHixoXs9tltguVXMjHkurx4F28KqmzIWlDUbQS0zFgw4ZK3V8Kac1VYIPLfBtnIW4+RolHMDjmRE/fZbS9Igdxeb9xb4JtiMWX9FtNBtpBJjZETDRrop23QpssannnZl0zb282ePuJpg5e6861HClF8uQdUc2qdY4zGnLVPImNz1gkyfKSUql5j6fXiQtfZbzEL4+4EJqYAwXdBFW6GrAmZSnjE5/eo9O+/vskHqWbsgcNteFFyqaewZMiCLwsNArtpwlu3bAYeg3XKOv0o+QNZ9XCbDseplBBjc2hvmZN/YTA+hKPdzGxisH5v2uic4pWfWW+DL6sBOGlptqVhzq8DAWvEj2iIIFT2ajivMgsijjWzjWxKB7E+mMyC5aaFAlxLurFzemFFUbaOPScW1Um4OBKtI5YRILIf6+7rcCqfOxX1bgWkKnm1bUuPT7AUSYcQkH2e+Geuv5ujSF4PCTdLEBu9BeM/xPUajEXr+8xjjGmtxP9283J9gZha6TYNrcwynA1+zfVL5jm/arzh65+APg3ndr8Wkk4Bsf0MXjKfGabyH+V+19V+/F5GdLZmysxLaeH3YKXZOWLozLCZCwtKvRDI8ZpsUbcM+Er4IowSDzjb8qav/ROUV/UsCco5AJpKDqata3ItL9a0MA778H8Y93jHUXsOoGpQ1btgKHiXfZY39tpEYMH9h4vNM7YWZ/f8Yw56YH8Kj6NsFQutD6EQVHa1o9GMcjDaWp8+S6RRvX2QuFNihNjDWK3Mmx80poNACUZR5MPxc7CslcwBdk7ZtZJexiwMvxDvz9f+PgkscXNp8EFs79F7HVwnG02EjJmWolze7FIZbFoHlGOYqw0VDyTLyb+x4khENXFfRbIEPa6hDdBEE7URRd9HTfRF596J0z61uCGl930fklCKdU9iF8D6nlETch7kjuGkca0NfmJYCXBCU/7Za4ckJWC880dA
 EpG1Xfge
 CddgeqXwqdW0lhQAYEHrNFc2glrvUT2LupZBvtmuKjaCmlunaZakdQCqeL0T1X1iPOiCiitjhFU2lta8PNJYGZJQxR2lyHy7oUEAWKeoHOAIiuOf3iB97BHPN7R8WUg5aebLT4L1k5clUmcEJSP+y3b+pb6dh42yjpJgYNB/AjTSwziCf8ciQ9zXs0JKYlWN0+icE/oAmt7m1UGPnKrLGYXKQ8vzNJdfCEUJ+vQIMkRIPxnkbcFNlQ2s2oe1SHeCzzyVZqkqhvkU74/OVkMzr7RamXc/SkqFawdOgM0n0arQtgAryQo+ou1R6xrIBwz14m03I7qOial0UM3RnzEiMUc/isD5YiMSWxFd/dU98gWcMHdLrvE1lKWR0LzKJLrC/TYZXE0SilnPyduCmT792luAf6OgCKaCtK+WCNf9nQOM9JK/odLaCnnSnj1b0Nwec2UHxCb3Sn8Gw0ZnHLC0SUeC9fPd5epzxF5idw2LB11GW3n5HHdXVDmCHLA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

security_vm_enough_memory_mm() runs the vm_enough_memory hook of every
LSM, which commoncap, SELinux and Landlock use to check CAP_SYS_ADMIN,
and passes the result to __vm_enough_memory().  The result only decides
whether the caller may use the admin reserve, which only
vm.overcommit_memory=2 (OVERCOMMIT_NEVER) keeps.

The default heuristic mode and OVERCOMMIT_ALWAYS still run the
capability checks, and shmem charges NORESERVE files such as memfds one
page at a time, so allocating 4 GiB of a memfd runs them a million
times.  This takes about a tenth of a memfd fallocate().

Run the hooks only with OVERCOMMIT_NEVER.  For the other modes, withhold
the reserve in case the mode changes to OVERCOMMIT_NEVER meanwhile.  BPF
LSM programs cannot attach to this hook and the checks are not audited,
so the cap_capable tracepoint no longer firing for them is the only
visible change.

Allocating 4 GiB of a memfd with fallocate(), or with
MADV_POPULATE_WRITE on a mapping of it followed by process exit, on a
32 vCPU VM with the capability and SELinux LSMs and
vm.overcommit_memory=0, median of the per-boot medians of 10 runs over
3 boots of each kernel, range of the per-boot medians in parentheses:

  step                before (ms)             after (ms)             change
  fallocate()          895.1 (885.5-900.0)     798.4 (786.6-814.0)   -10.8%
  populate and exit   2881.8 (2853.6-2973.6)  2687.2 (2660.5-2743.4)  -6.8%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 security/security.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/security/security.c b/security/security.c
index c50f833d55a6a..20d83458a6619 100644
--- a/security/security.c
+++ b/security/security.c
@@ -30,6 +30,7 @@
 #include <linux/overflow.h>
 #include <linux/perf_event.h>
 #include <linux/fs.h>
+#include <linux/mman.h>
 #include <net/flow.h>
 #include <net/sock.h>
 
@@ -741,7 +742,8 @@ int security_settime64(const struct timespec64 *ts, const struct timezone *tz)
  * Check permissions for allocating a new virtual mapping.  If all LSMs return
  * a positive value, __vm_enough_memory() will be called with cap_sys_admin
  * set. If at least one LSM returns 0 or negative, __vm_enough_memory() will be
- * called with cap_sys_admin cleared.
+ * called with cap_sys_admin cleared.  The LSMs are only consulted with
+ * OVERCOMMIT_NEVER, the only mode that uses cap_sys_admin.
  *
  * Return: Returns 0 if permission is granted by the LSM infrastructure to the
  *         caller.
@@ -752,6 +754,14 @@ int security_vm_enough_memory_mm(struct mm_struct *mm, long pages)
 	int cap_sys_admin = 1;
 	int rc;
 
+	/*
+	 * This runs for every page charged to a NORESERVE shmem file.  Withhold
+	 * the admin reserve in case the mode changes to OVERCOMMIT_NEVER
+	 * meanwhile.
+	 */
+	if (READ_ONCE(sysctl_overcommit_memory) != OVERCOMMIT_NEVER)
+		return __vm_enough_memory(mm, pages, 0);
+
 	/*
 	 * The module will respond with 0 if it thinks the __vm_enough_memory()
 	 * call should be made with the cap_sys_admin set. If all of the modules

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-feat-lsm-vm-enough-memory-b01be8d27164

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


