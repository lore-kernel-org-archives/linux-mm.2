Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BBDC606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UFpoHGSV
Received: by kanga.kvack.org (Postfix)
	id 8BF186B05B6; Fri,  4 Dec 2026 20:25:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 898A06B05B7; Fri,  4 Dec 2026 20:25:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AD896B05B8; Fri,  4 Dec 2026 20:25:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5B9C96B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:06 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DC95B1A0572
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:05 +0000 (UTC)
X-FDA: 85508185770.30.C419268
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf09.hostedemail.com (Postfix) with ESMTP id 74399140005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=UFpoHGSV;
	spf=pass (imf09.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433904;
	b=Z23h+LFYk7dfdMeWImqylRUAl8r0q2u4Ex6/26nmSUDMVm+zPmpIG7z6x/+tU3omBkOZyE
	g+ghjUWPI7Z+XMilNkjF90mL+MGsi4cLyn5A0rpIp0Lw5eEa4DY/jDREnT96QIBq8PXPf7
	CJp5weE3yaRRDi7NoYnH5IpYrfQqD6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iOokoGKHnb8yIeIJYdAznffFY9uZeenco4bTdXyTGg8=;
	b=TNRj1FrMFaAZCK5Aj7S50kkey3JjxpO3ALtk124QVLIco1vaOenhkLD5E5Z+fCKDJZHmWu
	sp3ONJZSuZxljfyVYpJPhuy+AdNt7eTsUIXIfBsjPYJg3lPjQN5mZbLaMsSZhN+BjqYxw6
	eAKYbZhI2SLgUCEevAPZcnuI45wdGqs=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=UFpoHGSV;
	spf=pass (imf09.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433901; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=iOokoGKHnb8yIeIJYdAznffFY9uZeenco4bTdXyTGg8=;
	b=UFpoHGSV8+o51V0u3i5tMrgWaKhODv4AkrAr/yKuiWDxUrtcGrBQGvQZiE4T1cFu3SGGqyfcbTrW1OH8ljwgh7rw0VZYNNzAmZIZbuux4hMg/hBnd3B4q2I0pLUq0MlVga5SZZs/BSn6xKa5h9ayKW0MDHfJrRzlRnSImCtvEkg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=75;SR=0;TI=SMTPD_---0XGISF14_1796433893;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF14_1796433893 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:58 +0800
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
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 1/9] uaccess: add generic fallback version of copy_mc_to_user()
Date: Sat,  5 Dec 2026 09:24:26 +0800
Message-ID: <20261205012435.1406255-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 74399140005
X-Stat-Signature: knf37ou19ssaibw1gju5paeyyyst1hhe
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796433903-952854
X-HE-Meta: U2FsdGVkX1+yUcDPNpdKftIDZYGqUQfzc3TK111gUQIjMcc3K5WIuwIbBbHIzj2FCr6eG/EpGHX1rLtaQIFUizQ7xjc2qqWovOjn38IGaFUWSzd68bb5ZfQxfekyiwsLKRXPlkcs8sarBHCufBq8sTjQNYxrSqCjBe7a0g7mMe2d94K/pAWMpEsg4LydRHXvW4jvnoan/giFsKS7omFehUqPm6GaYnPiFe9YAYaJ4WxirGBEceyaDuYUlcMJbNopaOf/hXih+1P/jeTECEul0tAcv06iqlR68VkfS+uKi941CIHFtTQfe+MWyWHA5+fwYySubBbJNotk9i1822zBAHxUGWNLzvrAvHqD0QxNae8z/KYqjBd2Hp5G3eqjunDdhrEW09rtaxRoBumChYFqMt591jp6nGgkyJIs/JT9FWrBtDV8sBt+IinKg7aRJOM+ZoDcztJY9OOQQFy3l0CG7tL7Ep39xQ03avfnQoTToAchC7soROJqrY4PKcROAiG4N9APwKS11kr4u8uP2Ian9Xufqu/v4m3i+qalt0TBrLGu9F8Rnd9dHZNpPl5RIR8JyGwIJbyX7GzwFInxAEs+zPa20xGp3I8H3B9T8/+NpioTqWLhNBBgGFdMdX/7JHdQxoe5cOKIsyjBBRJLAMVF2NSe9o3AHd8xxNTrknEL0/LbPS3X9TxEh/QLGNAbg7hfWLz9yHADMRzt8H55ecvQZqkLeRTA6nN7cUo8ey9MnOB4AUdp2cSZIBwbBHhvRlbr+aj+eg/QA1dQ9ipjrUOC1oOqxBMMW+nLB4gxdkRf80F1p/Gp7xZhJUtMuKhw0qCKzg3Ulw7gEGmKkOZEcbnUYbd5wEOhWjN0twi28ad8RBFwYTbSfJuZaKsKjtWo/1lbraoYenXrftyzNH4W5L51Z2L4LUlyQwSqJFjWP6B03lN5azLc0LL4yrMNzkV+PQkhSEQwmCZznkSrCUX2Far
 W7XPW/rN
 wsECdG6qYY7bFEBWzBnXsZj7JvBJkNHcRIs6Z71iyfYKo6hTqBDRO2uxT3E5oNU4tK9F2blATdZLrM/2LcGyaw3h7XsIoEuGBI+khKdXzyDBVhBXT5OrBwMfCLjp4wspdxih7ejypjHRa7y3LjpkZLTea4XZrtDHu2dl4j/8AoWIO/r1zd1E/a1muH6TaMMeXmNKPHpntPRwnbbOPcWchdRS4d7wWsO4v1oFa70DlYDXOQ60ZKaha9YzurFFyJcGhXL13AHsDbNQBoqXGCadDOLKiMfS/rWEqwZ8YOlksd0z/wGqv7w/EmIJ8S0NsctAZKx240TyjBgLyiYDUYzPgV5mGvIWA3kRSIXadbpCDBDjQpMG3ioL8Zkod0V2oxi0vHc3uH/2/O4mZQ/HgmbRNYR7dq57sBq0vN9njvEf+vNWM6dFIvZOmQy1qzLb+q37Iv4nivdljpZZeGt6zw3U7x0nu1EWf6hCak4MQjUaVI5ZPRK+6rrFxPrkfMZaea1vivx3MnUmR9iItv1L+u2XAH5jzvEPaVJaFHQzPBpiljO0mFiiimuOjK7jHC6sHWKo1f+docOXK/op45NFvAyClksWh+ngUndYVI4Bj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tong Tiangen <tongtiangen@huawei.com>

x86/powerpc has it's implementation of copy_mc_to_user(), we add generic
fallback in include/linux/uaccess.h prepare for other architechures to
enable CONFIG_ARCH_HAS_COPY_MC.

Signed-off-by: Tong Tiangen <tongtiangen@huawei.com>
Acked-by: Michael Ellerman <mpe@ellerman.id.au>
Reviewed-by: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Reviewed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/powerpc/include/asm/uaccess.h | 1 +
 arch/x86/include/asm/uaccess.h     | 1 +
 include/linux/uaccess.h            | 8 ++++++++
 3 files changed, 10 insertions(+)

diff --git a/arch/powerpc/include/asm/uaccess.h b/arch/powerpc/include/asm/uaccess.h
index 49039074b33f..be6430a230c1 100644
--- a/arch/powerpc/include/asm/uaccess.h
+++ b/arch/powerpc/include/asm/uaccess.h
@@ -458,6 +458,7 @@ copy_mc_to_user(void __user *to, const void *from, unsigned long n)
 
 	return n;
 }
+#define copy_mc_to_user copy_mc_to_user
 #endif
 
 extern size_t copy_from_user_flushcache(void *dst, const void __user *src, size_t size);
diff --git a/arch/x86/include/asm/uaccess.h b/arch/x86/include/asm/uaccess.h
index f4700ad6b5ec..7a69d407eb3c 100644
--- a/arch/x86/include/asm/uaccess.h
+++ b/arch/x86/include/asm/uaccess.h
@@ -442,6 +442,7 @@ copy_mc_to_kernel(void *to, const void *from, unsigned len);
 
 unsigned long __must_check
 copy_mc_to_user(void __user *to, const void *from, unsigned len);
+#define copy_mc_to_user copy_mc_to_user
 #endif
 
 /*
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..689604cb590c 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -243,6 +243,14 @@ copy_mc_to_kernel(void *dst, const void *src, size_t cnt)
 }
 #endif
 
+#ifndef copy_mc_to_user
+static inline unsigned long __must_check
+copy_mc_to_user(void __user *dst, const void *src, unsigned long cnt)
+{
+	return copy_to_user(dst, src, cnt);
+}
+#endif
+
 static __always_inline void pagefault_disabled_inc(void)
 {
 	current->pagefault_disabled++;
-- 
2.47.3


