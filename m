Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB309606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qjNa30dy
Received: by kanga.kvack.org (Postfix)
	id A3E526B096B; Thu, 10 Dec 2026 16:04:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A15816B096D; Thu, 10 Dec 2026 16:04:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 904626B096E; Thu, 10 Dec 2026 16:04:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A7006B096B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:04:43 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B56ABA8431
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:42 +0000 (UTC)
X-FDA: 85529302404.07.D94D95A
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf12.hostedemail.com (Postfix) with ESMTP id 223334000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:39 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=qjNa30dy;
	spf=pass (imf12.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936680;
	b=25cisyYFsheSzSEExt9ZD5nPS3/6c+vNS6P/j8p4BcKhLtBvJkWfvcKtoqaJkK4BITY2QR
	My4nQRtIOTOeZ1C1OrUjqJfs+DOXWI4kmHZdNA+0BcMo9ZtM+CBDqFVfuzJ85MfnuSMYaX
	v2WfjXH/z6r6JAk5tZ1fe6mqDB29y6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
	b=fas9wj0dhr7Ye3xiUP+SpbWT5zo2iHDDredtwsOBwFFipLA6q4rXWrURgKSuST6BhpM+yW
	/g2x24sBTwrpYcPqBVPAZ65+QtkzECc0XFpWf2FWroQYLvwzTbFGDbFAaO3STpMvX3/uc+
	IMQfV7pRQB3n8yr0M7nagXOww+f47U4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=qjNa30dy;
	spf=pass (imf12.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210437euoutp018496978e9f3dcd2d869494004489a527~wAGNGTZar0418804188euoutp01K;
	Thu, 10 Dec 2026 21:04:37 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210437euoutp018496978e9f3dcd2d869494004489a527~wAGNGTZar0418804188euoutp01K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936677;
	bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=qjNa30dy8OQUnt9Y2nB/cJt9FQshUhoqifE8n+XLS26oo9cav3+/eMgYjphOvcaMi
	 ohqNUIDvljHdyFdv62JsdJYmc1NnXdY4rGxuJeNdOmJLlu2EjczuNvNaSrX3IpZumi
	 gwJkYqM/ADYV4QCSIkkwA04e8nbSZxiwE4NWbuEc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943~wAGMBUU2O3131531315eucas1p1v;
	Thu, 10 Dec 2026 21:04:36 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210434eusmtip2f2d91440a3a8591cc8da63b6ac670bcb~wAGKIa-Wf2245122451eusmtip2i;
	Thu, 10 Dec 2026 21:04:34 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:25 +0100
Subject: [PATCH v4 01/18] lib/decompress_unlz4: use LZ4_decompress_safe()
 before boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-1-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=S2UWHcSgaAX71pb2+4hjD0+sLmUM/o2lpjf0h09YJPM=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9+XCt2+ZgNzudwWM/lPj97e/x4xdy+f14z1RaUr+
	yUnVryt7ihlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQAT8Q5mZHgsfvV5W/SO7cs/
	dAvds/jlfoLD5Mh34d0t3Db35rjVuxkwMiy9I2Gorsz4VCfz1NIth3gyOvc95pt2y2nN2SCHhR+
	7pfkA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943
X-EPHeader: CA
X-CMS-RootMailID: 20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210436eucas1p1ef810af3d2b253d4d7e87220b9dd6943@eucas1p1.samsung.com>
X-Stat-Signature: 9qqh8ews8hnhxhyq577a5ufgb9d54puo
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 223334000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796936679-848142
X-HE-Meta: U2FsdGVkX1/VDdoE7Cyps/ywKig1V4tf1Fy0iy4ZHamnWgBaDxD7t9S9OHk87tBx9iNOZPTsCai4AAL1PjUlzk35eX61bqenr4/kMyBeLWB8HQpcgsQSf7jSu2gs2AjNTy+0mnoV+xTjTQk4D2X1F6pXMQMtkg46Grt9yXxbtGq72Alwe88s26SdNu/yHpWWpu7eoiv9+P+Ob9yq5F0egNv6ceSU3IQlF4MyZeDLY/4iupYZJzjcmXDFeQ3+NDzX8O0e3nQ1LviPfxfa8pG3oVHo0hLEZopyy8fnrZwAfDchGgirYD6dLZuMVbFMvOHp+mxrSvXeH5zu+TORpRr3mEUvtuiqYsfLk/QWdB7mWUJ6OzV33ixcnQUTgRtiw0yc0Ib+iGXiPtbKAwIesg6kDMejOQPjscwkeRGoLg5xFDEn80EHw2jhF3FCbT0/h/2LXtRaGu6t6dKxEU126FqYC8XA0u2hc9QRGJqRZrQyiLkALJUM4YHq7E1eEDyDMq/ig/WYLuHFkBr39LDo3IWDmeeV8Saf5Yf9ycv/dmvqxCUh/+UnmBFI2pzC7COJvjh7+E8ZgIShjyeJ9UxDLiSneBILOocAMroqt47SFguJMGjFSCfk5UiTI1sgIfTt3cBqikV0Hjr7Ph1Wq+3t1+2cfYH4eN9uBidZi3YISWBiZV7qZMim6mUOvL6AQFR3nYUzWxTUQtcGxLHRHgnI8F6kclUYHQR5f5g9vWbtwG50Q0/f2qZ+EJQHM6H6sKMhuf6LPUxlRKvhqN05vFWgNvoIVmaFqKHmaUuPkIXgHzEu60MHqeBpzTVJYHfi1d14BNFZfkIhNB9wAhWO5kciBEdnKrz9iQJK8+7nm8ycc2AAN/PeiPEFC2SDVwGMem4sHJi2HmXICkPN1OM4K/KdycRZcsK1ZIJuvenMh+Xxp/w3syhvOOgvEjDG3yKBS0qGpZLPdBCAmjrdIK+6KNZT7ao
 9BdpuLoW
 mFvpxtWs6l4SRr9y7vMCGA60ji6pHcpIEI3OyhrWBm0lmLE2KsoWRwNeU6n5bU0dyDD25RhFYgB7VmQGswvynGgY32tvSbhkSZ3xBj2vCz6jVVAO+a5MQ6XEn/WKbv/YjtRvDwoD68fjv+eWo7znyo65YUJb0x5ozwxNo9oFP9Ik7QnSNhf1a6zPtSj21doZEsRd2Puf+s5vp1ngOBxanSj+EtVMXCbQOrlerBxHQvo9evYPeev0IdeO+C0X264EyKoSrF3v47ii2zlp638iEc+EXyeCeoP2a2UajioB2hommZqh8BuBNFOIcZarzKJzwWcUA8ASToEkk+RO4MHO94ZvF87Epi8S0SCyWAxgh8g4F/YgGRjtQ+HgJ9nrrspSjWQGdkm8EY94FK/XEoulbbx4GKRdYqsrAvAGjJinZ3IVCuccUtyrlE2pafd3Bgdr1IhYJPPq3ut7Ov6hD6YWTuj+NQ8JK5seWoa+ph8PXVPQJFCoxEUhxHwPO0Vj0Qox35rPz7DC6nemSZZCkh8PCryEmfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pre-boot decompressor is the only in-tree user of
LZ4_decompress_fast(), which upstream has deprecated since v1.9. It
never checks the input against the chunk length in the header.

Decode with LZ4_decompress_safe() instead, bounded by the chunk length
and by the output expected of the chunk. Count every chunk against the
size the image ends with: fail a chunk that decodes to any other size
or comes after that size is reached, and an image that ends before it.

x86 decompresses in place; the margin arch/x86/boot/header.S reserves,
(output >> 8) + 128K, is well above the safe decoder's overshoot.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/decompress_unlz4.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/decompress_unlz4.c b/lib/decompress_unlz4.c
index 86e9aaec04f6d3b7c49e5ad113a172779884149a..fa8d0615dd290b1a93ceb1f4325f38400e5c9adc 100644
--- a/lib/decompress_unlz4.c
+++ b/lib/decompress_unlz4.c
@@ -155,14 +155,16 @@ STATIC inline int INIT unlz4(u8 *input, long in_len,
 			}
 		}
 #ifdef PREBOOT
-		if (out_len >= uncomp_chunksize) {
+		if (out_len >= uncomp_chunksize)
 			dest_len = uncomp_chunksize;
-			out_len -= dest_len;
-		} else
+		else
 			dest_len = out_len;
+		out_len -= dest_len;
 
-		ret = LZ4_decompress_fast(inp, outp, dest_len);
-		chunksize = ret;
+		ret = LZ4_decompress_safe(inp, outp, chunksize, dest_len);
+		/* A chunk once the image's stated size is reached is corrupt. */
+		if (!dest_len || ret != (int)dest_len)
+			ret = -1;
 #else
 		dest_len = uncomp_chunksize;
 
@@ -197,6 +199,12 @@ STATIC inline int INIT unlz4(u8 *input, long in_len,
 
 exit_3:
 	ret = 0;
+#ifdef PREBOOT
+	if (out_len) {
+		error("data shorter than its stated size");
+		ret = -1;
+	}
+#endif
 exit_2:
 	if (!input)
 		large_free(inp_start);

-- 
2.34.1


