Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54975606A338
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 01:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AEU5WC0z
Received: by kanga.kvack.org (Postfix)
	id 3C8F86B05B1; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 379136B05B2; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CC716B05B3; Wed, 16 Dec 2026 20:23:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA14E6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:23:23 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 558B780184
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:23 +0000 (UTC)
X-FDA: 85551727086.26.1B25C98
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf13.hostedemail.com (Postfix) with ESMTP id 82B6420017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AEU5WC0z;
	spf=pass (imf13.hostedemail.com: domain of 3iDkjawYKCOcJeJPRWPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--avagin.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3iDkjawYKCOcJeJPRWPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797470601;
	b=oMW+d3uue9WXzl7+cm2FPiOjlyzGZ/ccmksy+ZMJo4I6KJMKGgu4bl7jJeQ6mIDn0D4Teo
	p1h4I/42M7nAcQqBSRko0oc6FGMS4EYXQIJuCH9L2jslZM5Kk+LVx9bskLKc2WXSIzCIVi
	kzReFUtRk4WjTkl+TgDWiEYjeVcK4e4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797470601;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
	b=Q/liKpvaFj95PWOWLDiDQmzpytuNUvQB4RCOP6lsY5A8L0dbKoP+wWI/zb773QIYg0Wl1l
	TVcMbcSk9ODBC59l5dT2ql5jDktqvuKVvUXRrOODXqgW+Vf5ZcQ6VRVYG0Y2ZG30gPv9ED
	K1fdU22J9nJpn8dnzAJArYlt/zGBb0k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AEU5WC0z;
	spf=pass (imf13.hostedemail.com: domain of 3iDkjawYKCOcJeJPRWPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--avagin.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3iDkjawYKCOcJeJPRWPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-574f8578e48so291865b6e.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470600; x=1798075400; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
        b=AEU5WC0zPqlljxaV+2nzhDACWW0ursoCneQMyhd0QJur+CiWdUwsuDYDbwdYZ459By
         Goz0/HR0FCJquk9TfjQkC5Bfg0hiiPSU26u0TL8wC0In2vOCxAUule8yBeNSGY5SfQrq
         gxsO/P1Aqn7z0ud4ygsKvYNEUlyyAoXWhh6PFzbfsG0b5ZB+qsMJ+3aOTmEVrjoTrVer
         UlSuJ5OsD9FQSBieUXKIGSpUqs5hCT7ia4a5EpTO/5aPSgGxBJJx1glbWOp9UT9oVZCY
         EGe4lBYgoMB1ieFp04i8nfYSfhF3O7sKN1+VdGipccsQqk5BGU/rdvieyeT7cc52Dvyg
         Xxuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470600; x=1798075400;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
        b=JT3fqM+4am9Hq2bOWI8XpwWcr2ppjEyLsroQ85xFe/yCdEvoIBoRWAscLsm4yvt4F5
         C10ea8MQvJBjAa07vMz1bQzrMODx5kDn/ScTaqJ6FgQ4T8dzHoVwyJQmhrV1a8SKsI1O
         M2gjwGgxsQ5GtOdaz7qNACw3QnsX0XEAamQsjiWWVVETW9XJHNt/unEw8lA2vQHo50Gk
         94sHa4nf+udE6UIsHikY5UsPzgHDzKJRcTI7pHRvs8UltrXd0zXlT8PXLixtgJedpgTm
         JuKYqGELUbKXVKYaVHWzzEGx4IDR/7Mqk5NLK6nj4natWmFgxEokNcZnwOLvQThL580B
         zl1w==
X-Forwarded-Encrypted: i=1; AL+hErHJMjdPr3qK4sIbmX7dQCFbE57FLuEYxSW7XLQ3NX8kDEAkr8vJOxcPVNKVXQ+hF49KvRKxjEvX9w==@kvack.org
X-Gm-Message-State: AB4q+uHGesuxhza+YrJfrmAR6fzOpVR+gKcxtlhViw3c1QWbuvQdBhEN
	VkBJTw/oNZpE9q1vg1ih4I/26laj6ldxytPw266AyiSX04D2mY53q5CtLJ6nk1wksfreN2tiaQd
	38LuqTA==
X-Received: from iofr14.prod.google.com ([2002:a05:6602:434e:b0:9eb:7456:2e0d])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3195:b0:56a:608:c445
 with SMTP id 5614622812f47-58271c202b4mr171038b6e.51.1797470600408; Wed, 16
 Dec 2026 17:23:20 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:04 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: find the VMA containing an address in __get_smap_entry()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 82B6420017
X-Rspam-User:
X-Stat-Signature: 5atpnyhrrwb4qhaifhzdzta73zqzjf9o
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797470601-604928
X-HE-Meta: U2FsdGVkX19s3D49wDXEUaTJ29UO19mtkvGLXp2lye52WfE38jEbSjlyAl43ziLnwIpwAnH0A/991fgjxKuK3xX3+4U0sDwsOdg458RmI6jq3Uix0PDiBppGoPaPVqMcq1gwU7ZDz+cZpAoXdSRAZ12T1T/DNDdiGwOdCC0FN33SLKHUl5y/02gWnjjFbniZLv77Ba8y20kTIqkd3zAiPp/ChQlzqLdYwKB7T7u34yVt1BmUqcgowtCCP2Mzb3SMh6zzv64x7VYif7A/z0HphIkYpbotec+vh0Js5SrEfytKQ4cJeK8dbKQ0llsBMpCLEdwX8syHZHZdtsX76igXYKq8yuqpiSxY1U9/NjTs3odAoS2ztYWbtSL2rsjZwdPm1OZBo1+OK2sN0+t3Q7Q0BWwZKkyGcnXc7gUtCLXcW5Mm8xiUNlWzSoqtjZAGiawl4FDP0OmfFjVQJGbVoE3tmDdyPCptj3JRIm4MYJFACQEDSf14s51rZJuxTCvvi0yR/M7fLJseoTk+i62snWiFDAMTg4MMUQxWd/L2xbJ+Gpl1+0swM+025y4nfPUnS9AXMCsokSKt9KHjtgIUTrrWyklRvxo6WrFDB+8cAcwpk5vAbvoq9EpgGNdZGTGCCF7SkFiQjBxArlYq20QkdgMs84x1/uciqrN9GAVXjieq9GQt9/NUE++sGwcH8QXGEI/Td3k/3GXrbojsrhadOpU+3gq7hRGoZ+ob2kqXiv/ktU59Iyf1tnTeraF5yp8jeSAtAeulqfkKQ61WjrVl9XEtbYEp7BpWuOITQI4RhwxRwoNPzBkdhO9mAb9/xB1smPF5MOvpdC0OD2O62xcKc5luXkTQgtS6q7xUP5ZfrR7cts+Vaazy2rTRW2vpu9MAbq55oskUMXJGAtVs4JHtISMbiIL2P8aTAzKDDThcW7qqX1R5pZZAGFIhFY1hvhG0oh7MT5DcyR0ykGt01gothAc
 b3VWLsaZ
 p+jgNavg/0ArnPyfzCtDX0HBG3TlzgqvqQOul6Pop+079WHLdYam0cuUI013DnuQE2Zc3UHgslkXaPm90hiYwHLJchGwsoBTa/deXRataiPYvE0fUwllBEg+azOr0ZpqX2efBrfceeIPpelD7E9SDtKFluufXdI4mSJittiKfkb1kUbbY9EmuYkp722gFOzaG/jbSdmGm6aBAynuSMh9OVn/miDBMgG5Kw9XfWJiWrS9aXHcuRjyhfPq1vu5jWEtBauM6GOR8ixoFg/S5InW8/0MT6uhB1noBZ0y9dckE0/p68zMxUaisCb6zdssEsBPHUlNLU0zEPBeo02iEVYHG53g0+XoQ1ZuGUeAwdSfSADKX3mWhXgQwvAgYsbQjp013kzUz/GhIqJAAlbNolG8xtjFSIhoqHI4knhqbDDD/EsrQjovR3LcCC/ZU3Z1z1NZA22verHK7I/lIUCWwQ0kjCFNuAcYwZJgDO4cTTp1xrYWKvgLdYgQJMToqdGWPub5k7Npci/A8mYFXQk/1QBF3iag6BnWIOyoxS15LGMs4OYpOVYZEVlE+5psjxLWnwlcSMM+0WOG4tMEbszE2aiLpWnPc+9wy7xAtJuWJtxbN7uQBCGzg9hnPB+kJFCqYpbbHfonoWR7mShb7Ayf4fVO0zjaL0/bZSjuY6KzsPI2uyyVoZ68LSKM9SdaGIRL1NVrPhV1vk8OGzObJTTcUcUWgMDuyGMaHRZtSHyvSwdF8BviUe2S+9Q8NcGEUih6VPqoY8lPpOMk9bCX9U8QLkhHsYweqdSMrc3N5o//YJycB3dXPz0XRVvv2oJZjM+/Ldm/viI/OZQWwaN2Gr4+GNPGMromB4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
__get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Rework __get_smap_entry() to parse the range of each VMA and to look up
the field in the VMA that contains the given address. While at it,
stop the search at the end of that VMA, so that a field of the next VMA
is never returned.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 53 ++++++++++++++++++----------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..0c9bfad487f8 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -316,37 +316,52 @@ int gather_folio_orders(char *vaddr_start, size_t len,
 	return 0;
 }
 
+/*
+ * Look up the value of the @pattern field of the VMA that contains @addr in
+ * /proc/self/smaps. @addr doesn't have to be the start of the VMA.
+ */
 char *__get_smap_entry(void *addr, const char *pattern, char *buf, size_t len)
 {
-	int ret;
-	FILE *fp;
+	unsigned long start, end;
+	bool skip_rest = false;
+	bool in_vma = false;
 	char *entry = NULL;
-	char addr_pattern[MAX_LINE_LENGTH];
-
-	ret = snprintf(addr_pattern, MAX_LINE_LENGTH, "%08lx-",
-		       (unsigned long) addr);
-	if (ret >= MAX_LINE_LENGTH)
-		ksft_exit_fail_msg("%s: Pattern is too long\n", __func__);
+	char perms[5];
+	FILE *fp;
 
 	fp = fopen(SMAP_FILE_PATH, "r");
 	if (!fp)
 		ksft_exit_fail_msg("%s: Failed to open file %s\n", __func__, SMAP_FILE_PATH);
 
-	if (!check_for_pattern(fp, addr_pattern, buf, len))
-		goto err_out;
+	while (fgets(buf, len, fp)) {
+		char *nl = strchr(buf, '\n');
 
-	/* Fetch the pattern in the same block */
-	if (!check_for_pattern(fp, pattern, buf, len))
-		goto err_out;
+		if (skip_rest) {
+			skip_rest = !nl;
+			continue;
+		}
+		skip_rest = !nl;
 
-	/* Trim trailing newline */
-	entry = strchr(buf, '\n');
-	if (entry)
-		*entry = '\0';
+		/* Each VMA block starts with a "start-end perms ..." line. */
+		if (sscanf(buf, "%lx-%lx %4s", &start, &end, perms) == 3) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			continue;
+		}
 
-	entry = buf + strlen(pattern);
+		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
+			continue;
+
+		/* Trim trailing newline */
+		if (nl)
+			*nl = '\0';
+
+		entry = buf + strlen(pattern);
+		break;
+	}
 
-err_out:
 	fclose(fp);
 	return entry;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


