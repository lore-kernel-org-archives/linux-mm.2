Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F894606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=IVThJPfF
Received: by kanga.kvack.org (Postfix)
	id 7D3266B05BA; Tue,  8 Dec 2026 01:04:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AB616B05BB; Tue,  8 Dec 2026 01:04:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E7336B05BC; Tue,  8 Dec 2026 01:04:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E508F6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:04:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6BFEF1A0AB2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:04:17 +0000 (UTC)
X-FDA: 85519775754.16.6243682
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	by imf05.hostedemail.com (Postfix) with ESMTP id B9A3E100008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:04:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=IVThJPfF;
	spf=pass (imf05.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com;
	dmarc=pass (policy=reject) header.from=mailfence.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796709855;
	b=3J3Hd5f1ajfRkvmrVeZDHh0+T8iy3zGirne5/TJJYkkuTFt1IizR8AUY3x5v4hq9sTV4dk
	jDb6l+j708QNgSlyFzmF7qabushoxpTOWwQbHV2Oz/L3REzXeVGK6LmxJ2dpa1oH1Pb6my
	QSef2T2oXY8L8TmqL3QmsNgtoNQt7+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796709855;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QGBZLhgpbMUjniOImV8HFKZz2mnZAnZqYJkqd1pByg0=;
	b=t3tkZBNYQmGfWAPAKI7oAjZGdrP6sOtPrtXNGKcsMgDjCxpVsu6T9aM6MUwKzrQxVnizSa
	mL7ZwndvFVL+6oZvUt4XaR7vk609TxIpleTEuFinjty0+hZCBPCvTsVAxzoSdiFOK5c2iO
	aDQ3L2zxQ9Y3rToxUjzXkLbVcFEcf+U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=IVThJPfF;
	spf=pass (imf05.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com;
	dmarc=pass (policy=reject) header.from=mailfence.com
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id A75E2638;
	Tue,  8 Dec 2026 07:04:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796709852;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=QGBZLhgpbMUjniOImV8HFKZz2mnZAnZqYJkqd1pByg0=;
	b=IVThJPfFKLV2082edqA1nYevw/s3HiG4t1ya8Bmq4om/bHLTFrAP8EDHzU8c/5c/
	Grjcyyebz+/i/KojxOu0uCHp3Sv9ZB7qldpGjqo8xEVN5e3DQBkGws0l51Ja4m+l3PN
	sYEG4TXQjVSUoxDdamagW3kdZWMJ1mfAUIlxfNasvwuo6/UspCmYG+gv2Mg5XOTXpmY
	9LAeiHNhY7mKAwxC+Khjwh5wwaqO74QeM3mFxWVulYvDZ7CzENOriWO4y7A2RkYUpoQ
	3urnz/mUn4yRkxWG8LqEBg+x08rvvZj/VrdnfOnHcH3ZNkWpx72Uujal4C+Kgdpdcms
	mMw8n/D/+w==
Received: by smtp.mailfence.com with ESMTPSA ; Tue, 8 Dec 2026 07:04:11 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Kees Cook <kees@kernel.org>
Cc: Rik van Riel <riel@surriel.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>,
	Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] selftests/exec: test the argument block's in-page offset
Date: Tue, 8 Dec 2026 07:04:12 +0100 (CET)
Message-ID: <20261208060257.644536-4-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208060257.644536-1-brianwitte@mailfence.com>
References: <20261208060257.644536-1-brianwitte@mailfence.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: PCm1gBnHNfuvCCyl9NPA/MpYO/yRknbRfO+0INbL5lM=
X-Stat-Signature: 6eq89bkrh9cc9agn6w3x4zc641dcr5zr
X-Rspam-User:
X-Rspamd-Queue-Id: B9A3E100008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796709855-466255
X-HE-Meta: U2FsdGVkX1882NQFNtpeiyBs9E/gwVHYW976gzgdPcAM4wviVTkewY4BcpulUhyz56SL4qInKotZyeADx7xOs1ZDOCOdZprqzPAi8FcK+JZAgE0XAmKm0TM7wZ7Hu/VCfhf9m8SaOrp3KIQhEZ5/n5OyMghwdEJz9c3NxtaJvLm4JRbspporJvWUoJakYqslDZPyyNbKUay2+SE7lnxfDX34XxH9Dwu830EWuW6DmGRkbceXaniW9PpdVLFCJqaJ/FPHTPk23+KiVf3fGog5OQ37ydG+vFZLHj/rhNvTSkW5F93FhyUCax/gJb/ciJ2CSYzU9IErhXsBMTgXF+OvJFRH3V15xYb85kBjUm2Dptw8/Xqab6+l81wqr+8AE5sqIi5jtPzLJVfwSwfltOmLUh6A5RaX8I3o5R/JrxOPR9bbU71AIcCP+1wpl0UnTVIr94qPVahGctbopd1mboLKqXlliLJ9KzA8QTJAKvLRFc+dJV2uCYCrDNtWXQA/oGGoPhEVQt5yp6S1GpbX5wp7X0v9Z9qnSbHGHI1unqfYzbXXX/+dDleZ4uh6LfabeTpf5NSvtPL9soOpXuf3w/RHgl7uypf8ZRwjBw/+W+QyaM00kUPUdm6SHGiF0cClZBrkzspVabYRNkccnFmlN3yaIF4VrmneIl9yIj7lJrt3XFR+oRW1pAc4y9iAWI8J0EAMcJ/N6+dsurEum8o3wC+iZMMDBexYWAo4USetZG+qa1cU487H2DH2i4SeKE4HaKdztNvWTD8/ahOQMwxR6mOcJu0w+0cIyFysnSgNWklpGgUX+ULEZOmGtP1eWfufmiw5TjTq2RsYAr67RMgAhjVlNPQd4k9JxOdBaVDwElCziszODaaFNUPAHo0uIuYfKVL+PSp8p0pA9Dj4Ba+YsLOW7yC1ATrAlnwhGumLiVbd/szPwCcCvz4PAspR7Fs14FHRs/51lFIhdYKiNxntHrF
 AEQ/zLmR
 HU7TAdRMcNM0v+8bPChBQfWfpcrP1u2gOEvx/up0iWMAd854oL+tSOLzo1jSFuAzPU9SPaxXH4lMB7J+QdAqsMF2riRW5WGC/uJthxVFy4CUSfO2J7dpLla6EfEyMp3/6kF0KJD4TJggkZXQwysEWueAQGBAvdhGgBg82p3lXcGsc3xXSF20kYhtnTSZJJENmHR+82cyCBLVei/C6Q1T198oTpYMGVSHqxXTrXttIy2O2vQFirvSREDnkIC8jeyr6sZHWADJ3sT051JFfwnMjaGIFJxF3EBtWxusYkyqpd+cqNYjzgqXvLKv5lxzSROIxF46C6haSjmms7fLZUxe3nYrfQmevmmMcB+LSEwNEd0fTbgwwgd11bQhZsRt8OddulrCWqI91N5dJKCHozj/KpXCP5t3MMaUU4JZhG0q9/HWyCqaogY26TNjPff27q+PDEkz1BDaMcSb1zFFyyfXa436W8BfObfSKMth4eemnfFpYAKNowKO+lSPpF1GhzNas1insIDRDkWmvBd/I3rmYfbZ069o9l7MoZe6cwD6mtKlYiwU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The previous patch randomizes where the argv, envp and execfn strings
sit within their page, under the same rules as the rest of the address
space: random by default, fixed under ADDR_NO_RANDOMIZE unless the exec
is set-id.

Add the in-page offset of argv[0] as a region of the aslr test, so every
case checks it as well. Without the previous patch, its
random_by_default and setid_ignores_addr_no_randomize cases fail.

Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
 tools/testing/selftests/exec/aslr.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/exec/aslr.c b/tools/testing/selftests/exec/aslr.c
index 8fa5929dc612..81d57179552f 100644
--- a/tools/testing/selftests/exec/aslr.c
+++ b/tools/testing/selftests/exec/aslr.c
@@ -45,7 +45,7 @@
 #define ELF_RANDOMIZE	false
 #endif
 
-enum region { EXECUTABLE, LDSO, HEAP, ARGV_PAGE };
+enum region { EXECUTABLE, LDSO, HEAP, ARGV_PAGE, ARGV_OFFSET };
 
 struct sample {
 	unsigned long entry;	/* AT_ENTRY */
@@ -94,6 +94,12 @@ FIXTURE_VARIANT_ADD(aslr, argv_page) {
 	.min_randomize_va_space = 1,
 };
 
+/* The stack moves by whole pages; the strings move within their page. */
+FIXTURE_VARIANT_ADD(aslr, argv_offset) {
+	.region = ARGV_OFFSET,
+	.min_randomize_va_space = 1,
+};
+
 static int read_randomize_va_space(void)
 {
 	FILE *f = fopen("/proc/sys/kernel/randomize_va_space", "r");
@@ -159,6 +165,8 @@ static unsigned long placement(const struct sample *s, enum region region)
 		return s->heap;
 	case ARGV_PAGE:
 		return s->argv0 / sysconf(_SC_PAGESIZE);
+	case ARGV_OFFSET:
+		return s->argv0 % sysconf(_SC_PAGESIZE);
 	}
 	return 0;
 }
-- 
2.47.3


