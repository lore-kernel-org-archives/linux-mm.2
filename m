Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 317DD606A6AC
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=awlpPaui
Received: by kanga.kvack.org (Postfix)
	id 2551C6B05DA; Wed,  2 Dec 2026 12:34:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DE866B0624; Wed,  2 Dec 2026 12:34:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0099E6B0625; Wed,  2 Dec 2026 12:34:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 687FD6B05DA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:34:00 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F22141C3B30
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:59 +0000 (UTC)
X-FDA: 85499740998.27.FB7001D
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf07.hostedemail.com (Postfix) with ESMTP id A503340006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:57 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=awlpPaui;
	spf=pass (imf07.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232837;
	b=MPpxsx1m6RaCAyTIGcSlX5xSGu3tFWi2d9YsiFSsB3fdwD4DQLe+8il/uSZ0H+VLl0QfGq
	lccqk+mNsePF06ozdnn62xnHBd9aWwlFE/Y8KVNbbwg9kuTgUZOOrsEkc+EjhHDJZmOKuW
	6/2oA2rLzP1Q3sjVK3QO32T7v4xgm+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	b=Iy+Wan8nRRZqH6K9A73b1N1DvkuwVb5RouYrX0AQpkCw3+TJ2Ht5xckjlUG66cxVTZT2sE
	DjLe/zDpE+1qo5ABnktRyJFFs0Z+GzhxI+FukWyHgbx+BjUJY8FagC89rfI6RsMLf/RWmA
	FfJpoLwspbpr3gYpIbUWoVinTa37zFk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=awlpPaui;
	spf=pass (imf07.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173355euoutp01473e4bc9ea46bb5786a53646bec608d4~tgD9WK9jL1910419104euoutp01i;
	Wed,  2 Dec 2026 17:33:55 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173355euoutp01473e4bc9ea46bb5786a53646bec608d4~tgD9WK9jL1910419104euoutp01i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232835;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=awlpPauiKd6Upg3B1G2TlqC8pn0KnSSmCzHCIeUqhAbm5mlFyaFkzRqgmWxJyqOxG
	 DTAbSCwo7oauGvFok+2F30JvOAvEAh9f8/HukkVJxdAQez8uAsWtBreqqWlRUTejDZ
	 QkWPt1yVi3tWF6dq2yVdmeBOkA7BVq9NkDphgO1Q=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315~tgD8lBz8H2481824818eucas1p2F;
	Wed,  2 Dec 2026 17:33:55 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173353eusmtip266dbdecad6dea5b1a982ab008317e102~tgD6r8YpV1324313243eusmtip21;
	Wed,  2 Dec 2026 17:33:53 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:49 +0100
Subject: [PATCH v3 05/18] f2fs: size the lz4hc context by the compression
 level
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-5-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=IFuAmEp6Ta/LEQ7fbeqUqTmrVP+ZbJbsbQXAX1fJbSY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJXKJ+TM/xXOU970/H2iS/S7JEe9rnMTnUxv/dx3/
	8HW9bWtHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAiyh2MDG3vXm5awX764ZIs
	i7br1yawXjNT2vvnIA+vs8w6Sf1jcSsZ/jt7zJY45scWqS8k1FZQE97Q/iMyd/8VS16BXXxGxze
	+5QQA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315
X-EPHeader: CA
X-CMS-RootMailID: 20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173355eucas1p2bef1631e0d36c6b85386b74974d3b315@eucas1p2.samsung.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: hprxdz7ondfhy4kmfbcocqekhjwd5fwz
X-Rspamd-Queue-Id: A503340006
X-HE-Tag: 1796232837-4766
X-HE-Meta: U2FsdGVkX18rJ4hacY7XlfbXQR/bJ2sFqYSniOjK/5G3jlVhyqNlIJVfEKpTkg9291tzlcC7Eso4TVjrr6cptAkBl5DZ2AJSKvYCuOxha0cpk4IQ1oBV1EblBIUQzkA01OmqyTHN7OD6OLTWWaayx84nyDspG72Vdf+wcLNpYe/FluE3deYsQJ60IuG5Bvz3ZmYOwydImMmVs2/K4y0fExCKJ9dXQAhV24H2leRSrmMw5txsX7/485zLPuDetjtf/Xxfi2YqDIDfKI8e0b3LAcGJRPrvV3Xgo5PW54AogGhN9L7wsxGcIuQBnZPKOkZKzI9NVvDQnARMC3ZHCGyo/6vgK+nzB2Lxd8M95RH7C9b8tsxaKqYkOtkN/U9xk1F/dH/948QaT2kBqqB5B07xUvjxtDFX3TyVNktpupWRrmURzTilU1MV3H302EmfkwurtJeN0IHrCbYNl+KK5CJM18UGrSLupdjUZvpmH20+RnmHAHbKnY7JHctOKXohuUOXh6UfqPiRF0zY0f4TB9+PjWh9mNyVPXZi7exJm30ocDEzQsEtAWYqwZrEfl5XLY2jhgnqNot33MOTC9+Pfnh4BGmSFvnTS6lZoqxL95d/9BUDc/smsiusj0L2+J54cQhZzn00eQ1ERjYn3foj9BC9q7YQ5C1If3Cju8cO9d2fHpr8TAeWY/CS8Ftjo4XmdtzsItK6Kr87s42ZWz0r31ixr0SNPq/G7As+yHEsPlStSux/Tb2jnJw9ia4ZWbeXyx3ad26PDyz0z7qDFVHKs/xR4WmNqy7gxkc96uCRRKyqtBl2DezmhJR/8OJgr8jpL0hLjyrmsSaAhL7SlaI62rTGFnkm413PgIFP1VcIllppGmXdGao4DCs0Y1BkfoGq/Xsl+dmkqQVErTXynNeFw51Ewu0gasG77wbFnR6MaBqRBVvCDozkxiWS6Sha4pphCATJ2eO/MMvBgmc/aohdPTS
 RCFIbSdi
 TSawxLBD+t+r0lL7AGOmqIU4iIYimokVsKzEcAupXncCsKCJ6+vULbn3BjuFhcLJbPEA88EI9kFVgpeHJflm5Tm9lc9XGZif69pGIBM6AWlWwRPE+opmsbpLrlbc8TBWETgiFcVyDMK8vmrAt/f9Qc4NEOGq/9RChMcP2HUVUqu1gSUF5ub9/bn+07lC8SrOYx57Yl5aoOVExwviZHX2QVoRBqwwemPgKDHmRNFNHiwVScDRk1fS9JbuOqN+0KvIiJUfP0OyfTJjmQlP350vPusc64CUt76vfaaQVHmLUEKHEXrxG4+l5vlquB9Q2jTwy3pPF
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


