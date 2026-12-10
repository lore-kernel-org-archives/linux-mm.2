Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41599606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASla7+AR
Received: by kanga.kvack.org (Postfix)
	id 4CFB46B07BC; Thu, 10 Dec 2026 10:07:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45A0F6B07C2; Thu, 10 Dec 2026 10:07:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3212D6B07E0; Thu, 10 Dec 2026 10:07:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 000916B07BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:07:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 601B712075D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:07:55 +0000 (UTC)
X-FDA: 85528403310.26.4B6A645
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	by imf23.hostedemail.com (Postfix) with ESMTP id 794FD14000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:07:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ASla7+AR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.170 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796915273;
	b=fOiiy5FW5YKw3j+ay9o9WnPhbqdgQqzGVuyi0E4vszPvXG+5gJfn03T+6rtHZGMA2fFUhy
	tx3lWtpZ3c+7JorW4oxvMeNYfz2NDJclntBkXT3ysDzRAFd3AbpUC+FdsmbXzdXhrhag9m
	rXeUZ/4SRSp7KjI/N2x573GPBiiARVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796915273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
	b=1zz28orKe5BeYEHtmhUWyBvkqihwJzO19ouoG0yhndZWXkECP8TMySr4Mf4tf2nDD93x8J
	rSlF2JhfKOpvhzN+/d9cZAvpUybx1Uboc8dAH4PIW9Ga9vdp6kY9DS9ciZyz/YDO0XWFia
	uFdRPt07tRT+WAqkbND/kHn/PRugB6Y=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ASla7+AR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.170 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso1085498a12.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915272; x=1797520072; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
        b=ASla7+ARWnCMgVhAGBeFGsZZUyrDCWI+sJusXx5dAQK7XFukYQqChXhhMr43zWzEk+
         G/yMVvO0fIDEAq2qRI5SJNMsxeBz/k+UVWGbmysltGgHtTZjz/hZsHU49vHha95w3qMf
         /KlySSC7qb6X21TIp8Aiq8WbgUGHl16+sBc9Mgcd0zSKKxSevqvfArd5wPBY5VSZPoZQ
         d5OpJA35f7DN8krjeIn9H7p3LRUEvQWhAXOp/LUYlEdKacTiU+5+62oxN0LpbO/03I2h
         pb/elUK61OJ0vvj2acUNpipaSbw96L+i4gh7QeVPjMoyofloLGP7m5LNNXFdUooA5TXK
         LOxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915272; x=1797520072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
        b=PdUvp3OGKOXYuhtrC419wdtGg8U4l57B/MENvHMjRoEX3i37P268OZ7wcRL2RrPDKw
         bAuTESvfCMJ3Tg2YEWWO4HZ/2xI9t06ZJbSg3QGDjo3Lakgx6KTP64WUxfHIpOlaNhcY
         jbesJrCYVaoQXmlk7UuyMqm9cSBFyyvsGLZNmBqUQgwmDX4//L7Nv0KWAVq5LNI9p///
         Q8yE01lP/QwSuthlfWIoxbWRblUfQpdU5pDNSc5NMmwoITGmXtc5lqb2OS7lS+UBnLXu
         pGzlSYRqoMr5fvWphBNVGZ3EQLIdCHZgF54lWNaTfY6IVg4kQXIIJlI/crGjzUR7t/5R
         eFhg==
X-Gm-Message-State: APuU4Z/jJjVWh+ARaPraGFBOq9FHABUa0bInhBtXzYWzVHRsQGGlIgaS
	n6V1/NhKFRSKMTVjhl4UVX0uKrO5T6C/HDKwpY5E5CcRQyVvM4CluDCu
X-Gm-Gg: AZFdTZf1xzKk+UuUg6Xwh2K9cbRp3V2skhnEP9gArVAeHJptXUrkuSMXUXVvw9o6ti4
	I+bQGLC/P54aSIPrE/1qaiCaBMNmz6qTFTk0zWZ2rmi3Jz+5ZvSI/zh0TVmPceXucIUOiHE9Z5e
	OeILEBlLHmVAdP+KabTSj2GKgSAAJ888F5gHxnitCPbbs4NnkMdwI2rwvjekd7rqeANg16uoiI6
	p21GgnIrZwRrdqYOYqCil2WlK/cCOekwosnyvpndmmNzUXw/F1wkcjqafktwe7jDta/GYU3pOJp
	xgBwLmM8f9AgiX7fVSUY+J51mOk4YqtHgN/b4IEbeyhNEuupmSJngviK9R6XkOWvNRyR1FOtLsf
	IwVTgXL/8CoKrPPzg5Bq+3d/cSvQkXOiOSw2avezRux68Psb+/AjzbpLOC25i/qtZkVdEEp+Utj
	fXMxLnnM1h8lt0IqjnWW8/mDhWcX5o83p3nFtjNy/xMVMFnPx7cd5PkvYvHoXriJFdRSEqDBR/s
	L2J9BHR8tTW4kZ8r0/gCSrl5eRLCUnRKE3O4jY12jlGignVzzxUwm+zgasu35NL2SSYAY6gQIWF
	8xGNspFSWTUb0WjDgi5fcEIPr9LJlEoP2/eBFQsvMxh4jQ==
X-Received: by 2002:a05:6a21:e01a:b0:3e1:fa57:1d4f with SMTP id adf61e73a8af0-41c5b6df871mr5283849637.59.1796915271747;
        Thu, 10 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce172f7c087sm3919737a12.0.2026.12.10.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:51 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Thu, 10 Dec 2026 23:07:43 +0800
Message-ID: <20261210150743.613959-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 794FD14000E
X-Stat-Signature: 9pe1qwwtdrdwkucxumqdkh8f1xykmjxa
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796915273-328813
X-HE-Meta: U2FsdGVkX18EK4kiusAY89QnwyaagOf1Q5q/L+e7iNWlMBBkeL34j/gP7D/SdUOU5UmQvq1JoE43Q5DCv0Gjwyd6TIxuFNY3/BNIzIrJ4ltjB4ZJLvPUqIGq8/j3BLqEv78RCaoIkwn+cvuXOP/i0mHa/G18R6XksNOx/MPgPKO9XgUi/+b7z90zxwGQ0amZGbb7j8zz5Jbck2dkJ7CDxZpZCnVBBgIIeJI8s7RnwrBBY4ASUf8Gga7DAAYPdWAA9WW8kTB033YXS0Ch5oIHfJy8QZvXQbfDa9/PdUeTeL0xgiEq5TnY8Fq2egtuzFiYPutjz7h5CNxJA5PrGRUVm4LanviIbs2zhzv8ivKNVvWrjpseqQHpU+QdzmL1+FDC3FjDvpKCjwZf0MVf5siseo1ipxKbbHprXbOZmd2ZF8mC3HkZkDDVIlwaaAdtnI/ub2efJjy+vIp25tGRqJIO5ff1OoGQMHOn8y1IEbkwJHYF97/QbOExssYMUnEgNOMIo5pV4gdFA4Ptta+ts7y2Su6uRmx08GY+XuArnsIA1AMd2xF92m31XcRb7pF0cB1ErxD42TBPbHAOwA+QPB20ULJ2XwkkASl7NRBNPDK/axpDty8wyBaaak89BZ4iQsyIiTRQd430efv82Y0gT4+vbFKIqsR+DYUGq+WZGV8NKwmvB/4Gov7PK4TufQjHDi+UD02DEfm+8LdQS+v/Ey/X8ArVtyiQDT4WU5w+fWYoWCRduBVYoBMcrBf/dkFnxElXVSbgz6kvONzoYFdpMi4eFK9mjsWn+23hYDfDTsr3DPIwHqxAMabCl4zzGZ3f3yxreQpIIuINBqREFe2CZU+PctwFH3cW8eFDNUnGbg5xCFbpU45Bf/XS2sru6o9HxHeHSN1MKoAe2ieBJniNHJ6rsskFKE4dWQoZ06mvnP23KdUKdQ3EQbU3b8gHKdVabatr347Y2cfzSEfkO9X9wuh
 ukMEXA+z
 8Gcb0Z7kK/OlCNOBIruy+tTCFTeQVdUUSQwsOdUZTm2B/fklOJ8LglV3/4AWHNo2DYWCqDhuQIgtFusNybh8oF/wri/ZsbZkYeGUnYm1PkNBglwgTf6WseAqoPBqIA6Ga3qNUAfgBG4HYuvkIgxjHJ1UJIhp/VgTE2qJd1l149jQO2J0yZ0CPmnW4Pqtquk0rmJSEnFLAw2yRupifQ4oug+FW3IOXOQD7qnCT/vuNi6gY4gEhkCkNDkoWoXdtp1dkIqNSSXV1lp/at/NRNy8fvunrVvV4WbNNSJ+PfQGvVqt6NC29aUSv7D13QIZoFDf9ukNzff/O4Vh5GJj4Ww/ikRuU30dB1Tr6EQYgbLKPaD6Bj9NdOxfkuHgmpK3wdiAVu0Z6DzQ4TgLwaF2pKuAx2sYjGJC9nzxrd+UatBnl79ikGf+xI9ydjVVVG3Ji6qUtEqmX1X/0llvZBDLo9zcHQIFETagHeLG45IIDgoRe34SZTwU7vBRCl3Kqh+cUfHVoYMLhDR/xo1qfG++aQNu6Cu7XOciEVYUjoa7FCuzFwVYA/g8IwyBiZ5tqSKxY9HZ5Bp0QrBtirXL5rRRYWfxsjIhdG3zJDtgo0l7igdHwTxjeD5fVpV5/YBQvtkxyjU4VTY1PXvx+8pr8uLI2gGAMDsFz7Q5+Awxnnqvaf09eHgIf9PVb+Oh8iSNh8mF87ILtVPK8wdpJ1qvaZW0VAb7lWpqaVh1Rfv67s1Ov+ApZJJIRNXv38UbbKlLut2s2PQz1gwcf19eTYzb08ixpN1JZkC9wfyKbxtPL8ctFHtglzuq6JQwA8Tu7D7xAHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path in newseg()
allow shmget() to create invalid shared memory segments:

1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with
   no reserved hugepages while charging ns->shm_tot.

2. hugesize is passed to hugetlb_file_setup() and assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
   succeeds and leaves an inode with a negative i_size.

So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
newseg(), returning -EINVAL for both.

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: stable@vger.kernel.org
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
Changes in v2:
- Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into newseg()
  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
- Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to avoid
  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=1
  builds.
- https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/

 ipc/shm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..2e31ce05715a 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}

 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
--
2.56.0


