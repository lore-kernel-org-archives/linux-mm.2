Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19060606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 05:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=ZT4Xb7In
Received: by kanga.kvack.org (Postfix)
	id F09B46B05B0; Mon, 30 Nov 2026 00:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB80A6B05B1; Mon, 30 Nov 2026 00:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA78C6B05B2; Mon, 30 Nov 2026 00:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E7E26B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:39:22 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D9C54140815
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:39:21 +0000 (UTC)
X-FDA: 85490682522.12.61FE88D
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	by imf15.hostedemail.com (Postfix) with ESMTP id 11B62A000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:39:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=ugreen.com header.s=pkvm2402 header.b=ZT4Xb7In;
	dmarc=pass (policy=none) header.from=ugreen.com;
	spf=pass (imf15.hostedemail.com: domain of warren.xiong@ugreen.com designates 18.194.254.142 as permitted sender) smtp.mailfrom=warren.xiong@ugreen.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796017160;
	b=gSDcapjqwT2DhxWAtClk2mdQVGyMi7iVGVQFHrfM7DVt9abw7/gr0Vhz6vYOt0UhmsjX8q
	+rt7cLBrXsFWLNyat8ocvagj6F/8vN4nvjv2oaMDPrGTkR2bbfJhB6chaHVgkRaA6aaTSv
	F+xMbLNtE+2nU+Xbqj+5qrdkzH1QBbs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796017160;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=3KTyYB5xLzpPvCPijBZP4kr2AIBeS4rDqRykNV2fEEM=;
	b=V/xLXwU8c4ric57H0CUd62rzX+R4furBcjExfmYgnZmVxnr3GVor/v9uYOP+5Re4tHu3t7
	vfFuUcSdxHJOqvcvXsbyJlaGibcSLsxyxAwrcdpN5IgJC/3+LPb4t+PkJPsUhx6wqeZ0PR
	F/67W3JhnAhxK+mu/yE7glsV1QbpT04=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=ugreen.com header.s=pkvm2402 header.b=ZT4Xb7In;
	dmarc=pass (policy=none) header.from=ugreen.com;
	spf=pass (imf15.hostedemail.com: domain of warren.xiong@ugreen.com designates 18.194.254.142 as permitted sender) smtp.mailfrom=warren.xiong@ugreen.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796017110;
	bh=3KTyYB5xLzpPvCPijBZP4kr2AIBeS4rDqRykNV2fEEM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=ZT4Xb7InK70aZ5lIO0i8Vkm1bm0AanMLNnSn7nWNmfqxnkIizsCctOdPu8ALbnc2I
	 U9mHtiGS0M/OJ85ikToiyeDQR1YqgMY8l1dDnVd9PjWwODJjJ9P6bYF6QZZOntjHPq
	 RSznABygVnjKHl0RxE/GSyLW0f+lgC8DKE9riVhM=
X-QQ-mid: esmtpgz10t1796017109t2d18e27c
X-QQ-Originating-IP: AbWcKxE/ZX/xNicK2dk3M3deMNGITP3dMBOEe1MuYbM=
Received: from ubuntu404.. ( [113.98.201.214])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 13:38:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5041811747078848254
EX-QQ-RecipientCnt: 10
From: Warren Xiong <warren.xiong@ugreen.com>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: shuah@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Warren Xiong <warren.xiong@ugreen.com>
Subject: [PATCH] selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions
Date: Mon, 30 Nov 2026 13:38:20 +0800
Message-ID: <AD4070258BC5165A+20261130053820.66354-1-warren.xiong@ugreen.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MSyoPQEuxKCuJcaRrNAMKt+VDPi5ZTYLXHeYPnK6uULb0J47zyIog6yg
	AtjdckUnFxfKdvzHkYQFTgaImaJ/s4OFYSRsJ20KoaauUHk8L0QVYgF3ZNP3l6GMV27/Hin
	44n3YIqquoIlOITu/FFSnKbvK5VftoGeal1IBD7Y97b+Jpn1tFgO5DDukzjeN/PYeubQJ2Z
	pakXlE8SnoFiG/O8jmzL1S2wTsp1BKXFjQIdk7nyPXv2B3od1srQiMu4QsEtu0Raf7QoqPR
	Be22BDAlILf8CyQGXPEVOJoHtqY07U95gpgqSFaV3He8lvU0HWMy/lCLTFUzJJO9akYEzwp
	beppUIFv+xFkRPGoxTWvanSNYj/BAGvr9VdCThp7wEdeu69Mr1kn03wZgVruNfIgHowyUJ9
	4OHt6se0R0NktNy+JX336DldzLapKXIPibj3RXaRBa0516/2ISZgGvQBe4Dtm+nRvRM2Htf
	y/fkWMGdScrXbXo37OicYZQv8nwCBxkg/QEH+n2x+ogIZdgl9QlmiiMX8xqR7piMiZ5sH8K
	GiIu1Q/VRz8EtF3U4t3brrU5aLghMo7jeo5VRC1XRMygahhYIK51SJbu4WXAPxYW8XX5n5L
	3fzaT+JemOLqu9fbH9peVKzlQlxs208WEzI6aImBS1uxCAVX8II7UxfjHhfmAXldVpTY2RZ
	KywD4fE6HhZatCpe9O3sLSzncv9dLgCyHyLXRzhWm79INF1NnM2O6rG9wXyidB9iXAYF01D
	ojedCULQtwwfZyo5LCxPLOXXTmwlGUHA9MN2TdOK/OPOjFkRn8dQk7dbVPPcg67aJR4Js8e
	jDhrB8M3jw3EWYo0Nt8tMBdTrGXizruXCDxv7RKFklgELA5+yF1Vra8lyXTRvhzeGn9Cfw1
	u6lai7di0AgR1qMYsEP5x6gUH1etfKyEf7jM5yIt6sQL3zthRtrTRAtbxOxkWXZatW+0DMM
	1BXuJmTtmNE1Ktu0zDD7Jgk/nKlielOXRYPRFTesVG28Pca80hu99vqGkoMrLVpTwBXt5KP
	y00qzc7CFp8I0a77h5eGDYeoqpBGY=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-Stat-Signature: rnqahi8xmhgj1eurf95qadcay9nj9z9h
X-Rspamd-Queue-Id: 11B62A000C
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796017158-641248
X-HE-Meta: U2FsdGVkX1/hcs5qhBb8KaxCXk0jBvc6BwRg5EkGh2Hel6v9GgqyT3cyJAvxzjqECPFjDfeYSLc0fqOVev3gBARfRqftMddZ0QYwblBm1VmhwH0AtNmWU9z27cj00suiCfhZR9q6VzaxF/APrjrNH0AoSFqggQiUAClIZE+//ruXuboEip6Drii/2xYmI+dOdMZxzcSjfPlPMS2KtMXlwM8fMv9xzto4AaiTNQTRXX+90j4K3fcFPbgHE7DqnUt5E8Dpu2E3pKyEQeIxbl/6msbqZKX8Vd7qvmxtoX0tgghAnB+bAF0XMk9W7cRU4Nd3c8LP/Z/f7gulqY/cgPEp366esKpl2hdFa9tAiclrMxzpRv7alT2fYwc74J+WJHzCC+JQ6U8w9KQB7xA9Tjs2ZunupbI6cE0Kl80r5thvEjlttukve1cB+ghMBTvP59S7IoyXSFv5GcNymUCZb7msvS6egEyH25tIodnc9J4r2myyrdDRyXIcuz6smhJfmf+c+Paaghrrgu5CyTblFRy/4iu8mw0rUCUE0Ot5ORAsoav3bseOCBixEvB3Uosr6SDf8txrHqcP8PvhhMqRLM2i0T3ZqpvzM1O/xwxyZ9ZI44hZ49Tgam9nRWDP3kslBRlAVKz3Kab0lfAI3aeujiuncgE09MM3QJHNMPRr+fxAQIaigtVHzAZlSFFDuHhhLk+nslhvzyVwub+sbn6ZK3Kdh0QjIRnwucdbH5AtmziVUYI3Jc+D0+2qbaFv0ZBPOzgJQs2ViW2Fs7BvJ81g86S/x5AIZFFrWKVQYVzcTKy0MybtFvnVzqjqYxa3V5Vkd6yNuQ/h9dSnFJOLOdhaT09/667/3egHoyuhyUE8YUUYIDLezm1vk5z5rVx0bVn0bY7uNwd0Mq8WdyTunEAaS4my2seIkf5oo8iDLUfCHfrGy4H4C/BzPNvo3v3kJrpO8NRqCOwI9a/57dEi49+/gga
 4jbGHWzz
 Es1PdPFev8DTOlkwAfLXSNUBSO+I4yNsUmME17RyB3D7FZ1wr2aVxej213d/cWzcO36dBbthdvyZZ5h8nWM8FJYDc+pBLl8jvGT8PlYgIcvUaiFESA0pzLgbrjLNaDNLAykkmS/LCF7oF87MELAagIDwRchv8yQ8eYtBmpro8M8zowUJqmBUl3Q60A/obNMXOw1f4Gb6UidpWuWIRzvLdh/4YnYf8OUoahn7RPBPW7XiRY5XXirilAybLGxbOVZHChaP38iTsHuHX6KbMbHRhodluZGNilsfVdPvsorW28Ls6ZXjiYX35NdqNz/b/Fapo1FvKopZmzkv852Dz4G3/ICk2EUpEadYxS0O0LJlR2QAj9FJN/5NnQDCe/Yc+FTRy2Z9EVyPNxboDl7hTXngS/LEx1YrVyz44frzKskHxpO+Uq6xFyO5tv3nwG02/Sok9KfbAbv8PnlTI0Pc1Rj6SwKMUCDRb9OXeuGxUmpUMsmxyD8GHYeqr9NyXlOcZdRZQPLBqq6rnDtPYUkphOb6xyT597Cd/a6PKANXSGQ3k1One4TGxJ6CLtB3WnhLnyPR/2XYunbrTXzL6dm7cDMp4ujnbwhk9uGPPiI8MuqTL38ACJd8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MAP_FIXED_NOREPLACE selftest checks whether overlapping mmap()
calls fail without verifying the expected EEXIST error.

Check errno in all four overlapping mapping cases to prevent false
passes when mmap() fails for unrelated reasons.

All nine tests pass on Linux 7.0.0-31-generic (x86_64). Injecting
ENOMEM with strace into each of the four overlapping mmap() calls
independently results in exit status 0 before the change and 1
afterwards.

ChatGPT assisted with the analysis, code changes and test design.

Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde..e9bb3ce94 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -95,6 +95,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:1: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:1: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("Second mmap() 5*PAGE_SIZE at base\n");
 
@@ -114,6 +116,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:2: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:2: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE at base+PAGE_SIZE\n");
 
@@ -132,6 +136,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:3: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:3: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE  at base+(3*PAGE_SIZE)\n");
 
@@ -150,6 +156,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:4: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:4: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE bytes at base\n");
 
-- 
2.43.0


