Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E7F6606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=VJz+pWje
Received: by kanga.kvack.org (Postfix)
	id 27C3A6B05F8; Wed,  2 Dec 2026 12:34:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 206666B0662; Wed,  2 Dec 2026 12:34:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07EBC6B0663; Wed,  2 Dec 2026 12:34:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C86E86B0662
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:34:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 491371202E1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:16 +0000 (UTC)
X-FDA: 85499741712.19.680C692
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2AB372000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=VJz+pWje;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf13.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232854;
	b=3CMVw1T1iT6bVXzYxX7lWHF4LSMrYj12U9a5RbeE1gNLEt7qdySpkMvdIjYXTpIlon1RKK
	HMpkcOf14ddJIEOcUXZ3m6cD3PIRfB3sR9QQbMoZ8fLR+4XR+9zb/TpqfU0WAvk/0rTp8n
	CAK/aGFSD0PGjHNIaU8ed0kGgr/DmOM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gb8waN6KZIZtSUHbAJWJQX6i34DWM6BtDTuoxTEb68A=;
	b=s4QYz9aTcChCFj2ssv0fGJIi9irOOBKJMHmi3o6fY872PJYnvgF5Yu6EPuIVGZ+3/O530o
	dce5h7uf1Z86cEKgkF85jYXcDC153tvD6YjOOHdzquMVc7LgsWv1HCM7NYvHj4M1YGqWAy
	aPqep7WMziP23Nya5biRfNNA7jdfpXo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=VJz+pWje;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf13.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173412euoutp017d341d6aec528f495490a7cae5832309~tgENGLjoh1896318963euoutp01x;
	Wed,  2 Dec 2026 17:34:12 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173412euoutp017d341d6aec528f495490a7cae5832309~tgENGLjoh1896318963euoutp01x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232852;
	bh=gb8waN6KZIZtSUHbAJWJQX6i34DWM6BtDTuoxTEb68A=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=VJz+pWjeFavtFkQ0K/DfA6yvEgmy75Ue4yqnkhOr/PZbp5/hHGWhO+KuDUkrr4n/9
	 rpTkhe3l5XiMymhPgkM7YDzfvJjovS6M0JmLyZLnBvCJM6LEgf+fQU9Lse6658Sg9o
	 wB0/n3mCOORiHbTVP51sij+hqbnNHVHWq19PulfE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202173411eucas1p14d1249acc61409955248334d8cb8e96a~tgEMQILqR2219122191eucas1p1F;
	Wed,  2 Dec 2026 17:34:11 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173409eusmtip2dcee51d396e6a852d66f54c7c43ac40d~tgEKW2nYa1616116161eusmtip2M;
	Wed,  2 Dec 2026 17:34:09 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:57 +0100
Subject: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2966;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=s8bwB/x38oo6SA94u34c/w9TI6K5lqp+bBT+bfCf7qw=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU1Ox9/O/3HoocNC5/a1yYfimq26Yt4nFzqPTf2w
	Wvjo9t7O0pZGMQ4GGTFFFnObow2kvzH8LT8+ONfMHNYmUCGMHBxCsBEbp1m+M26ZYrvx/DQgB8T
	7PeFfy1zPf1RzbN+8SalzFCTW46y3Q4M/6ym9B1zaRWQbbVcunjnx5+tEYtjPdVSV+0WvFTPaHR
	rPj8A
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
X-Rspam-User:
X-Stat-Signature: zy8tca6bix3dha8e8ih574t4x8sxoqa8
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 2AB372000D
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796232854-548906
X-HE-Meta: U2FsdGVkX1+oYkXsVEl7bUDJWeTx0tfr1Q0mZNccF0ECFQioZuSr4wr53Lb2thwJfd2ON47GjzWgoMIw4PKd7Fs8B2xeM5EGZU92YaiaHk/krZeBcbehOb4+87xm2/aVnJB5t1rj+OsmbL9x4OOE7Ed6lokceN+/XwgaziJkXKYQ9ZqQ8XvKygSiuOIPQ+LF1duebBZeCBoeH8fZrLBlqy5JHGESlsQ3dY8B+VCtXPVbvqA8FoXEH/MaAdgzza7OpWObl4JwFof+pj7bELlW/gIUAxkgwFmo9nH+ljF5vxpoT6uPcaTFsCBgE3gDi9Eh690lngGmfyP67zxw7uT56T0eR08thW7E8XSbJlYCE9VL9T64WnB/kZ9u8BdsiBKnvA7hSPUnwnBOUlgVxbO1O6n+kINcvpwbc0ilsoXs1B1IveoWQbeH5N3drcUor7DRFcaMRncNXMHJJVqXPzL3QRnseoUG3R8rWAUxPvbIS2uyBbWUJXxVTJxVz3aPkIdPWW6tTOP5bUXuEIVUmEPjxUNoEEVzT756aMRz2Dv5TmfSOB2ekyv3Iv7aZcqxSJmg9slXWYLQx7ZraiCcKYUZIG+lVDkFCyRpu9B2n8sovmpNwBP+18dRumbSp9s6WQl/cfjutE67s+2sYQth/4zZ5hTTtxee4xwmQL2bxOy5T1ohtZAOem44wdQBk+4RFiIc4KkmwTOoJOaaAkP8jnKUzY6UhJ6Enedg0UMHfnCg1XmeEA7QGsakkoRB+eXsodHnyhrRyfz4ABGIYLIC2oeVUSWpDz6kgO/dDQSXVrv5lNlfSbipJeqWxByZogNOowqHbueSztUuOHIl4o6jhd6+1lLSFV2R06BVJHtLM5yAZbrfr+xoUCx4ZCw8z7+BMOMn6Gq8Etwi7DV2mk7Zm0PKMrciymhpLwnCflmMuKdU1J852D53MfJ+qw1pifYau/W6pk2bvp7oZb0/OCpiZhZ
 0WFrgbs9
 N0SDzq1EPjcTkpC0SOSlEoWGnLEt6GONkBhTOASai5hd3H8fS10tLJeYzU1zhIQ1QQEcJMGmd27WHttu/im1xayc+EG06fZ7Z2ukU9Hey7+ZBxxA/kgv+tbZChx3S23A0ova4uSikTlLapTEIhOXqRBZM6cMGbxkZtWvyZnjGW1QDjKdHuTuF+PRkMEr4koMSMT13kF6hiyHNDq8sBOOzAV54PqQzD1y39X9wzR1/29pxiAJ8yjvXqMvIFhrwX6l3y5zSMaTNmZZs9SvVPWQUn8wmzhOu6phObXh/xj5VjPzMG/vyLHhnFG3pKQdOYe13Ha7a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the vendored LZ4, lz4hc levels 10 and up select upstream's optimal
parser, as they do in userspace. It suits data compressed once and read
many times; on zram's page-sized input it costs far more than it gains.
Writing 4K pages under KVM, against the fork's same levels:

                  binary             kernel source
  level 10   -74% speed, +0.06%   -51% speed, -0.21% size
  level 12   -78% speed, -0.07%   -51% speed, -0.26% size

The fork's levels 10-16 only searched deeper than level 9, and on 4K
pages compressed within 0.05% of it. Compress them as level 9 again,
and log it, so that existing settings do not drop to a quarter or half
of their speed. This applies to recompression algorithms too: their
pages are the same 4K. f2fs, which compresses clusters of 16K and more,
keeps upstream's levels. Document it in zram.rst.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 Documentation/admin-guide/blockdev/zram.rst |  4 ++++
 drivers/block/zram/backend_lz4hc.c          | 10 ++++++++++
 2 files changed, 14 insertions(+)

diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b1274d0bd429caedd307fd4a24f034b7..43f13ce803881bfd3f7bd997afe4d5e5d2877206 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -151,6 +151,10 @@ better the compression ratio, it even can take negatives values for some
 algorithms), for other algorithms `level` is acceleration level (the higher
 the value the lower the compression ratio).
 
+lz4hc compresses levels above 9 as level 9, and logs it: its higher levels
+select LZ4's optimal parser, which on page-sized input is several times
+slower for well under 1% smaller output.
+
 Parameters are handed over to the compression algorithm when the device is
 initialised, hence invalid parameters (or parameters that the selected
 algorithm does not support) are reported by the `disksize` write, and not
diff --git a/drivers/block/zram/backend_lz4hc.c b/drivers/block/zram/backend_lz4hc.c
index 0d86bc4091c1fa167168d14f61fec253165d009c..6809fbe9b654cd51b7f8da031be1cb070ead47fc 100644
--- a/drivers/block/zram/backend_lz4hc.c
+++ b/drivers/block/zram/backend_lz4hc.c
@@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
 		 */
 		pr_err("invalid compression level %d\n", params->level);
 		return -EINVAL;
+	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
+		/*
+		 * These levels select LZ4's optimal parser, which on a page
+		 * compresses 2-5 times slower than level 9 for well under
+		 * 1% smaller output.  It suits data compressed once and
+		 * read many times, not swap.
+		 */
+		pr_info("level %d compresses as level %d\n", params->level,
+			LZ4HC_OPT_MIN_CLEVEL - 1);
+		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
 	}
 
 	if (!params->dict || !params->dict_sz)

-- 
2.34.1


