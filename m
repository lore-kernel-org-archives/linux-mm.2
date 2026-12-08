Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF0B5606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=MAUXJNwN
Received: by kanga.kvack.org (Postfix)
	id F17AF6B00EF; Tue,  8 Dec 2026 01:14:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC8A86B05B0; Tue,  8 Dec 2026 01:14:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB7B26B05B1; Tue,  8 Dec 2026 01:14:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BB89E6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:14:49 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BD545A0B1B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:14:48 +0000 (UTC)
X-FDA: 85519802256.07.9A59499
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	by imf18.hostedemail.com (Postfix) with ESMTP id F06F51C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:14:45 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=ugreen.com header.s=pkvm2402 header.b=MAUXJNwN;
	spf=pass (imf18.hostedemail.com: domain of warren.xiong@ugreen.com designates 54.204.34.129 as permitted sender) smtp.mailfrom=warren.xiong@ugreen.com;
	dmarc=pass (policy=none) header.from=ugreen.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796710486;
	b=pA3J1DtTtX0g3YA6UWZi4sJijSphjs8xFRC3wImCGCpnu+OkPPdYmXpQs3zAUNIw+/eUpd
	VTnhV0cFy+gflE78r4vK1hNd2GtWWvUus+XYbmAPNJLDlb+t0T4SSKia/j8LI1EsL+mARn
	xPobw/CDRKZf397wbteNJbFUqPco0HU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=OcGe0dU/10zdprTI3VJ/bOdYRAirZj7H32J5doU+ScU=;
	b=g+rFfG7ivjRrBw5LgsWy/+zkFamXEP8u4TFHK1iOe5J7UhFA669C/+/wCjuqo1d+mnftg/
	urTXXz/da2PDvS0tmGYRgjpNTwYQGVdBVgM4CjliX2UD2MWV1uUL3vPnjsj6NZjeDMQouG
	MW9EBWzgJMgoFrniGRrQUBAsgt9q1C0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=ugreen.com header.s=pkvm2402 header.b=MAUXJNwN;
	spf=pass (imf18.hostedemail.com: domain of warren.xiong@ugreen.com designates 54.204.34.129 as permitted sender) smtp.mailfrom=warren.xiong@ugreen.com;
	dmarc=pass (policy=none) header.from=ugreen.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796710431;
	bh=OcGe0dU/10zdprTI3VJ/bOdYRAirZj7H32J5doU+ScU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=MAUXJNwN53XhsXSZOW+QPEGmg41viIm68CeriqFRk1/TeuaArZ6I9p8eTNstQKpkA
	 mPWHMW68U6zDHKihx1dMciRGLwpzm35XA9CKkNMBsFhPnbq+/hhhdyHDpMRs3XTgfD
	 l5IcUyv1IGnOHWKAKY8X0qNusNto/6ImsFeYEa30=
X-QQ-mid: zesmtpsz3t1796710430te8b94b6d
X-QQ-Originating-IP: fKOe6JFwLNHICWCRqYWdx8w2X5LuenQcWqCNAUuTUVE=
Received: from ubuntu404.ugreendc.com ( [113.90.157.158])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 08 Dec 2026 14:13:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17433501307040869211
EX-QQ-RecipientCnt: 10
From: Warren Xiong <warren.xiong@ugreen.com>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	shuah@kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Warren Xiong <warren.xiong@ugreen.com>
Subject: [PATCH] selftests/mm: check mprotect return values in soft-dirty test
Date: Tue,  8 Dec 2026 14:13:40 +0800
Message-ID: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M9U6erWNshaGc3iUGaBvTNm3pkXuxXQAcYA0tviP0kOJCTuG7iNKR0w/
	6Uu2DFMF3dEDaMAFSFYNBpZOpCAx5RRjQHqDXYREWPxRvwVmmB+oY5TbGak1q4QvY027R7X
	52vLTDeN7kHGDkX+UUDBaWeouo/3GrDAlq9fZ6bLKppsKfwX2js+UXF7mIoVK9+4UxWKiGs
	uXFbulk3ifPioDzK4wnZLK1aNgegH+B+iM+5FafFy7yutYkdOgdDPesx2qbpzfkb1Ws6BFg
	OLa0plywqevndc/fOjcbuf+BA7w/0yA3zLOsHlgKQWD4HB3VfokpQxuUH+aNBqbAYAM5SXu
	voDJ4FDuBHwTV/27TOY3WGl+pZVXceHniPumxsjd5reKw4KjK1FZpCkZmKy7t/UpB3sFxwm
	XRQy+Kqgzh+duRKvm1rlkxwRw+rbJstcWJOZXmb+DLk77s4w01Q5UaeYxCUseY2s46qrerc
	sGB+lomewGSG0JtV3jVj7MyzblFp5PEP7z9hNC9ksnRjRmfM9VPyV7NjsH0Z6r7/ToRbYtU
	pm+u30s3brbSGQ2i2dsJ1te4DgV3Q9dVRVWIcv0pnMHTFh/6XWFImH4Qtu9Hz9SR7paSlEW
	QTToWc0qmeHTU19pN3nTJX5N1QMEO4qZ1S1o0b+xPy5WqqNhbaJQoQa+p6xzve1J1ywDJXe
	mfKeQBkWWniAXlhirMLEaWGF/1+INVlebCdr9jnKYCTWfS2k4ev/YOvPwYD88YVQvsJ+SOK
	Jyw/6ZJeNwFdAJsUNGPGSZ5Xw+eWGLJHxNRFRZWPwXcoURScWQhwsuIKinEVaqHaC1b7sOL
	4h4ZKjJ3VYYj4gu4hg8/dGSow8FLHquuYjw4eq5zzTAVgCHbnfYFPqqlqk3DkG0e7ul8YLl
	SCrVgzmA4a0JMd4sT15oOqFIsqm5p9ef2b5IRjs7b6jXkKPG9FcBz6P0XS2yGWe+oKpv7hH
	Cy6jvMlkD28FO1YsgWXUPBMHghEUQIakaCHJcoIz3JaK5CEefCSDX6pkRhJA3oUvopdA7RM
	37l6gLcM9FRSbqR+hpIfVo/QgcKeQcxSh6MTcv51tYTW/vmksn
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F06F51C0004
X-Stat-Signature: uzoig8xo5rcgddps77b7j8y9m9gn93h6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DIET_1,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796710485-869112
X-HE-Meta: U2FsdGVkX18y2hOuGvBI5Y+bvRhLnPWdyf/Z9zT9JQBI99E8+LNCbZBzpdxfxNNmlbkxfgUpKjy5wGmvxNxqJtiz4yA7FkWvJftnrNn0yWEuT0zTRxUudkh2fjpdfDWpkojPFn07lRP+DcukdezUSulEJV5d6EpDpJyFISp+PWgMEV9XJvHHe+38M/lYeUYY1aLj7SEFXMP6grMd257X+KmNN3+NmttFdmXVsZRZ8CFVkoh74wnz21KhGZJBP4KC/UJCnmZOwGXvVJXKpXU/dGNQq4N+Y/uMGADWwH+N7bdTDdqOzz0HzV2RNDzXUbOz9r8AesJ033UhDkcF5/Ndnc82+qFFl0eOPzuCRruHaAlgV3+bxcQpt33bODCuzsmSfUiB3pHC/9kZHooDIZOdOXRMvRL2kbnFERMpZjg0GPYTJvwWnwHuroXhpwkmVso7B6TUEEn7vTkZ2sb+hjKrhAIOuZcYTOjDaGMJMR308zH5bmfzozl73Mk6g5rDVzo2cePtJX94xKDiq/WQmAGT9l6LaHECVkSfLa2rFLTQMaOe8adXzwffYAqQpnig0C1IKhvg758N4f1LYDYiNMU05QFNoYE802GhxXNCLaSYMnD2Dd0Zwz6e0wYN8EH3Bi9aR/C0JMdX3ZYkW6aK2t5Ilu/HM+YVgqUFuwZd8F9cHv6bmjauuMePqSXCTwA6nxxn//hAPC9LHItCobeCsywn/rGHENaiD5A1Mm6lCsyZGscNpYg7i3hyVd2GVSR6Sm0JP0+a/Vf6QOboZppShLb0Zwz9TI9F1K40Zp/pA8V8MOC6ckeWV9bAPGfl+tPXqW77TQ6zqwpxdRN6AxfuCGeZKpP6Qn0pYiFFeXwT7ganhuvnrJu6x0a9hHGC+z0Ive7+ZI5U52tddesg+JEW6HZpImmoCCtt2YAc1Ty+YC40qv4DUhhFTWk6BpyDS6JlAljtKw/4HLlkJ476l15slF+
 7wrbDp3A
 TGO0c9CNZmj/C9z8Ir4/BmrFK1PnVE1jUInF0vYIB6nBK/K44rHZUZfZ1zJPBEkU6/iHlJHB5qIBaToWJQrH/O7S/P5BtItU6BS7gNACfFiNxasNFjTWLFRxPNm0ZtgVM8PLE4OcVJd/KZjct4/92JqIUV5DpNjhYYY3ZuaRq4NKXh173LL0Eb6sdVmjU/CBOhILcHa0yno3RhZLG5Mdh3x1FfJxA8nWxmKRtVkyADPiOIAXl2MSdABxrL/2Ivd4C9yovFGSvoM9x8v+oFTjyYoANlWi13t6IqnyE+iiBEkaPIA232tWaMsq9QQfNWpbQWflmmrHi0rxCoLoVdu0yOC8C27qqor15N9Bn3eYJdki1mlMjwG50gTv3IUKJrxLR0OJhV5f6/XNU1sb60wZeuNMmGJLu12yMAz5BiDDd45V1RgbxgK8FQ20K5McpM8WMt7oBxge0FzMxRDEt6se3FVzRnJiAsZrxz3lnREC+/o7roufnHVaEafXFosc4nj/4znvx7HQRhgYsxRxt0Nj+TKrp3Ki32v+W/R6QvE1056YaRwydnYptr0S2ng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_mprotect() does not check the return values of mprotect()
when changing a mapping to read-only and back to read-write.

If the first mprotect() fails, the mapping remains writable
and the subsequent soft-dirty checks can still pass without
exercising the intended protection change.

Check both return values and abort the test if either call fails,
matching the existing error handling in test_merge().

Tested on x86-64 with Linux 7.0.0-44-generic. All 19 tests pass.
Temporarily passing an unaligned address to the first mprotect()
call makes the original test pass while the updated test exits
with failure.

ChatGPT was used to identify the unchecked return values, draft
the fix and changelog, and design the fault injection test.
The submitter reviewed, built and tested the patch.

Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
---
 tools/testing/selftests/mm/soft-dirty.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/soft-dirty.c b/tools/testing/selftests/mm/soft-dirty.c
index e6fe4259b..f9fdf0298 100644
--- a/tools/testing/selftests/mm/soft-dirty.c
+++ b/tools/testing/selftests/mm/soft-dirty.c
@@ -167,11 +167,13 @@ static void test_mprotect(int pagemap_fd, int pagesize, bool anon)
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after clear_refs\n",
 			 __func__, type[anon]);
-	mprotect(map, pagesize, PROT_READ);
+	if (mprotect(map, pagesize, PROT_READ))
+		ksft_exit_fail_msg("mprotect RO failed\n");
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after marking RO\n",
 			 __func__, type[anon]);
-	mprotect(map, pagesize, PROT_READ|PROT_WRITE);
+	if (mprotect(map, pagesize, PROT_READ|PROT_WRITE))
+		ksft_exit_fail_msg("mprotect RW failed\n");
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after marking RW\n",
 			 __func__, type[anon]);
-- 
2.43.0


