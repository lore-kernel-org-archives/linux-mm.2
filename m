Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B738860A261A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzneB91F
Received: by kanga.kvack.org (Postfix)
	id 429AC6B05B1; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 392A46B05B3; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20BFE6B05B4; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CF3B06B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:16 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 42016160111
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
X-FDA: 85541074752.27.F3712F7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 158EA40002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RzneB91F;
	spf=pass (imf17.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216974;
	b=m7yvldECiQGFYnPyFpsCAblXlLqMbHgVCG0X/JlXm9CkJE1y3goCJej2bQVvFMfSAP4OnJ
	DQTnHJtxSF/Afku8IvLXiDzhxlHPbbKqwScGYZrAm2LGQ0dK4Y+1xdanOowTBoSnzoid1z
	O/uM8a9gzxFL6barkeiwbxJyN/QIL14=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216974;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9iS8BAywiTI8qxQ0oT48XT2XOy+t6TNTwGqRm6SX0II=;
	b=mTlMSa7aMMoqkqcVqgUSsX2u7R7Le258SVvPi+dehKl3LLkxLnldJ9Xp8pptEdrdDBsRHJ
	fNTr8DcD/RzLmkQxwwOsCgAVzYryikQXXFOS9xD+Ng5c9oztLi7DZ4knbzQ/pP+rtYStcC
	aF7NNFazcSyYINXB3A16q53veq3zBfo=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RzneB91F;
	spf=pass (imf17.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60204447AC;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216973;
	b=UXqoL0UCn6bsOhYizbj7MfyWJSWKPiDGKhtGgj6VBwQ2FdQLSCESf0eKCVjjmsnp2NTR
	 yGGo8i8lzkx8ZC3PJMfWoH8HhQQAX8j3Yr2TdXtsr0C5fn3bmrDkFWEYHfdMQYtKyp2pN
	 nMlo/WCaHSKn9UNpd/RkkhOzy1OoHW1XbojEBUnvHaUkj/VN+MDiLdUyr/+rfSkb7NAgh
	 Ik/8vOHCTDP1oZRwqlV7L0qlPPPUwSGsfru+C768jslzdha13cbzQuHzW2Bz2bQ4/H4Ll
	 2hLFzgvU+4NE03GU1xxGMBo1G+EUi9z9O7hCHGt2eo1hHWWFdAAreoYtoun7wZ4KEHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216973;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9iS8BAywiTI8qxQ0oT48XT2XOy+t6TNTwGqRm6SX0II=;
	b=cXIBy1DeWtCdJwErm3MqXktMGZdCXAQSboM8STL7wQ8G5mcpjUXH1I4IrOiZzSbznJoP
	 IBgfD+r5xTCHYr9PKtwfwzLdCiCKqZVCn+XHswgTjshHx5EQzIFeKL/BA+vhoJpMF/cLT
	 LtWkKQWfGBIip4qz+LX/+7vzwdoitvweMKBtpdQ1rk5YmM7DKw+8apoZYMmb0msDVO2Uq
	 Qec85C+UuQk4YEWWYXcaj6dgaGig1RG+5QVtjazc9Kv3NOIyT2x4HwcVNsfIXgY6DCoQi
	 +7HR6CEmjEpH6QeRjIhjCcQ4LK/L1AUOaVS+n1iFSaEMQtMMaqpyFQJDj7i0k5bgaOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE4BF1F01563;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216973;
	bh=9iS8BAywiTI8qxQ0oT48XT2XOy+t6TNTwGqRm6SX0II=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RzneB91FE4erF8Ux0Ij4Oi0K8N1GEXXuuxrHWqi0fQBB/l1tleNI9ryORA/x8eC+k
	 SQgajB6Ht2znvo1dAGsM7BytXWCdC4SUDoRg07TqE7VeipCbm77G32E9m+RBjNL/s5
	 x6zWv8YkcND5/H8L2rp+2idotbhyMp/4ZJMFFUn++fic2zMHa0lBIeRRkf52hzejci
	 fOXnXSQuk8MTUc98AqBVMgRoRWJxAuOsVx+hK/59buElxSXLkNv4/Xxm2qvpqGkgtg
	 S//YiF6PjpZilbjDWXeswlY2Hl9WNxcgQYbwkncbe1DfGW5Ua6GkBzDhUhnuxEzdYd
	 PRqxcclX3TGMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39DDC53879;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:02 -0800
Subject: [PATCH RFC 01/21] selftests/mm: add tools/include to CFLAGS and
 clean up pkey u64 types
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-hugetlb-accounting-v1-1-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=14173;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=n7TW+U63hHsEZ9Nu60YvoeRWWOqsDqBUKWTs4cvPvew=;
 b=9KgkrSfWorRJu4Qk7MkSH1/0TsRS4CRvwAyncXFfqKhXSCRnxwfY1PzEWHQ0Ao8U4tEKLNdIe
 /53bbBOqbzKDXa5SwR+R5pzlLzt+cErnASMaFtMcvDR8lPqWLweZLWL
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 158EA40002
X-Stat-Signature: zt5ud3ncxpyy9t9dsjcrih31bh5tnq65
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797216973-718741
X-HE-Meta: U2FsdGVkX1/rHqm6C/xfuOup9/bkeUuTLxFQqfTWSFm64Gma1hVXKno6pCvVoOBRfYnim7X1pU6gmVog46LMUnXUGjGtAEvkJd6CAByclMFGahjbCUmOaE2E8LN1Y9K66Yslgjciz8WiapAQm80jn/ILUdJvVYikWVE3YYfyQ+k4UzlafumlOOLxSDts8rbv/3uualTdjyS8aBiEipjfngJvLvi1rAeP3clASaKU+HCcb8o5gr92Dof//CpBkVVc/2qOADVvPyMC5iVc+S9CeTTTU6BYXNe4IVuVcB7o90ObCgnuc5abBj7jht6P7bu6DXQKrkl3Y3mA1Dvzkq4yzefI50K1OnNjoSVzSX0O6raS+68LaUmnO038Zrgyi4ADge8/BD/qKIZfIz+vFognfnek9E6CXRxwTnn2zSD/0nbtL+5OaIFL1i7I9EE2lXQEJCRkBhvgDyEVTxXTGfqvC2qciYvqFrI5UEL9FXnFR4eolHn2EeSXV2IByxF0lZbWDEF0bJQFGUG0STTrESRt+UeKhZZupe8USzU3rdv2clakKt9o1DbOCY4QVPpR3bZYPSFrrwuY02+c6rMtnCT2w0wZSolnX+tvMQJcl5ajfIpso8fuCT3JcFW1aHm7LxYtWgw5xV68q0hWjn3uNtQsRJTWNblbM+rAZ3VePTAM0ZrabE/pnEyR++RvgBJpDk12cHMoUr1vP20HjlteKwn6GaE0RIbabc/uTzu6D2VRHjWYELvHVg9TNCbkaLK1diD8ZsLJWSsIhIOkG8zDPm7cZz8hTH0aTku3orhBa60/quDfzSlo+ZcM0Agtn6YJXaxszlvENH9FSx5sFvPw2EPRUWPF4otOhnuBGcuS/rHZsrqB58NiO+vBCOuG7VeecnGNUPOW34bBJSsfw/0/fVTY9mnu9422PTbOgTVvjOOnHGsWv8zmQ7g0ZuPZjx58GDxPoVMLL4xNRd10J6lVp6D
 uHKNmEiI
 gFPTnorBW/p7JR+NHKZoNHqmsCwrgvSmibmX235onkougdJv+gHvocO+oFqKaYT6bJ/2fiBoz+ED6e8odNLVGAlJ2t4ZClRmA89602lu8iphukfPcE844wxgxIbx3068NIwx7x2HoT1cdOXvuvGAxlmj6vv9SFKeyJ/tYF0k5StupwwGvakGiHJN31q+jJ5DGqDAuaE0DKqtpmue/EabD4+kUpqtXYBMeBCkU2Lv8FX4xy2I9co26w+SB+iE2JSl+7S4SnOpQVLxxQB2q/WKzBmZdEU9mlK8OtjHQ+9DtEzPTtht75bicZZvUtm5NCK/Y2xL8YnJU287lDpzWgpr7sPcSCx/hywMVchPprJf0sxwVNNY9kBDQ4rwgdxU8DAyd4/N1U02GBXjNoU/XWDBtG4Ed3RXJgdv3H14yUTjgM+pGx4fPBc2TohuAlMFm28OnrkW2QibijNM08tmrSrgvLkpbZuWLFm/oPBENwa9KPKq54rVmwctgooYi3CTjXqj3+uMfjo3zyKsGffQHQHEqlbM6ny+6xFa6DEAOkDBUdjiFj5n+NVDxXcwZgljEi9wsopx3HOg9ic1y8EWbSZcctJnC1D8oqpFVWfwH9AFR8PiKTbEfXTpIeLp4DEFpAQrUdY7lMmIA2YTFWFufQgY9tqbMHHDyVYWRTkm+/RrDbFxDxrH+86b4yxub1vWIxWmj6b5PsCregwkph5vxNc/stzS20z3V6PZ20ZuOWoGSeSK22N9lyOKS7sQHcn92HpsLhVMAbV821IkvWXoJe/wKObhUEhRtVoX59oCNAu8ZuXgxh9+CCKgjUfVxmn9+xavsHZ/jYtJTkj0wRAbWZ22b6cK/eA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lisa Wang <wyihan@google.com>

Include the shared tools header directory when building memory
management selftests so tests can reuse standard kernel-style helpers
such as min, max, and error-pointer macros instead of redefining them
locally.

Because the shared types header defines 64-bit unsigned integers as
uint64_t, remove the duplicate local integer typedefs from the
protection key helpers and switch their 64-bit hexadecimal format
specifiers to PRIx64 so both 32-bit and 64-bit builds compile cleanly.

Signed-off-by: Lisa Wang <wyihan@google.com>
Co-developed-by: Ackerley Tng <ackerleytng@google.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/Makefile          |  2 +-
 tools/testing/selftests/mm/pkey-arm64.h      |  4 +-
 tools/testing/selftests/mm/pkey-helpers.h    | 15 +++----
 tools/testing/selftests/mm/pkey-powerpc.h    |  4 +-
 tools/testing/selftests/mm/pkey-x86.h        |  2 +-
 tools/testing/selftests/mm/protection_keys.c | 64 ++++++++++++++--------------
 6 files changed, 43 insertions(+), 48 deletions(-)

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 0ea72e9979347..4caa8f85f94aa 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -37,7 +37,7 @@ endif
 # LDLIBS.
 MAKEFLAGS += --no-builtin-rules
 
-CFLAGS = -Wall -O2 -I $(top_srcdir) -I $(top_srcdir)/tools/lib
+CFLAGS = -Wall -O2 -I $(top_srcdir) -I $(top_srcdir)/tools/lib -I $(top_srcdir)/tools/include
 CFLAGS += $(EXTRA_CFLAGS) $(KHDR_INCLUDES) $(TOOLS_INCLUDES)
 CFLAGS += -Wunreachable-code
 LDLIBS = -lrt -lpthread -lm
diff --git a/tools/testing/selftests/mm/pkey-arm64.h b/tools/testing/selftests/mm/pkey-arm64.h
index c5a78a2f211d5..d875ed901c859 100644
--- a/tools/testing/selftests/mm/pkey-arm64.h
+++ b/tools/testing/selftests/mm/pkey-arm64.h
@@ -55,13 +55,13 @@ static inline void __write_pkey_reg(u64 pkey_reg)
 {
 	u64 por = pkey_reg;
 
-	dprintf4("%s() changing %016llx to %016llx\n",
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n",
 			 __func__, __read_pkey_reg(), pkey_reg);
 
 	// POR_EL0
 	asm volatile("msr S3_3_c10_c2_4, %0\nisb" :: "r" (por) :);
 
-	dprintf4("%s() pkey register after changing %016llx to %016llx\n",
+	dprintf4("%s() pkey register after changing %016" PRIx64 " to %016" PRIx64 "\n",
 			__func__, __read_pkey_reg(), pkey_reg);
 }
 
diff --git a/tools/testing/selftests/mm/pkey-helpers.h b/tools/testing/selftests/mm/pkey-helpers.h
index 9b949951743dd..25909e3b9f7d5 100644
--- a/tools/testing/selftests/mm/pkey-helpers.h
+++ b/tools/testing/selftests/mm/pkey-helpers.h
@@ -5,6 +5,7 @@
 #include <string.h>
 #include <stdarg.h>
 #include <stdio.h>
+#include <inttypes.h>
 #include <stdint.h>
 #include <stdbool.h>
 #include <signal.h>
@@ -18,12 +19,6 @@
 
 #include "kselftest.h"
 
-/* Define some kernel-like types */
-typedef __u8	u8;
-typedef __u16	u16;
-typedef __u32	u32;
-typedef __u64	u64;
-
 #define PTR_ERR_ENOTSUP ((void *)-ENOTSUP)
 
 #ifndef DEBUG_LEVEL
@@ -144,8 +139,8 @@ static inline u64 _read_pkey_reg(int line)
 {
 	u64 pkey_reg = __read_pkey_reg();
 
-	dprintf4("read_pkey_reg(line=%d) pkey_reg: %016llx"
-			" shadow: %016llx\n",
+	dprintf4("read_pkey_reg(line=%d) pkey_reg: %016" PRIx64 ""
+			" shadow: %016" PRIx64 "\n",
 			line, pkey_reg, shadow_pkey_reg);
 	assert(pkey_reg == shadow_pkey_reg);
 
@@ -156,13 +151,13 @@ static inline u64 _read_pkey_reg(int line)
 
 static inline void write_pkey_reg(u64 pkey_reg)
 {
-	dprintf4("%s() changing %016llx to %016llx\n", __func__,
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n", __func__,
 			__read_pkey_reg(), pkey_reg);
 	/* will do the shadow check for us: */
 	read_pkey_reg();
 	__write_pkey_reg(pkey_reg);
 	shadow_pkey_reg = pkey_reg;
-	dprintf4("%s(%016llx) pkey_reg: %016llx\n", __func__,
+	dprintf4("%s(%016" PRIx64 ") pkey_reg: %016" PRIx64 "\n", __func__,
 			pkey_reg, __read_pkey_reg());
 }
 
diff --git a/tools/testing/selftests/mm/pkey-powerpc.h b/tools/testing/selftests/mm/pkey-powerpc.h
index 2ce85580b4048..7711cc95ad59c 100644
--- a/tools/testing/selftests/mm/pkey-powerpc.h
+++ b/tools/testing/selftests/mm/pkey-powerpc.h
@@ -54,13 +54,13 @@ static inline void __write_pkey_reg(u64 pkey_reg)
 {
 	u64 amr = pkey_reg;
 
-	dprintf4("%s() changing %016llx to %016llx\n",
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n",
 			 __func__, __read_pkey_reg(), pkey_reg);
 
 	asm volatile("isync; mtspr 0xd, %0; isync"
 		     : : "r" ((unsigned long)(amr)) : "memory");
 
-	dprintf4("%s() pkey register after changing %016llx to %016llx\n",
+	dprintf4("%s() pkey register after changing %016" PRIx64 " to %016" PRIx64 "\n",
 			__func__, __read_pkey_reg(), pkey_reg);
 }
 
diff --git a/tools/testing/selftests/mm/pkey-x86.h b/tools/testing/selftests/mm/pkey-x86.h
index f7ecd335df1e6..bc5d1878515b3 100644
--- a/tools/testing/selftests/mm/pkey-x86.h
+++ b/tools/testing/selftests/mm/pkey-x86.h
@@ -61,7 +61,7 @@ static inline void __write_pkey_reg(u64 pkey_reg)
 	unsigned int ecx = 0;
 	unsigned int edx = 0;
 
-	dprintf4("%s() changing %016llx to %016llx\n", __func__,
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n", __func__,
 			__read_pkey_reg(), pkey_reg);
 	asm volatile(".byte 0x0f,0x01,0xef\n\t"
 		     : : "a" (eax), "c" (ecx), "d" (edx));
diff --git a/tools/testing/selftests/mm/protection_keys.c b/tools/testing/selftests/mm/protection_keys.c
index b7882ab97683f..42675ab6f4ea0 100644
--- a/tools/testing/selftests/mm/protection_keys.c
+++ b/tools/testing/selftests/mm/protection_keys.c
@@ -92,7 +92,7 @@ static void dump_mem(void *dumpme, int len_bytes)
 
 	for (i = 0; i < len_bytes; i += sizeof(u64)) {
 		u64 *ptr = (u64 *)(c + i);
-		dprintf1("dump[%03d][@%p]: %016llx\n", i, ptr, *ptr);
+		dprintf1("dump[%03d][@%p]: %016" PRIx64 "\n", i, ptr, *ptr);
 	}
 }
 
@@ -102,7 +102,7 @@ static u32 hw_pkey_get(int pkey, unsigned long flags)
 
 	dprintf1("%s(pkey=%d, flags=%lx) = %x / %d\n",
 			__func__, pkey, flags, 0, 0);
-	dprintf2("%s() raw pkey_reg: %016llx\n", __func__, pkey_reg);
+	dprintf2("%s() raw pkey_reg: %016" PRIx64 "\n", __func__, pkey_reg);
 
 	return (u32) get_pkey_bits(pkey_reg, pkey);
 }
@@ -122,7 +122,7 @@ static int hw_pkey_set(int pkey, unsigned long rights, unsigned long flags)
 	__write_pkey_reg(new_pkey_reg);
 
 	dprintf3("%s(pkey=%d, rights=%lx, flags=%lx) = %x"
-		" pkey_reg now: %016llx old_pkey_reg: %016llx\n",
+		" pkey_reg now: %016" PRIx64 " old_pkey_reg: %016" PRIx64 "\n",
 		__func__, pkey, rights, flags, 0, __read_pkey_reg(),
 		old_pkey_reg);
 	return 0;
@@ -151,7 +151,7 @@ static void pkey_disable_set(int pkey, int flags)
 	assert(!ret);
 	/* pkey_reg and flags have the same format */
 	shadow_pkey_reg = set_pkey_bits(shadow_pkey_reg, pkey, pkey_rights);
-	dprintf1("%s(%d) shadow: 0x%016llx\n",
+	dprintf1("%s(%d) shadow: 0x%016" PRIx64 "\n",
 		__func__, pkey, shadow_pkey_reg);
 
 	pkey_assert(ret >= 0);
@@ -160,7 +160,7 @@ static void pkey_disable_set(int pkey, int flags)
 	dprintf1("%s(%d) hw_pkey_get(%d): %x\n", __func__,
 			pkey, pkey, pkey_rights);
 
-	dprintf1("%s(%d) pkey_reg: 0x%016llx\n",
+	dprintf1("%s(%d) pkey_reg: 0x%016" PRIx64 "\n",
 		__func__, pkey, read_pkey_reg());
 	dprintf1("END<---%s(%d, 0x%x)\n", __func__,
 		pkey, flags);
@@ -188,7 +188,7 @@ static void pkey_disable_clear(int pkey, int flags)
 	dprintf1("%s(%d) hw_pkey_get(%d): %x\n", __func__,
 			pkey, pkey, pkey_rights);
 
-	dprintf1("%s(%d) pkey_reg: 0x%016llx\n", __func__,
+	dprintf1("%s(%d) pkey_reg: 0x%016" PRIx64 "\n", __func__,
 			pkey, read_pkey_reg());
 }
 
@@ -241,7 +241,7 @@ static void signal_handler(int signum, siginfo_t *si, void *vucontext)
 
 	dprint_in_signal = 1;
 	dprintf1(">>>>===============SIGSEGV============================\n");
-	dprintf1("%s()::%d, pkey_reg: 0x%016llx shadow: %016llx\n",
+	dprintf1("%s()::%d, pkey_reg: 0x%016" PRIx64 " shadow: %016" PRIx64 "\n",
 			__func__, __LINE__,
 			__read_pkey_reg(), shadow_pkey_reg);
 
@@ -300,9 +300,9 @@ static void signal_handler(int signum, siginfo_t *si, void *vucontext)
 	 * need __read_pkey_reg() version so we do not do shadow_pkey_reg
 	 * checking
 	 */
-	dprintf1("signal pkey_reg from  pkey_reg: %016llx\n",
+	dprintf1("signal pkey_reg from  pkey_reg: %016" PRIx64 "\n",
 			__read_pkey_reg());
-	dprintf1("pkey from siginfo: %016llx\n", siginfo_pkey);
+	dprintf1("pkey from siginfo: %016" PRIx64 "\n", siginfo_pkey);
 #if defined(__i386__) || defined(__x86_64__) /* arch */
 	dprintf1("signal pkey_reg from xsave: %08x\n", *pkey_reg_ptr);
 	*(u64 *)pkey_reg_ptr = 0x00000000;
@@ -380,23 +380,23 @@ static int alloc_pkey(void)
 	int ret;
 	unsigned long init_val = PKEY_UNRESTRICTED;
 
-	dprintf1("%s()::%d, pkey_reg: 0x%016llx shadow: %016llx\n",
+	dprintf1("%s()::%d, pkey_reg: 0x%016" PRIx64 " shadow: %016" PRIx64 "\n",
 			__func__, __LINE__, __read_pkey_reg(), shadow_pkey_reg);
 	ret = sys_pkey_alloc(0, init_val);
 	/*
 	 * pkey_alloc() sets PKEY register, so we need to reflect it in
 	 * shadow_pkey_reg:
 	 */
-	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 	if (ret > 0) {
 		/* clear both the bits: */
 		shadow_pkey_reg = set_pkey_bits(shadow_pkey_reg, ret,
 						~PKEY_MASK);
-		dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-				" shadow: 0x%016llx\n",
+		dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+				" shadow: 0x%016" PRIx64 "\n",
 				__func__,
 				__LINE__, ret, __read_pkey_reg(),
 				shadow_pkey_reg);
@@ -407,15 +407,15 @@ static int alloc_pkey(void)
 		shadow_pkey_reg = set_pkey_bits(shadow_pkey_reg, ret,
 						init_val);
 	}
-	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 	dprintf1("%s()::%d errno: %d\n", __func__, __LINE__, errno);
 	/* for shadow checking: */
 	read_pkey_reg();
-	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-		 " shadow: 0x%016llx\n",
+	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+		 " shadow: 0x%016" PRIx64 "\n",
 		__func__, __LINE__, ret, __read_pkey_reg(),
 		shadow_pkey_reg);
 	return ret;
@@ -460,8 +460,8 @@ static int alloc_random_pkey(void)
 		free_ret = sys_pkey_free(alloced_pkeys[i]);
 		pkey_assert(!free_ret);
 	}
-	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			 " shadow: 0x%016llx\n", __func__,
+	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			 " shadow: 0x%016" PRIx64 "\n", __func__,
 			__LINE__, ret, __read_pkey_reg(), shadow_pkey_reg);
 	return ret;
 }
@@ -478,13 +478,13 @@ int mprotect_pkey(void *ptr, size_t size, unsigned long orig_prot,
 		dprintf1("sys_mprotect_pkey(%p, %zx, prot=0x%lx, pkey=%ld) ret: %d\n",
 				ptr, size, orig_prot, pkey, ret);
 
-		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 		sys_pkey_free(rpkey);
-		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 	}
@@ -494,8 +494,8 @@ int mprotect_pkey(void *ptr, size_t size, unsigned long orig_prot,
 	dprintf1("mprotect_pkey(%p, %zx, prot=0x%lx, pkey=%ld) ret: %d\n",
 			ptr, size, orig_prot, pkey, ret);
 	pkey_assert(!ret);
-	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n", __func__,
+	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n", __func__,
 			__LINE__, ret, __read_pkey_reg(), shadow_pkey_reg);
 	return ret;
 }
@@ -740,7 +740,7 @@ void expected_pkey_fault(int pkey)
 		pkey_assert(0);
 
 	__write_pkey_reg(shadow_pkey_reg);
-	dprintf1("%s() set pkey_reg=%016llx to restore state after signal "
+	dprintf1("%s() set pkey_reg=%016" PRIx64 " to restore state after signal "
 		       "nuked it\n", __func__, shadow_pkey_reg);
 	last_pkey_faults = pkey_faults;
 	last_si_pkey = -1;
@@ -1036,8 +1036,8 @@ static void test_pkey_alloc_exhaust(int *ptr, u16 pkey)
 		int new_pkey;
 		dprintf1("%s() alloc loop: %d\n", __func__, i);
 		new_pkey = alloc_pkey();
-		dprintf4("%s()::%d, err: %d pkey_reg: 0x%016llx"
-				" shadow: 0x%016llx\n",
+		dprintf4("%s()::%d, err: %d pkey_reg: 0x%016" PRIx64 ""
+				" shadow: 0x%016" PRIx64 "\n",
 				__func__, __LINE__, err, __read_pkey_reg(),
 				shadow_pkey_reg);
 		read_pkey_reg(); /* for shadow checking */
@@ -1307,7 +1307,7 @@ static void test_executing_on_unreadable_memory(int *ptr, u16 pkey)
 	pkey_assert(!ret);
 	pkey_access_deny(pkey);
 
-	dprintf2("pkey_reg: %016llx\n", read_pkey_reg());
+	dprintf2("pkey_reg: %016" PRIx64 "\n", read_pkey_reg());
 
 	/*
 	 * Make sure this is an *instruction* fault
@@ -1348,7 +1348,7 @@ static void test_implicit_mprotect_exec_only_memory(int *ptr, u16 pkey)
 	 */
 	shadow_pkey_reg = __read_pkey_reg();
 
-	dprintf2("pkey_reg: %016llx\n", read_pkey_reg());
+	dprintf2("pkey_reg: %016" PRIx64 "\n", read_pkey_reg());
 
 	/* Make sure this is an *instruction* fault */
 	madvise(p1, PAGE_SIZE, MADV_DONTNEED);
@@ -1687,7 +1687,7 @@ int main(void)
 	ksft_set_plan(ARRAY_SIZE(pkey_tests) * nr_iterations);
 
 	pkey_setup_shadow();
-	ksft_print_msg("startup pkey_reg: %016llx\n", read_pkey_reg());
+	ksft_print_msg("startup pkey_reg: %016" PRIx64 "\n", read_pkey_reg());
 	setup_hugetlbfs();
 
 	while (nr_iterations-- > 0)

-- 
2.56.1.987.g2ec0ab4260-goog



