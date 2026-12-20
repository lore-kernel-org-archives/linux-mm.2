Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB83B606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 09:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=JF1u1uTc
Received: by kanga.kvack.org (Postfix)
	id E2D626B05B1; Sun, 20 Dec 2026 04:57:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E069B6B05B2; Sun, 20 Dec 2026 04:57:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D424F6B05B3; Sun, 20 Dec 2026 04:57:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D4D06B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 04:57:23 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 989CD160BE6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:57:22 +0000 (UTC)
X-FDA: 85563908724.18.29FD516
Received: from mail.ispras.ru (mail.ispras.ru [83.149.199.84])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7D55840009
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:57:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=ispras.ru header.s=default header.b=JF1u1uTc;
	spf=pass (imf01.hostedemail.com: domain of pchelkin@ispras.ru designates 83.149.199.84 as permitted sender) smtp.mailfrom=pchelkin@ispras.ru;
	dmarc=pass (policy=none) header.from=ispras.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797760640;
	b=15sXsf7w4Uyx9QuJ0ppz6enhE8ZIYn02sIuJWmQrNdf+eZcK9Q1ipKFj9Ql+Yl9teEaNmD
	jg8GjQbGXwwU6d4wuRxi3koiiKyGWacNUoYSKA1fXwI86157z6YAGgfFMgB+yuCifXM5Lc
	B4fI1DdYYe6LV27XG9MFfrsLLyym+x0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797760640;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=eNGerFmfLMuD4vlPPZbaV7l7QANxDVUq4DmpJkP/xUg=;
	b=7tyYkiCzjVayXUPDMLI6ct5DtKL6EY2ynAU0z17HVYGDSAdLtARCC63XFIckZ0cEE8S/EL
	WOM09W9aCedlpjjXqy6nAHKiPptiBNt6uldwcQo+L3vwB3Q1WeHWYdEH3s4yQSqEeXr6Hc
	9QSI9nCF95aflBrMgq8YxdkRA2uNR8U=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=ispras.ru header.s=default header.b=JF1u1uTc;
	spf=pass (imf01.hostedemail.com: domain of pchelkin@ispras.ru designates 83.149.199.84 as permitted sender) smtp.mailfrom=pchelkin@ispras.ru;
	dmarc=pass (policy=none) header.from=ispras.ru
Received: from debian.intra.ispras.ru (unknown [10.10.165.84])
	by mail.ispras.ru (Postfix) with ESMTPSA id D9D0E40748BD;
	Sun, 20 Dec 2026 09:57:16 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.ispras.ru D9D0E40748BD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ispras.ru;
	s=default; t=1797760637;
	bh=eNGerFmfLMuD4vlPPZbaV7l7QANxDVUq4DmpJkP/xUg=;
	h=From:To:Cc:Subject:Date:From;
	b=JF1u1uTcs8srmpSsealq7SY/X4fkTHHOk7yxLkSPhMqLYV9WQ8ky7ZcU7+yIv/EWi
	 gG+rVT7Tm7W2+8kEnMHpnrPldHD47sItIkHjggUS5aQpzFfaXsb3VUtOc5bRAqUZT/
	 sODbIIrSFxKrz56CX1L8qaHQ4ePjSe5Q/rNE84nE=
From: Fedor Pchelkin <pchelkin@ispras.ru>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>
Cc: Fedor Pchelkin <pchelkin@ispras.ru>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	lvc-project@linuxtesting.org,
	code-raven@ispras.ru
Subject: [PATCH] mm/slub: split slab kobject init and add
Date: Sun, 20 Dec 2026 12:57:04 +0300
Message-ID: <20261220095705.9377-1-pchelkin@ispras.ru>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tjucd5fmf8dzr3swmyfdibddhghju46q
X-Rspam-User:
X-Rspamd-Queue-Id: 7D55840009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797760639-797478
X-HE-Meta: U2FsdGVkX19MxL8Lfzx3VUeqF94SiCF8bSsQU/0pfwGvRm7xDsIcNYUcoeqxbBgN9fuHXydHRv9atuBw/O+JdrQgDF5stJZgHXBGpcTCBT2oYRVHqkJxcZpzcXL+bBsEF59jX7wP7wKwBZ/WWm+EJoxUjfpyOSe/KYbSZSOKoTEHAtQ3Y0f2lCiOkrj3AsSSDJWFcuwcgeFyCgPVf5qAlijq2b2SYo1r9qkGAdRZ/U+0DqcWj0AsLAOiphfucF1g8R3gFImSVeVmESFfbkFHF/Qi+cdSae7d7X/5ROArrRZ6QtFIElWN1riJeQBF0Vflab6pkZZaTkxLUhR5WtPnimrfIwm1TVW4ENWSMMTiRslBnOUKjPzsgUNnWFcZr+76J8avcEhTSvojiIRAzen5CTR3xFD1vlFgCZGpy4wpTwdsaB5tjJHcYYAeyOGH0Z5F3MZ4fq+IzkRN/mnfIf+6IY3Mm/c7j8cyzWTx1QWAhIbcKQE+np3vAQpx/CtBNOoS/XzzxkaHphJXBUYnKvhyFRjOWL0lir1M0QpCj/LDhaHHsxtz+9JWp4otrh6wcdExgpoAEMQ3rDMbmXPgbxPF5g4tMNk9n6bwRmsZIAVNgDeFpESICHGWFi4Tg2xT0SAwI4XD3mxrraZ80lJST/ee0bjnioyAsWQM1ZUcNbDOX3z/zqoIBW059nRC0R/dLwseD+nudLrwOZTqQZar37pcEB3B6Kv3tpwq8XxSE3ez7o/dagUp+59r3JVwSjdMFtE0HkJkaYas1Pdw9XJ++PhKWJ2GipizneMY+Gccob5mC8CFCjIwnGrzCScyO22DN0o0Ly8v6Ao3XcVshClXt6K10CboHHYWxZKfx1wdmokajk7Yth0FLJpAzHE59mQe8XPMwj3qohpBdpWlpUk8OYnPM/BUhXsK2FiP690ygSBotA/miKUScE64S00B7Z4yyKuxZ7A0FxRafq+7lbqsUUF
 wgAZTI3U
 gannZYBBitcf0Ql4v/nmOHaB0OI95XUPlhX4W4KynkEuhb7Dl9LhByPbQ3RpeTkN1Mn9HZiJOWfBt/1AtqqtIgDXJS6aut0BniLXqp86LNjJE1SPdzKy4DjKTOUrChAnZqS/SFYOnOnkufcnnaY5R4mKiWdwNHFDOYvbOt+HbtqCbjopseio4JFMLoP+mZncnW++ntmm2fDoc6k7FM5FtWop6PJLc550drZgScrN1BeEA305Fmj7X7w2U7ArGho+nwaemxDnaaAXu7tNfpn6HYjFUtIUZpAl6ASdKXCgt9HY4BMo9PR0uP8yYZI22LBORDAR4/CRbgWLilJuLYY7CvgGqPclwqWkN2qJOBHh5hc4nhLKHhU5UIPxLAG6QD4WuPvGC1c+x+ut/uB4t60ZlaL0XsxQbldXnVAlonXRLhUt5cMeX80N7LOG7MzKztcI8nJGRpnrARs3DoLoHGRTdluc9xbxf/diAyYjW9fqO+jVffG6xyh2NiKJ0sKOxSjD+PvcLzkO5BN6SiqHCjD9j3DEdoYusIKyNrBBAhGbVQiQauBE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If create_unique_id() fails, sysfs_slab_add() returns without performing
initialization of the slab kobject.  Since sysfs registration is not
fatal, later kobject_put() can access the uninit kobject and WARN when the
cache is being destroyed.

Found by Linux Verification Center (linuxtesting.org) with CodeRaven patch
review tool.

Fixes: 2420baa8e046 ("mm/slab: Allow cache creation to proceed even if sysfs registration fails")
Signed-off-by: Fedor Pchelkin <pchelkin@ispras.ru>
---

 mm/slub.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index f6720b990148..6335fa54f473 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -9845,6 +9845,8 @@ static int sysfs_slab_add(struct kmem_cache *s)
 	struct kset *kset = cache_kset(s);
 	int unmergeable = slab_unmergeable(s);
 
+	kobject_init(&s->kobj, &slab_ktype);
+
 	if (!unmergeable && disable_higher_order_debug &&
 			(slub_debug & DEBUG_METADATA_FLAGS))
 		unmergeable = 1;
@@ -9868,7 +9870,7 @@ static int sysfs_slab_add(struct kmem_cache *s)
 	}
 
 	s->kobj.kset = kset;
-	err = kobject_init_and_add(&s->kobj, &slab_ktype, NULL, "%s", name);
+	err = kobject_add(&s->kobj, NULL, "%s", name);
 	/*
 	 * Intentionally skip kobject_put(). See commit 2420baa8e046
 	 * ("mm/slab: Allow cache creation to proceed even if sysfs
-- 
2.55.0


