Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2AD5606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=V1NdAca0
Received: by kanga.kvack.org (Postfix)
	id 7D7136B05C2; Fri,  4 Dec 2026 20:25:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AE346B05C3; Fri,  4 Dec 2026 20:25:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DA446B05C4; Fri,  4 Dec 2026 20:25:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 39CFE6B05C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:43 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E7AEEA063F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:41 +0000 (UTC)
X-FDA: 85508187282.14.E8F56A4
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf14.hostedemail.com (Postfix) with ESMTP id C3B6510000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:39 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=V1NdAca0;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf14.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433940;
	b=2rJ/nPIGeW3u5mj5OGWppkfA/W1vV+H+6hHGIfirLa/yi63nRhY1i5gmhFz1Xd5cwybsLT
	eNLubEg4DCJ0mUi9v0sLFq5PaH/y15CuUqKuogvcHXeR8hGmatxTjtEQF7bTmmc60lm3j5
	ivDEun2DV7HAPzTSHWFD5yl0GZfT5bo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hgAW9F3kP6RsP9Rju6onAbpDqS3OK9neHrvwtb4ab5s=;
	b=PJi6Oel06M/5ylG8Cy8rtIvAHjGb/eV3YwHpm0+xmmKIq5tBYsvPBkQrWhOJT9W0qP+My7
	IYh27cFvxWezZ2ufjb5+70yJmKdgztmdAYN8CVel01tEJjsVfRCAPsBysAXp6+cmWwUhz8
	Y2GTJbPQbm3XYXHs/D47fDOs6iXe5dM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=V1NdAca0;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf14.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433937; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hgAW9F3kP6RsP9Rju6onAbpDqS3OK9neHrvwtb4ab5s=;
	b=V1NdAca0jpK/rAWhXxCogOe9+KG25DGyzdJ28CQsvnCiz1o0FktZ1+3euovb98b6VI9j1O4ZLh+5IHzNcJam7QULqfNZcJl2h2t+I1a3+MmOQubPg1Ol5dD7qu8uNhqy06yF0YLdn/ODUZ6BVHCmRPJvNXWe7Z7N8Iv3o8TytjQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISFDT_1796433926;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISFDT_1796433926 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:33 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 9/9] lib/tests: memcpy_kunit: add memcpy_mc() and memcpy_mc_large() test
Date: Sat,  5 Dec 2026 09:24:34 +0800
Message-ID: <20261205012435.1406255-10-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hsupzy6pr4yzufw1ynie6987zhfaxi5j
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C3B6510000C
X-HE-Tag: 1796433939-345088
X-HE-Meta: U2FsdGVkX1/GoUxXhk63gQLQ+qPdDVsB3VumC78o5vVKk8Y8OHhUg0lj4DzEdA9Vt9+PyJERWAAmlrEZllBvBeFoS95HBWId/uPOJ4g90FsSScFtXOMwEWqNOwVckMPFd2o4jwC2pAhr2ebc765AbNLNKHdnvheE3tlg3Mw2ZVUXJ2P1RFsw7ciDNkdB1lSLGlJW8WYvQGMER8dTKAQ0Qtop/301L1MZ3pTUNy15B9NW6z1I6GDZVd5V99TpwIeBLpV8oj2pgetqBs0CSjb0VStLbYDQU9Q54GIqaad9/n88xzkjGxpu3eXgLx4pbJw4ToLfWc78LZubIwwxvCEcz/C5xnfHas28cfJlzgRSYQI6h/O3kN7oWDj7trbiU+T2BM5Ux3MQn2Mqo2ML227Ajedbfa/sV5xzlqexV8VxpTXQ7w/0jZaERjay5euPECEbZXevZk1CZwIF18CdXvmmr6TP45ppcGqzh9XMNdon//Wugeoob5rz1PmV4mGx4QlaWgV6D4u91IfdYqByb84z0nTs/e5t+bn4Cgs7SQZVaxO71sfbJNz/86eW5H0HQQ4jObT0RckQy7fnW/Ow0XBErRlljL5zAJNWMKt51dIJFQnHDn3e3YRDNx2w2I9CNa54l6Dg19L6rgW/Y555TEMYg6s8zWbXM+O958YVIibVlmyq5n3NzmLWUY9AewBHpbpC4vRYrFL15pVBtEnI4jF22+eXaTYa90Uw6h4RtezHr6przHkSIkQKu5Ap7QL17ysOArCAr+2NHzXbk2EG3+YoR1IeIDi7dB34gl7l3W8pynjkYqEJmRSmYSmiJbqqn4azhr8T2QSnxkAzS6mCpJs0PM+4PizUKmbLQPAiT+OY/w3GsOKldF/vYpDzuAxg1yNwir+Cpn3nVUgI2VQ2L0igvLjCnDAVqUBue9PR1sfJH9fb6G+TnHSzIMHaQyHxKHqIcj7BtDNOuV89aNtR1NZ
 H/3VFEQd
 X5gODlDQZ24RS8Jo3sRweqLbrpv+rzMzBKgmrxZJDQjoY2OWDc3hTaHGtx0T5fboeSqDX9BakDKRWHJXORfSq9+5nnmqMewcrcHqWBj5DEdlfCCvhUFVWiG2aDNELxAii4i2nsa4QfcAEOVDcH0WJrs1sJ9cb92aoN1maDiNwQhKXZCeCWBZGWjQyMIImPSYCp5fwQ1tzwfmkdz1Zif93pC89poMUpx6TZCMJxN05nB7SvmvcJclbuQoB/7uMGRwdTO4OIqkHrwy2/Rrj2fdxXIIQbxejmeaNMzYYrcmffi++Hhr0/T/aLeArSoHmCwPpGmXxBV+ybPpOBplmmQk3WRsF7C5l7SDrZ1fiDqVCpAZbOlHjMbWFMbEnGU6X9iJFdDW7XEzpAVyufv4+YvjNc6qVDgXGs7H2F3036Dj4oCrYlm8JVISYRDAGmpmHD3CJB2BblZyS4jh376yCL8oBesQ7zUTU9ko1cohzn6wu/TunR2WWVfYS6uGdpOXAvJ9VWKsc/5NTHWoLysU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruidong Tian <tianruidong@linux.alibaba.com>

memcpy_mc() is the Machine-Check safe memcpy variant that returns the
number of bytes NOT copied on a hardware memory error, or 0 on success.

Add two test cases modeled after the existing memcpy_test() and
memcpy_large_test() implementations.

Signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 lib/tests/memcpy_kunit.c | 121 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 120 insertions(+), 1 deletion(-)

diff --git a/lib/tests/memcpy_kunit.c b/lib/tests/memcpy_kunit.c
index 8bcaaf9ab1ea..479fc9b880b3 100644
--- a/lib/tests/memcpy_kunit.c
+++ b/lib/tests/memcpy_kunit.c
@@ -554,6 +554,121 @@ static void copy_mc_page_test(struct kunit *test)
 }
 #endif /* __HAVE_ARCH_COPY_MC_PAGE */
 
+#ifdef __HAVE_ARCH_MEMCPY_MC
+/*
+ * memcpy_mc() is a Machine-Check safe memcpy variant.
+ * Signature: unsigned long memcpy_mc(void *dst, const void *src, size_t len)
+ * Returns:   0 on success, or number of bytes NOT copied on MC error.
+ *
+ * In the normal (no-poison) path it must behave identically to memcpy()
+ * and always return 0.
+ */
+static void memcpy_mc_test(struct kunit *test)
+{
+#define TEST_OP "memcpy_mc"
+	struct some_bytes control = {
+		.data = { 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+		},
+	};
+	struct some_bytes zero = { };
+	struct some_bytes middle = {
+		.data = { 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x00, 0x00, 0x00, 0x00,
+			  0x00, 0x00, 0x00, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+		},
+	};
+	struct some_bytes three = {
+		.data = { 0x00, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x00, 0x00, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			  0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+			},
+	};
+	struct some_bytes dest = { };
+	unsigned long ret;
+	int count;
+	u8 *ptr;
+
+	/* Verify static initializers. */
+	check(control, 0x20);
+	check(zero, 0);
+	compare("static initializers", dest, zero);
+
+	/* Verify assignment. */
+	dest = control;
+	compare("direct assignment", dest, control);
+
+	/* Verify complete overwrite. */
+	ret = memcpy_mc(dest.data, zero.data, sizeof(dest.data));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	compare("complete overwrite", dest, zero);
+
+	/* Verify middle overwrite: 7 bytes at offset 12. */
+	dest = control;
+	ret = memcpy_mc(dest.data + 12, zero.data, 7);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	compare("middle overwrite", dest, middle);
+
+	/* Verify zero-length copy is a no-op. */
+	dest = control;
+	ret = memcpy_mc(dest.data, zero.data, 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	compare("zero length", dest, control);
+
+	/* Verify argument side-effects aren't repeated. */
+	dest = control;
+	ptr = dest.data;
+	count = 1;
+	ret = memcpy_mc(ptr++, zero.data, count++);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ptr += 8;
+	ret = memcpy_mc(ptr++, zero.data, count++);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	compare("argument side-effects", dest, three);
+#undef TEST_OP
+}
+
+static void memcpy_mc_large_test(struct kunit *test)
+{
+	init_large(test);
+
+	/* Sweep 1..1024 bytes x shifting offset to cover all template paths. */
+	for (int bytes = 1; bytes <= ARRAY_SIZE(large_src); bytes++) {
+		for (int offset = 0; offset < ARRAY_SIZE(large_src); offset++) {
+			int right_zero_pos = offset + bytes;
+			int right_zero_size = ARRAY_SIZE(large_dst) - right_zero_pos;
+			int ret;
+
+			ret = memcpy_mc(large_dst + offset, large_src, bytes);
+			KUNIT_ASSERT_EQ_MSG(test, ret, 0,
+				"memcpy_mc returned %d with size %d at offset %d",
+				ret, bytes, offset);
+
+			/* No write before copy area. */
+			KUNIT_ASSERT_EQ_MSG(test,
+				memcmp(large_dst, large_zero, offset), 0,
+				"with size %d at offset %d", bytes, offset);
+			/* No write after copy area. */
+			KUNIT_ASSERT_EQ_MSG(test,
+				memcmp(&large_dst[right_zero_pos], large_zero,
+				       right_zero_size), 0,
+				"with size %d at offset %d", bytes, offset);
+			/* Byte-for-byte exact. */
+			KUNIT_ASSERT_EQ_MSG(test,
+				memcmp(large_dst + offset, large_src, bytes), 0,
+				"with size %d at offset %d", bytes, offset);
+
+			memset(large_dst + offset, 0, bytes);
+		}
+		cond_resched();
+	}
+}
+#endif /* __HAVE_ARCH_MEMCPY_MC */
+
 static struct kunit_case memcpy_test_cases[] = {
 	KUNIT_CASE(memset_test),
 	KUNIT_CASE(memcpy_test),
@@ -564,6 +679,10 @@ static struct kunit_case memcpy_test_cases[] = {
 	KUNIT_CASE(copy_page_test),
 #ifdef __HAVE_ARCH_COPY_MC_PAGE
 	KUNIT_CASE(copy_mc_page_test),
+#endif
+#ifdef __HAVE_ARCH_MEMCPY_MC
+	KUNIT_CASE(memcpy_mc_test),
+	KUNIT_CASE_SLOW(memcpy_mc_large_test),
 #endif
 	{}
 };
@@ -575,5 +694,5 @@ static struct kunit_suite memcpy_test_suite = {
 
 kunit_test_suite(memcpy_test_suite);
 
-MODULE_DESCRIPTION("test cases for memcpy(), memmove(), memset() and copy_page()");
+MODULE_DESCRIPTION("test cases for memcpy(), memmove(), memset(), copy_page() and memcpy_mc()");
 MODULE_LICENSE("GPL");
-- 
2.47.3


