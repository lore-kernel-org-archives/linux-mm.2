Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 009BB606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eznUHqMr
Received: by kanga.kvack.org (Postfix)
	id EFE3C6B05B0; Mon, 21 Dec 2026 16:53:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAED46B05B1; Mon, 21 Dec 2026 16:53:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC4956B05B4; Mon, 21 Dec 2026 16:53:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B3DAA6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:53:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 320C581715
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:53:26 +0000 (UTC)
X-FDA: 85569342012.28.DA6DA99
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7AB7DA0007
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:53:24 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eznUHqMr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nenkov2004@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=nenkov2004@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797890004;
	b=hlAYzy1On7EQ4uZQEprK3dc/14Eiqw7Jq14bjKnaXJIu2RmDqzQAalllgOwi1H4Qju75PK
	Kkn/A+KA55vUYQ2egl9TH5JiYe4PQFYpwEYvsLYKkcGYWlg9qsMayDQPCBX5VwGoWYZr6v
	bqV/2i06z4qbX+6p8wfL14pQSV6T3UA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797890004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=DrLdmlSAGEmpbro5OkfTBZkc8mck3+FuGMhIk77/Hs0=;
	b=QVoMVKjij4bFt+9pGCx8c822nuG3eHVjq2jOwZu164w1KCUL54xRiIGIr9eL/04U4t42pi
	92keP4lckWioV9hFIGwIVMtDldEvT4Fj6xEuoLJhDTs+ArfJq8p/sd9wn4sI0FdNYaMN6B
	EDZ4hTX64DyGNG19YtK8POYTZmgKgPA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eznUHqMr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nenkov2004@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=nenkov2004@gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so1721415e9.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890003; x=1798494803; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrLdmlSAGEmpbro5OkfTBZkc8mck3+FuGMhIk77/Hs0=;
        b=eznUHqMrPNteW7EDF9C7rDj4Ow1NlKaC5w32Eh5v3lhpmqzXjFHfpF0BbD6Mvpyw8m
         Sy8WJyvC6TZ7nLPk3s6RTJLu2nrcZjJOIOtP80EotiuZ6YrcO8Hr3W4va3G4ksNbDEGq
         AxwKUR25VKHQ4samhSFkBnNNisv2LeZ5uMOfZ1HENkCvDmAs6NEsne4N2lm2U9KdZ+xk
         d8tge2/rCg4HWBXmsYe8Gq4PzAEOywlD9TaNL9NPrlIWRgOWj2sj6rb5dkFZhZGg/LfM
         hKLyyQ6Brq9xuxx1KF6L4Rls5W4EvKhsN96APBFYo5PnpELhIDyGViutJGtR84mHmKQH
         eIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890003; x=1798494803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrLdmlSAGEmpbro5OkfTBZkc8mck3+FuGMhIk77/Hs0=;
        b=RlVUHT8hkDBrV8GnAGlDcp8AYZQ0eAvzHWz9KrRCePci0x/QGREaooHPDIYdWI6FLd
         IYSfcAlJHScODhhvcZXvSujBI8xxjY2Kmu6B/s/IXvgJwp5jErBBFTy24Dk15KQbInM8
         TrFp82efGieu+B9VvFye6Ijtn4H3kmvjSzuzg9tGL6Tp0XUEXVp7UqFhrXMmK8V8tuIj
         c2LpFYAoIs87g2sApwgnoYt/W/QFyClB0Zm0VTOE4GVbrHTR8lxFcgjRT0QnUx5w8Jgs
         kVYNsd0X1gUWt5ltK30cTisFcYjp8HUB5mirYmrmZmaB2CFcBLCuboUObpA2T7CNuCaY
         YYOA==
X-Gm-Message-State: AB4q+uHA3w0PvwMhcGU3+wcLMRbpaz4DSvsKr/9bqtae41z6/qqGifoO
	YiT8RyEZgNy6LT0djDBJHuLsxHyPHpogGwgZfZMP6WwQtW/9ZArVUnzS
X-Gm-Gg: AZFdTZdEadQ1Gi6BMH6zExCs6vI/dX45LhN7viktE+tpu40NG6gaHZ2t1iNh+dyo70i
	UfT04XUotMpm3cHAItuP1V1VAzUnTeSp/3pJI2S16TEeIozEyxX3lqHq8NHywYzw/2I1c0Jfqlk
	5elJtXm8n5S1Fp9dKWKc9XD6u1JjZVuUFzDHUsJZXIn31VE/Azgodgnh3MGYpgMIebVLRJzIypy
	0++Lh0hHE0J5futpNF4cm0ocyDGyZTl96JDQp4ctkRhLcJRwCbVh/Lfk8OkwcVV5Fynv9B+U8m6
	d2Xbz0e3YmXJU0uJxOLlwxlNyFYqx7/ai2qOInfBR34ttrzmqAbAvyyG9fjWqI+EGMFj02AJfJQ
	E0+4CJ0iFHsgYyCioUEK98sJhwSKzeRql7OcCuW00CZTxeQ4uLZJj2zThTolZyaK7koDah9dt3O
	S75ItRVDQNfsrZ1w/OT9OarodDNqz8AABmLjwyKXw+K7QqnBA8WFXNC9uN45Gu0YJ1HgHdAxIN1
	Q6vK2HZ4c7u8oy1B0XQIMQDmGx+qQo3rjrRIO1JyXgNtpaHyEgtS+B/+I3Ao+5m9ijkUFJZuVyw
	1AeZJNLFduLg6DeorT72eMPcqUCc22zOwBuxS35tI/mnTojBFEFS4wO45eMVT5wBzFFpAY5nJaP
	KGOmks9m5ghOAJNIWSA==
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr1611795e9.25.1797890002808;
        Mon, 21 Dec 2026 13:53:22 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm149024775e9.5.2026.12.21.13.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:53:22 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: kees@kernel.org,
	shuah@kernel.org
Cc: linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2] selftests/exec: check the relocated AT_ENTRY in load_address
Date: Mon, 21 Dec 2026 22:53:07 +0100
Message-ID: <20261221215307.784304-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9jdj4o48qe3omq4h73jbc3ohbco9an6s
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7AB7DA0007
X-HE-Tag: 1797890004-719442
X-HE-Meta: U2FsdGVkX190ymirSw/LDgPjUGwSm61lLUouT/PnmCknCzbKSGGHOvtbmqxetCKGwoepSr2ydr0HT5s2jeNYVh+3UVEVSGHCx95sSttGGJK5DOKPgKdwwdS+rg+U1lG8n3iLOqHwnA6Vad2Da32X5zrKVGcwslO1IfEh0GEz40BtMKBDvuLX0gpUtdnIZFb17XeeZHnJcG63DOSf4jCxgZMrPe52eDIH6yO0loV1rrAhcOQrPnqI2XKrif80o/bHowg0SnpHSOAH8xLK5cE1VfoA23+62Qr9gVOfR80uRouG/m3k4dULbYvMs/cIwdf0MMl+8RHBDoO+1hoIsfzbH2iSA6nC+sYSQLOcea6KPXYm4HxuVxpqEta1qh9mRC6odA3zJ9fWsBf9ctrmYfxdy0AAlUXFRDaHX8YskcJ9NqG0A7zvunuua9Na6Uj7PSnGzaC7ScwVTVdbMMh5m7D0jFWlXunGs+b0TZjH94fIIeMmO7z3V6GkE6pUn3PmfLXTapyGxtGiFvxC9v96U0+mG3CBD0PJKN0Gpoe63RKJmVqwKUKi2fxFB2btMFC4PzbK2Tj8Z9G4uXRJaqJ2TIqeN4Aavxso+vCFNkkK+gNewkJ+MccncLy7olRLlP7xaDKR7F26xCvxyZ6BRCjClDFcuJihI9KNDCKOIEPGdiz8Z16IbkqntWtcYsyjaKP/BxHTpY+YRepw5gOJCn6mS8wjdBIwYWWEsscOdb679tMAlHEkcG7N2TKYBtSjSH3xYvCe/BfBaV7iOWHMbbWkcaZEXyFve8biqa9yx+3i8rv0t0plUjdZff0Cr+hiEmI4/OnSIRBZsvqoW0f8HFEaz/56twVQFkuUqrbULbcq6PYClKGYbOIeMm4I66zU5lapteGl4udNsE35QwyrnYKpMkRPfv88Qtvuvcht0jYNwk1nRPboOmpcCobdyf7YouwmHuOh9uGNi6NTKw/Rwt1EZJy
 vIdI0B0Y
 PtmxkZxw0xqWFJKpsoivwDYTjTlcYtyS6oPt8qfbBPmoY6BJETK4wCLAd00pyJMpkPikliw6sg1UVSs8Mr8SbdoL5Xu55TDj36ok2PkBce6AObF+zG8xpSSJ92jBKtoMj1+psoymYefO+I1k6/DMRXb2huEM4G0EZrxkzToFrmt5Rh/9keBu2pC7XpqXCI6E6PplSwrc7XL59UqEVnyTl9ngjLYUFiJjZgOi4EXGnTyoNQBBqgp9dnmfYW6NcaGeLlwF4t6272x73LZxbdm8KNUG3BV2z46HIyHfxT2PIIjRwOrOoIzw4+liq4kmySmxwzh3NeKYaDzdBdFzxsVp/ixjU3XaicQ6Mb9B/otBvdCMctGAZtCQF2v6fHhtRnmPwjO8y+DXvlTZltahd16VXQp4BRDPuvUy694gIvig0Ius3hyMHCABbGw+zxZReGbC2x1GmsrwPZiP3Oei6hpwH9Q70+bCbJuI/UXm0uj0SUnUI94VN6ZSqHVuP16ksulBFpcO/p266rk5+LZP7qeRZSiA53Ml9iN+EIplz77YyeuKSjlLpclzGdVCjyLEkoEuSNU7P5GH/tCv+NebQCG+iMZqqFHaumv+MgkpaOAVhY05W+9paW+l0Q7CLM2D+i8VhsncFEfK5LUBi7+/KCuzpJB9V8hkeqH9oTWGy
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
reading. If the ELF header cannot be read, report a test error so
that all five planned results are accounted for.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Changes in v2:
- Close the executable after fread() and use ksft_test_result_error()
  on a short read. This reports test 5 and still exits with failure.
  Thanks to Sashiko for pointing out the incomplete TAP plan.

v1: https://lore.kernel.org/linux-kselftest/20261220211637.367431-1-nenkov2004@gmail.com/
Review: https://lore.kernel.org/linux-mm/sashiko-outbox-283333@kernel.org/

Tested on x86-64 with the sources from next-20261218 (1c7085b7b1c1).
Dynamic and static PIE with 4 KiB, 2 MiB and 16 MiB alignment passed
24/24 checks before the patch and 30/30 with v2.

Separate test builds used linker wrappers to simulate a short file
and a read error. Both cases produced four passes, one error and
exit status 1 in all six variants. Denying access to /proc/self/exe
skipped the check. Altering AT_ENTRY by one made the check fail.

 tools/testing/selftests/exec/load_address.c | 31 ++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/exec/load_address.c b/tools/testing/selftests/exec/load_address.c
index 55fd3732f02947528680b169694e6d7266d73422..0464c9e529acf57d04886a71983cda7cbed91aa4 100644
--- a/tools/testing/selftests/exec/load_address.c
+++ b/tools/testing/selftests/exec/load_address.c
@@ -6,6 +6,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <stdbool.h>
+#include <sys/auxv.h>
 #include "kselftest.h"
 
 struct Statistics {
@@ -47,6 +48,33 @@ int ExtractStatistics(struct dl_phdr_info *info, size_t size, void *data)
 	return 1;  // Terminate dl_iterate_phdr.
 }
 
+/* AT_ENTRY describes the main executable even when it has PT_INTERP. */
+static void check_entry(unsigned long load_bias)
+{
+	ElfW(Ehdr) ehdr;
+	unsigned long entry, expected;
+	size_t nread;
+	FILE *exe;
+
+	exe = fopen("/proc/self/exe", "rb");
+	if (!exe) {
+		ksft_test_result_skip("Cannot open /proc/self/exe: %s\n", strerror(errno));
+		return;
+	}
+
+	nread = fread(&ehdr, sizeof(ehdr), 1, exe);
+	fclose(exe);
+	if (nread != 1) {
+		ksft_test_result_error("Failed to read ELF header from /proc/self/exe\n");
+		return;
+	}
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
@@ -57,7 +85,7 @@ int main(int argc, char **argv)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(4);
+	ksft_set_plan(5);
 
 	/* Dump maps file for debugging reference. */
 	maps = fopen("/proc/self/maps", "r");
@@ -101,5 +129,6 @@ int main(int argc, char **argv)
 	ksft_test_result(misalign == 0, "Load Address is %saligned (%#llx)\n",
 			 misalign ? "MIS" : "", misalign);
 
+	check_entry(extracted.load_address);
 	ksft_finished();
 }

