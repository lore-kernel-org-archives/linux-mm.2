Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCF4E606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=C3+wirPs
Received: by kanga.kvack.org (Postfix)
	id A46306B05B3; Fri,  4 Dec 2026 03:03:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F73C6B05B5; Fri,  4 Dec 2026 03:03:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90CF36B05B6; Fri,  4 Dec 2026 03:03:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 21D7E6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:03:09 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B00D340285
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:03:08 +0000 (UTC)
X-FDA: 85505560056.27.4669120
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	by imf09.hostedemail.com (Postfix) with ESMTP id D0CDC140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:03:05 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=C3+wirPs;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf09.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.204.34.129 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796371386;
	b=mJcTPdihgKVHmJ38ETrsvMoqt18iWVM8fKeoQvfm+gImdtP8hl34lGkEW8G7oie74/60jQ
	R4UN3QV2cwU85UxiuoNvbd99OZUprvGeYmQWtL2HncMKBT3ChY8rmDLgxNnOqJMF3PONHh
	HnXdyflqnXDg/OIVOQJbG9YntpgcRTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796371386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=pw0Sew4v2OG3uEVUwJKSQGRhS4IG8Erj+VmWFkIt1gU=;
	b=NLOjE7uKDo6Wfydw8V+UDyNkQoY6GAgr6HnF0C95mhK8pUxRE5ai8DRMMlIBYzHQQ4zGFr
	hisdqKzKgf7S6Nh5r5sAIyhdcLDakXymf3Zwvom38DK8oKXaE71r6NAIm0HJCTGkBcVf21
	pnjnymzy+J4UVXtEgTRYAmmKlZOZIN8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=C3+wirPs;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf09.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.204.34.129 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796371372;
	bh=pw0Sew4v2OG3uEVUwJKSQGRhS4IG8Erj+VmWFkIt1gU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=C3+wirPsvLZm3l5e/Qh1D7d/baN8Y0vG3MtVRQA8mVKzqRqqJ9P/59NjHPqNI655X
	 4b9XcNp1cZOX7KTR/IV5Ve/fjsyxlRdFOFcxdBf9AxJnm04HasEzxSwOS1yUmeLBUk
	 g18wLc0iJzwG8q6+3OBPGGOpPZ9XOnzjxswZI2e4=
X-QQ-mid: zesmtpsz4t1796371369t41ff3c79
X-QQ-Originating-IP: M5Lr7wCU64fR+ejzM4F0UH0kXrvNNTTMLYEP0Dbriko=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 16:02:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 471477609753487393
EX-QQ-RecipientCnt: 5
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 16:02:39 +0800
Message-ID: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NokwFPBVxtkFee5bKhvUPhEcKSMzBwWl6ik3JkOuwY7imbFmZvtQh1AZ
	+BST+9wFxnMftS1tMzpLtJhmdMR/V46SXhN9HCuZr7ohsQ6YZiLUOjBZ7vFWLQzQaxy7NGn
	eZLtOc8lEWPOrVOXpYkbYL04Ni47l6V2qvF5JrVPmwfBIY4x1LI3KEiupng7D81w06NkpA7
	49VSOMld7L3Wp82eVggWjsqnLcJqf/ilN2U7tkysJ9ZGIiwYGMj0jhxqU61EcaBrnhkdrll
	xhdOHlo08hzAxdkgtlafI8y8gxV6dqC5MzgqVR+OuesJtY1u2cf5Gw1q9X5Dmy49Y2AK4rb
	vAZ0YEfymxRJYDnYkyJsgZoxK3DhB1yUF5UXiH+Z0OJjLkdZCguImx/TsYcL5MSnCbF1UVg
	xxIKZ0gHMefWC9XLS/s8A6apjKH3O3wdLPxF50NvcjwRmIypVfzz1Xtc8bbDujximheBf5h
	tYTlW37AXR8jZnK8iopDLpEhioAv6qkGWPoeXO6zjJwKGn2PBOzN930Ib2IslLbgHyADNYq
	zyYN3jeGfyEBlGj1ej5cnqOZGWKn0h6BPReM3sPf2mj+ujSQmwxoxV0mgv66svLEJP6l1hc
	xqcj7oT9SJ36xZ9biLAbHtaxH658sAUfvQv2AfnTyB1OigzPn85O8cc9SAencBcIf33xmRJ
	1PWV8AEDeWZLWt+fKiaXZF0Bj9ez+JIBoQ/rBZYUDfT/FptyiW2R1hmgc7igHdqXXGI8FxF
	bhKBcMqwZgEizpTuQHgWM4Mo/DQdlWH9BXTE3xN2QBrFwMeY5WMJ3UiU7gzAwgfYFrobdIh
	AJmJPvb5PpRAsqQMTjjlGO7yN9F+Abht1bLvnaBX/oNn3uIC+K2caEpHQ33JtdDDxzRY3wD
	oxw5ENmlG6J0IR+QczpIAbdo1EsFZldk0KnNirOmz2LJjNZt6HwRLiQL7AaHlylMQui7o8Q
	owqu9XHzFXWkF2nEFA5dN24NggIL1pPchirXcHZG3b6nbfK+JadBgyExvbvhDzIWVE+N/Pi
	bBsU7hX2Ija6f6/ztUBO9xZMeOqkqbQBbYjwpqFW8KtFa44NVr
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-Stat-Signature: ffd5976un8tur1bjaao5i64y7d1oyhkn
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D0CDC140002
X-Rspamd-Server: rspam07
X-HE-Tag: 1796371385-398616
X-HE-Meta: U2FsdGVkX1/HzFJRLx8EpTXZ1MvjtGxARxWtsgmURWoN2EqYvKWMKI7Rr69eoy3gtfLcmHYEmkNrTnZqmZcmYBZ6phsSbfGsreHp5Is7vXWancRH1QeC2KjmrmrmBNDO65aBSx/953MnduRdrOOX9U/+hP6HWSlh4ZgYXZfxwSIlBBuMmKwu+0Cp5d9iGeIP3Nl1R/GR5Xuyou8QLH4EQ2oICl6ghOYp1Tb6Tu51RnvUB4exbnnJ09YTNSBI7Jp6MRb80vUtRXEdBQ2zLy/+MxiLLbXREhPILh/AhqNHma+MryQUsg7EpwtJgXzId2qzV8rI+U7R7eTJVqdc+Zmr6qDkK/M5BeiY5i0iE8FzNLn08Uyvh5qils3PTFRNEm48sniD0L2xk9IcXLRHMACdiH/04xx3J8ktCguIrOBBwNPU/XUG9Q+4WOPCVV8LEJV+enuSj+mZFkTkGHdyHIvRfCeNyuMEm5eApVkhq/UYNUiMGwvpIfzDgCaSmDA0WZjaqUVaE2qiGKt/1EkUbaxrqtXi7cqQhwoX82Wjj6MmTHvl4HWuEvuHUR+HFM2pbHacWKL0R3fv9or/J/NjoR6jWUau6HA6YyPRlezElAKJlewKW+TmWJQkwxCj0hBBcb/u10FbLd1Vb7kI7PzLsB4+m+8VaPsfdN72wlZC5XDRqW3Ouu41EnOBIneK7Q+NQOVfrIDfjsYKAf/z0Mg01o4UlTf7mROTV3CvGXqhCszv8DgC5jJkutJEANlcN76lWCvOukMvlU3dwd7bF8oZIF3wf7dx10nhjhzbKplxmZxqT6Yk+h0jwY6zZiF5/VCLuKhxTtq0L3U1dskmIhoz6beCH+/hpta7chk7k4Di/Cu+Tzctm0ZMIWGRKF9P4701XHvK9YpI0H2UAr52zPBe4alkOPfqorQcNx7Zaensw4PtMbKgsRI5d+pLAtYdeafWrb9D7z9RnRsvdZtycD+lK1G
 xVPQCecg
 flpoV5SslwvzGq44LpJl9uxQ4ULuWyJZcj+mrVZ9Aw+8Kppi8A4/HeSSUQpFW033H1Ly/fkPL4UMfWFZ0fBOd1RB/mwuVGos+P0C1kLyUQ4U/hivWTXzZAYStThlft2wtoTli2zf604JxjGNavm6fHu3jFtd+N8a/aYXGvmRcmtPx3fs/OzPb/nNLxht+mNy5sUCmjt8hdEtl4jqrbDqYjIkxyb/RjSPVJoo+5k8sncNznVJxNnrwdFscO8tcOMub7su6hC6ol7BW2wKKNSayRRhANUtW+LMEqLWs6sv2TdhsujyEcie8xBoURE0ALlbaLLvdd5+FvxxfQkfxjg70U6jqCxJMRpHliMDiIJv0oAWtek4NwUw3M1wD91WxMUDALuEK588yXOzzvqu8k3vGD2MT5zAls8vkToU4Un1V13ZSso9GZvZwguc5atNOUPbGsfKPla1YzbXGAvNprS+5zlnOKeheh/2PpGUh6toNctdAkl442PqBDhzxy4gFsK2EF5iD8JLoFSzPqSTxY/DFpMdw8oAiI8kGBy+F9C54YasUjPBxhSW+0ddheNkWWw7GO+L3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix typos in the DAMON sysfs selftest failure messages:

  "invlid"   -> "invalid"
  "uinvalid" -> "invalid"

These strings are only printed when a test fails, but they are
user-visible, and the same function already uses "invalid input"
for the producer_state test.

No functional change.

Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports")
Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
---
 tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..c8e88b6bef54 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -516,7 +516,7 @@ test_producer()
 	ensure_file "$producer_dir/report_type" "exist" "600"
 	ensure_write_succ "$producer_dir/report_type" "user_report" \
 		"valid input"
-	ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
+	ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
@@ -526,13 +526,13 @@ test_producer()
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
 
 	ensure_file "$producer_dir/addr_end" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
 }
 
 test_producers()
-- 
2.50.1


