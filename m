Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D104606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 17:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPtkjJLz
Received: by kanga.kvack.org (Postfix)
	id B402F6B05BA; Sat, 19 Dec 2026 12:23:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACA2D6B05BD; Sat, 19 Dec 2026 12:23:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 944F36B05BE; Sat, 19 Dec 2026 12:23:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E38F36B05BA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:23:26 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6CB68160C9B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 17:23:26 +0000 (UTC)
X-FDA: 85561404012.15.FB2DB86
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id A99BB1A0007
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 17:23:24 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HPtkjJLz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797701004;
	b=wo2BVVdgWrETn7jTI6WLu4/6HDVEnmeSakuSPtyORZzAlQU6nfmIFietdAfE7QfZLTRZSk
	toRtwrwcGR1iFgg+5KXxiEsC/eoZ+nd3z7WvNTQm/Kd3uDj8lLZgtd7khXFVGYoo21KmKf
	eTTb3axZ0PhRVDk8mXskPSX6LNEFdA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797701004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=9kPNA5lvehQ4yfj07He5fUVj6HPKDTbSiGNFUr9bLbs=;
	b=YelsG2FaY+EYBqqvT6sGzoMzBqR/rOgHv8cQUAUZp7n9MZi3fxBG4aRzS5apaFpiljocSm
	HqQnbl+nZgs/Guwq4B1owKZrj1jU8T3NuU46AxEBLEbpl6kz+7gD+yuakd4f+VlkkKbgHv
	u8i/BLuagvAF1p/mzUEUPthmLCDJItk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HPtkjJLz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b955c296b6so1690794a91.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 09:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701003; x=1798305803; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9kPNA5lvehQ4yfj07He5fUVj6HPKDTbSiGNFUr9bLbs=;
        b=HPtkjJLzI3zpvVpMO72rCI6cWYptcGuB2JdZtZP2huZ/ImVCasa8Mr/k+rPNH2OCEb
         ktAYrF1jTSe8prKL3zeXqkoM459rj+piJMoaPfCJsAcxGBlLCB6MlDmZ6MlWWvLNm9vD
         ySiS5glYBgFo/zM0nLTRkTiXUvFe5Y33zVCRNU0lnts5J+BTY3GxAN+aTQHPmagQhW8Q
         4Whh3RiC2C+bIviwicrcO83NehEe2Vkf5Opha5g+dBqdvlpJ+zXUm92eKzIo1LPjFw/0
         88mkI05+ItTPRlYGGQpO9TeiZ0QDIyX81/zjSJv1e0z4ntGbNINoGCXjVULs/iZKnlnp
         ffVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701003; x=1798305803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9kPNA5lvehQ4yfj07He5fUVj6HPKDTbSiGNFUr9bLbs=;
        b=EgE1/UbNNfU06MgCjXecY1da04RsYzQgLcuTO6Ij1pT/DVFdizpgnP3xuEe6ncJ8jJ
         EhtB9Ry5KpmTXXMHbsMLOrRZ896IGcDGpix1EtI0rm3iMh+ZK0G9PAGxZyp1kO63oK3y
         6HoK2cSwKaep/p03IbB0OV/tC7U/6/swu5FWDJcu7ZbyhF38vQx4JsggnesGZ8311XRQ
         8puKG1RnBnqWj4LtXaF3dPXEeT+N2SpGvlUdL3mMfl1aQOwpFe+NabNY/EJeEiay6YMl
         0B6bI6Ivr9G4VpThTlteDdidwHx8mDzzEHy55lXKP1r06DLgaUQgA0LEceF4VO9nPIhI
         Ctyg==
X-Forwarded-Encrypted: i=1; AL+hErH2NDu1tEWRJyQqTNC3x7zg8kQsQyklhym81HemFSInCmVOkP5jMX2ssKXIpxlF7KQOe5GWiAnOYA==@kvack.org
X-Gm-Message-State: AB4q+uHMT8KMOtpASxyw+7jyXE0dkF9RyPJPM5tCDGj2JD/wWWoLoZ/t
	XUcm0ITylTCfbJl40Bef7erEBLCKEwocbgzT63Zh8yyNJBjYMgNbbmRh
X-Gm-Gg: AZFdTZesFvNwkubeMmgmCmpudYSyYFnqm+jLV9QhN9c5XaHOVgO5wc9656dyhcnKz6L
	/tAUs61bFFwbRWREKJyo4H9YGgIpGbGDUZOxopG3hOBX2HPr6nbGwjspvCg8CoaEgftfpSmRabh
	5J33BESPmNUMYVrySELtpNTpoLx+trGwr2ApLZZaXYeOiknvtYpMO8XdE8oPshUvFoLf6dgvYdo
	+NkdduygipjJUTGSgm4/DGUemw4D77wCQTWtLYnVcRGQ32q9peHoSaAqa5Z4JQ/0YfUJ16dXCII
	LzNTj5wQ0P86twKmyepxMVuyMNIM3Yx1fztBo0hHsQrkBE2DsVcj+VbJTiNJ4ImfRbxQuLoBWco
	MXewCKhHP82G8gF/t3Pz8mVXt7cH9HHGmT0YxMNrgogUnck6YrrCEBet68CCvJTq4f5vaxKiVVy
	Qs1NPGyE+lveFDkcNO/sa0m1FVB2TEJBfy/7n+LaTPsNz5ljg107RfS7SfaUupa1LKh8OlckN6e
	bTf+TeZFJqE3nYl1GOjmzNDIJQNTTBKbRTWqOhbVgs+OCgp+xt5GqrlZRodiBi5PDWDDTBPcwLd
	Ha6JqBwTzVDzAG2ow8+06I7XL20V/9jsD8h+cQeBBZku04b5NWw=
X-Received: by 2002:a17:90b:2d84:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b9b3c4ae6fmr1788970a91.43.1797701002934;
        Sat, 19 Dec 2026 09:23:22 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm4674405a91.12.2026.12.19.09.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:23:21 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kurt Lin <lylin1023@gmail.com>
Subject: [PATCH] selftests/mm: add a C version of charge_reserved_hugetlb.sh
Date: Sun, 20 Dec 2026 01:22:59 +0800
Message-ID: <20261219172300.1922581-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: a89m713edob53ersyiszg63haaw5wzp6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A99BB1A0007
X-HE-Tag: 1797701004-560580
X-HE-Meta: U2FsdGVkX1+hDY2OTE63XedFwx6R7TXEVLDwec2VzN1NAX4TyQEfzVOAjGBMNMaRlfWcCMTq3trOzyap6pt/cx6zaITQKPDis1R8fGvbk/Ht/ROfHlAj9hTuUZkPEX5/OYTD8YiCO6O+GLHiN4X54lls9skSPYoENI2qbyA9TrOxoqH0oFjw/PY0Icw3Oc9nxURI/wQs/d+BCKpozYSAjH7NDFCdqzFIUdCBRYdMmg3DuQGUQduzzPv0Byn5llAUega/NRYrzG2Q6hSL0EdrkSHrc+7lGpeVpNd+qXdGO2t9ETd0OK42mRXvv6FGsxvi4e1A5IaodE4+tVsqrcnDKOCAx4DDLFcAFHjJLRplp/DL4HbAewZkV+CJlwViXvCQG05ftL4rTnmdn29znkLFBqo95lmG1E3yqM5jDvdHVa6IYSBzoAQW2DZIV+bDq5/gCmZG9a4d0M70+3er82Pj4LsDHWnb3PHjrm0werBLuFU/AOEwWU5JLlDFqjuwcOwd+6Ndolzvpf7mhUVqf2nsVK7ZiZRvwO+eXDk2lSjLOxne4SwWe2cmpwPXbSztSu/uKWhP9ZVwESjJ2OsTg5+Jlrsp7afYRF1N9/KK0GI9DGw7fdsf5br2VuB0RQ2gNRrWTZiql1IqnD0n6e3tuVb3fD11KN+jp5E1t7S7L9maPim/ThgU1hJLpHIE9wiJ1mL4W/q2X3u9EzlJb2JwakTtFn6fK/hTwWld1yqpLqljwSz2Y4rdm4DTkysbSv1nqYLFd6bK5LAwLAaJEvKryZdz/isvjjjxa/cIEDQlcnk7jTJZCK+ROmfOjOz6AvUKMGVI/ytKMmhVO6VOQx/+XrbgHORmhxghXXLvRxnUJFgztsFAIhVyGNTFL4XoFtDcklJ1mehfqx64PtIU6gqAj35lYWP/Bb+xyugyf4zbAcSq/rln/yO26HmXfPpMGsfp7xQc6+p1rGYFfa6oseeOedZ
 WfRVqrjv
 RRuvU/xMd2ySMj7eVfLVnEhQExzohjnZp97tv5Px9tQgV6siY47OcuRvpG83nGPzM0EJLiipCQSFNXVlt7GMbnp4yhJZJIUEKWTXwBxWODr8M1DtkWRkfVg1aSiVPVvsqccHOyTMGXMnx5SxF0VDnPTnRV1SE346tPoMKiYhnv45RuGvGc0FWsCjfLFbnxRajYEh1yXm7p/S30iks/UMa5jxNw+WTpY8hRZuBUzzxJXT833tMnIgJYDybhyTf/GXYG2oWpVkFgc5kNdo8xCx1gKWhqqd/YvyDPpSuFsgQ4IUqeEPu1gUjS7oBK1x37NQjU7QdCBD0E9SQjFgUYavHePjDpHLH/v9nuhq3nRV9F5v9KLv3RAwK25JaYF4tzXgW34ruYkzOEC0oBlOV3Q+dmSZt7e8LD0qkVjQV2qnPIbAeiLbfVAZlITkuhIlvtlruit8ika8I9ivuGeSnMx//TLAQKUgSr+uTIRsGM7brw+9fYSS+KQi+5aWqzFLqt1YyU5APEkRpdrKdZyNgc5D3sq40W6E2tskM9/YT+oJLnj5gp/hEdhCyvW1vbOFytCKOF1eVZiaLmVlC+zdYSM+vUnZfq09JPLlQRbiXCwCDdpCSVYuXHIf7CRxgByNyqNBl8qNsuMCoWsFaMiUD35ScfCKtqt23mb0ZqIyjX4sHimx9bNwD75U/OYZU+9Np3uRMLcNItuwSYYp5s8M9Hqq+KFhkGAeo1aQt/N1iE0eRWL/e6loQfToPkAhLHhLlsg+LHBPNRHRhUbEZUTXRcC+dfkv6mUSEzQySj8xW+Ku8ehYZqNedJSGPYCc52jGMYwJ0MDp8qcohdeim4FU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

charge_reserved_hugetlb.sh takes about a minute to run, which is too
slow for a selftest [1].  In the same virtme-ng guest,
"charge_reserved_hugetlb.sh -cgroup-v2" takes 62 s, while
"hugetlb_cgroup -cgroup-v2" takes about 0.6 s.

Add hugetlb_cgroup.c as a fast C version of charge_reserved_hugetlb.sh
under tools/testing/selftests/mm/, wired into Makefile (reusing
tools/testing/selftests/cgroup/lib/ via libcgroup.mk and
tools/lib/mm/hugepage_settings.h) and run_vmtests.sh.

This patch covers the existing script's scenarios without fixed sleeps
or polling of the charge counters, verifying the documented interface
in Documentation/admin-guide/cgroup-v1/hugetlb.rst and cgroup-v2.rst:
- reservation (rsvd) accounting at mmap()/shmget() time and fault
  accounting at page-fault / MAP_POPULATE time across hugetlbfs,
  MAP_HUGETLB, and SysV shm;
- reservation limit enforcement (ENOMEM, no SIGBUS) and fault limit
  enforcement (SIGBUS observed via waitpid());
- uncharge back to zero on unmap/unlink/exit;
- accounting isolation between multiple cgroups;
- cgroup v1 and v2, and every supported huge page size with enough pool
  pages.

As requested [2], charge_reserved_hugetlb.sh and write_hugetlb_memory.sh
are kept intact for now and will be removed in a follow-up patch once
this test settles.  write_to_hugetlbfs.c also remains for
hugetlb_reparenting_test.sh.  Additional documented scenarios not
checked by the shell script are left for follow-up patches.

For cgroup v1, if no existing v1 hugetlb mount is present and cgroup v2
does not have hugetlb enabled in root's cgroup.subtree_control, the test
creates a temporary v1 mount (retrying briefly on EBUSY while async css
teardown drains after a preceding v2 run).  If hugetlb is already in use
on v2, v1 is skipped without modifying v2 configuration.  On teardown,
the test waits for temporary v1 child cgroups to drain before unmounting
and for hugetlb to rebind back to hierarchy 0 (cgroup v2).  On
pre-existing v1 hierarchies co-mounted with cpuset, parent
cpuset.cpus/mems are copied instead of hardcoding node 0.

1 GB pages are only tested when at least three free 1 GB pages are
already pre-allocated; the test never grows a gigantic pool at runtime.
Every 1 GB fault zeroes a whole page, about 107 GB per cgroup version,
which took 11-19 s per version in a QEMU guest.

Tested in a virtme-ng QEMU guest on mm-new (14b95caa9960):
- cgroup v2 (2 MB, 71 tests): ~0.6 s (~2.4 s with KASAN)
- default v2 + v1 (2 MB, 142 tests): ~1.2 s (~4.5 s with KASAN)
- cgroup v1 + v2 (2 MB + 1 GB pre-allocated, 284 tests): ~24 s
- verified on multi-NUMA, pre-existing v1 + cpuset mount, no pre-mounted
  cgroup, SIGINT/SIGTERM interruption stress, and negative testing with
  hugetlb_reserve_pages() rsvd charging removed.

The test code, build wiring, and this changelog were drafted with
Gemini, and reviewed and VM-tested with Claude across multiple rounds;
I directed the design, reviewed the code and changelog, and verified
the final patch.

Link: https://lore.kernel.org/all/20261205003359.261a676af447f5e8d90ef790@linux-foundation.org/ [1]
Link: https://lore.kernel.org/all/20261218125532.d90b9d06120efbfc33937988@linux-foundation.org/ [2]
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
Thanks for the guidance on reusing cgroup/lib/ and keeping the shell
script around for now.  I'm still learning this area and working on it
mostly on weekends, so any feedback is very welcome and I'll follow up
as soon as I can.

 tools/testing/selftests/mm/Makefile         |    4 +
 tools/testing/selftests/mm/hugetlb_cgroup.c | 1442 +++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh   |    1 +
 3 files changed, 1447 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_cgroup.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..75572c7ce34f 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -101,6 +101,7 @@ TEST_GEN_FILES += mdwe_test
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
 TEST_GEN_FILES += hugetlb_dio
+TEST_GEN_FILES += hugetlb_cgroup
 TEST_GEN_FILES += droppable
 TEST_GEN_FILES += guard-regions
 TEST_GEN_FILES += merge
@@ -189,12 +190,15 @@ TEST_FILES += run_vmtests.sh
 TEST_FILES += write_hugetlb_memory.sh
 
 include ../lib.mk
+include ../cgroup/lib/libcgroup.mk
 
 $(TEST_GEN_PROGS): vm_util.c $(top_srcdir)/tools/lib/mm/hugepage_settings.c \
 		   $(top_srcdir)/tools/lib/mm/file_utils.c
 $(TEST_GEN_FILES): vm_util.c $(top_srcdir)/tools/lib/mm/hugepage_settings.c \
 		   $(top_srcdir)/tools/lib/mm/file_utils.c
 
+$(OUTPUT)/hugetlb_cgroup: $(LIBCGROUP_O)
+
 $(OUTPUT)/uffd-stress: uffd-common.c
 $(OUTPUT)/uffd-unit-tests: uffd-common.c
 $(OUTPUT)/uffd-wp-mremap: uffd-common.c
diff --git a/tools/testing/selftests/mm/hugetlb_cgroup.c b/tools/testing/selftests/mm/hugetlb_cgroup.c
new file mode 100644
index 000000000000..b11dbeb70eba
--- /dev/null
+++ b/tools/testing/selftests/mm/hugetlb_cgroup.c
@@ -0,0 +1,1442 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * HugeTLB cgroup reservation and fault accounting selftest.
+ *
+ * Tests the userspace-facing HugeTLB cgroup interface documented in
+ * Documentation/admin-guide/cgroup-v1/hugetlb.rst and
+ * Documentation/admin-guide/cgroup-v2.rst across cgroup v1 and v2 and
+ * across huge page sizes with enough pool pages.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <linux/mman.h>
+#include <mntent.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ipc.h>
+#include <sys/mman.h>
+#include <sys/mount.h>
+#include <sys/shm.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "cgroup_util.h"
+#include "kselftest.h"
+#include "vm_util.h"
+
+#define MAX_HUGEPAGE_SIZES 16
+#define POOL_PAGES 3
+#define GIGANTIC_SIZE (1UL << 30)
+#define ROOT_MAX (PATH_MAX - 256)
+#define SUB_MAX (PATH_MAX - 128)
+#define CGROUP_WAIT_MS 1000
+
+enum alloc_method {
+	METHOD_HUGETLBFS,
+	METHOD_MMAP_HUGETLB,
+	METHOD_SHM,
+};
+
+enum single_kind {
+	CASE_RESERVE,
+	CASE_WRITE,
+	CASE_EXCEED_RSVD,
+	CASE_EXCEED_FAULT,
+};
+
+enum child_stage {
+	STAGE_OK = 0,
+	STAGE_ENTER_FAIL,
+	STAGE_OPEN_FAIL,
+	STAGE_MAP_FAIL,
+	STAGE_SHMAT_FAIL,
+};
+
+struct child_status {
+	enum child_stage stage;
+	int err;
+};
+
+struct cg_files {
+	const char *usage;
+	const char *limit;
+	const char *rsvd_usage;
+	const char *rsvd_limit;
+};
+
+static const struct cg_files v1_files = {
+	.usage = "usage_in_bytes",
+	.limit = "limit_in_bytes",
+	.rsvd_usage = "rsvd.usage_in_bytes",
+	.rsvd_limit = "rsvd.limit_in_bytes",
+};
+
+static const struct cg_files v2_files = {
+	.usage = "current",
+	.limit = "max",
+	.rsvd_usage = "rsvd.current",
+	.rsvd_limit = "rsvd.max",
+};
+
+struct cg_ctx {
+	bool is_v2;
+	const struct cg_files *files;
+	char root[ROOT_MAX];
+	bool created_dir;
+	bool mounted;
+	bool added_subtree_ctrl;
+	bool active;
+};
+
+struct worker_spec {
+	const char *cg_dir;
+	const char *file_path;
+	unsigned long hsize;
+	unsigned long nr_pages;
+	enum alloc_method method;
+	bool priv;
+	bool populate;
+	bool noreserve;
+	bool do_write;
+};
+
+struct worker_proc {
+	pid_t pid;
+	int p2c_w;
+	bool exited;
+	int wait_status;
+};
+
+struct size_info {
+	unsigned long hsize;
+	char label[32];
+	bool runnable;
+	char skip_reason[128];
+};
+
+/* Global state for atexit() cleanup (parent process only). */
+static pid_t parent_pid;
+static pid_t active_pid1;
+static pid_t active_pid2;
+static int active_fd1 = -1;
+static int active_fd2 = -1;
+static struct cg_ctx active_cg;
+static char active_sub1[SUB_MAX];
+static char active_sub2[SUB_MAX];
+static char active_mnt[ROOT_MAX];
+static bool active_mnt_mounted;
+
+static const char *method_name(enum alloc_method m)
+{
+	static const char * const names[] = { "hugetlbfs", "mmap", "shm" };
+
+	return names[m];
+}
+
+/* Match kernel mem_fmt() in mm/hugetlb_cgroup.c */
+static void format_hsize_label(char *buf, size_t len, unsigned long hsize)
+{
+	if (hsize >= (1UL << 30))
+		snprintf(buf, len, "%luGB", hsize >> 30);
+	else if (hsize >= (1UL << 20))
+		snprintf(buf, len, "%luMB", hsize >> 20);
+	else
+		snprintf(buf, len, "%luKB", hsize >> 10);
+}
+
+/*
+ * Block termination signals across any syscall that mutates system state
+ * cleaned up by cleanup_all() (fork, mount, +hugetlb write, umount/rmdir)
+ * until the corresponding global tracking state is updated.
+ */
+static void block_term_signals(sigset_t *old)
+{
+	sigset_t blk;
+
+	sigemptyset(&blk);
+	sigaddset(&blk, SIGINT);
+	sigaddset(&blk, SIGTERM);
+	sigaddset(&blk, SIGHUP);
+	sigaddset(&blk, SIGQUIT);
+	sigprocmask(SIG_BLOCK, &blk, old);
+}
+
+static int read_hugetlb_cgroup_info(int *hier_id, int *nr_cgrps)
+{
+	char line[256], name[64];
+	int hier, num, enabled;
+	FILE *fp;
+
+	fp = fopen("/proc/cgroups", "r");
+	if (!fp)
+		return -1;
+
+	while (fgets(line, sizeof(line), fp)) {
+		if (sscanf(line, "%63s %d %d %d",
+			   name, &hier, &num, &enabled) == 4 &&
+		    strcmp(name, "hugetlb") == 0) {
+			fclose(fp);
+			*hier_id = hier;
+			*nr_cgrps = num;
+			return 0;
+		}
+	}
+
+	fclose(fp);
+	return -1;
+}
+
+/*
+ * Wait for async css teardown before unmounting a temporary v1 hierarchy.
+ * cgroup_kill_sb() only destroys the v1 root (and rebinds hugetlb back to
+ * cgroup v2) if root->cgrp.self.children is empty at umount time. Waiting for
+ * /proc/cgroups num_cgroups (root->nr_cgrps, decremented in css_free_rwork_fn)
+ * to drop to 1 guarantees all child cgroups are gone before umount().
+ */
+static void wait_v1_cgrps_drained(void)
+{
+	int hier = -1, nr = -1;
+
+	for (int i = 0; i < CGROUP_WAIT_MS; i++) {
+		if (read_hugetlb_cgroup_info(&hier, &nr) != 0 || nr <= 1)
+			return;
+		usleep(1000);
+	}
+
+	ksft_print_msg("timed out waiting for v1 cgroups to drain (num_cgroups=%d); "
+		       "hugetlb v1 hierarchy may outlive the test\n", nr);
+}
+
+/*
+ * Wait for async cgroup_destroy_root() -> rebind_subsystems(&cgrp_dfl_root)
+ * after unmounting a temporary v1 hierarchy so an immediate subsequent v2 run
+ * sees hugetlb back on hierarchy 0 (the default v2 hierarchy).
+ */
+static void wait_v1_rebound_to_v2(void)
+{
+	int hier = -1, nr = -1;
+
+	for (int i = 0; i < CGROUP_WAIT_MS; i++) {
+		if (read_hugetlb_cgroup_info(&hier, &nr) != 0 || hier == 0)
+			return;
+		usleep(1000);
+	}
+
+	ksft_print_msg("timed out waiting for hugetlb to rebind to cgroup v2 (hierarchy=%d)\n",
+		       hier);
+}
+
+static int find_v1_hugetlb_mount(char *out, size_t outlen)
+{
+	struct mntent *ent;
+	FILE *fp;
+
+	fp = setmntent("/proc/self/mounts", "r");
+	if (!fp)
+		return -errno;
+
+	while ((ent = getmntent(fp)) != NULL) {
+		if (strcmp(ent->mnt_type, "cgroup") != 0 ||
+		    !hasmntopt(ent, "hugetlb"))
+			continue;
+		if (strlen(ent->mnt_dir) >= outlen) {
+			endmntent(fp);
+			return -ENAMETOOLONG;
+		}
+		snprintf(out, outlen, "%s", ent->mnt_dir);
+		endmntent(fp);
+		return 0;
+	}
+
+	endmntent(fp);
+	return -ENOENT;
+}
+
+static bool v2_hugetlb_in_subtree(void)
+{
+	char v2_root[ROOT_MAX];
+
+	if (cg_find_unified_root(v2_root, sizeof(v2_root), NULL))
+		return false;
+	return cg_read_strstr(v2_root, "cgroup.subtree_control",
+			      "hugetlb") == 0;
+}
+
+static int cg_read_hugetlb(const char *cg_dir, const char *size_label,
+			   const char *field, unsigned long *val)
+{
+	char ctrl[96];
+	long v;
+
+	snprintf(ctrl, sizeof(ctrl), "hugetlb.%s.%s", size_label, field);
+	v = cg_read_long(cg_dir, ctrl);
+	if (v < 0)
+		return -1;
+	*val = (unsigned long)v;
+	return 0;
+}
+
+static int cg_write_hugetlb(const char *cg_dir, const char *size_label,
+			    const char *field, unsigned long val)
+{
+	char ctrl[96];
+
+	snprintf(ctrl, sizeof(ctrl), "hugetlb.%s.%s", size_label, field);
+	return cg_write_numeric(cg_dir, ctrl, (long)val);
+}
+
+static int cg_copy_cpuset_file(const char *parent_dir, const char *child_dir,
+			       const char *fname)
+{
+	char buf[256];
+	int ret;
+
+	ret = cg_read(child_dir, fname, buf, sizeof(buf));
+	if (ret == -ENOENT)
+		return 0;
+	if (ret)
+		return ret;
+	if (buf[0] != '\0' && buf[0] != '\n')
+		return 0;
+
+	/*
+	 * On pre-existing cgroup v1 hierarchies co-mounted with cpuset, copy
+	 * parent cpus/mems instead of hardcoding node 0 so multi-node huge
+	 * page pools remain accessible.
+	 */
+	ret = cg_read(parent_dir, fname, buf, sizeof(buf));
+	if (ret)
+		return ret;
+	return cg_write(child_dir, fname, buf);
+}
+
+static int cg_create_limited(const struct cg_ctx *ctx, int idx,
+			     const char *size_label, unsigned long usage_lim,
+			     unsigned long rsvd_lim, char *out, size_t outlen)
+{
+	int ret;
+
+	ret = snprintf(out, outlen, "%s/hugetlb_cg_%d_%d",
+		       ctx->root, parent_pid, idx);
+	if (ret < 0 || (size_t)ret >= outlen) {
+		out[0] = '\0';
+		return -ENAMETOOLONG;
+	}
+
+	if (cg_create(out) && errno != EEXIST) {
+		out[0] = '\0';
+		return -errno;
+	}
+
+	if (!ctx->is_v2) {
+		ret = cg_copy_cpuset_file(ctx->root, out, "cpuset.cpus");
+		if (ret)
+			goto err;
+		ret = cg_copy_cpuset_file(ctx->root, out, "cpuset.mems");
+		if (ret)
+			goto err;
+	}
+
+	ret = cg_write_hugetlb(out, size_label, ctx->files->limit, usage_lim);
+	if (ret)
+		goto err;
+	ret = cg_write_hugetlb(out, size_label, ctx->files->rsvd_limit,
+			       rsvd_lim);
+	if (ret)
+		goto err;
+
+	return 0;
+
+err:
+	cg_destroy(out);
+	out[0] = '\0';
+	return ret;
+}
+
+static int cg_remove_sub(char *path)
+{
+	int ret = 0;
+
+	if (path[0] == '\0')
+		return 0;
+	if (cg_destroy(path))
+		ret = -errno;
+	path[0] = '\0';
+	return ret;
+}
+
+static void cg_teardown(struct cg_ctx *ctx)
+{
+	bool wait_rebind = false;
+	sigset_t old;
+
+	if (!ctx->active && !ctx->created_dir)
+		return;
+
+	cg_remove_sub(active_sub2);
+	cg_remove_sub(active_sub1);
+
+	if (ctx->added_subtree_ctrl) {
+		block_term_signals(&old);
+		cg_write(ctx->root, "cgroup.subtree_control", "-hugetlb");
+		ctx->added_subtree_ctrl = false;
+		sigprocmask(SIG_SETMASK, &old, NULL);
+	}
+
+	if (ctx->mounted) {
+		bool detached = false;
+
+		if (!ctx->is_v2)
+			wait_v1_cgrps_drained();
+
+		/*
+		 * Prefer plain umount() so the superblock is released right
+		 * away and, for v1, we can wait for cgroup_destroy_root() to
+		 * rebind hugetlb back to cgroup v2 before returning.
+		 *
+		 * Fall back to MNT_DETACH only if plain umount() fails (e.g.
+		 * EBUSY during signal cleanup because hugepage_settings.c's
+		 * signal handler called exit() while cg_read()/cg_write()
+		 * still held an open control-file fd). On the detach path,
+		 * cgroup_kill_sb() will not run until this process exits and
+		 * closes that fd, so do not wait for rebind here.
+		 */
+		block_term_signals(&old);
+		if (umount(ctx->root) != 0) {
+			umount2(ctx->root, MNT_DETACH);
+			detached = true;
+		}
+		ctx->mounted = false;
+		if (ctx->created_dir) {
+			rmdir(ctx->root);
+			ctx->created_dir = false;
+		}
+		ctx->active = false;
+		ctx->root[0] = '\0';
+		sigprocmask(SIG_SETMASK, &old, NULL);
+
+		wait_rebind = (!ctx->is_v2 && !detached);
+	} else {
+		block_term_signals(&old);
+		if (ctx->created_dir) {
+			rmdir(ctx->root);
+			ctx->created_dir = false;
+		}
+		ctx->active = false;
+		ctx->root[0] = '\0';
+		sigprocmask(SIG_SETMASK, &old, NULL);
+	}
+
+	if (wait_rebind)
+		wait_v1_rebound_to_v2();
+}
+
+/*
+ * Set up cgroup v2 or v1 for the hugetlb controller.
+ * Returns 0 on success, or negative errno when unavailable (caller skips).
+ */
+static int cg_setup(struct cg_ctx *ctx, bool use_v2, char *reason, size_t rlen)
+{
+	sigset_t old;
+	int ret = 0;
+
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->is_v2 = use_v2;
+	ctx->files = use_v2 ? &v2_files : &v1_files;
+
+	if (use_v2) {
+		if (cg_find_unified_root(ctx->root, sizeof(ctx->root), NULL)) {
+			block_term_signals(&old);
+			snprintf(ctx->root, sizeof(ctx->root),
+				 "/tmp/hugetlb-cg2-XXXXXX");
+			if (!mkdtemp(ctx->root)) {
+				ret = -errno;
+				ctx->root[0] = '\0';
+				sigprocmask(SIG_SETMASK, &old, NULL);
+				snprintf(reason, rlen, "mkdtemp failed: %s",
+					 strerror(-ret));
+				return ret;
+			}
+			if (mount("none", ctx->root, "cgroup2", 0, NULL)) {
+				ret = -errno;
+				rmdir(ctx->root);
+				ctx->root[0] = '\0';
+				sigprocmask(SIG_SETMASK, &old, NULL);
+				snprintf(reason, rlen,
+					 "mount cgroup2 failed: %s",
+					 strerror(-ret));
+				return ret;
+			}
+			ctx->created_dir = true;
+			ctx->mounted = true;
+			ctx->active = true;
+			sigprocmask(SIG_SETMASK, &old, NULL);
+		} else {
+			ctx->active = true;
+		}
+
+		if (cg_read_strstr(ctx->root, "cgroup.controllers",
+				   "hugetlb")) {
+			snprintf(reason, rlen,
+				 "hugetlb controller not available in cgroup v2");
+			cg_teardown(ctx);
+			return -ENOENT;
+		}
+		if (cg_read_strstr(ctx->root, "cgroup.subtree_control",
+				   "hugetlb")) {
+			block_term_signals(&old);
+			ret = cg_write(ctx->root, "cgroup.subtree_control",
+				       "+hugetlb");
+			if (!ret)
+				ctx->added_subtree_ctrl = true;
+			sigprocmask(SIG_SETMASK, &old, NULL);
+			if (ret) {
+				snprintf(reason, rlen,
+					 "enabling +hugetlb failed: %s",
+					 strerror(-ret));
+				cg_teardown(ctx);
+				return ret;
+			}
+		}
+		return 0;
+	}
+
+	/* cgroup v1: reuse an existing mount, else mount if unused on v2. */
+	if (find_v1_hugetlb_mount(ctx->root, sizeof(ctx->root)) == 0) {
+		ctx->active = true;
+		return 0;
+	}
+	if (v2_hugetlb_in_subtree()) {
+		snprintf(reason, rlen,
+			 "hugetlb controller is in use on cgroup v2");
+		return -EBUSY;
+	}
+
+	block_term_signals(&old);
+	snprintf(ctx->root, sizeof(ctx->root), "/tmp/hugetlb-cg1-XXXXXX");
+	if (!mkdtemp(ctx->root)) {
+		ret = -errno;
+		ctx->root[0] = '\0';
+		sigprocmask(SIG_SETMASK, &old, NULL);
+		snprintf(reason, rlen, "mkdtemp failed: %s", strerror(-ret));
+		return ret;
+	}
+	ctx->created_dir = true;
+	sigprocmask(SIG_SETMASK, &old, NULL);
+
+	/*
+	 * Retry EBUSY briefly: after v2 disables -hugetlb, rebind_subsystems()
+	 * returns EBUSY until async css teardown finishes (~10-15 ms).
+	 */
+	for (int i = 0; i < CGROUP_WAIT_MS; i++) {
+		block_term_signals(&old);
+		if (mount("none", ctx->root, "cgroup", 0, "hugetlb") == 0) {
+			ctx->mounted = true;
+			ctx->active = true;
+			sigprocmask(SIG_SETMASK, &old, NULL);
+			return 0;
+		}
+		ret = -errno;
+		sigprocmask(SIG_SETMASK, &old, NULL);
+		if (ret != -EBUSY)
+			break;
+		usleep(1000);
+	}
+
+	block_term_signals(&old);
+	rmdir(ctx->root);
+	ctx->created_dir = false;
+	ctx->root[0] = '\0';
+	sigprocmask(SIG_SETMASK, &old, NULL);
+	snprintf(reason, rlen, "mount cgroup v1 hugetlb failed: %s",
+		 strerror(-ret));
+	return ret;
+}
+
+static void unmount_hugetlbfs(void)
+{
+	sigset_t old;
+
+	block_term_signals(&old);
+	if (active_mnt_mounted) {
+		umount(active_mnt);
+		active_mnt_mounted = false;
+	}
+	if (active_mnt[0] != '\0') {
+		rmdir(active_mnt);
+		active_mnt[0] = '\0';
+	}
+	sigprocmask(SIG_SETMASK, &old, NULL);
+}
+
+static int mount_hugetlbfs(unsigned long hsize)
+{
+	char opts[64];
+	sigset_t old;
+
+	unmount_hugetlbfs();
+	snprintf(opts, sizeof(opts), "pagesize=%lu", hsize);
+
+	block_term_signals(&old);
+	snprintf(active_mnt, sizeof(active_mnt), "/tmp/hugetlb-mnt-XXXXXX");
+	if (!mkdtemp(active_mnt)) {
+		int err = -errno;
+
+		active_mnt[0] = '\0';
+		sigprocmask(SIG_SETMASK, &old, NULL);
+		return err;
+	}
+	if (mount("none", active_mnt, "hugetlbfs", 0, opts)) {
+		int err = -errno;
+
+		rmdir(active_mnt);
+		active_mnt[0] = '\0';
+		sigprocmask(SIG_SETMASK, &old, NULL);
+		return err;
+	}
+	active_mnt_mounted = true;
+	sigprocmask(SIG_SETMASK, &old, NULL);
+	return 0;
+}
+
+static void reap_active_child(pid_t *pidp, int *fdp)
+{
+	if (*fdp >= 0) {
+		close(*fdp);
+		*fdp = -1;
+	}
+	if (*pidp > 0) {
+		while (waitpid(*pidp, NULL, 0) < 0 && errno == EINTR)
+			;
+		*pidp = 0;
+	}
+}
+
+/*
+ * Registered AFTER hugetlb_save_settings() so LIFO atexit() order tears down
+ * workers, hugetlbfs mounts, and cgroups before restoring nr_hugepages.
+ */
+static void cleanup_all(void)
+{
+	if (getpid() != parent_pid)
+		return;
+	/* Reap child2 before child1 in reverse spawn order. */
+	reap_active_child(&active_pid2, &active_fd2);
+	reap_active_child(&active_pid1, &active_fd1);
+	unmount_hugetlbfs();
+	cg_teardown(&active_cg);
+}
+
+static unsigned long hugetlb_avail_pages(unsigned long hsize)
+{
+	unsigned long free_pg = hugetlb_free_pages(hsize);
+	unsigned long resv_pg = hugetlb_nr_resv_pages(hsize);
+
+	return free_pg > resv_pg ? free_pg - resv_pg : 0;
+}
+
+static bool ensure_pool(unsigned long hsize, char *reason, size_t rlen)
+{
+	unsigned long orig_total, avail;
+
+	if (hsize == 0 || hsize > (unsigned long)LONG_MAX / POOL_PAGES) {
+		snprintf(reason, rlen, "unsupported huge page size %lu", hsize);
+		return false;
+	}
+
+	avail = hugetlb_avail_pages(hsize);
+	if (avail >= POOL_PAGES)
+		return true;
+
+	/*
+	 * Do not dynamically grow gigantic (>= 1GB) pools at runtime:
+	 * allocating contiguous gigantic pages is slow and pins GBs of RAM.
+	 * Use gigantic pages only when already pre-allocated.
+	 */
+	if (hsize >= GIGANTIC_SIZE) {
+		snprintf(reason, rlen,
+			 "need %d pre-allocated free pages, only %lu available",
+			 POOL_PAGES, avail);
+		return false;
+	}
+
+	orig_total = hugetlb_nr_pages(hsize);
+	hugetlb_set_nr_pages(hsize, orig_total + (POOL_PAGES - avail));
+
+	avail = hugetlb_avail_pages(hsize);
+	if (avail < POOL_PAGES) {
+		hugetlb_set_nr_pages(hsize, orig_total);
+		snprintf(reason, rlen,
+			 "need %d free pages, only %lu available",
+			 POOL_PAGES, avail);
+		return false;
+	}
+	return true;
+}
+
+static void write_status(int fd, enum child_stage stage, int err)
+{
+	struct child_status st = { .stage = stage, .err = err };
+
+	while (write(fd, &st, sizeof(st)) < 0 && errno == EINTR)
+		;
+}
+
+static void touch_page(char *p)
+{
+	*p = 1;
+	asm volatile("" : : "r"(p) : "memory");
+}
+
+static void run_worker_child(const struct worker_spec *spec,
+			     int c2p_w, int p2c_r)
+{
+	unsigned long size = spec->nr_pages * spec->hsize;
+	unsigned int shift = (unsigned int)__builtin_ctzl(spec->hsize);
+	void *addr = MAP_FAILED;
+	int fd = -1, shmid = -1;
+	sigset_t none;
+	char dummy;
+	int ret;
+
+	/* Close any inherited sibling pipe write-ends from parent. */
+	if (active_fd1 >= 0)
+		close(active_fd1);
+	if (active_fd2 >= 0)
+		close(active_fd2);
+
+	/*
+	 * Ignore termination signals in child so Ctrl-C or parent teardown
+	 * cannot kill the child between shmget() and shmctl(IPC_RMID); parent
+	 * closes p2c_w to drive clean exit.
+	 */
+	signal(SIGINT, SIG_IGN);
+	signal(SIGTERM, SIG_IGN);
+	signal(SIGHUP, SIG_IGN);
+	signal(SIGQUIT, SIG_IGN);
+	signal(SIGBUS, SIG_DFL);
+	sigemptyset(&none);
+	sigprocmask(SIG_SETMASK, &none, NULL);
+
+	ret = cg_enter_current(spec->cg_dir);
+	if (ret) {
+		write_status(c2p_w, STAGE_ENTER_FAIL, -ret);
+		_exit(0);
+	}
+
+	switch (spec->method) {
+	case METHOD_HUGETLBFS: {
+		int flags = (spec->priv ? MAP_PRIVATE : MAP_SHARED) |
+			    (spec->populate ? MAP_POPULATE : 0) |
+			    (spec->noreserve ? MAP_NORESERVE : 0);
+
+		fd = open(spec->file_path, O_CREAT | O_RDWR, 0600);
+		if (fd < 0) {
+			write_status(c2p_w, STAGE_OPEN_FAIL, errno);
+			_exit(0);
+		}
+		addr = mmap(NULL, size, PROT_READ | PROT_WRITE, flags, fd, 0);
+		if (addr == MAP_FAILED) {
+			write_status(c2p_w, STAGE_MAP_FAIL, errno);
+			_exit(0);
+		}
+		break;
+	}
+	case METHOD_MMAP_HUGETLB: {
+		int flags = (spec->priv ? MAP_PRIVATE : MAP_SHARED) |
+			    MAP_ANONYMOUS | MAP_HUGETLB |
+			    (int)(shift << HUGETLB_FLAG_ENCODE_SHIFT) |
+			    (spec->populate ? MAP_POPULATE : 0) |
+			    (spec->noreserve ? MAP_NORESERVE : 0);
+
+		addr = mmap(NULL, size, PROT_READ | PROT_WRITE, flags, -1, 0);
+		if (addr == MAP_FAILED) {
+			write_status(c2p_w, STAGE_MAP_FAIL, errno);
+			_exit(0);
+		}
+		break;
+	}
+	case METHOD_SHM: {
+		int flags = SHM_HUGETLB |
+			    (int)(shift << HUGETLB_FLAG_ENCODE_SHIFT) |
+			    IPC_CREAT | 0600;
+
+		shmid = shmget(IPC_PRIVATE, size, flags);
+		if (shmid < 0) {
+			write_status(c2p_w, STAGE_MAP_FAIL, errno);
+			_exit(0);
+		}
+		addr = shmat(shmid, NULL, 0);
+		/* Destroy automatically once detached or killed by SIGBUS. */
+		shmctl(shmid, IPC_RMID, NULL);
+		if (addr == (void *)-1) {
+			write_status(c2p_w, STAGE_SHMAT_FAIL, errno);
+			_exit(0);
+		}
+		break;
+	}
+	}
+
+	if (spec->do_write) {
+		for (unsigned long i = 0; i < spec->nr_pages; i++)
+			touch_page((char *)addr + i * spec->hsize);
+	}
+
+	write_status(c2p_w, STAGE_OK, 0);
+
+	/* Hold mapping until parent closes p2c_w (EOF). */
+	while (read(p2c_r, &dummy, 1) < 0 && errno == EINTR)
+		;
+
+	if (spec->method == METHOD_SHM)
+		shmdt(addr);
+	else
+		munmap(addr, size);
+	if (fd >= 0)
+		close(fd);
+	_exit(0);
+}
+
+static void clear_active_slot(pid_t pid, int fd)
+{
+	if (active_pid1 == pid) {
+		active_pid1 = 0;
+		if (active_fd1 == fd)
+			active_fd1 = -1;
+	} else if (active_pid2 == pid) {
+		active_pid2 = 0;
+		if (active_fd2 == fd)
+			active_fd2 = -1;
+	}
+}
+
+static int worker_spawn(struct worker_proc *wp, const struct worker_spec *spec,
+			struct child_status *st, bool *got_status)
+{
+	int c2p[2], p2c[2];
+	sigset_t old;
+	ssize_t n;
+
+	memset(wp, 0, sizeof(*wp));
+	wp->p2c_w = -1;
+	*got_status = false;
+
+	if (pipe(c2p) < 0)
+		return -errno;
+	if (pipe(p2c) < 0) {
+		int err = -errno;
+
+		close(c2p[0]);
+		close(c2p[1]);
+		return err;
+	}
+
+	fflush(stdout);
+	fflush(stderr);
+
+	/* Block termination signals across fork + active slot registration. */
+	block_term_signals(&old);
+	wp->pid = fork();
+	if (wp->pid < 0) {
+		int err = -errno;
+
+		sigprocmask(SIG_SETMASK, &old, NULL);
+		close(c2p[0]);
+		close(c2p[1]);
+		close(p2c[0]);
+		close(p2c[1]);
+		return err;
+	}
+	if (wp->pid == 0) {
+		close(c2p[0]);
+		close(p2c[1]);
+		run_worker_child(spec, c2p[1], p2c[0]);
+	}
+
+	close(c2p[1]);
+	close(p2c[0]);
+	wp->p2c_w = p2c[1];
+	if (active_pid1 == 0) {
+		active_pid1 = wp->pid;
+		active_fd1 = wp->p2c_w;
+	} else {
+		active_pid2 = wp->pid;
+		active_fd2 = wp->p2c_w;
+	}
+	sigprocmask(SIG_SETMASK, &old, NULL);
+
+	/* struct child_status is tiny (< PIPE_BUF), so read() is atomic. */
+	do {
+		n = read(c2p[0], st, sizeof(*st));
+	} while (n < 0 && errno == EINTR);
+	close(c2p[0]);
+	if (n == (ssize_t)sizeof(*st)) {
+		*got_status = true;
+		return 0;
+	}
+
+	/* EOF before status: child died (e.g. SIGBUS). Reap immediately. */
+	block_term_signals(&old);
+	clear_active_slot(wp->pid, wp->p2c_w);
+	close(wp->p2c_w);
+	wp->p2c_w = -1;
+	while (waitpid(wp->pid, &wp->wait_status, 0) < 0 && errno == EINTR)
+		;
+	wp->exited = true;
+	sigprocmask(SIG_SETMASK, &old, NULL);
+	return 0;
+}
+
+static void worker_finish(struct worker_proc *wp)
+{
+	sigset_t old;
+
+	block_term_signals(&old);
+	clear_active_slot(wp->pid, wp->p2c_w);
+	if (wp->p2c_w >= 0) {
+		close(wp->p2c_w);
+		wp->p2c_w = -1;
+	}
+	if (!wp->exited && wp->pid > 0) {
+		while (waitpid(wp->pid, &wp->wait_status, 0) < 0 &&
+		       errno == EINTR)
+			;
+		wp->exited = true;
+	}
+	sigprocmask(SIG_SETMASK, &old, NULL);
+}
+
+/*
+ * Contract (hugetlb.rst): fault usage charges on fault or MAP_POPULATE;
+ * rsvd charges on reservation (unless MAP_NORESERVE) and on no-reserve faults.
+ */
+static void expected_charges(unsigned long size, bool populate, bool noreserve,
+			     bool do_write, unsigned long *exp_u,
+			     unsigned long *exp_r)
+{
+	*exp_u = (populate || do_write) ? size : 0;
+	*exp_r = (!noreserve || populate || do_write) ? size : 0;
+}
+
+static bool verify_zero(const struct cg_ctx *ctx, const char *cg_dir,
+			const char *size_label, const char *desc)
+{
+	unsigned long usage = ULONG_MAX, rsvd = ULONG_MAX;
+
+	if (cg_read_hugetlb(cg_dir, size_label, ctx->files->usage, &usage) ||
+	    cg_read_hugetlb(cg_dir, size_label, ctx->files->rsvd_usage,
+			    &rsvd)) {
+		ksft_print_msg("%s: failed to read final counters\n", desc);
+		return false;
+	}
+	/* Contract (hugetlb.rst): unreserving/freeing uncharges to 0. */
+	if (usage != 0 || rsvd != 0) {
+		ksft_print_msg("%s: non-zero after cleanup (usage=%lu rsvd=%lu)\n",
+			       desc, usage, rsvd);
+		return false;
+	}
+	return true;
+}
+
+static void format_desc(char *buf, size_t len, const struct cg_ctx *ctx,
+			const struct size_info *si, const char *scenario,
+			enum alloc_method method, bool priv, bool populate,
+			bool noreserve)
+{
+	snprintf(buf, len, "%s %s %s %s %s %s %s",
+		 ctx->is_v2 ? "v2" : "v1", si->label, scenario,
+		 method_name(method), priv ? "priv" : "shared",
+		 populate ? "pop" : "nopop", noreserve ? "noresv" : "resv");
+}
+
+static void run_single_case(const struct cg_ctx *ctx,
+			    const struct size_info *si, enum single_kind kind,
+			    enum alloc_method method, bool priv, bool populate,
+			    bool noreserve)
+{
+	static const char * const kname[] = {
+		"reserve", "write", "exceed_rsvd", "exceed_fault"
+	};
+	const unsigned long nr = 2, size = nr * si->hsize;
+	unsigned long usage_lim = (kind == CASE_EXCEED_FAULT ? 1 : POOL_PAGES) *
+				  si->hsize;
+	unsigned long rsvd_lim = (kind == CASE_EXCEED_RSVD ? 1 : POOL_PAGES) *
+				 si->hsize;
+	char desc[128], fpath[PATH_MAX];
+	struct worker_spec spec = {
+		.file_path = fpath,
+		.hsize = si->hsize,
+		.nr_pages = nr,
+		.method = method,
+		.priv = priv,
+		.populate = populate,
+		.noreserve = noreserve,
+		.do_write = (kind == CASE_WRITE || kind == CASE_EXCEED_FAULT),
+	};
+	struct worker_proc wp = { .p2c_w = -1 };
+	struct child_status st = { 0 };
+	bool got_status = false, pass = false;
+
+	format_desc(desc, sizeof(desc), ctx, si, kname[kind],
+		    method, priv, populate, noreserve);
+
+	if (cg_create_limited(ctx, 1, si->label, usage_lim, rsvd_lim,
+			      active_sub1, sizeof(active_sub1))) {
+		ksft_test_result_fail("%s (setup_cgroup failed)\n", desc);
+		return;
+	}
+
+	snprintf(fpath, sizeof(fpath), "%s/single", active_mnt);
+	unlink(fpath);
+	spec.cg_dir = active_sub1;
+
+	if (worker_spawn(&wp, &spec, &st, &got_status)) {
+		ksft_print_msg("%s: worker_spawn failed\n", desc);
+		goto cleanup;
+	}
+
+	if (kind == CASE_EXCEED_RSVD) {
+		/* Contract (hugetlb.rst): rsvd limit returns ENOMEM, no SIGBUS. */
+		if (!got_status || st.stage != STAGE_MAP_FAIL ||
+		    st.err != ENOMEM) {
+			ksft_print_msg("%s: expected ENOMEM, got=%d stage=%d err=%d st=0x%x\n",
+				       desc, got_status, st.stage, st.err,
+				       wp.wait_status);
+			goto cleanup;
+		}
+	} else if (kind == CASE_EXCEED_FAULT) {
+		/* Contract (hugetlb.rst): fault limit delivers SIGBUS. */
+		if (got_status || !WIFSIGNALED(wp.wait_status) ||
+		    WTERMSIG(wp.wait_status) != SIGBUS) {
+			ksft_print_msg("%s: expected SIGBUS, got=%d stage=%d err=%d st=0x%x\n",
+				       desc, got_status, st.stage, st.err,
+				       wp.wait_status);
+			goto cleanup;
+		}
+	} else {
+		unsigned long usage = 0, rsvd = 0, exp_u, exp_r;
+
+		expected_charges(size, populate, noreserve, spec.do_write,
+				 &exp_u, &exp_r);
+		if (!got_status || st.stage != STAGE_OK) {
+			ksft_print_msg("%s: worker failed got=%d stage=%d err=%d st=0x%x\n",
+				       desc, got_status, st.stage, st.err,
+				       wp.wait_status);
+			goto cleanup;
+		}
+		if (cg_read_hugetlb(active_sub1, si->label, ctx->files->usage,
+				    &usage) ||
+		    cg_read_hugetlb(active_sub1, si->label,
+				    ctx->files->rsvd_usage, &rsvd)) {
+			ksft_print_msg("%s: failed to read counters\n", desc);
+			goto cleanup;
+		}
+		if (usage != exp_u || rsvd != exp_r) {
+			ksft_print_msg("%s: usage=%lu (exp %lu) rsvd=%lu (exp %lu)\n",
+				       desc, usage, exp_u, rsvd, exp_r);
+			goto cleanup;
+		}
+	}
+	pass = true;
+
+cleanup:
+	worker_finish(&wp);
+	if (method == METHOD_HUGETLBFS)
+		unlink(fpath);
+	if (pass)
+		pass = verify_zero(ctx, active_sub1, si->label, desc);
+	if (cg_remove_sub(active_sub1) && pass) {
+		ksft_print_msg("%s: rmdir cgroup failed\n", desc);
+		pass = false;
+	}
+	if (pass)
+		ksft_test_result_pass("%s\n", desc);
+	else
+		ksft_test_result_fail("%s\n", desc);
+}
+
+static void run_multi_case(const struct cg_ctx *ctx, const struct size_info *si,
+			   enum alloc_method method, bool priv, bool populate,
+			   bool noreserve, bool do_write)
+{
+	const unsigned long lim = POOL_PAGES * si->hsize;
+	unsigned long exp_u1, exp_r1, exp_u2, exp_r2;
+	unsigned long u1 = 0, r1 = 0, u1_after = 0, r1_after = 0;
+	unsigned long u2 = 0, r2 = 0;
+	char desc[128], fpath1[PATH_MAX], fpath2[PATH_MAX];
+	struct worker_spec spec1 = {
+		.file_path = fpath1,
+		.hsize = si->hsize,
+		.nr_pages = 1,
+		.method = method,
+		.priv = priv,
+		.populate = populate,
+		.noreserve = noreserve,
+		.do_write = do_write,
+	}, spec2;
+	struct worker_proc wp1 = { .p2c_w = -1 }, wp2 = { .p2c_w = -1 };
+	struct child_status st1 = { 0 }, st2 = { 0 };
+	bool got1 = false, got2 = false, pass = false;
+
+	expected_charges(1 * si->hsize, populate, noreserve, do_write,
+			 &exp_u1, &exp_r1);
+	expected_charges(2 * si->hsize, populate, noreserve, do_write,
+			 &exp_u2, &exp_r2);
+	format_desc(desc, sizeof(desc), ctx, si,
+		    do_write ? "multi_write" : "multi_reserve",
+		    method, priv, populate, noreserve);
+
+	if (cg_create_limited(ctx, 1, si->label, lim, lim,
+			      active_sub1, sizeof(active_sub1)) ||
+	    cg_create_limited(ctx, 2, si->label, lim, lim,
+			      active_sub2, sizeof(active_sub2))) {
+		ksft_print_msg("%s: setup_cgroup failed\n", desc);
+		goto cleanup;
+	}
+
+	snprintf(fpath1, sizeof(fpath1), "%s/cg1", active_mnt);
+	snprintf(fpath2, sizeof(fpath2), "%s/cg2", active_mnt);
+	unlink(fpath1);
+	unlink(fpath2);
+
+	spec1.cg_dir = active_sub1;
+	spec2 = spec1;
+	spec2.cg_dir = active_sub2;
+	spec2.file_path = fpath2;
+	spec2.nr_pages = 2;
+
+	if (worker_spawn(&wp1, &spec1, &st1, &got1) ||
+	    !got1 || st1.stage != STAGE_OK ||
+	    cg_read_hugetlb(active_sub1, si->label, ctx->files->usage, &u1) ||
+	    cg_read_hugetlb(active_sub1, si->label, ctx->files->rsvd_usage,
+			    &r1)) {
+		ksft_print_msg("%s: worker1 failed (got=%d stage=%d err=%d)\n",
+			       desc, got1, st1.stage, st1.err);
+		goto cleanup;
+	}
+
+	if (worker_spawn(&wp2, &spec2, &st2, &got2) ||
+	    !got2 || st2.stage != STAGE_OK ||
+	    cg_read_hugetlb(active_sub1, si->label, ctx->files->usage,
+			    &u1_after) ||
+	    cg_read_hugetlb(active_sub1, si->label, ctx->files->rsvd_usage,
+			    &r1_after) ||
+	    cg_read_hugetlb(active_sub2, si->label, ctx->files->usage, &u2) ||
+	    cg_read_hugetlb(active_sub2, si->label, ctx->files->rsvd_usage,
+			    &r2)) {
+		ksft_print_msg("%s: worker2 failed (got=%d stage=%d err=%d)\n",
+			       desc, got2, st2.stage, st2.err);
+		goto cleanup;
+	}
+
+	/* Contract: independent cgroups are charged separately. */
+	if (u1 != exp_u1 || r1 != exp_r1 || u1_after != u1 || r1_after != r1 ||
+	    u2 != exp_u2 || r2 != exp_r2) {
+		ksft_print_msg("%s: cg1=(%lu->%lu rsvd %lu->%lu exp %lu/%lu)\n",
+			       desc, u1, u1_after, r1, r1_after,
+			       exp_u1, exp_r1);
+		ksft_print_msg("%s: cg2=(%lu rsvd %lu exp %lu/%lu)\n",
+			       desc, u2, r2, exp_u2, exp_r2);
+		goto cleanup;
+	}
+	pass = true;
+
+cleanup:
+	worker_finish(&wp2);
+	worker_finish(&wp1);
+	if (method == METHOD_HUGETLBFS) {
+		unlink(fpath2);
+		unlink(fpath1);
+	}
+	if (pass)
+		pass = verify_zero(ctx, active_sub1, si->label, desc) &&
+		       verify_zero(ctx, active_sub2, si->label, desc);
+	if ((cg_remove_sub(active_sub2) || cg_remove_sub(active_sub1)) && pass) {
+		ksft_print_msg("%s: rmdir cgroup failed\n", desc);
+		pass = false;
+	}
+	if (pass)
+		ksft_test_result_pass("%s\n", desc);
+	else
+		ksft_test_result_fail("%s\n", desc);
+}
+
+/*
+ * Iterate the test matrix. When @ctx is NULL, only count tests so the TAP plan
+ * always stays in sync with the loop.
+ */
+static unsigned int run_or_count_matrix(const struct cg_ctx *ctx,
+					const struct size_info *si)
+{
+	unsigned int count = 0;
+
+	for (int m = 0; m <= METHOD_SHM; m++) {
+		enum alloc_method method = (enum alloc_method)m;
+
+		for (int priv = 0; priv <= 1; priv++) {
+			if (method == METHOD_MMAP_HUGETLB && !priv)
+				continue;
+			if (method == METHOD_SHM && priv)
+				continue;
+
+			for (int pop = 0; pop <= 1; pop++) {
+				if (method == METHOD_SHM && pop)
+					continue;
+
+				for (int noresv = 0; noresv <= 1; noresv++) {
+					if (method == METHOD_SHM && noresv)
+						continue;
+
+					count += 4 + (!noresv) +
+						 (method != METHOD_SHM);
+					if (!ctx)
+						continue;
+
+					run_single_case(ctx, si, CASE_RESERVE,
+							method, priv, pop,
+							noresv);
+					run_single_case(ctx, si, CASE_WRITE,
+							method, priv, pop,
+							noresv);
+					if (!noresv)
+						run_single_case(ctx, si,
+								CASE_EXCEED_RSVD,
+								method, priv,
+								pop, false);
+					if (method != METHOD_SHM)
+						run_single_case(ctx, si,
+								CASE_EXCEED_FAULT,
+								method, priv,
+								pop, noresv);
+					run_multi_case(ctx, si, method, priv,
+						       pop, noresv, false);
+					run_multi_case(ctx, si, method, priv,
+						       pop, noresv, true);
+				}
+			}
+		}
+	}
+	return count;
+}
+
+static void run_all_sizes(const struct cg_ctx *ctx,
+			  const struct size_info *sizes, int nr_sizes,
+			  unsigned int per_matrix)
+{
+	const char *vname = ctx->is_v2 ? "v2" : "v1";
+
+	for (int i = 0; i < nr_sizes; i++) {
+		int ret;
+
+		if (!sizes[i].runnable) {
+			ksft_test_result_skip("%s %s: %s\n", vname,
+					      sizes[i].label,
+					      sizes[i].skip_reason);
+			continue;
+		}
+		ret = mount_hugetlbfs(sizes[i].hsize);
+		if (ret) {
+			for (unsigned int t = 0; t < per_matrix; t++)
+				ksft_test_result_fail("%s %s mount hugetlbfs: %s\n",
+						      vname, sizes[i].label,
+						      strerror(-ret));
+			continue;
+		}
+		run_or_count_matrix(ctx, &sizes[i]);
+		unmount_hugetlbfs();
+	}
+}
+
+static unsigned long parse_size_arg(const char *arg)
+{
+	unsigned long val;
+	char *end;
+
+	errno = 0;
+	val = strtoul(arg, &end, 10);
+	if (errno || end == arg || val == 0)
+		return 0;
+
+	if (*end == '\0')
+		return val;
+	if (!strcasecmp(end, "k") || !strcasecmp(end, "kb"))
+		return val <= (ULONG_MAX >> 10) ? val << 10 : 0;
+	if (!strcasecmp(end, "m") || !strcasecmp(end, "mb"))
+		return val <= (ULONG_MAX >> 20) ? val << 20 : 0;
+	if (!strcasecmp(end, "g") || !strcasecmp(end, "gb"))
+		return val <= (ULONG_MAX >> 30) ? val << 30 : 0;
+	return 0;
+}
+
+static void usage(const char *prog)
+{
+	fprintf(stderr,
+		"Usage: %s [-cgroup-v1] [-cgroup-v2] [-s <size>]\n"
+		"  -cgroup-v1  Run cgroup v1 tests only\n"
+		"  -cgroup-v2  Run cgroup v2 tests only\n"
+		"  -s <size>   Test only the given huge page size (e.g. 2M, 1G)\n",
+		prog);
+}
+
+int main(int argc, char **argv)
+{
+	bool req_v1 = false, req_v2 = false;
+	bool v2_ready = false, v1_ready = false, v1_after_v2 = false;
+	char v1_skip[128] = "", v2_skip[128] = "";
+	unsigned long req_hsize = 0;
+	unsigned long detected[MAX_HUGEPAGE_SIZES];
+	struct size_info sizes[MAX_HUGEPAGE_SIZES];
+	int nr_sizes, nr_runnable = 0;
+	unsigned int per_matrix, per_ver, plan = 0;
+
+	for (int i = 1; i < argc; i++) {
+		if (strcmp(argv[i], "-cgroup-v1") == 0) {
+			req_v1 = true;
+			continue;
+		}
+		if (strcmp(argv[i], "-cgroup-v2") == 0) {
+			req_v2 = true;
+			continue;
+		}
+		if (strcmp(argv[i], "-s") == 0 && i + 1 < argc) {
+			req_hsize = parse_size_arg(argv[++i]);
+			if (!req_hsize) {
+				fprintf(stderr, "Invalid size: %s\n", argv[i]);
+				return EXIT_FAILURE;
+			}
+			continue;
+		}
+		if (strcmp(argv[i], "-h") == 0 ||
+		    strcmp(argv[i], "--help") == 0) {
+			usage(argv[0]);
+			return EXIT_SUCCESS;
+		}
+		usage(argv[0]);
+		return EXIT_FAILURE;
+	}
+
+	if (!req_v1 && !req_v2) {
+		req_v2 = true;
+		req_v1 = true;
+	}
+
+	if (geteuid() != 0)
+		ksft_exit_skip("This test must be run as root\n");
+
+	parent_pid = getpid();
+	signal(SIGPIPE, SIG_IGN);
+
+	/*
+	 * Register hugetlb_save_settings() before cleanup_all() so LIFO
+	 * atexit() tears down mounts and cgroups before restoring pools.
+	 */
+	hugetlb_save_settings();
+	atexit(cleanup_all);
+
+	nr_sizes = detect_hugetlb_page_sizes(detected, ARRAY_SIZE(detected));
+	if (nr_sizes <= 0)
+		ksft_exit_skip("No HugeTLB page sizes supported\n");
+
+	if (req_hsize) {
+		bool found = false;
+
+		for (int i = 0; i < nr_sizes; i++) {
+			if (detected[i] == req_hsize) {
+				found = true;
+				break;
+			}
+		}
+		if (!found)
+			ksft_exit_skip("Requested huge page size %lu not supported\n",
+				       req_hsize);
+		detected[0] = req_hsize;
+		nr_sizes = 1;
+	}
+
+	for (int i = 0; i < nr_sizes; i++) {
+		memset(&sizes[i], 0, sizeof(sizes[i]));
+		sizes[i].hsize = detected[i];
+		format_hsize_label(sizes[i].label, sizeof(sizes[i].label),
+				   sizes[i].hsize);
+		sizes[i].runnable = ensure_pool(sizes[i].hsize,
+						sizes[i].skip_reason,
+						sizeof(sizes[i].skip_reason));
+		if (sizes[i].runnable)
+			nr_runnable++;
+	}
+
+	if (nr_runnable == 0) {
+		if (nr_sizes == 1)
+			ksft_exit_skip("%s: %s\n", sizes[0].label,
+				       sizes[0].skip_reason);
+		for (int i = 0; i < nr_sizes; i++)
+			ksft_print_msg("%s: %s\n", sizes[i].label,
+				       sizes[i].skip_reason);
+		ksft_exit_skip("No huge page size has %d free pages\n",
+			       POOL_PAGES);
+	}
+
+	per_matrix = run_or_count_matrix(NULL, NULL);
+	per_ver = nr_runnable * per_matrix + (nr_sizes - nr_runnable);
+
+	if (req_v2)
+		v2_ready = (cg_setup(&active_cg, true, v2_skip,
+				     sizeof(v2_skip)) == 0);
+	if (req_v1) {
+		if (!v2_ready) {
+			v1_ready = (cg_setup(&active_cg, false, v1_skip,
+					     sizeof(v1_skip)) == 0);
+		} else if (!active_cg.added_subtree_ctrl) {
+			snprintf(v1_skip, sizeof(v1_skip),
+				 "hugetlb controller is in use on cgroup v2");
+		} else {
+			v1_after_v2 = true;
+		}
+	}
+
+	if (!v2_ready && !v1_ready && !v1_after_v2)
+		ksft_exit_skip("hugetlb cgroup controller unavailable (v2: %s; v1: %s)\n",
+			       v2_skip[0] ? v2_skip : "not requested",
+			       v1_skip[0] ? v1_skip : "not requested");
+
+	if (req_v2)
+		plan += v2_ready ? per_ver : 1;
+	if (req_v1)
+		plan += (v1_ready || v1_after_v2) ? per_ver : 1;
+
+	ksft_print_header();
+	ksft_set_plan(plan);
+
+	if (req_v2) {
+		if (!v2_ready) {
+			ksft_test_result_skip("v2: %s\n", v2_skip);
+		} else {
+			run_all_sizes(&active_cg, sizes, nr_sizes, per_matrix);
+			cg_teardown(&active_cg);
+		}
+	}
+
+	if (req_v1) {
+		if (v1_after_v2)
+			v1_ready = (cg_setup(&active_cg, false, v1_skip,
+					     sizeof(v1_skip)) == 0);
+		if (!v1_ready) {
+			for (unsigned int t = 0; t < (v1_after_v2 ? per_ver : 1);
+			     t++)
+				ksft_test_result_skip("v1: %s\n", v1_skip);
+		} else {
+			run_all_sizes(&active_cg, sizes, nr_sizes, per_matrix);
+			cg_teardown(&active_cg);
+		}
+	}
+
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..bbe7094b9b0a 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -318,6 +318,7 @@ CATEGORY="mremap" run_test ./mremap_test
 
 CATEGORY="hugetlb" run_test ./thuge-gen
 CATEGORY="hugetlb" run_test ./charge_reserved_hugetlb.sh -cgroup-v2
+CATEGORY="hugetlb" run_test ./hugetlb_cgroup -cgroup-v2
 CATEGORY="hugetlb" run_test ./hugetlb_reparenting_test.sh -cgroup-v2
 
 if $RUN_DESTRUCTIVE; then

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1


