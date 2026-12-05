Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 519E0606A68D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AaD5FJ0e
Received: by kanga.kvack.org (Postfix)
	id BF4256B05B8; Fri,  4 Dec 2026 20:25:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCB926B05B9; Fri,  4 Dec 2026 20:25:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE1596B05BA; Fri,  4 Dec 2026 20:25:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B8256B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:15 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 06C151A056B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:15 +0000 (UTC)
X-FDA: 85508186190.26.4293436
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf22.hostedemail.com (Postfix) with ESMTP id BFE5EC0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:12 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AaD5FJ0e;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf22.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433913;
	b=MNxpW9saAod5QmzFmUPtA3sx4Y+2kDmXZCufZbaVNUEz58PyOCZtqmKMPv2UdWUSQSOQjg
	uoSg0D6LvrCtreLJb5JkwRgPIdOfcXc27n7wauFBXXdfOOw/+fokxdBgHQnrpr/SN6l+Rw
	1u3CGLe09KNsFUfGefQh3SezaPJnpig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433913;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=owb/YXp+qGWoNtErsVG6hNU0USMiVwxsPxx6DdUcSYU=;
	b=BRkZbc8XrO3acH1aM/RYsmDWQDGqZdg5n/iKsMTg14n/GGRjecLL6GxiHUVEAaVyHCGdnh
	ALZ84YKNBgFmSDIn/XSz583jiDOI9zIJMCX93N1UA8Bw9fLch4RfWPAZIw0Rv3Q50MNh6C
	TvsPfQLCyGFwpNJX52WfRHJodHG59uk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AaD5FJ0e;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf22.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433910; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=owb/YXp+qGWoNtErsVG6hNU0USMiVwxsPxx6DdUcSYU=;
	b=AaD5FJ0eRGbJ5muUI+xrtmPGuGBt6y3Hvg+NHc90xfD2b3WGqjondbEz7rQ+8j2qyh27At6n/TeklarU6aqbYwWrtXMhTiEWvCMZCWsTxz/EvHu1UCZtjNC6pCBqsXAuS05elDohd71Tfwp0uz1qsGzmLJDM/aLuFl92J6A6Z34=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISF5F_1796433905;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF5F_1796433905 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:07 +0800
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
Subject: [PATCH v16 3/9] arm64: extable: merge UACCESS_ERR_ZERO and KACCESS_ERR_ZERO into ACCESS_ERR_ZERO
Date: Sat,  5 Dec 2026 09:24:28 +0800
Message-ID: <20261205012435.1406255-4-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: so4o6a1x1e1fjdnfexymxpt3eax78cke
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BFE5EC0003
X-HE-Tag: 1796433912-167534
X-HE-Meta: U2FsdGVkX19QlikUdycBKrJe8s3oH6qhVTaIB5e/UQwCyX+0XG+qqtXYTq17o2xS51zcs9FGxrlQ8Ncelh6kXU0dIXdYYocdnZ1MCaZzJoKQAumMFUFI+sAksCOB6K3V0uKVhk5fppXTTry07EdgYX++aZDnn6zJ8ceBWHkGTQ7TWFJWytv/a8TnEZDN2d4+4TxnDSIVl47DbglcgtLzfVC4hWGum9+ymQB72UdRbZRrfRogtSD0RyLI5l8hEWwLFum/mQllGlhJahyrhfOFE70Y7HKbVQcPLsprH5xV3TXaMPxenigFzvBeX2ROZqM3R+8m2tSn38JGsLBsLHNAlBBDvs2WSCyvbXmYGQWQEbb24NQxQkB68n+vzcY62QrvoBM1E3A0oraQh27xDcsgY+GSucXVr37AprKYiHBro74gXvMplmDxNIk5VOn1tqlt4tTgdK07nTKv1odT/vVPtI2PZ3OsB2yrKca+Ixu+3Jped/A0eF0h32GYwC4usst30y7fW26DOXJ6dTlI6VxwR6xIrlCje5yybpLJdTSKnz5FCjh/nMxPJg14t/aa6V8RaT7JGnePNg9Al+KSkAAXcDRlX29KBuYAbgPY6lZR+UHu2/SQuovkWr1Bz4D9lj7Xf+bAbXjuV1edf/mjlq/V5PDJ5u0j05A3c86IC4149blWLv8eqX7/YU5bF5uEZi7r4RUzdIoZzA1F5OhmnbQ2OM84xsDnZRAnESLKjdi9fWnCE2+RHliSIPEFhwhiriLlP4fZUrrYH7/BM74CK5koHK8wnNwdpu6qlxsSA1PioEj4l5W0+R8dgf1uSZ1RysXEg7Q9RKr7M/jrY4wiAUCKYL7+XeHOmiA+YVaDomjXb214LqyXq0AghaYiK57Sy+G0MOWAp/QFaRS4Y+0o8hEeQGgYayaSv74g2/uk8hgVuKz93wGEyu5D52ORqN62j7wub4mAe+Inkv9S+WuzUDt
 czh5/jE9
 jpEuANQ2HQGffZuSAEn3Ld7VXBw7KCjqlKY/a1Fcl6rIlZaQ1TQF6nA8qlDEQLKFREjVmh7GIWieOO/xtoCCtQmUJ6ufa8iBDSwrpft4WZLM6ukTPZ/uA8DFcENKl0zVq7Ye6LrgFV4Y6PTWmqPqIOLfhZFOAHNJ3LKR/SE1CIyhr06fycOwDEjkofihPPz+jGL67EvoCoanYno6+rJesThmy9KsRqposxxLXeBhedEprF9yqv21pYxCnARoT9fJkdxRD8kB7Da4rxs9TQgAjnZ7XjOi5dUW9EDqmYOGvNt8Up4dUDoMGMxnfNpOtk8/9Vx7ni36Cz6fydgpU6Z/v5xtyt95JvMWa9dk0mDGsLyiNQf9+/Mz9KBrstW4Kpo4ws3uAIFET6Vqc1jOVvbSmLgq+Vm4oLg2MDOB59Hw9+mH+l1hYKMPvL/sReuxIDTXtg9eLAQgqYixaqLgIq20C3akOemSsxu9NfqXydPliRAcfOTPsd9hKV6CC0hMaNItWM1i/6XAmG7VCUcgzwL9fh5g/2ThveHoj3lPTiRWFBiKaWWBQykOpJ706GQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruidong Tian <tianruidong@linux.alibaba.com>

EX_TYPE_UACCESS_ERR_ZERO and EX_TYPE_KACCESS_ERR_ZERO have identical
handling in fixup_exception(): both unconditionally invoke
ex_handler_uaccess_err_zero() to set the error register to -EFAULT,
zero the destination register, and branch to the fixup address.

Merge them into a single EX_TYPE_ACCESS_ERR_ZERO to reduce redundancy
and renumber the subsequent types accordingly.

The _ASM_EXTABLE_UACCESS_ERR_ZERO and _ASM_EXTABLE_KACCESS_ERR_ZERO
helper macros are preserved as-is for caller readability, but both now
emit the unified EX_TYPE_ACCESS_ERR_ZERO type.

Signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/arm64/include/asm/asm-extable.h | 15 +++++++--------
 arch/arm64/mm/extable.c              |  7 +++----
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/asm-extable.h b/arch/arm64/include/asm/asm-extable.h
index d67e2fdd1aee..06b19023939b 100644
--- a/arch/arm64/include/asm/asm-extable.h
+++ b/arch/arm64/include/asm/asm-extable.h
@@ -7,12 +7,11 @@
 
 #define EX_TYPE_NONE			0
 #define EX_TYPE_BPF			1
-#define EX_TYPE_UACCESS_ERR_ZERO	2
-#define EX_TYPE_KACCESS_ERR_ZERO	3
-#define EX_TYPE_UACCESS_CPY		4
-#define EX_TYPE_LOAD_UNALIGNED_ZEROPAD	5
+#define EX_TYPE_ACCESS_ERR_ZERO		2
+#define EX_TYPE_UACCESS_CPY		3
+#define EX_TYPE_LOAD_UNALIGNED_ZEROPAD	4
 
-/* Data fields for EX_TYPE_UACCESS_ERR_ZERO */
+/* Data fields for EX_TYPE_ACCESS_ERR_ZERO */
 #define EX_DATA_REG_ERR_SHIFT	0
 #define EX_DATA_REG_ERR		GENMASK(4, 0)
 #define EX_DATA_REG_ZERO_SHIFT	5
@@ -43,7 +42,7 @@
 
 #define _ASM_EXTABLE_UACCESS_ERR_ZERO(insn, fixup, err, zero)		\
 	__ASM_EXTABLE_RAW(insn, fixup, 					\
-			  EX_TYPE_UACCESS_ERR_ZERO,			\
+			  EX_TYPE_ACCESS_ERR_ZERO,			\
 			  (						\
 			    EX_DATA_REG(ERR, err) |			\
 			    EX_DATA_REG(ZERO, zero)			\
@@ -96,7 +95,7 @@
 #define _ASM_EXTABLE_UACCESS_ERR_ZERO(insn, fixup, err, zero)		\
 	__DEFINE_ASM_GPR_NUMS						\
 	__ASM_EXTABLE_RAW(#insn, #fixup, 				\
-			  __stringify(EX_TYPE_UACCESS_ERR_ZERO),	\
+			  __stringify(EX_TYPE_ACCESS_ERR_ZERO),	\
 			  "("						\
 			    EX_DATA_REG(ERR, err) " | "			\
 			    EX_DATA_REG(ZERO, zero)			\
@@ -105,7 +104,7 @@
 #define _ASM_EXTABLE_KACCESS_ERR_ZERO(insn, fixup, err, zero)		\
 	__DEFINE_ASM_GPR_NUMS						\
 	__ASM_EXTABLE_RAW(#insn, #fixup, 				\
-			  __stringify(EX_TYPE_KACCESS_ERR_ZERO),	\
+			  __stringify(EX_TYPE_ACCESS_ERR_ZERO),	\
 			  "("						\
 			    EX_DATA_REG(ERR, err) " | "			\
 			    EX_DATA_REG(ZERO, zero)			\
diff --git a/arch/arm64/mm/extable.c b/arch/arm64/mm/extable.c
index 299a244f68e6..402c5db692ff 100644
--- a/arch/arm64/mm/extable.c
+++ b/arch/arm64/mm/extable.c
@@ -41,7 +41,7 @@ get_ex_fixup(const struct exception_table_entry *ex)
 	return ((unsigned long)&ex->fixup + ex->fixup);
 }
 
-static bool ex_handler_uaccess_err_zero(const struct exception_table_entry *ex,
+static bool ex_handler_access_err_zero(const struct exception_table_entry *ex,
 					struct pt_regs *regs)
 {
 	int reg_err = FIELD_GET(EX_DATA_REG_ERR, ex->data);
@@ -98,9 +98,8 @@ bool fixup_exception(struct pt_regs *regs, unsigned long esr)
 	switch (ex->type) {
 	case EX_TYPE_BPF:
 		return ex_handler_bpf(ex, regs);
-	case EX_TYPE_UACCESS_ERR_ZERO:
-	case EX_TYPE_KACCESS_ERR_ZERO:
-		return ex_handler_uaccess_err_zero(ex, regs);
+	case EX_TYPE_ACCESS_ERR_ZERO:
+		return ex_handler_access_err_zero(ex, regs);
 	case EX_TYPE_UACCESS_CPY:
 		return ex_handler_uaccess_cpy(ex, regs, esr);
 	case EX_TYPE_LOAD_UNALIGNED_ZEROPAD:
-- 
2.47.3


