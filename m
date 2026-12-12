Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFB28606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 00:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IOv8ihL4
Received: by kanga.kvack.org (Postfix)
	id E6E406B05B4; Fri, 11 Dec 2026 19:08:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF4256B05B5; Fri, 11 Dec 2026 19:08:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0A236B05B6; Fri, 11 Dec 2026 19:08:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EFB266B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3C7314072C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:08:05 +0000 (UTC)
X-FDA: 85533393330.19.33C5DB9
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7A7EA40012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:08:03 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IOv8ihL4;
	spf=pass (imf27.hostedemail.com: domain of 3YpAcawgKCFU65xD5LxA3BB381.zB985AHK-997Ixz7.BE3@flex--jiaqiyan.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3YpAcawgKCFU65xD5LxA3BB381.zB985AHK-997Ixz7.BE3@flex--jiaqiyan.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797034083;
	b=3gcwj8xDQbJEsG8yQNb248PChzdKSGCpN4dxtCn6dwtopAujEunTPS/tdpXjbDdR17sd8N
	y2FhrNEQN0B/EIo7VVPHivNwLpyC/YrcUtw6cCatAY/vWZxbYKkAp4B91b8T3DdDSi2Co6
	ua2cdIqTsJYJ+Y99r4x1UFuj3+yy8rU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797034083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=thl2YfitRlww4gn1XarUCetM3dOXOyMVsdivLPE3OkM=;
	b=iOIRqXBBMxUu5Tb5QAOWlHrcMNH5+8F/JiNK3GIFSA6vvTA1rH715AaNTkwtPpMzpkeTJo
	f5llRM6JYIHr/XGRaPvS8ljrYyy2U8qClAHrme8AYlpMi0Z9FWv0WNi4DkYYxodPT+1/1m
	iblC1JoaIlFnEKNzLHk460jqZERNyMw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IOv8ihL4;
	spf=pass (imf27.hostedemail.com: domain of 3YpAcawgKCFU65xD5LxA3BB381.zB985AHK-997Ixz7.BE3@flex--jiaqiyan.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3YpAcawgKCFU65xD5LxA3BB381.zB985AHK-997Ixz7.BE3@flex--jiaqiyan.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1817808a91.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797034082; x=1797638882; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thl2YfitRlww4gn1XarUCetM3dOXOyMVsdivLPE3OkM=;
        b=IOv8ihL4+CI10Fh9sWW4mgHYB9bcXideDhWooWsWGeEGrEuS5tW759RQzhGIl2WIIf
         Ryo0KaWqmkiUGPLaspS2QlY4qwWMckqOJrMuptSdH2lXMEA9oTz1m17KFf9YDJ8t9r81
         gqorD7IF/QSJTCPZ+pY8rg5XqcrnxJt3kdtmeE6osCG+0gvyPFJN5ulsCIpHftpBw7vI
         AuC/Sy2t8WOhRObXqz0z4shqNpUeuEaT/TveaelVj5ix0QjRSl9XIaOts+CDRezQ3k8N
         qCnAT24/yaauSvFjFjl6MJN2yKrHHeLVdJNHSDIeayPkAUS+7gvC3Y+Jo7GPeITHYOxM
         9ukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034082; x=1797638882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thl2YfitRlww4gn1XarUCetM3dOXOyMVsdivLPE3OkM=;
        b=AsZO+iuMKb+4/+hgD6VBvNQWGRqOIwhHD62Cavg+0Z2cw/1G9aoBaA46qKUEehbtST
         gNde8o2QUbJbUByqg26SaxB2AqPwE97szEf35iPqV4AWAcCF/KpJfC3+eSp3v1tcxbks
         H3dNV42FJRyX6ASgwe7Ejr3GvzevDFH7OR9EKkkgdeMSsMn1OIb1jidO+43VB0SHmXj5
         aoVSIbJymZJpGVBVW4TVrpI8G83jT8KaBS62pxKGin/w0O3KQBjdoK/hE2/B8mmo3Vre
         ScK4gcJ+O2zb/NC6NUHxVxCj5pse7zJu7qe9dvfmwLZJ9C97dRqC0WX8VHZ75NeBDioE
         njdQ==
X-Forwarded-Encrypted: i=1; AL+hErH9GFQlmz5MqZkATLni8DPfCOFES1AS8Bg8sPEJehB3/XSS5wnOyDd30aSQnvGYufeWXIBF9MS6jg==@kvack.org
X-Gm-Message-State: AB4q+uFXXvMbe4ODSwAdgEBnbdwYPUdDYe/u8oLqS9fmerBOGLPjmkOQ
	kVQ7g6FBt/RSuHI1F/Au1c0EnpKl4vy+LcWNjFYGOShdHFK6wKAWp/tBhnwZ3fZbRAUBs1beR3H
	RkFbDNGoDMuXVAQ==
X-Received: from pjh4.prod.google.com ([2002:a17:90b:3f84:b0:3b3:87bf:2187])
 (user=jiaqiyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:52c7:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b8ba827659mr3974628a91.45.1797034082170;
 Fri, 11 Dec 2026 16:08:02 -0800 (PST)
Date: Sat, 12 Dec 2026 00:07:59 +0000
In-Reply-To: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000759.1879770-3-jiaqiyan@google.com>
Subject: [PATCH v1 2/2] selftests/mm: add hard memory failure anonymous
 HugeTLB test
From: Jiaqi Yan <jiaqiyan@google.com>
To: David Hildenbrand <david@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Wilcox <willy@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	David Rientjes <rientjes@google.com>, Jane Chu <jane.chu@oracle.com>, 
	William Roche <william.roche@oracle.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	James Houghton <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Jiaqi Yan <jiaqiyan@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7A7EA40012
X-Rspam-User:
X-Stat-Signature: eoyghos5wko97rf831bbbsqre9716hep
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797034083-911906
X-HE-Meta: U2FsdGVkX19YksFsWejG8BfiawnewYU7HOin1UQIcJAcfVk5+3SSRwgacYRKFNSCnGkvyWcdCCpsLkI9iuN3bsQP7epNYlVni1MgpgWaITy52kx1BVGm89aof5WqAoOPMs7e/kMBGmCdUCCtBBDiSChaGhFqclcIzuNKn8VDcJGuDIB4QfaSUeIr03lwdHdCOFJli89ITgdWkM+P8zdEw62MSKAhD0PitOj1dX+dOb7wy6MIc7qghEdj8TCXn7BbPJpD4VQ/RF63XBqSKV3M2d1TUrOENQltQ0JiX1hDNHCxca2f2w141WLobWLYU6vDIas41r7oAOZ/NPoRmS/ebG3BkYC4MMIwmEKznB1UNO3XzgNFBg2eyHBlV2qwnGzVxoG+SZRAdLF90KZMC8C3/iCghLdFRgymZdMakKjGcFS9AjEEdiZtSSJ641zkI4pe37fsgQ2lltlxCEDzVCpfHwRBYlmo/M4KUdhUMPMPSeBx1EG4NtuI/P2UspT7Dwhan0pJJlObCujJmkI2A72cDVzHmt4j/ByMGjMbSHJ1HBguEOJdLRxmJJi5d+eimtm+1b2JxYwihMNnCvA52YtaJwq2aooCEW7i9imHz67OH8rXsLuFKix28Icge4moAnAzKuRA28U33xk/HrKYCfqZC9vquz0xVYjJdt109R/SMr4heRTFJVuo3AvNjlTTVvH56kyUTgAmp9QWYiY3z/HtHrERxp2E+VJfSxzN7yZ7OisGKq4TAGSladFv7MpKS75aNcMqfdKXjaoLECDZpLhMSsk2UUbj3gFfBJEMDjrepW1C6Bwf8z4pHssajWL5qJhyMSsWSoEfTgjZismTtK7+9QVaof/TL8DGnGd8+Nk/sSgFwFj8ynDZHvNUrQcdpKU1noX5na4BD7wDrsChCIXR30GSKIiZbTHdU+pM89emfkuXJnxBA993YkzSgDEUd3TIxyd9ReBQG8BD0VruFrV
 MZS0l8AK
 DQg9VGg5fbeoZOUTYW7M8QQXaay2Obq643W4/8GJ3J4OvJrkXOW2jeuv5n7qFOQ3osOmger8zVnLm6Zjv3mZ9GiNQwwq9DrFE9hUlzgK0pCkAMEOcxYLkeQxTopZeF7f00uozQc7Q8vG5/3ZOYoQZ2apDQD/m9hvfRjAqD7WWLvhbgFPFLu4pqAybaFi7cPpW6yQdEkt0U958sXGP2usXC9Wn7tdyFskmYKUngx9DYp4yyD+frtsbGFryDX0aY8PwkqQONnygvF+toYB3esDECZL4RV4S3WBKAIsdNY8NucMKZ5qJ5Q8SaLsFzHcn7inMlq9/TCL1oTmmpmmQ+auG06HntR4AS/l8NRRCCuJRDwB/XSxRLSnLbcrLADoC7E3u28zZ6XmAD9NWEW6BARfQMxpWXeXiBbc2+pnowE4YfhP3v1dvMJPAHdXaRgnSxKXyna1cTuVpIdsXMzHW4tmZPTtPL0RtIArlKGpwTfu/G+fouyXemkBPKOv3k9lAg0TVDZ2IyHuAcmpTvifPOasWlVbp2b5cjnBls/Y9dNOovuDyQ25xyVV3/kvC/snO7U1IW7+8JteBmQ71fHuAtXQb818LGSepvW0t4JDU46KA//erT1TV4NBapTCbV/hIKz5e4MdQ7uQcTxTfmnsUXRsJIK9lBlKI61/J7pAbxKygOD/eb+GPMv9V+L5Acd5eAw3CGfr+CmzsIaBvd+AzcRzYBrrjeRyMoLpyhX9rZrgbhsa1mwZPZYCnu6OX4yJQUun69/muWcpi65c5+HMpLdDFXESbk29tds6N2syhc9C8JqfFOnup+dEYhg8BJZSyCJ8PXS/w7dkiOeCWobXt/iJK6rW19DqLMm7mSEtXIJFO2rijgFpWOwtB9JUJXuqWUeX7phop
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the anon_hugetlb testcase to validate memory failure recovery for an
anonymous HugeTLB page of the default hugepage size. It injects a memory
error into the hugepage with MADV_HWPOISON, and checks that:

- MADV_HWPOISON returns 0, i.e. memory_failure() reports MF_RECOVERED
  after unmapping and dissolving the hugepage.

- Accessing the hugepage delivers SIGBUS with BUS_MCEERR_AR, for the
  whole hugepage.

- HardwareCorrupted only increases by one raw page.

- The hugepage is no longer in the HugeTLB pool: nr_hugepages drops by
  one.

- The raw HWPoison page is neither a HugeTLB page nor in the buddy
  allocator, and no page of the hugepage is in the buddy allocator,
  i.e. the whole hugepage is kept out of the buddy allocator.

memory_failure() sends SIGBUS before MADV_HWPOISON returns, and the
SIGBUS handler jumps over the code that would check the return value.
So while injecting, the handler only records the siginfo without
jumping.

To tell a freed page apart from a HugeTLB page, and to check whether a
page is free, add KPF_HUGE and KPF_BUDDY to vm_util.h.

Each run leaks one hugepage on purpose, 2M with the default hugepage
size on x86_64: unpoison_memory() only clears PG_hwpoison of the raw
page, and never returns the hugepage to the buddy allocator.

The MADV_SOFT variant is not supported yet.

The testcase was written with an AI assistant based on a test I wrote
from scratch [1]; I reviewed and tested it.

[1] https://lore.kernel.org/linux-mm/20261110053331.2708996-4-jiaqiyan@google.com

Assisted-by: Antigravity:claude-opus-5-5
Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
---
 tools/testing/selftests/mm/memory-failure.c | 95 ++++++++++++++++++++-
 tools/testing/selftests/mm/vm_util.h        |  2 +
 2 files changed, 93 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/memory-failure.c b/tools/testing/selftests/mm/memory-failure.c
index 135a2e8069ba..4a043554c740 100644
--- a/tools/testing/selftests/mm/memory-failure.c
+++ b/tools/testing/selftests/mm/memory-failure.c
@@ -27,6 +27,7 @@ enum inject_type {
 
 enum result_type {
 	MADV_HARD_ANON,
+	MADV_HARD_ANON_HUGETLB,
 	MADV_HARD_CLEAN_PAGECACHE,
 	MADV_HARD_DIRTY_PAGECACHE,
 	MADV_HARD_CLEAN_SHMEM,
@@ -41,9 +42,14 @@ enum result_type {
 
 static jmp_buf signal_jmp_buf;
 static siginfo_t siginfo;
+/* If set, only record the SIGBUS siginfo, without jumping. */
+static volatile sig_atomic_t sigbus_record_only;
 const char *pagemap_proc = "/proc/self/pagemap";
 const char *kpageflags_proc = "/proc/kpageflags";
 
+/* HugeTLB settings will be automatically restored when test exits. */
+HUGETLB_SETUP_DEFAULT_PAGES(1)
+
 FIXTURE(memory_failure)
 {
 	unsigned long page_size;
@@ -85,7 +91,8 @@ FIXTURE_VARIANT_ADD(memory_failure, madv_soft)
 static void sigbus_action(int signo, siginfo_t *si, void *args)
 {
 	memcpy(&siginfo, si, sizeof(siginfo_t));
-	siglongjmp(signal_jmp_buf, 1);
+	if (!sigbus_record_only)
+		siglongjmp(signal_jmp_buf, 1);
 }
 
 static int setup_sighandler(void)
@@ -175,6 +182,7 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 		ASSERT_NE(pagemap_get_pfn(self->pagemap_fd, vaddr), self->pfn);
 		break;
 	case MADV_HARD_ANON:
+	case MADV_HARD_ANON_HUGETLB:
 	case MADV_HARD_DIRTY_PAGECACHE:
 	case MADV_HARD_DIRTY_SHMEM:
 	case READ_ERROR:
@@ -187,8 +195,12 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 		ASSERT_EQ(1UL << siginfo.si_addr_lsb, self->page_size);
 		ASSERT_EQ(siginfo.si_addr, vaddr);
 
-		/* XXX Check backing pte is hwpoison entry when supported. */
-		ASSERT_TRUE(pagemap_is_swapped(self->pagemap_fd, vaddr));
+		/*
+		 * XXX Check backing pte is hwpoison entry when supported.
+		 * pagemap_hugetlb_range() doesn't report swap entries.
+		 */
+		if (type != MADV_HARD_ANON_HUGETLB)
+			ASSERT_TRUE(pagemap_is_swapped(self->pagemap_fd, vaddr));
 		break;
 	default:
 		SKIP(return, "unexpected inject type %d.\n", type);
@@ -196,7 +208,12 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 
 	/* Check if the value of HardwareCorrupted has increased. */
 	ASSERT_EQ(get_hardware_corrupted_size(&size), 0);
-	ASSERT_EQ(size, self->corrupted_size + self->page_size / 1024);
+	if (type == MADV_HARD_ANON_HUGETLB) {
+		/* Only the raw page is HWPoison, not the whole hugepage. */
+		ASSERT_EQ(size, self->corrupted_size + getpagesize() / 1024);
+	} else {
+		ASSERT_EQ(size, self->corrupted_size + self->page_size / 1024);
+	}
 
 	/* Check if HWPoison flag is set. */
 	ASSERT_EQ(pageflags_get(self->pfn, self->kpageflags_fd, &pfn_flags), 0);
@@ -261,6 +278,76 @@ TEST_F(memory_failure, anon)
 	ASSERT_EQ(munmap(addr, self->page_size), 0);
 }
 
+/*
+ * Inject a memory error into an anonymous HugeTLB page. memory_failure()
+ * unmaps and dissolves the hugepage, and the whole hugepage is kept out
+ * of the buddy allocator because one of its pages is HWPoison.
+ *
+ * Each run leaks one hugepage on purpose (2M with the default hugepage
+ * size on x86_64): unpoison_memory() only clears PG_hwpoison of the raw
+ * page, and never returns the hugepage to the buddy allocator.
+ */
+TEST_F(memory_failure, anon_hugetlb)
+{
+	unsigned long nr_hugetlb_pages, nr_pages, i;
+	uint64_t pfn_flags;
+	char *addr;
+	int ret, err;
+
+	if (variant->type == MADV_SOFT)
+		SKIP(return, "Soft offline test is not implemented.\n");
+
+	self->page_size = default_huge_page_size();
+	if (!self->page_size)
+		SKIP(return, "HugeTLB is not supported.\n");
+
+	addr = mmap(0, self->page_size, PROT_READ | PROT_WRITE,
+		    MAP_ANONYMOUS | MAP_PRIVATE | MAP_HUGETLB, -1, 0);
+	if (addr == MAP_FAILED)
+		SKIP(return, "mmap failed, not enough HugeTLB pages.\n");
+	memset(addr, 0xce, self->page_size);
+	nr_hugetlb_pages = hugetlb_nr_default_pages();
+
+	prepare(_metadata, self, addr);
+
+	ret = sigsetjmp(signal_jmp_buf, 1);
+	if (!self->injection_attempted) {
+		self->injection_attempted = true;
+		/*
+		 * memory_failure() sends SIGBUS before MADV_HWPOISON returns,
+		 * so only record it to check the return value: 0 means
+		 * memory_failure() recovered from the error.
+		 */
+		sigbus_record_only = 1;
+		err = variant->inject(self, addr);
+		sigbus_record_only = 0;
+		ASSERT_EQ(err, 0);
+		/* Accessing the HWPoison hugepage gets SIGBUS again. */
+		memset(&siginfo, 0, sizeof(siginfo));
+		FORCE_READ(*addr);
+	}
+
+	check(_metadata, self, addr, MADV_HARD_ANON_HUGETLB, ret);
+
+	/* The hugepage is no longer in the HugeTLB pool. */
+	ASSERT_EQ(hugetlb_nr_default_pages(), nr_hugetlb_pages - 1);
+
+	/* The raw HWPoison page is neither HugeTLB nor free. */
+	ASSERT_EQ(pageflags_get(self->pfn, self->kpageflags_fd, &pfn_flags), 0);
+	ASSERT_EQ(pfn_flags & (KPF_HWPOISON | KPF_HUGE | KPF_BUDDY),
+		  KPF_HWPOISON);
+
+	/* No page of the hugepage is freed to the buddy allocator. */
+	nr_pages = self->page_size / getpagesize();
+	for (i = 0; i < nr_pages; i++) {
+		ASSERT_EQ(pageflags_get(self->pfn + i, self->kpageflags_fd,
+					&pfn_flags), 0);
+		ASSERT_EQ(pfn_flags & KPF_BUDDY, 0);
+	}
+
+	ASSERT_EQ(munmap(addr, self->page_size), 0);
+}
+
 static int prepare_file(const char *fname, unsigned long size)
 {
 	int fd;
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index d32cb79d9905..19d3b46125e5 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -22,8 +22,10 @@
 #define PM_SWAP                       BIT_ULL(62)
 #define PM_PRESENT                    BIT_ULL(63)
 
+#define KPF_BUDDY                     BIT_ULL(10)
 #define KPF_COMPOUND_HEAD             BIT_ULL(15)
 #define KPF_COMPOUND_TAIL             BIT_ULL(16)
+#define KPF_HUGE                      BIT_ULL(17)
 #define KPF_UNEVICTABLE               BIT_ULL(18)
 #define KPF_HWPOISON                  BIT_ULL(19)
 #define KPF_THP                       BIT_ULL(22)
-- 
2.56.1.987.g2ec0ab4260-goog


