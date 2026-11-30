Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66563606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AhbE9mUY
Received: by kanga.kvack.org (Postfix)
	id 87D4C6B05BC; Mon, 30 Nov 2026 12:19:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8557D6B05BD; Mon, 30 Nov 2026 12:19:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76A3C6B05BE; Mon, 30 Nov 2026 12:19:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 20FE46B05BC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:19:48 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9C7D740AE9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:47 +0000 (UTC)
X-FDA: 85492447614.10.4BF649E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id B7E1740019
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:45 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=AhbE9mUY;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059185;
	b=vdONaAbA+APhpLYIJnIJDNC7lR51lmteIacqMVCedTdeva5TzmjNEnGWctwgebI2pz4lev
	VWS+Z62m+2dS6dTplLG5MTN04lWC0/NrF/fBst3RRW6NxXaUQM8qNIBwxhvwS4tuyiZa1d
	rzIvSyPIdThg2611vUkEEQJpN4kNd+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kp/z3MU7YGBqtXkYJdrZFPtXjtQiMfjPy6zAGRI75f8=;
	b=vgnoCGLvJf4rqm4+nLWUQVRctYPDvKBG6H8nY7asKDG5kBdjkdg7W/zw7jSH1J/BDFyfiU
	6mcUHWyKYI/28EiJf7GZR1ufsZ624H3JRrngJDvxVSGa1CtTQ0T8j6b/+pK+FwLx/H5BU1
	uhL7GKDZ1tempFJx6KRGYgwoexBGGOM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=AhbE9mUY;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C34031650;
	Mon, 30 Nov 2026 09:19:41 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4799A3F86F;
	Mon, 30 Nov 2026 09:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059184; bh=vEzrqCWaH6sVkcTMp6OI/QOpWZT9yXWBiNbXxiv6lmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AhbE9mUYvXO1zBNmWDYn71ng1vhE5NpWemPvTvERcAFwZSfASc0tOoPoJvnVmVnR2
	 JFQ1mPXwKCm0NZVx1Y0RJBJLHlfSXqUO4mh2pT3dMoOd3QJf2FMRcIOc/0qIw7yCS4
	 8DRoMzRZCmNiO6+Sit2fzdSUKG2uJuKh3JRuf3RU=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:35 +0000
Subject: [PATCH v3 02/20] ARM: mm: make nommu pgd_t a scalar
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-2-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=ODmKgHrv0SlU2okc3grPddikJ1BO4DLAINSWVDYQruI=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/2xjm5MAIK2dj+1Xjwv6T6EIkmyNlwzeThr
 NRX0gWWoNWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9gAKCRBt1cPRWsUx
 M+5JC/9/Xu5K+xhLi7eAWh9ftOjmLBQKb9NCZKHRLQCOLHB2F0OfQAdfg04XsxGaXiRc3/T2Dqy
 Kersf/gV/wWRNYUq9eqY+stCRfSpF9/vY23891WibaZDdi0W0trMXrmbPSxkLoUShHxCRvMTmLo
 rx+dY/6jDzk0mMs3sJHoilALgaWMQOMHU/18SAreM2OuHjnAI1usPccwSyhiwb4XsXISexPWXMy
 tXhaL3DmUAUTKbZFmIGqaYSm60HJMGcoXYqFJ8bO5Y7Fe/5dVLgBVYwQTtOR43bnR0Wt4FfqQWb
 O0/+VSjNP4ytKRIPsWVTw4s15vDTxny2dtklh+oG/nM2BjTknjZM+3rxV5iwh/8H+VtHkwHZ8xn
 N4PeMRKDAk5lm0BJF8YBM1TDMwmDtDjb5Kpnsj5oO2y21RkIYZltGCxwYSInUASlQBK+aYad0Ol
 XQYy2yTK2u/gpi24QE48FHlNaO+D5JZ6dFuZF7csIHjmdm1x+reu4w7NXu9eeMQwZBq1o=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: ko9czdb8kzfdby7rnhsr4hjn711di36q
X-Rspamd-Queue-Id: B7E1740019
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059185-9246
X-HE-Meta: U2FsdGVkX1/2KVQF1UMXXbtvKcEcG8xXDCqB6hsWDGc/oXAim6aoHZ3jcRub1ReG6ihSNAeGibrCQ459bqg8w31N86DWNHk2/iZS0XBrWJ8Huu2dopCIjfoT1Mg8zyVXXe06tWQ99zBZipmdQMQ9+1i/2ovqEGq8b6UduRfW6rG7uvnR1TbBjAn72kVVIMtDQN00ua2IXDicWZIiKlrCuYvzLNKHmQSQlqAcBsoZEffUHqJZOb4x2KSfUD3ZzS8UVMD91bLFDjWN9ItOibaR/nN0bGHDWfLjOBPwZKP4OaHTA9+GUYQzxJEG9ex0QUc39O2Pba3G2HvC3NudkTvWst/28QZwZzZl/M9eCBX6RAeESoVTuZRxZQ3epgQZsK1UAlqbabBiRCLnHQ3LGX4HdYjj+h27QM9YeBTRjNoI9cjmBOiBh7AndIs3qkW8pZnRxCDgmKx9EMOCoL2cwkk370SVcCd/6tdMRvs2tjT74DKdiieagFlr7th7jWuWPFr8hZvzdq5TU7wlp8HxTCZfoRyB6E2JBq5qB4IzGyV5/GY40XxCY/UYCC1utfGtjlJr0ra+jF7nM2Zr2m62JOf9gPOPbsqxix/4Sp1aesedFj+oVXvXlsEVlzZSljjVYwQppprpuzvYYCDLGY8iO1lMErOlxGlABXifRIBUUxYN8D3SU6qRVoVmM1t8QtnGkM9cxAS9+QYzmVDy1zzNccvdC5z4HYYmKnCXsyWQLC4RNj8h7Eoweq0/iT1DNl8O/6+SVL6sRmm+4HGyiMGOvBWNzQa+UmfosX62f70G7Ve6CM9CzdbBW5IUgZTp8oUVhd6zQBEWSadk0Aoy6pC6CMn96MDK0t9Y15QsPNoXpMR72DdeZBaZar0jkI44eV5HG/VNli7q9K4ffCO0XQqtR7WMbckhtV3KpJqqD0x4eVJACArgdfhtUt5uJj5gGq8PBwqwH3BMECgA7nwQw+OtnsT
 Jw9brio3
 9YRdQDCKKRR3bilIqzHVs4vNC+1GJXqYj29LbTAc7AAcXpRALtpSFTQseK0livFn+CWkLh7RFggyxnHSrGd/j1Gp+Bt0bA4kHjovg10EGab5QXcWfkMXLLxY3oKPQ8tRROC1MSyDlwicXctWZzSeSv7m6XObHoaRiZGn9A4EqtoOMHCaD+TnRTMIES2d6KsjLdaPQ5Kch+D0CDhOASRklMF/lBleufhdHiSSwZI39INTe2MScFUwJkeOr3PZr1LLRN8VSzPV4nl8Nf0Sr3qG0pjehqnsmQf0oErbtlAmDWqXLkzTwpB1uR24C+HpwOn3LbseqTE56JTEZMB4tgdsAY4KNKEn/8cAP8vH/DIaH0PBXwnUNgcqLgTwlMx4GhVtyFjkXm629SasRSS2gCQebCchuQjdPKtgLuvapxCdPSGSedas=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

As pgd_t is returned  from a function, like pgdp_get(). pgd_t shouldn't be
an array.

There is no need to match the actual arm page tables, because with nommu
there are no page tables. It's all just in place to make the compiler
happy. Making it a scalar will make the compiler happy.

So let's just use an u32.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/page-nommu.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/page-nommu.h b/arch/arm/include/asm/page-nommu.h
index e74415c959bea..88659b38e2364 100644
--- a/arch/arm/include/asm/page-nommu.h
+++ b/arch/arm/include/asm/page-nommu.h
@@ -18,12 +18,12 @@
  */
 typedef unsigned long pte_t;
 typedef unsigned long pmd_t;
-typedef unsigned long pgd_t[2];
+typedef unsigned long pgd_t;
 typedef unsigned long pgprot_t;
 
 #define pte_val(x)      (x)
 #define pmd_val(x)      (x)
-#define pgd_val(x)	((x)[0])
+#define pgd_val(x)      (x)
 #define pgprot_val(x)   (x)
 
 #define __pte(x)        (x)

-- 
2.43.0


