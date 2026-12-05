Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6541606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ddj6fSUm
Received: by kanga.kvack.org (Postfix)
	id EDB996B05BF; Fri,  4 Dec 2026 20:25:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB3006B05C0; Fri,  4 Dec 2026 20:25:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7A256B05C1; Fri,  4 Dec 2026 20:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 59B2B6B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:32 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D8525A7F43
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:31 +0000 (UTC)
X-FDA: 85508186862.08.30F820A
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf13.hostedemail.com (Postfix) with ESMTP id B6B6C20007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Ddj6fSUm;
	spf=pass (imf13.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433930;
	b=xH6s78CDJmWJYyLJpFKFki3CL6NXgBibB9ATx+RO47or1j9eim6HMxWjj63gB1J2ldyhfq
	XUBPMSs55+GhX6ngAFS/z5f4PsPwKI6IrEbwvgt6/E9bc9nYrngk399haLr+Fue6ckZuqJ
	OFYS65nz8QLxIGegLOXbZKD1i28iFts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oPf6hVQhTUbrqyGSP5YOOcAty6oI0S90rSTaBwOvGVE=;
	b=Y8IgipRG+a4XPFcg7YcpQvpijlQPmkwkXkxzjnjdBDpaC+n+LDa3aQbOj4gDg9nflIU63C
	Z+xnLVG2osV4VLca9axo4wKFecFUriT6hoC3odzMPNv48j6XqiL+8zQ/1nRCD1Ixn7kxte
	eoTaTkTHM+tLzJU++bN55a28Eh38U6M=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Ddj6fSUm;
	spf=pass (imf13.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433927; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=oPf6hVQhTUbrqyGSP5YOOcAty6oI0S90rSTaBwOvGVE=;
	b=Ddj6fSUmFVn5pT0Es5yln8Qjy28iJhvpV1PCw/ujhEF5+NFG0XQLVJP4NUfJH+ObGTxt8BaA/AhMS/tb27KxhTxo4Sh3dhPGQE96jb6r/dDvmyO/qOawwsJCA/n9g/BEZicvJ2cyDimFoRj6WA/6tZGbAmrIeS12nRxLV0Icu8A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R461e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISFCU_1796433923;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISFCU_1796433923 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:25 +0800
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
Subject: [PATCH v16 8/9] lib/test: memcpy_kunit: add copy_page() and copy_mc_page() tests
Date: Sat,  5 Dec 2026 09:24:33 +0800
Message-ID: <20261205012435.1406255-9-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B6B6C20007
X-Rspam-User:
X-Stat-Signature: poyeyobkt4t6fywa5yee9dtgar99uj5n
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796433929-395170
X-HE-Meta: U2FsdGVkX1883AK09Nb7YWYFzY80mwjclcsk9/ZPN+s+ZzPdjHfDO7GqXXBTIDveChb9c+x/XM5xpiSw86hV7YPi1WMwIv/hCN5G0krcbAYsfehau8AaWB+7edjUdjxjlRnJ2QKbCQziGzPQO6XfE1W0DZvp/Ia6TtUuJ3eTC06xm/AKX/gwaDVzLxO3uN8MFZRZJK8nydnEezOD1WXi570KgSXdtG6jGWe1Ku6hNzKpD/b9IDTuXTJxj/RxnTh/Opi3N4q20oVrQJUOtRv8xA5RuSeDlA4yLWHdsaivUMOmkWY3+TJDnnA7/6Nj4N8TmRAmdIKC0oJNPKvpBneAZxCR9/RGqqoZzGGlM5o+BnD7o9HbPzWDxeTHd7a/RiVbt0OacOgTmyNuVnXM3SHPAm3fK05C59nNFGIhwJ8+zIuoNIwDema1f6JVn6iLfQ0kBiGJ+Ftppf3uzAVP0/cr/+ODjUa/al1soJPrvPaN6Rnna74WY22HTY9Qp9ZtisDJkyhYRu44J7wHghzJJhZTmtDJ+M6Yq2ffzRqVgwLjnH2nPl0GXFSJDo4ma3P+0vHKln46EJmgFWxeRCaF44TlidPMNRJBSMJitnzAptQZWfJdEWe4vOGWSOPv1MvqslGjN1VJvVIvwHEiRiguNPF4EkoTE828waED3iItpqyubkIQ3TBOy8610PZ61HpNLYKkI9tzc2sS3LW+94/vOHn2WMPMRG0eG5vE9vXpAIZvYr9cc26TKrSFLpckIsV1STLcUhGlxqwxXEXEfwn9GCgny5f7QbiTtRKWTdgOfCQHab9HUS3E4EmErVPZCcf+Nl5Fc9KEDeivYcQbfM0mGc9v9X554MUXWF54ISEk/t5tMMXQR9rCAAggqVDYjALnVO0Ji7kIrD8vB9JM6Wltvgv7gKU0VYFDB7ScZQFQbo1KJTZ50laTOLf9IwDNwLPDVmM8OYIFNqiJNQLXZzGfXWt
 ImCvsaN9
 AaCvcyKzjnrqCMhk75WbTidYSpm7osFLBcYJAYAgJq2fOPCvnd8Na1tJechK/lFUsSwTmgrYx4v5hn060BRRqDXyQz1U+cQSQiGFzqmnFjlSTUl0n6xu2s2vglgs9w+cG7wDOd/hDvzAofhqfnwiY5iicmOHr+RrvGf3f7iYufnk+UvGjHfSMX9MQqjMjClw9VOsnnfqSSn/9+dK7b7InMequt7Y0u73l8FwV4L/KuzODUHeqt7jl7rKbzd4DYSKfICUR8NPTnHDjhxAaZWbe2Zzw/1VpRC8vzzU87ICKdD7Wcv8CmOeXvWzqnUCQVkq3pYyX+LWkWADxyy1LqD6zJCZGFnVgmVOmZ+DGuuZcsV73K9XfMHD5DqziywdQQJe/oF+zvByb5BkkD0wjJFMjxjTVnZ9TRCRpc4N8mJ6O+U8Ns6iZLGJAiTamqRCZrvQCl+HJnwdUA9PwvYqsHmS6NJYrNTQPgxiU3hvyu7KmXvBuNgzLd9nRYimBPB0ipWKdQ+49dHbcBPCpG1XXwkdayhmtR+0La7oJVjEscb9ydzjbq73snNxStxfKJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruidong Tian <tianruidong@linux.alibaba.com>

Add KUnit tests for copy_page() and copy_mc_page(), modeled after
the existing memcpy_test() style: a static page-aligned src and a
two-page dst, filled with random bytes plus non-zero edges, then
verify byte-for-byte equality and that the adjacent page is
untouched.

Keep page_pattern writable because init_page() fills it with memset();
declaring it const triggers a discarded-qualifier compiler warning.

Qoder, an AI coding assistant, helped identify the build warning and review
the test-buffer lifecycle.

Signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 lib/tests/memcpy_kunit.c | 67 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/lib/tests/memcpy_kunit.c b/lib/tests/memcpy_kunit.c
index d36933554e46..8bcaaf9ab1ea 100644
--- a/lib/tests/memcpy_kunit.c
+++ b/lib/tests/memcpy_kunit.c
@@ -493,6 +493,67 @@ static void memmove_overlap_test(struct kunit *test)
 	}
 }
 
+/* --- Page-sized copy tests --- */
+
+static u8 page_src[PAGE_SIZE] __aligned(PAGE_SIZE);
+static u8 page_dst[PAGE_SIZE * 2] __aligned(PAGE_SIZE);
+static u8 page_pattern[PAGE_SIZE] __aligned(PAGE_SIZE);
+
+static void init_page(struct kunit *test)
+{
+	/* Get many bit patterns. */
+	get_random_bytes(page_src, PAGE_SIZE);
+
+	/* Make sure we have non-zero edges. */
+	set_random_nonzero(test, &page_src[0]);
+	set_random_nonzero(test, &page_src[PAGE_SIZE - 1]);
+
+	memset(page_dst, 0xA5, ARRAY_SIZE(page_dst));
+	memset(page_pattern, 0xA5, PAGE_SIZE);
+}
+
+static void copy_page_test(struct kunit *test)
+{
+	init_page(test);
+
+	/* Copy. */
+	copy_page(page_dst, page_src);
+
+	/* Verify byte-for-byte exact. */
+	KUNIT_ASSERT_EQ_MSG(test,
+		memcmp(page_dst, page_src, PAGE_SIZE), 0,
+		"copy_page content mismatch with random data");
+
+	/* Verify no overflow into second page. */
+	KUNIT_ASSERT_EQ_MSG(test,
+		memcmp(page_dst + PAGE_SIZE, page_pattern, PAGE_SIZE), 0,
+		"copy_page overflow into adjacent page");
+}
+
+#ifdef __HAVE_ARCH_COPY_MC_PAGE
+static void copy_mc_page_test(struct kunit *test)
+{
+	int ret;
+
+	init_page(test);
+
+	/* Copy and check return value. */
+	ret = copy_mc_page(page_dst, page_src);
+	KUNIT_ASSERT_EQ_MSG(test, ret, 0,
+		"copy_mc_page returned %d on clean memory", ret);
+
+	/* Verify byte-for-byte exact. */
+	KUNIT_ASSERT_EQ_MSG(test,
+		memcmp(page_dst, page_src, PAGE_SIZE), 0,
+		"copy_mc_page content mismatch with random data");
+
+	/* Verify no overflow into second page. */
+	KUNIT_ASSERT_EQ_MSG(test,
+		memcmp(page_dst + PAGE_SIZE, page_pattern, PAGE_SIZE), 0,
+		"copy_mc_page overflow into adjacent page");
+}
+#endif /* __HAVE_ARCH_COPY_MC_PAGE */
+
 static struct kunit_case memcpy_test_cases[] = {
 	KUNIT_CASE(memset_test),
 	KUNIT_CASE(memcpy_test),
@@ -500,6 +561,10 @@ static struct kunit_case memcpy_test_cases[] = {
 	KUNIT_CASE_SLOW(memmove_test),
 	KUNIT_CASE_SLOW(memmove_large_test),
 	KUNIT_CASE_SLOW(memmove_overlap_test),
+	KUNIT_CASE(copy_page_test),
+#ifdef __HAVE_ARCH_COPY_MC_PAGE
+	KUNIT_CASE(copy_mc_page_test),
+#endif
 	{}
 };
 
@@ -510,5 +575,5 @@ static struct kunit_suite memcpy_test_suite = {
 
 kunit_test_suite(memcpy_test_suite);
 
-MODULE_DESCRIPTION("test cases for memcpy(), memmove(), and memset()");
+MODULE_DESCRIPTION("test cases for memcpy(), memmove(), memset() and copy_page()");
 MODULE_LICENSE("GPL");
-- 
2.47.3


