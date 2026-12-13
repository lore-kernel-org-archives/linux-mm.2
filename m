Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47710606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1KAi34x6
Received: by kanga.kvack.org (Postfix)
	id 133686B05B4; Sun, 13 Dec 2026 15:09:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10D6E6B05B7; Sun, 13 Dec 2026 15:09:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA0236B05B4; Sun, 13 Dec 2026 15:09:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A5BF96B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:49 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0ABDC1A0183
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:49 +0000 (UTC)
X-FDA: 85540050498.23.2530B3D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8C9A2180010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:47 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=1KAi34x6;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192587;
	b=WRlnPbMU3ywuhlLRmlvYEJwS1Ig0Hsj9KRUWc8Ji3Sm/qByWwMPuKA72dF4T/HVcc2FdD0
	jMGrWAavr5/guWv06a3ntpAUxtQ0hL58tq5eRdvqvJiURKKJixYNMhbIp1bImSCWHyRLFs
	8s1gwgVy1tUG+pZLR0Am31GJt3YWTU8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=B3LA00CqN0NhGDxjLlopfrlxdcn6g4WZ6T8Igs9dRk4=;
	b=8rXiZ3WXPxFc449xZD1tBXyFTTBHiXErM6AtmO8sBgQUFH9Llvrl5e9vJxozhoxSuMuE2X
	uDyzBbQJsLTGrU9mnyET9g2elPcOpowf/9jX8A2zsqmbIDS7QF5KJg8/VA8LXyAif0d3W7
	dux6ALbCXAE7cXzo8CD28Z7/FtOZ/oU=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=1KAi34x6;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FC81601C8;
	Sun, 13 Dec 2026 20:09:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1A21F01569;
	Sun, 13 Dec 2026 20:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797192586;
	bh=B3LA00CqN0NhGDxjLlopfrlxdcn6g4WZ6T8Igs9dRk4=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=1KAi34x6nuG6ZND59yezLzg3VaFmlJlDgcBaWZvJMAmn8ZBmsIhRDOduWRH7/O4O2
	 xg2b4O83wfrW2/5YO4Tu7wNje//pSUKNI7uePGCva9os1mAEFfJi7jQ6/Le31JHRGs
	 kg9hadTSkFAx+3jxxfsqI31nfIirQkUfKYKUmJPE=
Date: Sun, 13 Dec 2026 12:09:46 -0800
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Shuah Khan <shuah@kernel.org>, "Pavel V. Panteleev" <panteleev_p@mcst.ru>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <0fc41fa96449475ba93e5606298fa1a9.4@linux-foundation.org>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Subject: [PATCH 4/5] selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp marker
X-Stat-Signature: 79mn4eoqj1rsm5b51a73ps4fuco5nnm4
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8C9A2180010
X-HE-Tag: 1797192587-839857
X-HE-Meta: U2FsdGVkX1/1DBGhfE/lqLEUDPxWDK8nnIOPTESkHIvHm06JYb6AL/LmbjSSQeVM0kYzzy1LPvSLwd9xHc4eOqXJymQU+dXdeKf1iFRr3jknIFrV3YEww+116audIM7LdsSf9aZBsZxcJMBaaZR7IepLqOUNVetss9xgoLtUMduy2SoZSBDmdgQaWf4ZgorI0WcZ2lcMIFQ7GhnN9AxXh0zNq8xB/UhGGlatDIcmHvpez/ToSVAIJf7WZOs3J3RnALGlZUZCthNxYjlRPTW14w74UzVr/+o6RiJGPtz4ADM6XOoVypLw3/PRDp9J4Y0pMCG9KBi5fL3TNLyBW7CqmJPK9q3ov305/Q0wFoP8s3bhlQ3iCnkNvcITWIqFnHWqZhebvlDeoV4kgnVTKyceJ37bZTp6v2bdO5CoCvkIJa+VI7DJXCsk4XCAkCKI+nE3oWCelS58aEFJFfW4qeiSdLvYgREUnE/rzc/rgWpGUewkMbwQvuGY6f72cEJWUGBo6eVranqKAKsSqIut1y3U4UJb7KmyAaOv/c1qI9/jrDGwfrBK7kqv22FQBEBfKyKI8BK0YR21mdo91SH1ah3YMUn6OP/eaemqDwFHfXXnc5F47yFIZreaa++GEoywMNBUeQ3K2DumO7rVsURpspGHbmOJeT1Y9QolIdIZjerkJftyqbF9Rzy/+ZCm3bbxQ2FTd/gGLOUiFALgEf8J9r8RF3irA4cT3o3mQyRmjbOWKUJNVD13KllRYKPgBDhhvL7jjBVLBI2SIEMjtl19YaqV4INIObeoYSjI1cSJVwtqLQyzsBKYPPtC8/Z8Lq0V41kCo2/V5fSWW5w/Ev3uRFvxT937E8x0hGOcxsdMVEN1xvx803VN8FRAh7XkXa3cfLPxdLfGOowO+OEOygvwlU7gIjYmYCgNveWRkerPDC35huaSLbh4DQJUkNiglPM+8iFUedsM9mGN+b2TbMeHMVr
 8mJN1TAB
 3AUnsQKG/kNmPaIwBcA1Y1v++nGthsUdmQ9lpVbtd6mFWid0NY7myEbbLWaLGx00CbyCQKNk4yoaLTQT4PN/KMywbuz9NrxHmhoNKKq/EuZ09SCnWV7lk29pLehfHo1wjT7rm8OBQsQvZBhUKUpYXCQN7qiTyw/vMzxx9/GLa5mDbJ9FACOoiKSOA1ZOqWlG5gSIaOihqmAwDPWJpw1cyyCpOWLm3M0ftcmUTdEfDY5MTe0Wy7wSBaxSx1FStLAjQBV7DfVv1wZVHIKNQzTaWU30cElCmMMYlMoec6goSbaF3Bqars/ojuHiV0Iy6cblf/lWvREVG+97kespneLMKE3s1VO5L58d7djpMIzyoVuMGTtl30XF8DSfVufepGa/gKR3WfBCAVBByahLWJixMh2VUaaHT+GKKMLZm/8hzRyKVE8LjxB8109huosyRRpxpniNZJSBuB42STs+PhMDtS0f58VBNKf6dTyZWpWmKOc6/LfhVhNWcI9FiQzmoKiwCHs2BSjlNA3dp5j7DZsp4O1hq51CbZ3CmUjBDU0ggC13KGm+CqLxxGwfSw9YOT9lcQVpQBQ2Lung18HdcwYyRHaWITqjWERnw2jaymLltEaipruwqlRHHlG+3HVCB2EFa+Tk6ELgHgIVymwizG+17ZIvxL5iAFuO1Qrm3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Add wp-marker-zeropage to uffd-unit-tests.  On a range registered
MISSING|WP it write-protects an unpopulated page, which leaves a uffd-wp
marker, then resolves it with UFFDIO_ZEROPAGE as a monitor would for a
MISSING fault there.  The ioctl must succeed, the page must read as zero
and pagemap must still show it write-protected.

It runs on anonymous memory with UFFD_FEATURE_WP_UNPOPULATED.  Without
"userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker" it fails with
-EEXIST.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
---
Testing (x86_64 KVM guest):

Without "userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker":

  # failed reason: [UFFDIO_ZEROPAGE on a uffd-wp marker: -17]
  not ok 40 wp-marker-zeropage on anon

and the run carries on to the end: 122 pass, 1 fail.  With it, 123 pass.
No other test changed.

 tools/testing/selftests/mm/uffd-unit-tests.c |   52 +++++++++++++++++
 1 file changed, 52 insertions(+)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -404,6 +404,51 @@ static void uffd_wp_unpopulated_test(uff
 	uffd_test_pass();
 }
 
+/*
+ * A monitor resolves a MISSING fault on a uffd-wp marker with
+ * UFFDIO_ZEROPAGE.  If that fails with -EEXIST the fault is retried
+ * forever, so it must fill the page and keep the write protection.
+ */
+static void uffd_wp_marker_zeropage_test(uffd_global_test_opts_t *gopts,
+					 uffd_test_args_t *args)
+{
+	struct uffdio_zeropage zeropage = { 0 };
+	uint64_t value;
+	int pagemap_fd;
+
+	if (uffd_register(gopts->uffd, gopts->area_dst, gopts->page_size,
+			  true, true, false))
+		err("register failed");
+
+	pagemap_fd = pagemap_open();
+
+	wp_range(gopts->uffd, ptr_to_u64(gopts->area_dst), gopts->page_size, true);
+	value = pagemap_get_entry(pagemap_fd, gopts->area_dst);
+	pagemap_check_wp(value, true);
+
+	zeropage.range.start = ptr_to_u64(gopts->area_dst);
+	zeropage.range.len = gopts->page_size;
+	if (ioctl(gopts->uffd, UFFDIO_ZEROPAGE, &zeropage)) {
+		uffd_test_fail("UFFDIO_ZEROPAGE on a uffd-wp marker: %"PRId64,
+			       (int64_t)zeropage.zeropage);
+		goto out;
+	}
+
+	value = pagemap_get_entry(pagemap_fd, gopts->area_dst);
+	if (!(value & PM_UFFD_WP)) {
+		uffd_test_fail("uffd-wp bit lost");
+		goto out;
+	}
+	if (*(volatile char *)gopts->area_dst) {
+		uffd_test_fail("page is not zero");
+		goto out;
+	}
+
+	uffd_test_pass();
+out:
+	close(pagemap_fd);
+}
+
 struct wp_copy_args {
 	uffd_global_test_opts_t *gopts;
 	char *src;
@@ -2749,6 +2794,13 @@ uffd_test_case_t uffd_tests[] = {
 		.mem_targets = MEM_ANON,
 		.uffd_feature_required =
 		UFFD_FEATURE_PAGEFAULT_FLAG_WP | UFFD_FEATURE_WP_UNPOPULATED,
+	},
+	{
+		.name = "wp-marker-zeropage",
+		.uffd_fn = uffd_wp_marker_zeropage_test,
+		.mem_targets = MEM_ANON,
+		.uffd_feature_required =
+		UFFD_FEATURE_PAGEFAULT_FLAG_WP | UFFD_FEATURE_WP_UNPOPULATED,
 	},
 	{
 		.name = "wp-copy-reregister",
_

