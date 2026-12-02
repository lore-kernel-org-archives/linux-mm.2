Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CEB0606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vg7IYi1f
Received: by kanga.kvack.org (Postfix)
	id A44026B05B7; Wed,  2 Dec 2026 16:52:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1A736B05B8; Wed,  2 Dec 2026 16:52:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92FC66B05B9; Wed,  2 Dec 2026 16:52:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 281936B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:52:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AFB64804D4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:52:13 +0000 (UTC)
X-FDA: 85500391746.30.BE3C600
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf07.hostedemail.com (Postfix) with ESMTP id 927C840010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:52:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Vg7IYi1f;
	spf=pass (imf07.hostedemail.com: domain of chang.seok.bae@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=chang.seok.bae@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248331;
	b=z66o8nC1fsHyW4gj+PVJfigacyFiQaREnezaUllQErHO9Wi5+quP46aptVyIbktZt3dUMw
	NKMrShrda/djXIL0RFD7ymW+yIE/kif8spKm2NEtNUUdZyhEn1oIeO5+yGDtbyBecZi26T
	WdGxezGMIyRrEig/EBz3DbNfWD3FX0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AencaIw5ajhadoxVpHT4hWzJDjsKWelVYcdsCr/j8kI=;
	b=NBfPoW+Q7S+izlDlezBFFDoJDgXubZaDJk9hnWJKjiGuy0uBpJSeIQcpCef/0ftbIGjifr
	o2y2Hf+MjaeaIdF0N5usqOCNDnUHjcyLUQwogNXQGjjg4v3hlMnW/1dY3ePq+o0ksIjnsS
	PQ9w3wgkAewnUVvwWjhvFY51gkRvVoY=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Vg7IYi1f;
	spf=pass (imf07.hostedemail.com: domain of chang.seok.bae@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=chang.seok.bae@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248331; x=1827784331;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AencaIw5ajhadoxVpHT4hWzJDjsKWelVYcdsCr/j8kI=;
  b=Vg7IYi1fLkv3VkhQIP72wHff8u9Aep3kZLFNvQ92fS5gDkg03u9+AMRU
   Q2uoXLhboRKVUGNjVV8gGA2RFz9Jnpppq6YSNM5GjSJ95sY5Gxsx/VNg0
   xHe8F0aM2nMz/2McBjp6TQfAtZsv6zRJ2I3bety2BwvVCk4I/RtPMv+6m
   wWcMN2bu9oInDpc40LVon0dASbUvPxUP5COdYnkF08hShuMpzgnXJbnfJ
   mfZP8jFcsoEXC0xgRPGTo3sBFRXMsVA8+a3TDnBcb3LXSuBa3P8EJuFev
   C2fedORXBz7gDDgY44jUvVbjw0hAU+eVGWB9ihKqTBnTkwVlUKViEI5lf
   w==;
X-CSE-ConnectionGUID: WmWaalKYT1Gh5xDpuNiZeQ==
X-CSE-MsgGUID: EYnBWfO1QkitzGfGzB68tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075573"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5075573"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:52:09 -0800
X-CSE-ConnectionGUID: d4xq4+cORza1gpJV9bM7qg==
X-CSE-MsgGUID: vQ4dncYZSP21ypRMwEMwjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13449945"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:52:09 -0800
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: x86@kernel.org,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	shuah@kernel.org,
	chang.seok.bae@intel.com,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org
Subject: [PATCH v2 6/6] selftests/mm: Add PKRU coredump test
Date: Wed,  2 Dec 2026 21:24:28 +0000
Message-ID: <20261202212428.1341014-7-chang.seok.bae@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202212428.1341014-1-chang.seok.bae@intel.com>
References: <20261202212428.1341014-1-chang.seok.bae@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xek9k7wzsyasfrozo1qcsysxx9kxspo5
X-Rspamd-Queue-Id: 927C840010
X-HE-Tag: 1796248330-372951
X-HE-Meta: U2FsdGVkX1+6G+IA6B+En4OTSbqsnK0FcNkWoLEmYDqM1TepyEpoCYrIBs0IhwMXgKYYg8ebyARjz6FYUe3bN4jlQmHxcLKeL01w/+gUnLopgPgtLyADi8Cb2jmQYNPYB0ihYZmJOK0RYWezmo1GuZqnYvckKw4p/vE4SIaHlhf/D7KFYhlyu6gblBrNdfKQwaAfCpqSjPWDz8jpKhgGUV/nFQbvO6AlJ5e/EI2Puq2WIJSRURfaCaYsEPSXSBxbbkNbcDImixzEv0zWsCZT49EDeAxvwaPjgSyUpWGnky5jE3WRnFK7MZJOzdghdK7He511SDuX9cFIfbxjO2VZnS+5/8RSAVkHwV2/x3SmY2YEsrm2UdSAH2Fpuj4eIzmOuRJqguKBkUJjH9ZW0jw4FneN5V+QXwIEsdQHX3Ky54t1dy7ZxkDCgI2ws+Q53yyCyzq/8MYuu1ektXyv5t2IDu1nri9SAHXQ8AHcaOyKSeEYXFJZvzViXSZ9+xunHp6w+VUTHbUaRT3ABTy6+gKgM2/LV2HTnJqOW4hZO6n0a6rhmO4AvO3PcZ7atCGepsDeTW3GsMmxKXS9lt4ozuta4aG43p7nO4+RArUF3wcFd/O7CkKQmSc6ZdDNe3sJ4Nw0SWDOED5luAlkqKo4QByW+mn+WpkOuw9+hWVW3xR1AhSvYyUMnsd2NRevVg8GVxvLKMw9gTMz1UaJZ1F/p3uBJ2E9yTXIXWHekw0Z+0SlSAXfcsJ32M/HIWYB9aorxHh/eaicfXkqfspHR1y0WDw7fvdvMSf/5vsQj1FLCKvIzVUvrzn3F/fUbtqyEtjQMI9z+SMei/QDYixktOE4Z3WFlVgsMRJvTMDoqkNxQHrBRkrCsdi0YWPTC5rBE4okWqn7fWZ49ChIEbVzqU6h9lxUglOOIJUpiFr39SpCLi5CDYsR+fYtFaP7csYMtxmlQJA6WY+mBXOQV7AIeMTYS5+
 LNdbRxyp
 nfwSmRY7wbe1pEF6WFgg+VDVHZEvJLSgambsfxWgbGdY/8vsbFjTTmFeG90baYPheF/uwroYIxhthOU3b45BRUeiyIa3TP8lVfjC4I/m2GSQJ6fsRb0dbqQe8piLTuFp/wsKhy2OeJRbueLNu65YHbhg4z5uZF4UtEEWLV/EOY6q3yAD6BwQ2v2TmX/bOlvcDGWAmBw+9WBMTmKwBsb6jGA4Pl+WreuqWd6KcOggVvhWlcxa5yy1SwccCuOnswvbg42dULqCE2OtGqnzt2Dp1G5Q7M0sztHVZPQcXEfgjszPBpd62SBpo20ugzThTW62qsm1cvAnJp121nG4IAT+s798rkWKZcupQItbcxPpnb7qaONG+F+hucp7L6mpZXmmHazBOMgybUJx33vKLBib6wQ3owlVkb9nK/3YrlNWW3Ja6SDI+p9tlrIipakquiYNFBRTZPh9ai0342+6IPj9CnsvuJtBmWHKkGVuxr3nQmhyjbg+VHg7TVRE2CgTx4EvagJB2PJRWk+Ed5C5QGcRtZTgwDcv90UyWhxQi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is currently no test covering the coredump path for PKRU. Add one
by reusing the helpers from the x86 selftests.

Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org
---
Adding memory management maintainers. Sorry for my missing on v1.

Note: The test fails right now. So the fix [*] should get in first.

[*] https://lore.kernel.org/lkml/20261015210545.48208-1-chang.seok.bae@intel.com/
---
 tools/testing/selftests/mm/Makefile           |  2 +-
 tools/testing/selftests/mm/pkey-x86.h         |  1 +
 .../selftests/mm/pkey_coredump_tests.c        | 86 +++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     | 11 +++
 4 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/mm/pkey_coredump_tests.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 0ea72e9979347..d687936c8144a 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -116,7 +116,7 @@ CAN_BUILD_X86_64 := $(shell ./../x86/check_cc.sh "$(CC)" ../x86/trivial_64bit_pr
 CAN_BUILD_WITH_NOPIE := $(shell ./../x86/check_cc.sh "$(CC)" ../x86/trivial_program.c -no-pie)
 
 VMTARGETS := protection_keys
-VMTARGETS += pkey_sighandler_tests
+VMTARGETS += pkey_sighandler_tests pkey_coredump_tests
 BINARIES_32 := $(VMTARGETS:%=%_32)
 BINARIES_64 := $(VMTARGETS:%=%_64)
 
diff --git a/tools/testing/selftests/mm/pkey-x86.h b/tools/testing/selftests/mm/pkey-x86.h
index f7ecd335df1e6..5b16e9ebcb2de 100644
--- a/tools/testing/selftests/mm/pkey-x86.h
+++ b/tools/testing/selftests/mm/pkey-x86.h
@@ -112,6 +112,7 @@ static inline u32 pkey_bit_position(int pkey)
 #define XSTATE_PKEY_BIT	(9)
 #define XSTATE_PKEY	0x200
 #define XSTATE_BV_OFFSET	512
+#define XSTATE_SW_BYTES_OFFSET	464
 
 static inline int pkey_reg_xstate_offset(void)
 {
diff --git a/tools/testing/selftests/mm/pkey_coredump_tests.c b/tools/testing/selftests/mm/pkey_coredump_tests.c
new file mode 100644
index 0000000000000..2143d2832f893
--- /dev/null
+++ b/tools/testing/selftests/mm/pkey_coredump_tests.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <sys/wait.h>
+
+#include "pkey-helpers.h"
+
+#if defined(__i386__) || defined(__x86_64__)
+#include "../x86/coredump.h"
+
+static bool validate_corefile_pkru(u64 *xsave, u32 pkru)
+{
+	if (!(xsave[XSTATE_SW_BYTES_OFFSET / sizeof(u64)] & XSTATE_PKEY))
+		return false;
+
+	if (!(xsave[XSTATE_BV_OFFSET / sizeof(u64)] & XSTATE_PKEY))
+		return false;
+
+	if (*(u32 *)(xsave + pkey_reg_xstate_offset() / sizeof(u64)) != pkru)
+		return false;
+
+	return true;
+}
+
+static void test_x86_coredump(void)
+{
+	u64 *corefile_xsave;
+	u32 new_pkru;
+	pid_t child;
+	int status;
+
+	if (!coredump_prepare())
+		return;
+
+	new_pkru = ~__read_pkey_reg();
+	/* Clearing the low two bits keeps pkey0 accessible */
+	new_pkru &= ~3;
+
+	child = fork();
+	if (child < 0) {
+		coredump_exit_fail_msg("fork() failed.");
+	} else if (!child) {
+		if (chdir(core_dir)) {
+			printf("\tchdir() failed.\n");
+			_exit(1);
+		}
+		__write_pkey_reg(new_pkru);
+		coredump_trigger();
+		_exit(1);
+	}
+
+	if (waitpid(child, &status, 0) != child ||
+	    !WIFSIGNALED(status) || WTERMSIG(status) != SIGSEGV)
+		coredump_exit_fail_msg("child didn't SIGSEGV successfully.");
+
+	corefile_map(child);
+	corefile_xsave = (u64 *)retrieve_corefile_xbuf();
+
+	if (validate_corefile_pkru(corefile_xsave, new_pkru))
+		ksft_test_result_pass("PKRU was correctly core-dumped\n");
+	else
+		ksft_test_result_fail("PKRU was not correctly core-dumped\n");
+
+	coredump_cleanup();
+}
+#endif
+
+static void (*pkey_tests[])(void) = {
+#if defined(__i386__) || defined(__x86_64__)
+	test_x86_coredump,
+#endif
+};
+
+int main(int argc, char *argv[])
+{
+	ksft_print_header();
+
+	if (!is_pkeys_supported())
+		ksft_exit_skip("pkeys not supported\n");
+
+	ksft_set_plan(ARRAY_SIZE(pkey_tests));
+
+	for (test_nr = 0; test_nr < ARRAY_SIZE(pkey_tests); test_nr++)
+		(*pkey_tests[test_nr])();
+
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index a1b45a3dedaee..bf7c8aa0b0982 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -373,6 +373,17 @@ then
 	CATEGORY="pkey" run_test ./protection_keys_64
 fi
 
+# pkey_coredump tests
+if [ -x ./pkey_coredump_tests_32 ]
+then
+	CATEGORY="pkey" run_test ./pkey_coredump_tests_32
+fi
+
+if [ -x ./pkey_coredump_tests_64 ]
+then
+	CATEGORY="pkey" run_test ./pkey_coredump_tests_64
+fi
+
 CATEGORY="soft_dirty" run_test ./soft-dirty
 
 CATEGORY="pagemap" run_test ./pagemap_ioctl
-- 
2.53.0


