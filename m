Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F60F606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9amE2WY
Received: by kanga.kvack.org (Postfix)
	id 430856B05B0; Sun, 20 Dec 2026 16:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E1A86B05B1; Sun, 20 Dec 2026 16:17:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D0EB6B05B2; Sun, 20 Dec 2026 16:17:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E71A66B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:17:36 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 53B0E1C4EB3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:17:36 +0000 (UTC)
X-FDA: 85565622912.06.C5A5E99
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf11.hostedemail.com (Postfix) with ESMTP id A1DAE4000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:17:34 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o9amE2WY;
	spf=pass (imf11.hostedemail.com: domain of nenkov2004@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=nenkov2004@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797801454;
	b=cYZFpy2iEQyXlflYE+US39VMSwnSYhMKYdc1nklaViOdeGz60M/kHfqDLxUJd4UNm8EbM/
	M/BeDGjtN7y8sZ8bd+NnBRGPEUCYdk4CGBsRy7Gu6e8x1BrkeGvgeu+3HLHX6TDpwGRtaj
	NkOZkABlSzvzLXSyGmlpwoyyHpsjseQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797801454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=p23IyHPcJbdUaHSD88jleGZze+VFHZyeKvijlMB3FKc=;
	b=VGb6v+hEkFDYdSljssVrKVROE7tWZLykVU8/JSH5mF2dCl/Sb3ddwsLpsK452CXBjVVqER
	kFV96lOJnX2J4BYoHCq0ep2Ls6BriUZwNNT9QwX1DAZ3NvZxVaNEFiNIy6zyufzCUA0W/Z
	lrQvgGzCQmjGQ0P5BnALK2ZtGyhywrc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o9amE2WY;
	spf=pass (imf11.hostedemail.com: domain of nenkov2004@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=nenkov2004@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2342185f8f.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801453; x=1798406253; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p23IyHPcJbdUaHSD88jleGZze+VFHZyeKvijlMB3FKc=;
        b=o9amE2WYOzz54YUV0fDZHUqA+65IfuHDvLEiV6aW76Z/Q/8b1lKQxZCEu647FoODvy
         xQ1y5POW4IVLQYXRhcvdrFz7lVbSp7m4lhklyVGUf6ZDUD6pWqCHjliAibjfgQM/kM29
         wAwQ93VJlP0dMLLtVLAVIfckZD3J7pS/UF5uDbaw/KOl6yJKAfC+dtecBluzleIWEUU8
         rIvmifyrye4ngraBZvIVyQsGvd8WeZ6C5wx5nb83KZflmeSOj0YGjgRfQQU9zDxRi2FA
         cEo4lWtBHrR/+Ij2zx5e5QDDjCL9rXJVNXk98IZo6Ie119oLH+ef/avLlYgX4Hl6gTqg
         15Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801453; x=1798406253;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p23IyHPcJbdUaHSD88jleGZze+VFHZyeKvijlMB3FKc=;
        b=knfOLeOjwMoQwAU9N1FGzga/FoZSeBAfKL6zesg3c61PZL3yLIXIsyQKPROBLTENV4
         Ij9rdAfL+hhJHXURaRAOdRrBMZDFHUCZiklNdRXcK7KlRoyzr66SgQlG0B51X4xdjMQK
         z2CvaM9vrNE6qPvaQamUPsnB7pjFEmKxp+yVaRHkWt+SR/GnoN5z52QhrSZmGar5RO59
         mXpmZ0d88DFNDfVsPUu9hT3GjOkOWEBEmZTW/JTmm5I4gMz53+Z4Kyy9Lr4PK2sDj1B/
         DoSdVNZzo1UZyDg+6S770JmWUzV+54uQcLHFL40E2X0cYB1FBGfXYztq9ayZVtzmocm2
         Nzew==
X-Gm-Message-State: AB4q+uFOL3DWVPSmB8dDkuN+lOyU1t4OEFA7OFSj7XrlDiipl8LVkrET
	bC8Q1Ursglw+yIM2S+XSox9CA8n5OCWLis0KNEWuzU9xIz9Q0YgoaSxc
X-Gm-Gg: AZFdTZeDW1qoy1/ltmxwP3V+cKKiqO0LGaCSDSHzWBl0f9/r2F5/AhN5liWTHUlgPAE
	szVq4bSDS5QOuFTsqkMF3iC3XhQeKyXtyths+3IzeAusT/eExSEtATcxcpmdw4EgmiYQ3t1Uufb
	/ozLGT75LzGsyuEJeSwzGYZgmRSvgGD1nm32Oq/wmqlDwNNvdw/UDcg7VQjVd1qmK32wheA35TU
	QjJGkxR75RHz46Y364gKhxjThp7+0nRIqKSRIib5At+6IfhAUW+eMsItaVNLf1tGxsQ84Ky5M6v
	pHItQY/im9IKUdeDKApobCVU22O8nGR6Na/lv3Fz+S6cGmZr3AhGYdlPJoG6fXq/A5mrrGtx5E1
	QBnt0614kVVewxnLx50E8+tz/KX65dj/Yb4e2EdQY9o+Ti5RzADjXof8kI7wJAn3Gq/3aDJ6Wt4
	JzkLTops3oxYZcQHwRsndoxcwQkoynTXgn+V2ddCtR8qXseix0VqVc4BKZZTQ19itSd9f5Y/Q3w
	OGaQWqCffNH3wLVtSzOToKyqi/kEVuWiGAcD1G0XX43HGyK2nD1hFmm3zrLUF9hKeqpWunAxPvY
	4RhRUnKpn599CpYBaru8aPJ9gd3xe5CaVJoHi+nDxwMXp04QUE1plOaaUjYLv+iUOB+vFEpL
X-Received: by 2002:a05:6000:2484:b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4eee1322f1cmr8257489f8f.12.1797801452943;
        Sun, 20 Dec 2026 13:17:32 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm10101689f8f.3.2026.12.20.13.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:17:31 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: kees@kernel.org,
	shuah@kernel.org
Cc: linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/exec: check the relocated AT_ENTRY in load_address
Date: Sun, 20 Dec 2026 22:16:37 +0100
Message-ID: <20261220211637.367431-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: r69b9fxaeto3zcxqey7w59xdptcuh8ff
X-Rspam-User:
X-Rspamd-Queue-Id: A1DAE4000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797801454-866908
X-HE-Meta: U2FsdGVkX1/QDo0KBIXs7yWpl2XXdWWNo5A6W/PHnv96ka8vkDPSPFVSVCh1kLjJhw9ajEUw6ZvD2KUar+CxaSmcCYS+NM/ejxPr7YqouxftQwlZAH6Nl0nTXiknLajhLcdpkc/ZUHeeCL7WhYMswhamqFGr+0iL/LxHUgKOXq8IvkmIPvlssn5by9FdoT5Et+qXVdPW3ytgzHqQdCNhCW7Zt10myyfAgKGlAYsusx8HgSOwbol1JyjxEc6F6exfS3eH3VtI3drFX7IeKDzeeCs6ht0xSQ7LFCTBozYE1BHC59yoqyh64y8hb5JHhKeMKatSHjEw1N4O1M/jnzU3w6QLwIYNH0p4Ue9Z2990yPjOXxuokmMXtBM21MSAj5dyjuJj6ZSpn1SWsilFRdLeZ4MAoeuVOoD4Jzum9Er62n3JW8CwgZYKqIYbuo+SgtLfzamcqPE5SpeYfOwQejzsGNLuDW1B08K4pmzBZ0qj99MGhoz1/6jm+kjMz4tAjwAIP+LNvAtWE9g+rX3D+FhWN5nZFzNj2WXdk4S8AB9fhivXdW0R5D3hUZu+tcIWlwEwD8uAo4iB75kI5NIvXsIflHo8DEanbFrPWufbF6wHVNXlaPCZXx0jsYqpTgt3MsQBG20paJstzeTWTQpouaKr5W19aQeEAfvFJt6Ee5L7WB0kK0KuoNNlrqtcdcKpkfXEgi6Wt8jb3XgIGtJCi1Id180YJo+7NBGzPynEqXTlJJP4cS4QWs5lrS2rvwbbYyfhimpTiu0+S84sIKrEm6jxIt83sGiesgjK9F7hPS0onYJIUTT82cs49p977duxtgWIJpsO2oEQ/8ioRAeZ6WFJc9KT1QcY8jUiiWTI1akmorbW5gO8a63DSIEfnri8MoGTu29kyzY/DQFjDdamzayvrALGfthxacgM9T4sVVwjr9fqPcjR3l84Al8xVorRV9vrN0ng0PkXOkZqfQ1vhuv
 oVUzCFYm
 9NuX1wZHhUA6nzXz5Pys2u6qxqVk5LEJU4lKd0zn3SdBBBHIjHymbI0iqVT1iR5jwk02Ig1eL4nm6+BuzxBDSWJ6mNqnZjqsjPMRWd/g4L/ltLovIa9q32mvez2munuLeFhuAK5z8hGzLnpYr3GZHkrR7NbcNrpPs3sliw37Hfql5GL9ylHhURfc7iDf82MBqsMoZHf3eTUjQAx9avf9w/i8zJ/3XEHads6xqm6y7qNhKHCpm8ulsCvFplpGRqnyBDSltR0H3KzYGjtzOm6XVks/79EbB/DApeBNv6ZMx52cz3pleVtglb3Sdi2vDcI0jQH4oaLuKcJ9zImCd5jCgMJRKUf+VHi+cRgFJdZavXbg24NXWvvlA6NR0aLTJVyrDiUPz/AulFolkuT1PW6UQJ7Pyiz48NlaiDGFau6FZhZzlaayYwspq6DBuNhrYWv4IQZvZX4JbEiIamyyXDH66SV4v+z21uT99SiIPQWz7H63zaccXhXWoqCKD3a1NKcYg4y6JHC6r+XLgR7SGIRgT3xTZcD4SecZPrDRSMGC6mfDc7TXslPplWszSTM97/qa+6U5cXYIGjh0aOY8Ic/3+x975SYuRo6xrEqybfuphsPK7bWpdwvH+FnoQ7NYEmFkOJiNw5gNl7R3qUzCvB0QtSKjPQlbOnM+LD9aPdhKwTjKQysU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

load_address checks the alignment of the main image but does not
check the entry address advertised to userspace. An aligned load
bias alone cannot tell us whether AT_ENTRY includes that bias.

Read e_entry from /proc/self/exe and add the load bias obtained
from dl_iterate_phdr(). Compare that address with AT_ENTRY in
the existing dynamic and static PIE cases. This checks the exact
address, including for binaries loaded via an interpreter, without
assuming that the ELF entry is a pointer to executable code.

Skip the additional check if the executable cannot be opened for
reading.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Test sources: linux-next next-20261218 (1c7085b7b1c1)
Linux 6.18.58.1-microsoft-standard-WSL2 x86_64, GCC 13.3.0
Dynamic and static PIE, 4 KiB, 2 MiB and 16 MiB alignment.
Baseline 24/24, patched 30/30, no skips.
A local +1 mutation of AT_ENTRY failed in all six variants.

OpenAI Codex assisted with source review, drafting the regression
test, commit message and local validation scripts. The request was
to identify missing coverage and check for prior submissions.

diff --git a/tools/testing/selftests/exec/load_address.c b/tools/testing/selftests/exec/load_address.c
index 55fd3732f02947528680b169694e6d7266d73422..fe82d733ab96000c11470ac7cb5bd4272b981e58 100644
--- a/tools/testing/selftests/exec/load_address.c
+++ b/tools/testing/selftests/exec/load_address.c
@@ -6,6 +6,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <stdbool.h>
+#include <sys/auxv.h>
 #include "kselftest.h"
 
 struct Statistics {
@@ -47,6 +48,29 @@ int ExtractStatistics(struct dl_phdr_info *info, size_t size, void *data)
 	return 1;  // Terminate dl_iterate_phdr.
 }
 
+/* AT_ENTRY describes the main executable even when it has PT_INTERP. */
+static void check_entry(unsigned long load_bias)
+{
+	ElfW(Ehdr) ehdr;
+	unsigned long entry, expected;
+	FILE *exe;
+
+	exe = fopen("/proc/self/exe", "rb");
+	if (!exe) {
+		ksft_test_result_skip("Cannot open /proc/self/exe: %s\n", strerror(errno));
+		return;
+	}
+
+	if (fread(&ehdr, sizeof(ehdr), 1, exe) != 1)
+		ksft_exit_fail_msg("Failed to read ELF header\n");
+	fclose(exe);
+
+	entry = getauxval(AT_ENTRY);
+	expected = load_bias + ehdr.e_entry;
+	ksft_test_result(entry == expected, "AT_ENTRY=%#lx, expected %#lx\n",
+			 entry, expected);
+}
+
 int main(int argc, char **argv)
 {
 	struct Statistics extracted = { };
@@ -57,7 +81,7 @@ int main(int argc, char **argv)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(4);
+	ksft_set_plan(5);
 
 	/* Dump maps file for debugging reference. */
 	maps = fopen("/proc/self/maps", "r");
@@ -101,5 +125,6 @@ int main(int argc, char **argv)
 	ksft_test_result(misalign == 0, "Load Address is %saligned (%#llx)\n",
 			 misalign ? "MIS" : "", misalign);
 
+	check_entry(extracted.load_address);
 	ksft_finished();
 }

