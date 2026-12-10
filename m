Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B054606B6AA
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=knb2Cdr2
Received: by kanga.kvack.org (Postfix)
	id 834A46B0976; Thu, 10 Dec 2026 16:04:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CC406B0979; Thu, 10 Dec 2026 16:04:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6457F6B097A; Thu, 10 Dec 2026 16:04:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC4C16B0976
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:04:54 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D628140824
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:49 +0000 (UTC)
X-FDA: 85529302698.23.82526B2
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf05.hostedemail.com (Postfix) with ESMTP id EB176100009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=knb2Cdr2;
	spf=pass (imf05.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936687;
	b=YJVw00Op4UEd9CRx4xKsVjRiCtalHG03k6IQn+jxOwNzEOOKDOYVs2747rXiE1FRAX9lYr
	Id1pj5sgQ2J/IHdGdrPKGOD3UkbmzhI2zgn+EnxJGCvFl+DuxHyQrX4vpoPg+P2AEKOF7Z
	cq6gDs5Wc3JS/dsNJGe+tGO1RuAc0Ic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	b=wyt/aeo0DozNUHVkGmbGNdT7MnVy1g78QbMKllIFVSbXFlB63mzmYPimMUXOAYyFsx5lvL
	39GJe0+4IehdxUDBwnLvkjslNagU1GbgRJqiNR6VE5Hm0RRTcDxXHtAB0DPNMtYMda9QBx
	sRsdC11eBKYtgEdTsutVc5SC00xvJk4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=knb2Cdr2;
	spf=pass (imf05.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210445euoutp01ac42484f807855175221e31d69276396~wAGUttG162393123931euoutp018;
	Thu, 10 Dec 2026 21:04:45 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210445euoutp01ac42484f807855175221e31d69276396~wAGUttG162393123931euoutp018
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936685;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=knb2Cdr2UFvvVRZlXpl2bTRTGkA7lxz9lrTMFYorwxYJ/dhS8jxWThGVMDYzKe/D4
	 IJsTcLh+iQbC2aRKvrI6sLIWB/ubOu0HbIsudI+3gUeCuXJw03WHSXMALM2waV4YUg
	 M6h8ya7gLuRf3wVcvKdEJNCMt0+nAPSWowo4ZMYE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745~wAGT2RWvy1769317693eucas1p2P;
	Thu, 10 Dec 2026 21:04:44 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210442eusmtip274842d4aef3a6b1e823f4a5a738c47a9~wAGR88DfR0680006800eusmtip2E;
	Thu, 10 Dec 2026 21:04:42 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:29 +0100
Subject: [PATCH v4 05/18] f2fs: size the lz4hc context by the compression
 level
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-5-3e06db958eee@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,  Nathan Chancellor
	<nathan@kernel.org>,  Nick Desaulniers <ndesaulniers@google.com>,  Bill
	Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,  Richard
	Henderson <richard.henderson@linaro.org>,  Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,  Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,  "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>,  Helge Deller <deller@gmx.de>,
	Heiko Carstens <hca@linux.ibm.com>,  Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>,  Christian Borntraeger
	<borntraeger@linux.ibm.com>,  Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>,  Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>,  Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,  Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org,  Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>,  Gao Xiang
	<xiang@kernel.org>, Juhyung Park <qkrwngud825@gmail.com>,  Chao Yu
	<chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>,  Eric Biggers
	<ebiggers@kernel.org>,  Herbert Xu <herbert@gondor.apana.org.au>,  David
	Laight <david.laight.linux@gmail.com>,  Sungguk <sungguk.na@samsung.com>,
	Jaehoon Chung <jh80.chung@samsung.com>,  Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=IFuAmEp6Ta/LEQ7fbeqUqTmrVP+ZbJbsbQXAX1fJbSY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9+/63Vl0Y69+qv3GPXrGO/YNGvOpbI03Ylza010A
	9Ya8J1V6yhlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATyV/LyHDhh+PCVXf8hSpT
	fjm8XjLjYZyQ6Xq7vz/PF29nELsqtLiekWH2HmOd4k9sL4MvxZY/eCgjlfV6zjeLTZL/7KdMnrQ
	ybiYfAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
X-EPHeader: CA
X-CMS-RootMailID: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745@eucas1p2.samsung.com>
X-Stat-Signature: zjijdy9cthzsr44hitjno81a95mq3kmx
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: EB176100009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796936686-783952
X-HE-Meta: U2FsdGVkX19c8ymObFmQJU5ullMrxpu1dZ7l9OXAec8rF35KirjRUPQyiV40hDGBCTN5qpjfDkuPNSQ428XZM7yPi4Wrd39ILqfJHXzjO7/2xwhYwX1mx+LzXgGGBGa/CTUwXPqdnBUbQKTb9gSOP/Semag+FS1xLdseUUcAnF4vdLFOO2W1KbZS/MFNXKEZdg7DAgGpxHnvopcy6xuyiSTvQSaj1/gPWWuYAK4m7wKY+HpgFpfJ6FYGRThCVSih4DLWQOvtPsCgMzqZzIWbqa/K95PIlY0kD3XJCmlP6tHlqBqYuEyY3njs+kCJiqb7+M1VR8/PTN6L2hFJ8F2Y/oArWIgsnBTj76EIKxzXJ8rQyGYzYijBf3+YWznHB5mxvZ6l46qkaRq/Y7co6/UFK1lGbBKxr2cLrzrZjsXZrSl05/W7KjgkvnOsnexTfHRhB3lDL6fk9chCS3HJ71y51wO2Wb5H0LKS5mDSBcPCWbGo+wprdJY3uqe+dlqkCag16kE+aADeibx/gQRxuK/Iv23Va8UQyUqQSRXRLuyLqXG7n8MczLSoP1Qhzuch9wLLoDZeLRigUN931wPDXGoY1fjbjjzMD8qaVaZKqvFWATPCYa0SfQozbbh9WBB7RYonJViwXx2pMM27cl8alXeJkH/Pw7jT3oeEn/scG13e09E8D/FZgr8zrrbt/URj4NuOWKcGf862icMcHIMn8ckkDs7vR/LGOE+HejLM1O/4SO5AQN6GluRtZ42z6Kd1IoaaYR/zt+xMk0tEZxtiBdnu7eWOP1kyLc1S5COvlHwdmp8+IpArS0w56ggCnrCQoT2G5kzvy4lhPpSjplbfA2xOlPrRdeTVDIIlS7WApGo0KMdWwULUdFV3bC23gwhP6RR6jX8pVWOUTEhRBWqKDVdNaVnbepEkRfyKPP3ZeOVt/9LVaTPQWHLZAIrXy5xnaSb/MoVGNqs6RDLzf4rgsw0
 fBktAjft
 h6I7Y2XD4HVF3VHnUICQt6mhLydShHAertHnXDEUvpeZc03i8EjQPO6t6NCfdOi3CTEnkKFirNYuwlCRiM5hdwETqauOUK2YVkwulOWVd1bLVH/6SJDtOMnKwrgXGBKatOT81BMGxemQ2CpW/65zqR/qm+8HOz6LEBxHpJN+x+S2UnzR/MB9tttwcgW9du1czqAvd8iop4rqotcAOl/FPiP3iemeRUjI7n/yIYb205zo/vaMUmr7j3I2lrft3OfiO7pCWUT2vXQW13EfVng5yyA6mjzzjZms4yY6LbGQpbXT36LTDECHEmNql845qd934Q1rn3LbX/hWhRn4dhVUAwLUdSUzl1hiwVCMg+GwcwEJO0M4urzLzFabSljhz2YxENIDMw1ayqt6izijHTkz1WRjK3E2jh9Z/HHzcntHgVcefJ/2G8HKEx4PrCPrrZriLN9AcL27sgVzT/XYQGmOLOQDenopB+WJJPTEA8Yh77pXZtz0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4_init_compress_ctx() allocates LZ4HC_MEM_COMPRESS bytes for any
non-zero lz4hc level. With the vendored LZ4 library that follows in this
series, levels 10 and up need a ~64K workspace after the state, so
allocate lz4hc_mem_compress(level) instead. It is LZ4HC_MEM_COMPRESS at
every level until then.

The context is sized by the level as it is already sized by lz4 vs
lz4hc: F2FS_IOC_SET_COMPRESS_OPTION, the only thing that changes an
inode's level, refuses an inode with dirty pages or blocks.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 fs/f2fs/compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index d0e989254ffe4b86bc20194d9e0f8137a3efb4b8..39c1bfb3619a0732306b6b30e3063121e8162b21 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -252,7 +252,7 @@ static int lz4_init_compress_ctx(struct compress_ctx *cc)
 
 #ifdef CONFIG_F2FS_FS_LZ4HC
 	if (F2FS_I(cc->inode)->i_compress_level)
-		size = LZ4HC_MEM_COMPRESS;
+		size = lz4hc_mem_compress(F2FS_I(cc->inode)->i_compress_level);
 #endif
 
 	cc->private = f2fs_vmalloc(F2FS_I_SB(cc->inode), size);

-- 
2.34.1


