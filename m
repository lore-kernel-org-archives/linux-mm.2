Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ABEF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/KVn8iN
Received: by kanga.kvack.org (Postfix)
	id 330A46B060D; Wed,  2 Dec 2026 06:38:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3075C6B061C; Wed,  2 Dec 2026 06:38:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21D3F6B061F; Wed,  2 Dec 2026 06:38:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 07A6A6B060D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:38:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7D3A4160226
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:38:53 +0000 (UTC)
X-FDA: 85498846146.17.C1C632E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id F21EA80009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:38:51 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="P/KVn8iN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211532;
	b=QsucFdt6R9RlNlizvMnq5Vw3OmfcBdbRZbWG9rytCqt/go/8wabKXsBfxwzOJxEKtmDeWk
	pTk7m3pbmiYfTqMESI02HbPWcu1zCn9cFMfnL59BPvEOXLymVMKEEAworJYNpfqP/FpkHm
	yqPzCjpA+aHccUynb7BzJU+Mafa30tQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=0swxwOFCTMDWpdLFvXd64eAD8C9Jn+ERRmZtX5+HrmU=;
	b=js3Q+oH7rgIFFkG+BpTmpis1FzQUchR5uxz6PdA050Cla5XypSwgy2C1pOEx2lNx9AQUSq
	pXhQpBFJyA5PZuTR8J9VSIVQTdI2q9Q+bQrn8W82yhMd7cefdyzwzv/E8xGizLmO/L7+9w
	9FySNPN9g/QTCvcFNJrs8FHCOv71RDE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="P/KVn8iN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 751FC62245;
	Wed,  2 Dec 2026 11:38:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791C91F000C1;
	Wed,  2 Dec 2026 11:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211531;
	bh=0swxwOFCTMDWpdLFvXd64eAD8C9Jn+ERRmZtX5+HrmU=;
	h=From:To:Cc:Subject:Date;
	b=P/KVn8iNlwc9N04nqG7wkqp0N+ZsbIws0bJDV1YrH6HNsiiEDjHCQNAbxl7cw/KSC
	 RiiytYL3VP2rZF0srUqznO02PbuUFthGrRJ83GN2t46pCbcGacb/+UlRItqCPZ3tB2
	 osJf3VrYED/yYJHap1H2g9m99kG8d7jrNvOI+N/MDCRrexos2yRZ3+KarvN3jGQXuB
	 Spnj/orlLFBSTevqEmcErfmmRrVIcE+76PaMQBuSiyOVZqUFYl2D/HqO+sgEHK3B33
	 aJU+Biu1jalnUL3y88d60zg6Vu/OHTomhS+Y9oMtvY2mwp9FABwZZIX3EtR+wewau8
	 HBQNt6K4J9khA==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] mm/secretmem: disable memfd_secret() if secretmem_init() fails
Date: Wed,  2 Dec 2026 13:38:46 +0200
Message-ID: <20261202113847.1412019-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: F21EA80009
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qcpjimcz5h3t7u9kpgk45iiixq7khg49
X-HE-Tag: 1796211531-803708
X-HE-Meta: U2FsdGVkX1+p8p4G+XDVJl3Z/IoY6aNf4LKzgwhg7bNP9n8q6WBs7WoJwyH/xiXzOBZjSHnnzRJYbaY71G6dJrPvKLJtmdK+8gz+meM+HinxQGVfeYnBJ3Yapm85k8C9aRIJckdsFFobFJemtAnd/fjJVOjKkVdoH2FcuDTAoKOJhjUo/R9HTCgFakme5rOEvBQefGGw1/FRp+d4SWB7x+35R9tfCquUr4JNogwBL7OuBx6XESOXw8hkp5+ghWQDoeGJo4IB16gq6+eKRY5nJVyBsyDq148Su9AHvQuI4r51dd2zXp3vwv6PuVsrTj4JJaX63bO97ZKuZSSUAxj1OYz/ZMLvd3LIBvHVUy5MEZMkm7wasSo4YvdktaRVLmHR1j0F35exalvK5ks/hkxQn2G3ppyWwD+u0XkZTAOh0nLhdrdZquOXwmORDO8LYnxAdyvbJj2yMF088oji4Skkhp6rCMXjxhgHcKTbL4E6lZVc028vAfEBf+eEouwFOMwuHQMGD9d2rITW6vHCNCU2hRd71u8rs9hr8v1GiAcFIPvyEmF2HVVt+sy7nbClcBOo4bVeF+n3EM/nVvQk76oViuMW09BVdPf1/8i/iznQjyod5Qgvp5fZUNbqelvAQdDP5BUTwJWbnjaIKQgZNkqlUPFWrYR5q9ISulzofUtTCVvoq57Hf4PzXdR0k2F4qPW8nt434/lByw8gjrz4VFNRoc0coXFUZsu+DPst2TMZrqXOB4Hgvb3oQX5DOcKoQ+Y86AtZTUCS1t4rQa2pA76WHpj4Xi3d94cedp/jpyNnGd4shYjf04WExoKKwOQgx7GZMK7ESymWY+99ec6pfqM3VHU6ZCRaoK7Mxv6ZaYf+VUlXzgILbdZDDCjTLm+4v5u0tvzLoFugjmSh2nGcSNCBIFZPworVYPIPyG0n14DZ2U+/dJyv1aTVOotzhYSStu6QztzAjmt+SpV4e/to/GT
 m/+sTQ06
 av5wL5UKn+m4UMVP3KjGR1ATDhyXTzL2WmoQHvC3gPY44/pbaJqVvnRFja2Ate5x7+iAPZSFRF47lgrl0ETyKcgihnQg64YvOV41plL7bSo6er+N3ruS5U+bHHi7Apol/ksCytajg2LoYjD3ba4+hmTOQhEV8+7dskd8I8W4U7uF1tuTagnWSO11eS8Dfyhl4BTLLYfFVthoxkEJsz0d5c/N4Ib9XJXG3jHQBPo8lCuvwAfwXhXxrNHdGG0vajlnQfOasD0OI5zjKSWng32HW+jswlXbkVfU81xmpd753YAIsTXK1OHqXn9mZWL93AFQm4q+hmYyrPBcg1/Fa1irVtzHLohi8ZZ48PUamJvmNSnJC9eAq2qlZ/oCBwnuWmbSJXjbI8h1IkdCY+TJJPoYT+LPup2VMaL7MOqmZP3OPf9kzjDr62vnG7z8kWY5mX4OXLW3gD0L0iUS6dOIdULm1GVG+AzQDE+78/qPygt43+G5PwVCI1ljXp+JQrbaGzrWnSWWcqaKM3mtVRvuxlDLYGhH8CncfDRzKoiuBUgKb3KM/M38j4ddeEkEzKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>

If kern_mount() fails in secretmem_init(), secretmem_mnt holds an error
pointer, but secretmem_enable remains set. A later memfd_secret() call
then dereferences secretmem_mnt in secretmem_file_create() and oopses.

At fs_initcall time kern_mount() of a pseudo filesystem realistically
fails only when a memory allocation fails, so this is unlikely to happen
in practice.

Clear secretmem_enable when kern_mount() fails, so that memfd_secret()
returns -ENOSYS as if secretmem was disabled.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ad411cd2-f343-445a-b61d-9fb3eb712762
Fixes: 4eb5bbde3ccb ("mm: fix dereferencing possible ERR_PTR")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/secretmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56790a..2eef8415d70f5 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -358,8 +358,10 @@ static int __init secretmem_init(void)
 		return 0;
 
 	secretmem_mnt = kern_mount(&secretmem_fs);
-	if (IS_ERR(secretmem_mnt))
+	if (IS_ERR(secretmem_mnt)) {
+		secretmem_enable = false;
 		return PTR_ERR(secretmem_mnt);
+	}
 
 	return 0;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0


