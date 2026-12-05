Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20767606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 10:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+DBJX6y
Received: by kanga.kvack.org (Postfix)
	id 032716B05B5; Sat,  5 Dec 2026 05:56:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00A046B05B6; Sat,  5 Dec 2026 05:56:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E62AA6B05B7; Sat,  5 Dec 2026 05:56:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6BA996B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:56:13 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B726CC03A9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:56:12 +0000 (UTC)
X-FDA: 85509624984.11.604BAB9
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf09.hostedemail.com (Postfix) with ESMTP id D8B5A140005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:56:10 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i+DBJX6y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796468171;
	b=EnRudvE9V5JBfLuMdqBeTB5eTx6RTwLDPm/dOZmceeAOHm0u8jZilwoM0T0Z90MmTaYjYB
	yg0EgrijBujM35ziZEpc0lyep+kkAMOpHJuBSXtcLwJ9V/vaoUh66O4EYv0363v4NI4PXJ
	SoMbq3IKIDWZxM49LRH0DmjPcNQf+Ng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796468171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
	b=8O1NR5vc87jgvpDcB3/MYc0JocZ86LjTgfJhhxtwQKG0VOvUp4N82BtWqoUTIf/8hDszFR
	5AXPRCd4A+oAbjSuIM5zE0z7MXEfmJL7Fp/iTrdtzzoQJhawpCwhhaEq+CrWWpdBfBlIRA
	thzcpRC9Yad4yRprt9f1WNGHoERn/NI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i+DBJX6y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso2448587eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468170; x=1797072970; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
        b=i+DBJX6ylXMK2Hm3uxODtZjCZtGLodXLbmwjbGfYRaiWR0dCqZ33OX/kjDVVmDy7Rd
         fxondqSzB2HXoqh/zJb+7YqUWeJHxN4wdhHwCmvV6Vf7+t62Y0e98pTXWDqaFE8z5lUy
         j+EMo6iRlE2V7ou8IHBMzS43sdEAqZHK2UlHweCBCvAum0IFO84RR/x67Th6mPQhNHs4
         iw+AK0feT8ERpwV0/glv2OzdCL98X0KRd27iP2K5FRvVMwxTCA0bFyJxgX6MQ2iGGW2W
         eoi29WvNEQeKbdxeydGM3kddOY41G9nxHop+v6440uwrp4n2xUVwCrsFhfP3Ohwz2E3s
         xiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468170; x=1797072970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+qPcdwsYXYfNrEu361cSXqSQZmeWb7tJ/ZYCvhYYa0=;
        b=laiyqnFY/iKjhWE5HI92NOvaxdyCOl4nwqulue4x8Ebzbo4E2j6hlFPcdz4YABckSM
         u4bPL8C7UDF+GGQVvx46qF36GtoaxDyXYDapTbpqqx0o2UHZvc4X8WfMGiQL0MfaPgjI
         +S7fdYTczI8zMyd6tcgmec+O6QG9oEuqMpsCDeiOLFuYZXP9pve/mFtZFxdTFtU8DTj+
         Oz4JiYE4MO6b/xcG0u2MckxQw2PSkl21B5zm3ibOAlFHv+gquEMYk8eboAUM8TizkcWx
         y7RBr1R7sZKba/CkRgnfDn6y0fEkHLiAzNVOmUIQnj2I3poTaHzPHr4WDAjSJaT/Iunr
         STYg==
X-Forwarded-Encrypted: i=1; AL+hErHzfc5TjceoLA9EpxQruMSaQ6bUEpqwiDXvtClgv90WGoBTtpkV9CpsDL++7DxQp9sPODputOeXGQ==@kvack.org
X-Gm-Message-State: AB4q+uGGZzEr0XU0PxQuAPpQ9P6BTQRi+Wm8rIssQVHM+4YEHBiPHl7L
	B0NoUsRtGu46Jr4kF6eneOSVJmBJVPCbInclZDHScEtyi7Str7C++mSk
X-Gm-Gg: AZFdTZdDS2cnURP0zCzQ4dH9aPT62IAQBqoacDghY9jFiCg0ts+zj9rocBZ05zCVXSU
	S9FHy9sGjlC+R+720L7tTDBdguSx2HVFweRw9zbKLFzr8k0S8nnIiPt2H7d+eKSxoKVnlO2lTOJ
	+xjbT6AxBepOGl4HJxWz2BRvvBkkAWAWOnqYdyIqgfJPFTK2ncSV6w5rNIlM3Lwt870z+IXITlV
	uEr0gsRYsVeq8cqY+KrcuJlWusEFZh2WOZLvRYxjwoDG6VK4fP1hgvfl2f1dUURFWN34m5GF5xL
	TYLA2eZXzocAZfP0I7XE69bGi5ZXRP/YAoCtX3tFki8Oo7qJsz7f0AbwvPN7DVDED8FfLN7GUYG
	lN6mqkHvw/wImr9RIkOy8PDGRerrdc/mh0mfAFd6e4hOvwmwEFH9CQeo2nbx56K6CpgRPVipznO
	F9pZjNeM/cJApCOrqFSkolzpNy+yDZYT1Jro2aO4e+mo0jmU5jHow6DFhBu7gAextCcjWnFpRaF
	tYF9oOd6LeEEhuPXlBYAVYm04T8JIG7RzrNC3vo+zLhIKFx95/d45rujliS77tVhlEexk9BzrZ7
	RBicJjYuJgIHADluLTiTuDZZoS6FhWHpATQ2h96zOtmUrxZh/+bdVQFLcN5WSvRxNw==
X-Received: by 2002:a05:7300:7b27:b0:386:b494:8642 with SMTP id 5a478bee46e88-38762d2be7dmr1863298eec.13.1796468169404;
        Sat, 05 Dec 2026 02:56:09 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:08 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE
Date: Sat,  5 Dec 2026 10:55:47 +0000
Message-ID: <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: z833uobau5g3am49fd15ej5r6hnh9rt8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D8B5A140005
X-HE-Tag: 1796468170-702626
X-HE-Meta: U2FsdGVkX1+MrLjY7gocEIFrUCQ9QdsT5DyGdDSvFVJ9NC1iDD4mS5EnG3MG+lhdLo4dqeFQ9SfU7Uplgy0Ny5qM5M+PRJCewp+jyHgRkPgbPk6Z3mFpYY9dZ1SKUssEnihiRENd9qTQEdalpSLPIGu0DlIf4yZX+kWmriDTqfJNAIwYsAtFOhuahrVhWeeCOsa/TkmnVM8H48tgaNvwf10rtgFF8XU1+SbgUQrJEQLsPc1o8/jZ8kEeyKiVTfbZ1vuKB05a1nY5hIzmS3hRtiWYzxNZHc0D199VvLB+/MXiFrUeEhTfIGe21nM2QzeT9RgBGE3Ue/ugHdXjT9VuO7pZe+QjrcC+1G0lnV3cEF0wI6DeJkXn/95dktIQcANNQZgDFM4ML2sxekciKLkQO5RfbVEqhuLrK4CO1xVGluahv7g+JYUh8me75TIpwsbBAvLaaq5h6n+vmpBGRHI4FGZAoaGxTFYhIrYfhqcFYfdutSqoUNl9XbQipggFef6/eRtzuFKHHbcfUWylea6Eqh9ea/AVlTgDkde5TjR4NE695PdxlX4zRRtwx2WU0V/8polxK8fN7zM2mHa5N3cHc3CqicAHBB/ahdmMnDWp2de4v13EIpsE+6u4PVfXQ/fL8c5b49tq9qs4f8ToccBrNRkpaSFbLsiSigkZXn07+/8NDP84JSG2WcLfg0/xgvc1HPyTqi5JABpAtp2EfEva1Iyiv09OO4837d/cpJCRgml4Nm3lfIdNK3f4hNFMX2xYFszzBDuWMiom+z6FvCjHzW/cCBCqxXpb0BbFo4ZkmLtGNpdVawWh6y3YpH5XJB0Z6qk6UABfCw6YOl687DG5+FrTZJuOHeiJ6ojBKCIfYsQJuWQz3zq15ESK+BLG9/YN+BCurE3if7L3zrl836GBE0qHJ47dw2WQEoQrexQZ16M/UzNbdJG5aaYfADwlow5+D81jJOQZwZs0iH7lPdu
 6uXBR48Y
 vAFLS9ek86Ge+z0SeF+tESZnM2GBxdhjfxBjNBQwaZ/qpkDJmXT5SOhHKzj21xOUk9blUNUVH+93mWce6l0S9okQcuKkLmI4WfYq31hWCeFWGgGux/0XzeOhZXjRq1NAtPKFPLDQj43O/MQFNWA1EAIjIjy0UyG+BQ1oL1R7/KaK2yvDdneVy2I9WXkOdnKX4RN1wVS8H4B9MmKK28+CKFstEV42yzQJ7MmR6vqhRdsJCz8R8+9Q0GpRc5xPGdSRPt6CvskTZ74nqduSdFtfOcFrjLZWW5s48L6AxYEV5HDpUd0GXTFH5kqTyXdM81rU7GOmVWvBJlJtVKCpuWqxzmO1WXj7qVqRvLdYiSyNFWe3UFrxJ1iieekTrraCZdawo2ozZ5FF73wy5C/xo3fEiMSTujzmIOSKD9BHPnOBLrcOBDO8tbtS0EL+cKZrA2rfNjRkrRTPV17YWXegMmoOp/OZIPyOhgxdbcEDaPmkerskVfJxCJtHmjdjpJJnmV6SWBSAypDKWj+QJiPej2nZ89KObOeHk+otwWoEGPZA9wK58df7cBO3GQEqM+yY8AxfZ/RlRAJ0S2Vdn5OUwezmCTVzTCTT9Nw7g/loH0x5VdAoOIorPmaKvtQqCTW5D0GuyICVsAZu1Gjtr769WY/NYxhEjQZmMbxeFBCu8H+J19giIbP7u1V79wXeVWsWdOIPVEt3GY/WP7nD0y2v9rkWuM2GsvTFQdnvcbmkweKa3lcGPbvA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add mdwe_execstack, a helper linked with -z execstack. It exits 1 if
its stack is writable and executable, and 0 if not. Add an exec_stack
test that runs it in each mdwe variant. Where MDWE is inherited across
exec ("enabled" and "inherited"), the stack must not be writable and
executable. In the other variants it must be, as the marking asks.

The helper checks that its own PT_GNU_STACK has PF_X, and the test is
skipped if not. So a build that loses -z execstack can't pass the test.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 3 files changed, 90 insertions(+)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..5e0de1666e2f 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -98,6 +98,7 @@ TEST_GEN_FILES += split_huge_page_test
 TEST_GEN_FILES += ksm_tests
 TEST_GEN_FILES += ksm_functional_tests
 TEST_GEN_FILES += mdwe_test
+TEST_GEN_FILES += mdwe_execstack
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
 TEST_GEN_FILES += hugetlb_dio
@@ -267,6 +268,8 @@ $(OUTPUT)/migration: LDLIBS += -lnuma
 
 $(OUTPUT)/rmap: LDLIBS += -lnuma
 
+$(OUTPUT)/mdwe_execstack: LDFLAGS += -z execstack
+
 local_config.mk local_config.h_gen: check_config.sh
 	@{ $(patsubst @%,%,$(call msg,CHK,config,$@)) :; } >&2
 	$(Q)CC="$(CC)" CFLAGS="$(CFLAGS)" ./check_config.sh
diff --git a/tools/testing/selftests/mm/mdwe_execstack.c b/tools/testing/selftests/mm/mdwe_execstack.c
new file mode 100644
index 000000000000..820d8821d650
--- /dev/null
+++ b/tools/testing/selftests/mm/mdwe_execstack.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper for mdwe_test, linked with -z execstack so that its PT_GNU_STACK
+ * asks for an executable stack. Exits 1 if its stack is writable and
+ * executable, 0 if not, 2 if it can't tell, and 4 (KSFT_SKIP) if it wasn't
+ * linked with -z execstack after all.
+ */
+#include <link.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/auxv.h>
+
+static int asks_for_exec_stack(void)
+{
+	const ElfW(Phdr) *phdr = (const void *)getauxval(AT_PHDR);
+	unsigned long i, n = getauxval(AT_PHNUM);
+
+	for (i = 0; phdr && i < n; i++)
+		if (phdr[i].p_type == PT_GNU_STACK)
+			return !!(phdr[i].p_flags & PF_X);
+	return 0;
+}
+
+int main(void)
+{
+	char line[256], perms[5];
+	FILE *f;
+
+	if (!asks_for_exec_stack())
+		return 4;
+	f = fopen("/proc/self/maps", "r");
+	if (!f)
+		return 2;
+	while (fgets(line, sizeof(line), f)) {
+		if (!strstr(line, "[stack]"))
+			continue;
+		fclose(f);
+		if (sscanf(line, "%*s %4s", perms) != 1)
+			return 2;
+		return perms[1] == 'w' && perms[2] == 'x';
+	}
+	fclose(f);
+	return 2;
+}
diff --git a/tools/testing/selftests/mm/mdwe_test.c b/tools/testing/selftests/mm/mdwe_test.c
index 647779653da0..3d79d370d702 100644
--- a/tools/testing/selftests/mm/mdwe_test.c
+++ b/tools/testing/selftests/mm/mdwe_test.c
@@ -7,8 +7,10 @@
 #include <linux/mman.h>
 #include <linux/prctl.h>
 
+#include <limits.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <sys/auxv.h>
 #include <sys/prctl.h>
 #include <sys/wait.h>
@@ -284,6 +286,47 @@ TEST_F(mdwe, mmap_FIXED)
 	EXPECT_EQ(p, self->p);
 }
 
+TEST_F(mdwe, exec_stack)
+{
+	/* Without MDWE after exec, the marking gives a writable executable stack */
+	int expect_wx = !(variant->enabled && variant->inherit);
+	char helper[PATH_MAX], *slash;
+	ssize_t len;
+	pid_t pid;
+	int status;
+
+	len = readlink("/proc/self/exe", helper, sizeof(helper) - sizeof("mdwe_execstack"));
+	if (len <= 0)
+		SKIP(return, "can't read /proc/self/exe");
+	helper[len] = '\0';
+	slash = strrchr(helper, '/');
+	ASSERT_NE(slash, NULL);
+	strcpy(slash + 1, "mdwe_execstack");
+	if (access(helper, X_OK))
+		SKIP(return, "mdwe_execstack not found");
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		execl(helper, helper, (char *)NULL);
+		perror("execl mdwe_execstack");
+		_exit(126);
+	}
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status)) {
+		TH_LOG("mdwe_execstack killed by signal %d", WTERMSIG(status));
+	}
+	if (WEXITSTATUS(status) == KSFT_SKIP)
+		SKIP(return, "mdwe_execstack wasn't linked with -z execstack");
+	ASSERT_LT(WEXITSTATUS(status), 2) {
+		TH_LOG("mdwe_execstack failed with %d", WEXITSTATUS(status));
+	}
+	EXPECT_EQ(WEXITSTATUS(status), expect_wx) {
+		TH_LOG("the stack is %swritable and executable after exec",
+		       WEXITSTATUS(status) ? "" : "not ");
+	}
+}
+
 TEST_F(mdwe, arm64_BTI)
 {
 	int ret;
-- 
2.53.0


