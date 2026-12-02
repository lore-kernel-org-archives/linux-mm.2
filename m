Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E88ED606A69F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=suME6VCD
Received: by kanga.kvack.org (Postfix)
	id 75D176B0648; Wed,  2 Dec 2026 12:33:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E6936B064E; Wed,  2 Dec 2026 12:33:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AF3C6B064F; Wed,  2 Dec 2026 12:33:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E59616B0648
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:33:58 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4DB1C1203E4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:58 +0000 (UTC)
X-FDA: 85499740956.26.C4571FA
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf26.hostedemail.com (Postfix) with ESMTP id E0E8E140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=suME6VCD;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf26.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232836;
	b=CJXaPJ0basNp6o9ItIdANb7XFdOJiOdTM3Fnvch5VYKB1lUmlarcsnbbqrf4b+oP5zgbeb
	RPiukwlFLBfsUHCZaPhsSUfQoRJ5A2trK+QYRoAWNHBaJSmQASfXpJOHgmkPwg6hogjNAL
	tf1Y2xwACsOfYfO2FZR/zE4JdMSs8Dg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232836;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L93WQIUcXRdzpUZsQKt5iJ12qJUNHPoezPJJVvIriLY=;
	b=t6mmdLEc9LrD3B+PYQTVQ7/Ev/aDfGfAIOTBiVZTQ9SQn9OewI1kMSjS9TNRVxLcIWzbpZ
	GCvr7AzSCNi0p9cg3vZtnC6LTXOcBNJNX0qWcZTyma5Z9VW3o9yNsI7gbrHP4KvpvzLnCD
	HwZ3g5Vaz19ivgPZDrLau+H6osgFh78=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=suME6VCD;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf26.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173354euoutp017feb79012c78e2db69dd6ac84c637e23~tgD7uAfXv1896918969euoutp01n;
	Wed,  2 Dec 2026 17:33:54 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173354euoutp017feb79012c78e2db69dd6ac84c637e23~tgD7uAfXv1896918969euoutp01n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232834;
	bh=L93WQIUcXRdzpUZsQKt5iJ12qJUNHPoezPJJVvIriLY=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=suME6VCD8hZX2v6kjkSMJELfqlmWID/YfZ49XlowMxn5+i+wtaYnFdP/vY2WVFgVd
	 KZat+P2T/X3VEphYzOW9ghtvJyp17GcivxEn7VRXZjIy32BzlM6E0JfIpb5hOC0uBH
	 79ClFLpsAN5cfBTBP3LeJx0wl3l5KdjcsQnVYRzE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173352eucas1p2d976742de8a458d459de6650e3771c89~tgD6oNRY62516125161eucas1p28;
	Wed,  2 Dec 2026 17:33:52 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173350eusmtip2fc37dbb134c7f486afc2b5f8f92d55aa~tgD4t87UF1126211262eusmtip2M;
	Wed,  2 Dec 2026 17:33:50 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:48 +0100
Subject: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the library's
 constants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3861;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=yB0BUmmNEPzAECDl42O003JnV1NwLpWLkl16tYfkJkE=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJXqbhA9EDjzyKqA0k0aCYJzXmmxtkx95D75w5mY1
	cf/TPnO31HKwiDGwSArpshydmO0keQ/hqflxx//gpnDygQyhIGLUwAm0qXFyNBztuRrl8ZHjvSu
	UO4IPV+7piWqmXWryxYfUro9UdpKNYHhr/C6e56VOXNf+7gpTExXVbjYfOGj4fufV6TezDm1/MV
	XG24A
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173352eucas1p2d976742de8a458d459de6650e3771c89
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173352eucas1p2d976742de8a458d459de6650e3771c89
X-EPHeader: CA
X-CMS-RootMailID: 20261202173352eucas1p2d976742de8a458d459de6650e3771c89
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E0E8E140003
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: fju5o5gjs74sgpk5z9aka4qqu6is9p87
X-Rspam-User:
X-HE-Tag: 1796232835-760212
X-HE-Meta: U2FsdGVkX1+Z5ecA6MIUhYPZFy5wWPr6ZUgOukEhVeDT2To4WGph8VFBpyBVSh5fApd0ElN+idFLffLvKP7PaOzOMkSD9EwkPPTPSyYSypMiMqbn98l9hYE6s1teumraiJ/XaYdwjo97CGmnvxGloZm2cAOqSWyu6B1lOWIOI2NdR8E3SvaQ4TMYgySs5+yb3gfJEDj90bASl2HdmLoMcoBmJs9vosxTqmUJGT+F4PtlCq+sxUXPmxIHTagYyQXODJY/cDtpbqzB3E5IaSeiFxCVUyK6T8ZhnCDNICTq7kZhCyXM42eONGl2U5tIdRkR3GxPjavK5igQEvdXntrVOGfz1VxRWplJkJf7t63+DX5OUo+KwXdWsmw9BgBd35Op+1WfmVxUtuaGgynvqLvfegtCkKcsyTGGtTLF3yG/eu0tzIQkyi53V2OlENJXnbXnllBGN2oDiRbKGGG8P18cC7Bx0j6DA+OEX1Yx0MMLnm2S7KMUqg9L0F/ck+UgcndUXSsGArKFhHT51wPSLJLBZClTHaKx9LfUMX8UMq+kCn0VISCkvPhbB7hf/CIxDl0tlISEXUdyRrUmvaS2y9eqO6CNsHqnEhJp2pFXG9yCvKyoNngHKuUeNlLLTscH6H2JXe6E8tk8aQZM5jKhgbyq81hj4C6Xc0TenJkf3hRf+QYVeey0cZdVuLfi5VYBZd/yGoS56V99IPGA39IruQ589GzWXt7VOtz+jeAYteTmJlSzXMkwhLc4UauEu8DTUFKnpG4te15fzxTCiALW8q0YfzKYIGfVPRd8PkV5gShx9YXQD4CGRCTkr7/qs8/z2tpEL9plQbuJ8OWMXAGSW0CstqGFSeWPCa5hYAsfJ2Wt3xpYeRVdfPk9atQcPyXWyYl9BK9pdeCMlPRi7I/WxiVQvQoiwSfzaq4tkJmVzPRDzyZOTUk7NhE31jRdsj5omdiB/ebZxa//khHWXrOa0zF
 TwnVQNOe
 ez8d4U0qH5MqScUeCDLbe6YPSfVW0Mu6ol4lh+d+034mJHDbqcwTNX/UftFyrLTTVg7cvMPPprrQPl2o4FMRU46yR9CsqDqd+4FS7CdJyXNB+Lm83du8XUU19T2VOdZlK12SG+mQ/r47yGIeBtJRzKGWjndLWWm0xCOGCVW0A89oPeG3VMQMVKQe/APncFbVZ77qzzTNHK4R9gaDHMvSHJ0VNxxoBrWmXgjrMZ8pV3p2+dJlOdewZbg5lZoQEyx1r9Kn6AIuL8uFzqplMatvhWxrLJt2Kb1WRY2gLJ4/DPEyDtRJWH7CRYJwTQ0G+YhSJs10B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<linux/lz4.h> gives the size of a compression stream as
LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
lz4hc_create() allocate by them. The dictionary streams and the per-page
memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.

Use the constants throughout. The vendored library that replaces the
fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
incomplete types, as upstream does, so sizeof() stops compiling; the
library asserts the constants against upstream's layout at build time
instead.

lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
the vendored library, levels 10 and up need a workspace after the state.
The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
alone, since the workspace holds nothing between calls.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 drivers/block/zram/backend_lz4.c   |  6 ++----
 drivers/block/zram/backend_lz4hc.c | 13 +++++++------
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/block/zram/backend_lz4.c b/drivers/block/zram/backend_lz4.c
index bad648c158da5011c1fb1af450139d3ed599294b..11c8a9c3b6f66c80241b1b99c5c1056bf97b8a51 100644
--- a/drivers/block/zram/backend_lz4.c
+++ b/drivers/block/zram/backend_lz4.c
@@ -35,7 +35,7 @@ static int lz4_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	dict_stream = vzalloc(sizeof(*dict_stream));
+	dict_stream = vzalloc(LZ4_MEM_COMPRESS);
 	if (!dict_stream)
 		return -ENOMEM;
 
@@ -57,8 +57,6 @@ static void lz4_destroy(struct zcomp_ctx *ctx)
 
 static int lz4_create(struct zcomp_params *params, struct zcomp_ctx *ctx)
 {
-	BUILD_BUG_ON(sizeof(LZ4_stream_t) != LZ4_MEM_COMPRESS);
-
 	ctx->context = vmalloc(LZ4_MEM_COMPRESS);
 	if (!ctx->context)
 		return -ENOMEM;
@@ -76,7 +74,7 @@ static int lz4_compress(struct zcomp_params *params, struct zcomp_ctx *ctx,
 					ctx->context);
 	} else {
 		/* Cstrm needs to be reset */
-		memcpy(ctx->context, params->drv_data, sizeof(LZ4_stream_t));
+		memcpy(ctx->context, params->drv_data, LZ4_MEM_COMPRESS);
 		ret = LZ4_compress_fast_continue(ctx->context, req->src,
 						 req->dst, req->src_len,
 						 req->dst_len, params->level);
diff --git a/drivers/block/zram/backend_lz4hc.c b/drivers/block/zram/backend_lz4hc.c
index 5825c8ba78dac0faa42a8adfa5dabe6362d7240e..0d86bc4091c1fa167168d14f61fec253165d009c 100644
--- a/drivers/block/zram/backend_lz4hc.c
+++ b/drivers/block/zram/backend_lz4hc.c
@@ -41,7 +41,7 @@ static int lz4hc_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	dict_stream = vzalloc(sizeof(*dict_stream));
+	dict_stream = vzalloc(lz4hc_mem_compress(params->level));
 	if (!dict_stream)
 		return -ENOMEM;
 
@@ -64,9 +64,7 @@ static void lz4hc_destroy(struct zcomp_ctx *ctx)
 
 static int lz4hc_create(struct zcomp_params *params, struct zcomp_ctx *ctx)
 {
-	BUILD_BUG_ON(sizeof(LZ4_streamHC_t) != LZ4HC_MEM_COMPRESS);
-
-	ctx->context = vmalloc(LZ4HC_MEM_COMPRESS);
+	ctx->context = vmalloc(lz4hc_mem_compress(params->level));
 	if (!ctx->context)
 		return -ENOMEM;
 	return 0;
@@ -82,8 +80,11 @@ static int lz4hc_compress(struct zcomp_params *params, struct zcomp_ctx *ctx,
 				      req->dst_len, params->level,
 				      ctx->context);
 	} else {
-		/* Cstrm needs to be reset */
-		memcpy(ctx->context, params->drv_data, sizeof(LZ4_streamHC_t));
+		/*
+		 * Cstrm needs to be reset.  Copy the state only: a
+		 * workspace after it holds nothing between calls.
+		 */
+		memcpy(ctx->context, params->drv_data, LZ4HC_MEM_COMPRESS);
 		ret = LZ4_compress_HC_continue(ctx->context, req->src, req->dst,
 					       req->src_len, req->dst_len);
 	}

-- 
2.34.1


