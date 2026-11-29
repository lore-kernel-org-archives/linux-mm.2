Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7351606A331
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=OPlDw+iu
Received: by kanga.kvack.org (Postfix)
	id DF1B56B05B2; Sun, 29 Nov 2026 13:22:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC93D6B05B3; Sun, 29 Nov 2026 13:22:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D06CD6B05B4; Sun, 29 Nov 2026 13:22:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A78736B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:22:40 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 648F2140899
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:22:39 +0000 (UTC)
X-FDA: 85488977238.04.2C02C38
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2A9344000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:22:36 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=OPlDw+iu;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf12.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976557;
	b=s5BisrDEAe+XpTcOJGGClllQvU+FNFfOj477PhyMELB+Vynwa7WgEYCGDJ4B0Zy4Zlu8BX
	I0b/eNvdwbjzNHcO2NLNOPJAJCd0Rcp+tW86cMnzMFKaY9giQymK+8mmU2gPmL+UNAETYb
	/uNrRIh7tubQQh0MV4OikK/NiVxMpZs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wCocX7Uw+d2q6mvGr4iXmRmTmgPenXW8tiOZfCPUflY=;
	b=BnF8tcwVJ3ZIwUeiznuTxZnpKu6yQpetIqBoXm81jQVBS8PaaiAavSlItmywA7OtHpKhFb
	UmOH8tqSdWMkv0h5F0CaMxg/TJKL/B8yaEv1arhMnUncKahV7bDjmwD9wASav+ujN6qXar
	OU0Mhfk4bGLJtMuUSaOOUHgXABgZry4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=OPlDw+iu;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf12.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976557; x=1827512557;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wCocX7Uw+d2q6mvGr4iXmRmTmgPenXW8tiOZfCPUflY=;
  b=OPlDw+iuvkuIjuuIHUMvn4v07ENr1kyZHlWaUT6aSuLHgY+ekgAoZ7Bu
   4Qo5JJmnOX+xRj1BZIn7s0+eB6CXBo9sQeIKd6vnO2rvBmMa/OTvkzv2n
   fDcOpCusFmKljGBh4xC34a/fZN26my/LPj6AYtGjc0bplnROvz6kswJe8
   QNpXwPjwwr+piQRFEmGbw7Ncy7OcqbNW4LvciUofhP63SvMSQ2YsV0Ebv
   eLw3YiGq9w0vD554YwPeBP8lCZk7e4lefMBAKcFJVRW9N7UknEak1paYa
   X2+BJZO/MQinBs40i+Dzi88G63ziofscKl/pHbJu+AxxasVRLo12lTzT5
   g==;
X-CSE-ConnectionGUID: N8krSd0KTayoLiAUPpgMgA==
X-CSE-MsgGUID: Ujpe4kbDT0iewDzbGhbw3w==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35242502"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:22:33 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18729]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.230:2525] with esmtp (Farcaster)
 id c17edc9b-d14a-4941-b2da-9f9490636ae7; Sun, 29 Nov 2026 18:22:33 +0000 (UTC)
X-Farcaster-Flow-ID: c17edc9b-d14a-4941-b2da-9f9490636ae7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:22:33 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:22:29 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v2 01/23] MAINTAINERS: Take over the Nitro Enclaves driver
Date: Sun, 29 Nov 2026 18:21:30 +0000
Message-ID: <3906f3dba8a36200352e732f07a5472d9c690083.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2A9344000A
X-Rspam-User:
X-Stat-Signature: pcrmxpfhaopuk8tgorqmmft3uebgt7ws
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795976556-591192
X-HE-Meta: U2FsdGVkX1+xCyJ5Rn0R/U5zANaJdtCo6J6s+GhdYxzCqC5mFCtcpnkDJZVlmShpr7BaWzRrq9JA03I1h3t1BvQGwgoGcGMhGnzCyc1Yzh7zoIdTvoN2s42yD+JcsjfnIWyCvBzrZDD3F31HHu33aXvnIAlVZKFHh2XrDQVJte9TWCCRhi3emmlc761ctgLvy1JGE9gzhtb6IKfgyZTHgKQtrIg+CeeynqHvHq8ZzA17JSmq4gOLWiG/zDlcYWMNK3lst2bHw1zNZto2HdAg/LebXwCprTB+wZVTR/POUHRQUoaicFpT8S9YdfgUuQw+IyOHVKT7gz8oR77HF29xGigcpGLKWfXAskzCLxE1d43wsvrrxyQyjy61nnreXElAqGzqpZh6oPUVEBm5hBjMvwVdqXjyknR6XpYIJ+E4eIpDrl8gNmu4o+tTVAh0WXYcv1uNKxnws9Wtw+pBAXkjJbjBBX63iIeSmT4DJaGso1+q4ANpTFaB71SC/b8ZoV7ssYcR0ix5ZQyQ+fTgIy+O8Sk3+X2H8e+LYvdpQvgKKtJyu/g0h2ld6rzJcaYotgpqRnZejenLf+uVWuusmEvsOuKPSlmL0PCaLuPgyrc/92t8ug5yjl7QrL/VdatBEiq2IDR6b7E4RTsM5YBDkTF2oiPbAdMS2qBaTk/W9oqEk5zuoYmbTYItaoRmaQa8QGwzC6fsMpu9NvfwXchfgpifW40vfg5ZXA7S8SCf4ziQjavQo0pSP2nFOJoX2Eo/gFPDPzsQdR8xmpoQeRyg82amtQNez6AEdhNwyzlHu4jxP28xAdWr110fr5YoRLxyYy1BkjJcgpEJW+QXAvVM49JclraPPdJxMoiHla2/sR2zTBPYMFgE795Isg7CPf9fUvEHR4mSGIltNYaYGcx7yKVnc2qEQylD8gzimhiMvTN3B7E5944Q+riEsnyfDd62iB7EkYkKC73lu5eifTc7oVH
 QdTPONeo
 vDKUHuLA9x5uAiAfmRiQZASUU1n82moYJB8imyqp/L5BtN9DNz2OqGKj4sN0UE6wIdmdjVcHPYagIfmbWvqIf6a8fzY0GYk2b3cn+z9J+bWRXJEVETiEXYzmol6cHeqmjWacqSTLnkNYg+Qknt+5eqtrJUsCqC9jvQ82JezbyRVJc/l+v2a4Eh1Xazv/7QQKyLS7yUy/crBsIXO6POqgS+vOl3O5N8n9quUxNfWnKKszsFR9et5MpjAdTi/NY2CLoC1Md3sc9nqWXNLMAqcrqkFhJ7AYowtcYKSYbvg04XlL4SkJPLwu0pV5W+Of3Z9/spCo6QGJe/slaeKq40PRKYTVRAZjzCU2W/pNSzzNq9jo1fXB1VUKJkkl8HeKlsqLYQXagWhtuWDq50kHPxglShLVnTE0pHLtDNaVCny3PBeFryAaAmJ0xxV24OwvChUgUDepNEgOecBbdiU9O9aFYlpKUH6PrftDiXOqFRte1GtuzF5nhrRZRlmBgAU8zI/bo/lyxHlcELW4iuh89dzxC5lVUjqEaWXH1DeUP6I4dl5Nd6P6OQgu6T9ZsCuOegurrXbKpb9l1j4QOtl4lpPwdFLzy2e+crom8W+g7EglmC18xMu2MkNlRdbfxpYr5rFz2JT9ts139txKBJL1GL18FgArHA0zwaH5qBlHYSnMah+CcFrzKrOulDvn31up8lrqSP5GNFiryffSEEunR1lMbboHfly5KkACf33bgUiqCf2+3e6/O0OBT2hoCqQWIvZTJywh9sb5iBTbLAEQgbTJrv3zOIPdKizQRerwi1UJUD2kde38JFbiWuRv3VQh5l2ELKXaC+UXlliHVP9Cvo0wftk78OMMCDzPEXp41sYoY43H6NytqKuxjqZCOswKQqrmhbCsxZ9dw9JQ4EwplMAxzJgdDPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexandru Ciobotaru has moved on from Nitro Enclaves, so the driver needs
a new maintainer. I take it over.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..4bff7018dfbd7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19896,7 +19896,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git
 F:	arch/nios2/
 
 NITRO ENCLAVES (NE)
-M:	Alexandru Ciobotaru <alcioa@amazon.com>
+M:	Alexander Graf <graf@amazon.com>
 R:	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
-- 
2.47.1


