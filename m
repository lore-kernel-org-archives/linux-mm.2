Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 852C4606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aZ/QDVLX
Received: by kanga.kvack.org (Postfix)
	id A40C76B05B2; Sat, 12 Dec 2026 06:15:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F1E66B05B3; Sat, 12 Dec 2026 06:15:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E1416B05BB; Sat, 12 Dec 2026 06:15:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5BF0D6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:15:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 24CFBC0C39
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:15:15 +0000 (UTC)
X-FDA: 85535074590.22.292053D
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	by imf02.hostedemail.com (Postfix) with ESMTP id B6B6F80012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:15:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="aZ/QDVLX";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf02.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074113;
	b=gwS7O/wy3qPnezV3h0Rg6HVMfuC7EiCaYgnh1NILa6Zab6GM/Fn2HoYicPA6LygXSZNOxn
	wk2dyyLu3JbVQGNzjZ+KI0ck7kryIYRIuFSj7Md6z8X8xg7btJsHGV/ue9HLzLrQU53WTG
	RjoHvUqlcyODWtZfD/cdP89+NmOkYvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hiCmEa+hGVbJPKKUhrzyvuNlRVwMcJvVRtZ9CWokAWc=;
	b=ntSPPArxXWn1GRjuPB8Vmg7yOolMMjxXXzvH6xnKEQ8yRmuzjOE9h7CiAjBshtB+9ZObEi
	crHmEbqUxqShwkEOVSrF6VoxedizcpAIFu6gfK+H17TwaawKD/qdwkKEnBGoap9sVBqxYG
	OvCLC+20sFcwY+Bd79FLnT7C3k9UaJ4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="aZ/QDVLX";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf02.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 52.42.203.116 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074112; x=1828610112;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hiCmEa+hGVbJPKKUhrzyvuNlRVwMcJvVRtZ9CWokAWc=;
  b=aZ/QDVLX0rOTx4b7gFCv2d/bOtYbnklD+5u/fpN+l94Q7BluEClxYnoZ
   iI8mTfeda+suA8vy+s/pazCaLk9Obi/9rrPaLxMsuXMueoc2WWPfsVkqp
   YM+lnYbfNSR2iFXbJXCf1IHWPXaRrWPWHAXpe6lCus2XJF9Q3AZYYXNla
   zxha0HME5F21mAUhCFo5FsUxacFbb8dlW4tX1xs0RUvEWFs6Q5kUOGxOu
   XIZlP79bUkJvZOnc3ZYkZvbcHi8+XYK5PgyliFpXvJ3xt+7UYLAt6K6Zb
   ul1YxEN+cqB61nzjRTP7V7yIIpIpBtnHF++exgRX804/nvnKxkh+8dSjw
   Q==;
X-CSE-ConnectionGUID: XSCU7nERTuGaqmV3v43AoA==
X-CSE-MsgGUID: L0OWQ9O5TY+ZkRe6lvGbYw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36774779"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:15:09 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:9708]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 1aebc645-a2c8-4cfc-8230-1d8edca84736; Sat, 12 Dec 2026 11:15:09 +0000 (UTC)
X-Farcaster-Flow-ID: 1aebc645-a2c8-4cfc-8230-1d8edca84736
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:15:08 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:15:05 +0000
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
Subject: [PATCH v3 01/23] MAINTAINERS: Take over the Nitro Enclaves driver
Date: Sat, 12 Dec 2026 11:13:51 +0000
Message-ID: <70166a725ce22e4a744467bd669d4a12f266d308.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: pbhnw916meoh1gocm8i11r3udaobye7n
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B6B6F80012
X-HE-Tag: 1797074112-949088
X-HE-Meta: U2FsdGVkX1+YhiaKNIhCWE57GSFM1KLD9G0ImXIobA41C0QeavJTfRFRuTb8f62xFh/FJxRKKAM7MvWc4vTaNVkAmAmg8J/2jVxEBcMZX3eS2gkq58T0LDk2DDucxdppzHIVM7sm1Q91B8L9SNRPofYJP7XhOleT6uyeIB7q+2Z/LY5XD85kTTM1ld5rfTb6vO3OdGqAiQMPAzIyl2MfGV9Gl9NSGE+9Kkpt7bJmh9pnk4nEc9QZYP6rB94eLdZWM7O19GMUixz+KXrm5iRRGkzw+xeJ7bEe/XgwiHGX7cytDUHCk732p+YKDOPLR5q+WNOA6TSwLLP9WpPj1BF9EstZCQQSZa8KOeVtQslhAc0yHgv9f1RfMXHIZzX3pQDQPKsc8UzXOCHao78WMO6ZCPwz/Y+WLEd5R7pP/Fbv0WHs53REN2miXgY5baV3P/E8N5jUyD1QK4zJpeUxLcJFvoplyid4Vk+q+ApR1Ekoq7RH1NtlzDVNblJ7coE8Bd/m6iGID720MaEIwNPMOsA7og6lMI5Hf08cit/xQwH78zPwHRC1tdxdwfpRJ7lSXUNlL6KxMUNf8+UbU/ys8odmsYO8yNFidWu/RloD1si4fcLImYuh26fN1Ad9Cru+KZfblwUJJsd5Ns8nidD0Mmqn/k6+qPxv/H4Mhh+sxik8P/rRbSNHXI3LFKUH1envokdoGMc1MzRxkAr6L+qLvG54wy0KBX7IknUH3Eo2hWjIpTQD3f84EjaZR+2n/ult2lbgMPm49ikTb95Zd28let6ikEpjY9eO6GMEMrUsGHCsx3jdqAZkZpLkPlAyx5B9IjeiLB43SnG+2oelcvJVDudttBnzRMLmjtZnC675zkPxOKSsc1qi6masM4z8o1pjB4aOnQprg4IvEjPuA8/JHHLJfIaaa1u/T8KEoTAQwNjiYrn1vf4qvqiVNbWWhtlIZYW0ukchaKY/Gs49GBD7grQ
 GXg5fM9y
 cmw7hKtMC/4qcWuzirqRSGahRRkeVmUmKDXp6bqhGReFS6O8tNl1n1AY6DSwv7o5hszvxTQPWEZ7B6c9VhD1ZRREEZP0l80iT3rZhVDYIVu7SpQIk/NQjSFgnEA8cBJIUOgQ51/bhUdkwuVwaZbkZR3pSK5UMT2F4Wq1yYvg8P2V18gUIFBOG7yPPeSGLNw0pyIOI+LZZP35eotuZmvThjLSrYv8JjtrBdYaVwnOXbtg0SkRpfCD5JYHip0p7Gku/w3tAZwOKbLpuL2Zd4AsfLdlCVKyFTnUlrw3F2ZKTeWcQSlTFM+4cvLAqoVtqac7fbgMs0kQWaWAC2CbzP2DXqemK45QKozPsSw1cqj75oGr8tD2suXWDPBCTVkWFZS9UTX5OCgl43UltrK2oY63du2GUn+9lI/EQNkdOpVSmvPmF8ygeeHEH2FKVy7SxsWI6YK5eGfOuW/fZ/ctmn3Ewv1Qu9aJ08GUSXxdAkklTMuanRBxuzuhbuB5hNyTy+/ALhFLzxifXODxUBfpx/La8CjbGul+mec7E8pw0UjlefClbjdpIYcg3No+RukC4Dx3HQGo3RgwDtoFRldENEOvWj1QGFZImdw+nLMLOVz7TqAotz/XSnsz5nHqUdjpcvrpplhOFkS0BbLelDwUiZj5WspZebLurt9S5i2bCzykdhUmWD5VaPOP8iRnWzEt6AuzbhqsReQHkKaSe4jTpt7RM2V+JA/y0xKu59v1MJxUB6tcj0TlOPVYvSOjIk+ARf5Gmq/VueCDT0bGgIVbExJtYgEVI23nM0VTcmHD2AqcJDsC52Xu1VOMOhV/ErBULe/9w5shKdaLze6QRurzK9vDWm7TmZQ==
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
index 2f49dfb82fa26..6362229368c09 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19908,7 +19908,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git
 F:	arch/nios2/
 
 NITRO ENCLAVES (NE)
-M:	Alexandru Ciobotaru <alcioa@amazon.com>
+M:	Alexander Graf <graf@amazon.com>
 R:	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
-- 
2.47.1


