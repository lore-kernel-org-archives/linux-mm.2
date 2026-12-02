Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47EB3606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OZV0CdCF
Received: by kanga.kvack.org (Postfix)
	id B2E496B05E4; Wed,  2 Dec 2026 12:33:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A69916B0618; Wed,  2 Dec 2026 12:33:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 930BA6B061C; Wed,  2 Dec 2026 12:33:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6AB226B05E4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:33:53 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EA789403FE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:52 +0000 (UTC)
X-FDA: 85499740704.14.6137BB7
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1FE2EA000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:49 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=OZV0CdCF;
	spf=pass (imf25.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232830;
	b=cvds7Scm8WTMBVh+s8z8j0vPSsqB2o3FWhLJm7lVYyUjvzp5iOY8QoMQXOAgK1C6DJ0R71
	PNgH1+sbH12C5eTODW/S/nkofi30uB37mHmFEVmKfAIjKLGXQL6gmcexuYo17HLMo06ik5
	zrJGphHd9wXEH1tepJuqt7NeAt29eqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232830;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
	b=zqvcSGObe9WGdyQK8Wy33hjL/b/sbS4RbnJjchkXWaXfGhMlrPPViXtOHQsmJQ+Lr53I/r
	p7LtTCBUPPKGsYly+Tqi7zK7dgsCCQUsZZYq0FA/jhY28d0qPIapObG6ZuebcAaCvDQTGz
	e9s3vX7YTONwVDQLujPgYJXODxIac08=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=OZV0CdCF;
	spf=pass (imf25.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173347euoutp02afbeb7662d78a078ad8e9d13bef84ae5~tgD1T9_5-0309303093euoutp02V;
	Wed,  2 Dec 2026 17:33:47 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202173347euoutp02afbeb7662d78a078ad8e9d13bef84ae5~tgD1T9_5-0309303093euoutp02V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232827;
	bh=zU7su/Gira4nXVpGLg7gv0LtQlNy4dNikMLeaZMKvHI=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=OZV0CdCF6q4W5aA5bFExKJJgWmxO2i5BLAEHKmaMhMuTnQ81hlMW/+NQ1h3IOsg0k
	 tuxQ9IPtSlOE6Ul/y2bmdyNfddeWOa/6blIYyy6Ku+ERQWS+Iq/cJOcQdDMkvzMToX
	 JUUoaJ3JlLiZPNW6JUimTm77hLgBQlag5YRekmuU=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b~tgD0wogRL2221322213eucas1p1F;
	Wed,  2 Dec 2026 17:33:46 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173344eusmtip2fcb8496f17d41873bbaa59c01e338f9c~tgDy64RUH1047710477eusmtip2H;
	Wed,  2 Dec 2026 17:33:44 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:45 +0100
Subject: [PATCH v3 01/18] lib/decompress_unlz4: use LZ4_decompress_safe()
 before boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-1-a53bffa82fbb@samsung.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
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
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>,  Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>,  Herbert Xu
	<herbert@gondor.apana.org.au>,  David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=S2UWHcSgaAX71pb2+4hjD0+sLmUM/o2lpjf0h09YJPM=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJXa2T38WFMV7BB44Ne7Nb5Ntn+mlLz8flai1HlS0
	q/1S8QFO0pZGMQ4GGTFFFnObow2kvzH8LT8+ONfMHNYmUCGMHBxCsBFvjP84dT5s5JzWQufyaX2
	WScu/l55fg5HpkEPw7YWd88l8bar9zH8lZzfseEaI/e3TL+eNe/5r4e8y555uX7L3dscL/fe5PM
	+zQAA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b
X-EPHeader: CA
X-CMS-RootMailID: 20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173346eucas1p1c791d7b765981150b7318ab49ba39d0b@eucas1p1.samsung.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rasmiodojsguq5ycm8zmdwm67b7tm1cm
X-Rspamd-Queue-Id: 1FE2EA000E
X-HE-Tag: 1796232829-518631
X-HE-Meta: U2FsdGVkX18uxFvnhfrM5PFzLMr0uEEe2f5Da83QjUHQZ25KHKhgDeM4yb/D0Cr11hrhLNuBwaZVcDIS87fZfd8m7N4sDIn0IG5CFYXDxF7MO4jNKjM3H57/GCsLl2BgPR5TBkbVz2lX8Run4iMiivzcvWm/epFR+On15zI55i782yx7oaPJmhB/5WEYGWXic7PZEh1JR8GW4SglTpGPWSl3uVtpenLG7ORTnm/TNUCimnMI57/dnmWZiq5N1aooQkTRnu/cTnhznSGB85/xMNdE+RiHAuQS+0LX4XmFqFc/NOQCGpgSI+k3cKanoSOdvngKMgh8nW4jDIGk0HnbYHVypdJ+/rmfSehi6LILp31wWOf8Zh+sANr6yW7TLa0dymXx3GWD1inX8TaoLHyDTgpO7+tF27z+JZciouwGsn/ElI44g3MZ5OiTZN9g+fOzusaJr2wpIYXf+dCU6nEgUYX134K5eLAndhtI4nw5jU2ipup+fpez8A2QfEdrNYWJtTvD4pDZcpl0jEhPSPmqZhCkMWeU2O3/DwcjCNW5966BB5RytZlV1PHCvV9/yaIWc05oeHWSC24sTdYCI5JY4Sk3wJRVEtyW/qV952tjMFrapIYb+5wW6hyzzBlKsKFUwj9ijnkA+oKgink7zCITnYIpQCuXPraiiO5klMA5ig4otuPxJwrC5tcIgxYkgGCaNcH0j81xt3HeAlof9/eMdGsD/WVck6tEWPH09B90sOBRxh3PrjLIzh9OoHx1QGVxZsm64AJ5TAz720klT7YIo8F0RCVQiqSv2SW9zVEvh5pL0rEUNIZIhELHw16s4jMNAzrE6oIoR3GXcQjrzLUbCcCmBGRqDIkyHyMwGnm4I4m8g3KeI7y91bdgpsUzMNUqs82qH1F1ymdjUIKM7X+nTH7uZMhR83KeJZyJjYG26qF892mJL9Sa0fAnoCGGCqRHnnxaTyo1rAtNhRXrwvS
 zKho3ZEe
 fmNsXE9Ug84w1y19I+6PXeMbHp79rVtc8hhGR+myVWrxMsaDlaClf4Udcrl+UIkVPxNRsoORxz1U9jetbnY6IgPQvoATnEzVJMQG7hYSfcOLdq6X3OMSzC5jhXHX0kifG/b35OCWeJE6ZqOnX3yQzOZsvRlsdQRCAvmR67umXg0Pw2jGYPIbt/p0hQhtfLYzJC31MlaUwGa70pqGYYiyJWX9tdmDlAf721rH/zZqLQIDWFh5tXDpEdDS/p30Yat6DrDOCBQImXn5eAdUvuvfm1hvFCiFJlrlXpeh75JVjjZWHI3hlIpe75crW8yY+WMfN6aiYRvp4LYlY47Lrg1ryyGtyuT6mTTaln9aE5VRqNhXG2uh0/mXMUXz4hA==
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


