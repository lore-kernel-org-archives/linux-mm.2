Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B8F4606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IfIBCdmV
Received: by kanga.kvack.org (Postfix)
	id C9E1B6B05CF; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC71E6B05D3; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADB486B05D4; Mon, 14 Dec 2026 18:32:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4610A6B05CF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:32:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B61CD1C3B6B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:11 +0000 (UTC)
X-FDA: 85544189262.26.2C3AFBB
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf10.hostedemail.com (Postfix) with ESMTP id EBBF6C000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IfIBCdmV;
	spf=pass (imf10.hostedemail.com: domain of 3eHwgawYKCFMvGv13819916z.x97638FI-775Gvx5.9C1@flex--avagin.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3eHwgawYKCFMvGv13819916z.x97638FI-775Gvx5.9C1@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797291130;
	b=a7xynnAxfr4JdL4RiQILA7sSEGzEhxkDdCY+hYGY81u9Z6DJEkIcQgf6cGLwFjNsYPlYyH
	bUgT1LpGfieaWVJoRDCky1q7fHprzcWw2SumvOQ7wFq+sYEdH9bJe54QDp7n32rILOqJ4e
	kfPPjmUhvFOgU/P9ui/XKGk9JVy8yF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797291130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
	b=pjUgdARWGuQZxbYh9OLakd2tst79a4j8YyWMJxXx2C8crjC/hiawy51WsHhzXNQxbLmsL3
	Cgyhie36n11l7tKxjfStMIawA824FgIQJR7LMEKemcBeOWUwgADV76jWDtjQxcAwfWuKb1
	2f4Yd6pIAo7srDQsCGVz+D2dnmcT8jc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IfIBCdmV;
	spf=pass (imf10.hostedemail.com: domain of 3eHwgawYKCFMvGv13819916z.x97638FI-775Gvx5.9C1@flex--avagin.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3eHwgawYKCFMvGv13819916z.x97638FI-775Gvx5.9C1@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-84c4dce8182so96574a34.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291129; x=1797895929; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
        b=IfIBCdmVmO7TFP7UvggAkHu7aFBESsWBu85PePiBHWsuUcVHuSde9UGbOUvA/8b2QL
         9CaVsE5tuAa7jdrw32zVoyZNcsB7OtaOjQbX4HDDUxR/TbEvCOyLQdJcqMPk7bVzCw0e
         uh0s+h85Otrc1qlHfVfUX5hBUaOyz0g8EB++l96jt4XKvG9/RuqcTKi89YN0pG0HaQjb
         eKCy5nvj5NoJ6XCtOG3AHModJsY7h4+gPSNMa2Xq8LheOHO+ONe5c17li/QN4RBVv2gN
         4PfE2cwxnzaqRJ4oJxJNjGX8Dgaa4sWoHDiwBfkfAdDLmEYOOGPSRDtUyn4kCJyH7X9t
         GXtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291129; x=1797895929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
        b=EOcYLDXz9xD7jZ70ZgvHzb6AGNkCPwxM5kODvEnLkO2ELhPDYU6vGZoF6mp3e54qcl
         +6yUVq9C9f3ZJhFQsAzc/I1ddtbEQbM3yEdZ3HgEdKHEbWchpL+bIMSJCKF0yZA3JB3h
         2nh+RaDPDB08KME9wclJ7lHJZjgwSx99qZQDGtsZmKHOdDpy0UcTTwYLp93gjy3bo1x3
         h869AP8Z+OFVAQmFuH/GnTndCETxk9jpRTuNLvEDq4eFBOOWiw8b8kVMCwY8go4FmrTc
         CaI1+iGAdBS+nstLe5LeGeGFSBrXVB1QwCrVJxJgv8wQuJHgqQ7zHlvUv/KqNkhWz3vn
         KGtw==
X-Forwarded-Encrypted: i=1; AL+hErFFBbcciieMM/V0fcjRJbwvbJzXjTBxBXNxfbS1b5+5rFyH9aqpgtvI2xSOLSA1qkUzI4fBTQOeqA==@kvack.org
X-Gm-Message-State: APuU4Z+iZ8OmvzAaeUVdjUhVdThQkzPqR0bTG6/d7vJE+bQL/Hj1rYwg
	zOZh5T0K+XZvsFzBTe0GGpC9Ubx6cMPil0nC6BEORYBwf/09LRXZlSF8H72PfqCr6TCJvc+mv1K
	qvtO4Rw==
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f032:b0:71c:602d:16fd
 with SMTP id 006d021491bc7-71dfa1a1e5dmr313864eaf.52.1797291128501; Mon, 14
 Dec 2026 15:32:08 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:56 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: find the VMA containing an address in __get_smap_entry()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EBBF6C000C
X-Rspam-User:
X-Stat-Signature: 945mqw5is3qph7i9htn6oto56dfzhg67
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797291129-846820
X-HE-Meta: U2FsdGVkX1//TTMmF6iJaw+XMGlmgBKsKQiplGPwUr1EX0+I756kYRdSadXISwuWwDwxLk51blNaq3DMcCkQ3g+t+idIMbXWTWPDI6yfqjItFcGkMk0IA1dlMnTWuNqQc+eAmkur0UY37fDQrU2jvMwzo1771Y28zvjIjKPIQziYoNaL9BA3jcHkiSEMb8w8UDVWjrAH9MRbykGq0n3eQXEKEPVEYNP/RLgCzhVhGvglgk017AQCtVbBXmZOAxIi9SyWZQwZHTAOonZyJ2ZW4htDhyxWjClx/Vaa3cP/tW2QUpbvh5Il7Um6MgPFt/HpXzxe50Enb6jssEkk9skG/onfQ7Z4xym4A/LRU4k/BBLDcrzQqBiLQcxAqYHB5c4otFhZXkawy3+0B8ySPLPpSNNbcQCLh0iTcw5+3insYEYCNmOW05YCkrb1hXSYkyyd1YkVGOqdmOqtMdELfGVNZ2MsXPxvNUvWqBK3UQm0D6A8edZMZZXUMHSxx0kIZwoQGh98GeEKwUB7oxvMcw/BR1Gbv3vuLOA/BhxSsuZxjcTv7p6hC5+0PS7qoncQDwYbjtvJPNOruwxi8O8ragYpFWovXPG7VOXgj0GibYhMrF/5B4WEEvXD3Y7j6+kbEALms/+PXDr3d5jSQ5BUaiF+7VKjB7b+Jp1bXwR0Tu5xfIkATkQ0SuoCLzfYNBJ1u/7QVjkAYw5EyoMw7jSsjxvwcuy4pJjy+9WaCuY/757IiMGOB8gtLivM3lflR5QOoJX38jWi3+vbzE/AYRLTpoCQUWU5/Cj5DXuxxiUhsONGD4b7L5f1VcVVYl++D969u7woiPksJB1HldIV3kchDJy1XTHDP/2e+hM6vVm3aYP0Bp1CLkdn+qz0rc2M76l3D8FQTGsafyb2cj36Wf8Ug/OjPQ56yrssNYnmPKq70EQ1NkeCnhW0n9tGns7OAthelM4efgIbw9YdBc5fNjkkjUt
 D4KBR38K
 8m0pzkwP2LS1RAAa5M3UKlaYya+ZkZb5sF5vgUDC43/mthFI2GriHuon4MBqUb0jxZ93HoLuzeSdns/s9MPePqTx56Uzbkl+26AWvJ9MoIP6yeVPEkOkOFENhShnlBngZhZqfk4j7v80tpoYgJGP4nXtKL2QSF2M4ErJUxph1wgbUi3zAHRY3jOpiBeQRf1jjcElswPuLzx0dvW9BonxMUL8UaUqr0KHvIJrM7EWV/PXYPtcAObcFkadSaSaYsBpMAkCj0ZBBMO5CsbbOh8KSsgD3kXqRBt/QhdR/mNnCecK+mYI5xeGg8jIm0Zo6cnXTiWKr+kT8UelW3J9bTo3mzGr4GWHEac0NAjON8mi9ryoW9lFBJjFkfvvTuvUIzFQx/3sPIGHJIm2TKTib3f0J6HH4MxY5cfJ9y7bHMQ0QyOBqPfBVKvazkk2Gjywzw08A5q7Gikl9nquZ8dCE7TLGyEKU/nn5xl0I7Vklto6ttkagSTnnUZRnOjvJhg/nER+SgoLQ6zfqXelfVFWoMBKJ+sPPQraWQBdRGDCLittfKDW0CRqdlozFLxWcyi4D9D/5fG0h+RNCfMnz+Mft1Umn0zUW/rJv3RJvr7BYzwseOkNIYSmxsnH6enrsmtpYbYW2tMNedKPFyaKrPxkmRHo4n+g8GvW6EB5RWAbP+dvP8GW+gPKhcP6nvXtO+BRTRfU8JG7U51PRrdu67rKzgc1GgDyjlYp36nx5uxLiMyI6COzthFlutm5bRn61f49MQ0e5UdcC52FCEAsieOh8f0+tLxLohLS6RSnSWhhSuXivbUjrfXGDzJCk11r1f9CWbpp8qUWwcVIMJjB/u2Q1/as5jfspSw==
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
 tools/testing/selftests/mm/vm_util.c | 44 ++++++++++++++++------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..1bf127058f2d 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -316,37 +316,43 @@ int gather_folio_orders(char *vaddr_start, size_t len,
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
+	bool in_vma = false;
 	char *entry = NULL;
-	char addr_pattern[MAX_LINE_LENGTH];
-
-	ret = snprintf(addr_pattern, MAX_LINE_LENGTH, "%08lx-",
-		       (unsigned long) addr);
-	if (ret >= MAX_LINE_LENGTH)
-		ksft_exit_fail_msg("%s: Pattern is too long\n", __func__);
+	FILE *fp;
 
 	fp = fopen(SMAP_FILE_PATH, "r");
 	if (!fp)
 		ksft_exit_fail_msg("%s: Failed to open file %s\n", __func__, SMAP_FILE_PATH);
 
-	if (!check_for_pattern(fp, addr_pattern, buf, len))
-		goto err_out;
+	while (fgets(buf, len, fp)) {
+		/* Each VMA block starts with a "start-end perms ..." line. */
+		if (sscanf(buf, "%lx-%lx ", &start, &end) == 2) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			continue;
+		}
 
-	/* Fetch the pattern in the same block */
-	if (!check_for_pattern(fp, pattern, buf, len))
-		goto err_out;
+		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
+			continue;
 
-	/* Trim trailing newline */
-	entry = strchr(buf, '\n');
-	if (entry)
-		*entry = '\0';
+		/* Trim trailing newline */
+		entry = strchr(buf, '\n');
+		if (entry)
+			*entry = '\0';
 
-	entry = buf + strlen(pattern);
+		entry = buf + strlen(pattern);
+		break;
+	}
 
-err_out:
 	fclose(fp);
 	return entry;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


