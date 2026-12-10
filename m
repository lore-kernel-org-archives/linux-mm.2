Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D436606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Avo9kYQK
Received: by kanga.kvack.org (Postfix)
	id A7EA76B06AA; Wed,  9 Dec 2026 22:25:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A561E6B06AD; Wed,  9 Dec 2026 22:25:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 993E06B06AE; Wed,  9 Dec 2026 22:25:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 524186B06AA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C93EB40605
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:08 +0000 (UTC)
X-FDA: 85526632296.01.6312DB7
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf25.hostedemail.com (Postfix) with ESMTP id 133F4A0010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:06 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Avo9kYQK;
	spf=pass (imf25.hostedemail.com: domain of 3kRsaawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3kRsaawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873107;
	b=J5tL+6tYOsP1VXONGAvDR2MOLwAcJGp1UWdpEab0zZhW1JPqqeeSiuMgocfxp0fUIT20JW
	HTkNwrRIswKSqF8bORHQxROEMXej7KpSiLdyoMQ7ACPqp3yXUJiLVvOtrHmoa4gPwyekus
	qkvv/Xppy5z8dSVDjEoiUiutaxQD/DA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
	b=CCELoJEQcinBdbWIBNPG/FVJ6mFkXkrg0LRLBPBVQ0xvSJBzdVo+iEy60z5aOm21evMkmX
	8vZCMV1CWXMlc4camaSSrFV0RoKJN9Q+kYNk/uZUIg4JdKrTwBRvgqtskzICx9OJAUIt/g
	qQIwFF45qA2An4UwWtMotQ53xf/gLZ4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Avo9kYQK;
	spf=pass (imf25.hostedemail.com: domain of 3kRsaawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3kRsaawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so268695a12.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873106; x=1797477906; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
        b=Avo9kYQK87E55ef0WVGat6VVdiNjNJ90AXlv1jpqs3ygE2oIAe0FKJUnLjCxWshkrP
         qV+Gg6C64QLTDLnsuGtUihbPpQntc1xhw+CI7Z16J4JLl8/ShaTP4eitcDoZpGKuLFKH
         BQhYm68j7fq1Yxv4+d2P4O5p9lfClPmvgUvhl+ySh0EmgmvFqVT6caoBU8CaE5ow6xoe
         uXOVl4gZX+KsV2sBXPAss8ZM+e6LaLfirzUC8DYbocMdP1Gl1DaVN0armY3trNo6zi20
         C8iNT0abcldZwQ0ybFHsPi0bAhJSSWk929/cppJ24CX/PJIzsqw3PCF5XaadVbe8zEv1
         LOPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873106; x=1797477906;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/uEXyDSMep35hmsXrga6glcV2kUgElLGG39lXRBtRM=;
        b=UZ8CEelRibmFL6VzsRzix+3FgejhEBTLBOnxgtF1hmjBqstAhjYEbF7UqeS9K20lht
         LjhSuGg4YCCKux6iBFz7pVmLPz3pJGZmI2de/qAX4z5ltZn9ZQ17fHp31ku7cGs02DoC
         pTkikf+Vc7AK0GmGZS9rStq+OHFmvd7sbvD+kNCwpfvwZsV+92TvWibeER/kp8zqFV/i
         QXv8B4tGIyms+btsBNDYyCQzgvyvNwKEWtlCGM6tffzQ0yOQMCcRwwo9SMWifk+48LEd
         hgtvJCjrXEeTCQbJE857QHjXb8DN8KqPYZaBqZkPHurYVMc7nFxQAtqzIaesMn6Ggoms
         IegQ==
X-Forwarded-Encrypted: i=1; AL+hErFd7mKaGipuP6dG6AIUWybN8EodldhHfpZiKbv6bREn6FeK1atzi9nd6QlK55ZHa2lVpv3UjcpuKQ==@kvack.org
X-Gm-Message-State: APuU4Z/L/8/R28TIyYFBv+/0XhRopSn1brFN90RUQia7BRziEFYDbGVP
	mvAw8K5wJKd7iPP2tKsyiiKDcxUKAnAf71jMuj2xBATS+Hy6CqPgPpzd1Vfk1J6g5fHYXzUrzua
	zchtPmIi8ahnzfQUmmNL5aQ==
X-Received: from pgfv13-n1.prod.google.com ([2002:a05:6a02:874d:10b0:ce1:4743:5edc])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:4910:b0:41c:26d7:d693 with SMTP id adf61e73a8af0-41c5a610b8emr5064756637.21.1796873105746;
 Wed, 09 Dec 2026 19:25:05 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:26 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-19-jthoughton@google.com>
Subject: [RFC PATCH v5 18/18] selftests/mm: Add HVO pmd-split fault injection tests
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 133F4A0010
X-Rspam-User:
X-Stat-Signature: fdsj5etsyiuikawssnd7uq3prwe95ur6
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873106-474037
X-HE-Meta: U2FsdGVkX1+/1hdZ80pK14Xd0pdwBTUcmyd7osPwnfxLk+ho6Y307I/f3JycWOL8G9C3EfUv2RdB7f67cDOpbm8xp67coXMNUCEc/BgYywQebv1edhcOK0ItSWoJFmgwz+dvWP19GmQPhH9kW5yolJsUeq54dJCl2xIaDAqBawMwcVFJg26iVPdHCFx28LkBh00t62AB77UmUtRhI1JWmODjDACY4JjQ0Zn6BL5BNU8vdAWn6ZZlcJiIVlHuSo9xoeZDuIOS8iNzDn5RZL7cOeVQeR9FATFAti0wJEAVkDWc0Ms8IBP7wKtRNrx6xND0UdxTVxz9cQMCGw9iubyZ2cPCSVahrd1GZss7jF133LexNznmYmHuWJd9N+Rcw6QSQb6tFIlai7xlEbKx/OxfXsNMqeTQZhnft45IUfiEiFZC07MnwTbhdTkZhZTtr18BPROxawPKh41KBzJoWRrcAEZDgFXoFpZ/zKwmErG6dOLcblUJmleYWRasynNuXoRkqs/MmTzT6bKqk3aZxwrtwlsTmt9noVQQetSzM8O0/BRp5F9Y8chqXZzalbLnKXbwos90FKghIzcwt/uRuFgidJYbMisRTFisBkEdIJxiEsLhcvoFgohCYHiicj9KayoD9cSn6fYkfaZMjRJNGEH4m9wYDsR6T/U7WJcXi45XTzEOCqbUGh1Mx/Cxp2zqOFWuapWHaI9ux3AD/FR7gmy46YTdCmdz3NPlYnG6C/nj9owxpLIc8eKs3l59XPC7gGUxk7XsZpRT0VCwrg/oMNuBhsCg4sFaKW7Vd2Ygi+k11XAXzSvZTg62W/ti1WG3W/hBm7oPUpLPpYmAQKeepFX9EG4JKd2zI1722NoIrvH+noaaLSpRGbLCObnVDteXuG0SkMwe2OwXRLjwAyFU1xoO/Z07Kbu+Vx63T7uRt2SuYwhWxuyOUmTAqkS2obisIDjhX73Th243De01TZ5sw2I
 pS7NXWlN
 3rD88u0uqKESYJ9uTh4BnDe3p4o5LN8Nw3BU1LOtWs99BrN786gDqpWOb7m+JeVPBhXgdobIZ2GP3Vc4mc4ypN83sPP41eNFgGhmaMpQ9t9ey7bFMH656qROqBXLWassmHLdn0lzcwiZtefQstqu3R0knOAkxpTITYdZEmBUHWm6gzNvj+M+wiVAhT0RbGXvOgSlD8y5XZTvGfdqY1BDlrZdPeDnI/2Z+8Km4NjTbUJyD66b0qfx10/roG5ADoHUmu6D1UypyuIeukBf31Tmtvfk9Mn2FrND3U7RGJFBPjlYxfmO+9i46wUOyHElXPtGfNIX/HYBgMaLdBySI6YT2dSdOqRTceHPG5K3M9YAX6JQl2t7BeeFlcKm1YEf7kiE6wk3BX8RN6cm1WYW+E3sV7wXls8vLwv39/dJk4mcnL/2LDKhZlbq25s6TfCRWGcZRhD/yDL5RBf8DBRISFS7Xps3Ty1RT4SPR10ANDYFqRwYC6wSsttXlNybMhA7Z9X3ZCMxsQRhQN1R7L1yvuaw+TmaqNKJjs6XqaBsDo+AiePe30vHN6VFlB/ZV3AQtyYKpcK5y/DQpOankmCX+9mNDr7TmO9t9VmWpJpW4Zg4kdLOIkdpETBl29C4MG5o8OwIaSBWvdgXio3gLiQS6mzypLUSrf8jjnETGiA/LDMY5G+1AQyyTjl9YJoDX65kn7nbcx1hyk0xSUxezxOJq2KjN699juNZSWHQwS3uA1w+HJWwZKBWTXn+ZyPIOr+VQ1OCiJu2YeorbEcjYvQQt7IypZds0qfwUW9f+Uz3KX3lUsSXX91A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Run the stress test with PMD splitting failure injection enabled (if
supported). Keep in mind that vmemmap PMDs are only ever split, never
collapsed back to PMDs, so run this step first, before the main stress
test.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
index 8d373b5bea29..0c4c965e0e46 100755
--- a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
+++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
@@ -4,13 +4,16 @@
 # Stress test for HugeTLB vmemmap optimization (HVO).
 #
 # Phases:
-#   1. accounting: allocate N hugepages, check that nr_memmap_pages +
+#   1. pmd-inject: churn the pool with fail_hugetlb_vmemmap_pmd enabled.
+#      Runs first because vmemmap PMDs are only split once, so later phases
+#      would leave few PMD splits to fail.
+#   2. accounting: allocate N hugepages, check that nr_memmap_pages +
 #      nr_memmap_boot_pages drops by exactly N * (vmemmap pages per folio - 1),
 #      then free them and check it returns to the baseline.
-#   2. stress: churn the pool (optimize/restore) while concurrently reading
+#   3. stress: churn the pool (optimize/restore) while concurrently reading
 #      struct pages (/proc/kpageflags, /proc/kpagecount), compacting memory,
 #      and optionally reading page_owner and offlining/onlining memory.
-#   3. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
+#   4. pte-inject: like 3, with fail_hugetlb_vmemmap_pte enabled; this hits
 #      both the optimize rollback and the restore (partial HVO) paths.
 #
 # After each phase the pool is drained back to its original size, memmap
@@ -313,7 +316,7 @@ cleanup() {
 	local t
 
 	stop_workers
-	for t in fail_hugetlb_vmemmap_pte; do
+	for t in fail_hugetlb_vmemmap_pte fail_hugetlb_vmemmap_pmd; do
 		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
 	done
 	reonline_blocks
@@ -394,6 +397,7 @@ accounting_phase() {
 
 echo "$marker" > /dev/kmsg
 
+stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
 accounting_phase
 stress_phase stress ""
 stress_phase pte-inject fail_hugetlb_vmemmap_pte
-- 
2.56.1.987.g2ec0ab4260-goog


