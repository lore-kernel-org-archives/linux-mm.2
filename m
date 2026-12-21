Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2068606A685
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=n+HlGsdo
Received: by kanga.kvack.org (Postfix)
	id 00DBD6B05B2; Mon, 21 Dec 2026 02:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2DED6B05B4; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3D626B05B5; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C23566B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:06:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1F154813F9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:06:03 +0000 (UTC)
X-FDA: 85567105806.12.9D0EFA1
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	by imf06.hostedemail.com (Postfix) with ESMTP id DA1BA180005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:05:59 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=n+HlGsdo;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf06.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797836761;
	b=mIJhFvDPcRoF80Dm0IqbhHY9Lq5Tyopq6/Lu+ojSQvfHBiqZ5brE3xjOMrjypUEW6jVR/c
	TXN4z52qUdyCvFt2Z+W6y4P+qixNxwWQCmCoPjs0JG6577ss01T4rgFKml2VD7DDqA6BBb
	BhgwEegqbou2fH2RUfCpHYYJWlAIygc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797836761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uwPy/cDSuols5Si9jxjEyaRLk2kQlqmWwC5RVHr7qpc=;
	b=Om8T0ONsj8HUWuMDMJWl2SFw+4vyXuz7nH6O695z3dS5xV1geTChnMkhC6XwvEoK9u128O
	+JqfTKxhaIGx2aQ6FSToN06mUrC6i9Mqkggli+znWSzB/9lMx+7P1Hn6nW9r5DUrwKx/xq
	BeB5OwKpBaeqaWD6PghZFqRS56kuzLQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=n+HlGsdo;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf06.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=uwPy/cDSuols5Si9jxjEyaRLk2kQlqmWwC5RVHr7qpc=;
	b=n+HlGsdoIBUfFNaFmz/I/ew3RDkJjrsgXrOQk9X58nWRbg9l7UWvaaEWoniOboMqRyw7ixLzU
	jjHLuotCU6qsH1df+qGaIQEki2sw7UYSqPLgwDmLl6lTtP+8Ngybu32RqX822D6GJq2LaBz7dgH
	RcFiICfEcuEoXrHYs7EcPqE=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps3NcBznTwB;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5DD3940578;
	Mon, 21 Dec 2026 15:05:54 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:53 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 2/2] selftests: sud_test: Support aarch64
Date: Mon, 21 Dec 2026 15:06:07 +0800
Message-ID: <20261221070607.1793569-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qc7ait75zxbhknp3f3sor3peyi4s5ici
X-Rspamd-Queue-Id: DA1BA180005
X-HE-Tag: 1797836759-235174
X-HE-Meta: U2FsdGVkX193f4QzZunZd12V7jkv+2H7sRM8Hod0UR29o07AEhJekvthVmUUIob13a7eOGk64r5HIgkpzdWPkGEhwZEXNgodnJvIA0bcViqUV/Tlegq0iTxo+Yz92Z78/ZANfE/tKkeYDOpwZR2I7B76xZeIIVSqE3tL33HWRVI6MtIo3OwLYO7IUuSLR9Gw4PBjg+RKH1R4NSeGU2VLcDtSkFywBIU3ymMmRiTSpGt69SJ/h4iMvSPE0YmqzICzLePSkrCNSRFFgJTIBvc8uLU6ms5FAvd0ifpCrfJdzBloTNKhOYaV3IL75zWx+jXpK4Ns+nGxpvM1Zws3+0A2b3XMl0DnKSy4MWjHAAMXFtTL9VfYreDjeArNpDeNVQSC5p6pt5nFEhfHGY4TsJA6DSbfM+WxyCoRPUb/yj92KmNuQsnu9h/2Eo/fCtT+WBqcA+cxo9dsqviigWO4TVaQQjTd7caVGC3U1JUGhYtuaWpKhH5M9PH0iruQEQIEV/n0rmhC+7OZsD2GWDLJWulrZJf7t4GRCKqeRB58SuZg6mD5E3F5xW4x38TI4vYAYEKV4Y5SIwnhmYx1lstnbYcyqVR7pxbp5W5vTBwYrVE/0928riRHK8Vd8K+eWY10NY/6ZnNThxfiCM6eH/1LVSUyyzNH71o52cqAjkmnwompPcFjC0n/nS5zeHEvRRDCcws7f97mPnMQ7AvTnz4DqdhUwNrQPeiOj2lzXpk0h+n+kUWWLCMCTAF2klgyU8lWl+kh+bmwFWBVB1dr38p0mtYwig4tV3G/6UQIlXi2ul4fjDjioVyx4TF0iCGtAI2bAA/q6EpKGg3RNXbb5It6IU3vT8xu/D3X0i/GLnU9WOUIlLiRTIG0zK7DdqNxlMAo0IHKlt8qLTKWTVjRmq06wsFsedzLkZhTdynWugKnyOgVa//j/cWPG0JDoAn/3YT8oIfANvZi2m6Df19QIg3QNp8
 rYVZ16+N
 PMwDU8glIGH1EGurGlut99enJMLfV2fNOveVGq15RrraRbjz5O4vUrRlT4RJfRssUzqap3ZvdMt5u2JM2SQIph38C2Sz2oIiNsq0xaS1RFFB0yVb8AqNPwHXbrlaMfZlEHWu1TOdyTHPqdcwrRKrPMxR4yCwACLPwlEtE35gKRL31999o8exxKk1o6sLcoDBML2xUtRwLyGfR9rgy51zqLLROPB5WHtm5t/2pTz7ftPqNqNXFWcQo3Qy/ar7G7MXqQKZonkOQCiUjoO+t7Mww2NbSXgllHlOtu9b+xSUbecv8nwjH8YCgBWQUJ6B2lB46+QqqzQfqmzHryco/UR3DICethWNEI2SE7/KMpQQG3mOLNQJcJKiYOxZzfmjA5/2CJjuvmHEPlC2ZTbELxBFG56xz2f+hd9lGNV2+hgBcp+R5RNDmI0luQYemCUETQIyREXqrnR6F68VQ8ZaJ/aqjAe9rXtD0YOy+iTSvT1r3TLXdjOF91bB7ha3GdOQ710SknpAt2sCMgJFvquSD5sro4pDOhnq70XXID0S/rH3cM37eh5q3WhVa5pN1+JYw8r862L6R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: kemal <kmal@cock.li>

Support aarch64 to test "Syscall User Dispatch" feature with
sud_test selftest testcase.

On a Firecracker microVM (KVM, pinned vCPUs), sud_test passes 7/7 and
sud_benchmark shows the same interception overhead across vCPU counts
(median run of 3):

        vCPUs   Avg syscall time        Overhead
          2     332ns -> 351ns         5.7% (+19ns)
          4     334ns -> 353ns         5.6% (+19ns)
          8     333ns -> 352ns         5.6% (+19ns)

        # ./sud_test
        TAP version 13
        1..7
        # Starting 7 tests from 1 test cases.
        ok 1 global.dispatch_trigger_sigsys
        ok 2 global.bad_prctl_param
        ok 3 global.dispatch_and_return
        ok 4 global.bad_selector
        ok 5 global.disable_dispatch
        ok 6 global.direct_dispatch_range
        ok 7 global.dispatch_range
        # PASSED: 7 / 7 tests passed.
        # Totals: pass:7 fail:0 xfail:0 xpass:0 skip:0 error:0

        # ./sud_benchmark
        Calibrating test set to last ~5 seconds...
        test iterations = 15000000
        Avg syscall time 332ns.
        Enabling syscall trapping.
        Caught sys_ff00
        trapped_call_count 1, native_call_count 0.
        Avg syscall time 351ns.
        Interception overhead: 5.7% (+19ns).

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: kemal <kmal@cock.li>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c | 2 +-
 tools/testing/selftests/syscall_user_dispatch/sud_test.c      | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c b/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
index 073a03702ff5..6059abe75cb3 100644
--- a/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
+++ b/tools/testing/selftests/syscall_user_dispatch/sud_benchmark.c
@@ -41,7 +41,7 @@
  * out of the box, but don't enable them until they support syscall user
  * dispatch.
  */
-#if defined(__x86_64__) || defined(__i386__)
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
 #define TEST_BLOCKED_RETURN
 #endif
 
diff --git a/tools/testing/selftests/syscall_user_dispatch/sud_test.c b/tools/testing/selftests/syscall_user_dispatch/sud_test.c
index b855c6000287..3ffea2f4a66d 100644
--- a/tools/testing/selftests/syscall_user_dispatch/sud_test.c
+++ b/tools/testing/selftests/syscall_user_dispatch/sud_test.c
@@ -192,6 +192,10 @@ static void handle_sigsys(int sig, siginfo_t *info, void *ucontext)
 	((ucontext_t *)ucontext)->uc_mcontext.__gregs[REG_A0] =
 			((ucontext_t *)ucontext)->uc_mcontext.__gregs[REG_A7];
 #endif
+#ifdef __aarch64__
+	((ucontext_t *)ucontext)->uc_mcontext.regs[0] = (unsigned int)
+			((ucontext_t *)ucontext)->uc_mcontext.regs[8];
+#endif
 }
 
 int setup_sigsys_handler(void)
-- 
2.34.1


