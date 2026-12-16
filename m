Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EECED606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=pa6in4xs
Received: by kanga.kvack.org (Postfix)
	id 224E66B05B1; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FC8B6B05B2; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 139396B05B3; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E963C6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:47:55 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 816E612049B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:47:55 +0000 (UTC)
X-FDA: 85549823310.21.41FE309
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	by imf16.hostedemail.com (Postfix) with ESMTP id 91ED2180004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:47:53 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=pa6in4xs;
	spf=pass (imf16.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.162 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru;
	dmarc=pass (policy=none) header.from=yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797425274;
	b=r/TuB5T58bwpZegjldWguGv0JkFlB4rUO50jeNSFsa9V0gtXS8Id2kYYz7yxTxODUL+XCM
	NV3sqATy5N69TdiGC3raDoBB83zpqydCJtzNvQ5wMEehQuIOdjyMSdgPH6hzZhwnAtNCgg
	hKZ2Ahezw8f6KupccBozDC+sjOobiV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797425274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zyl0pFX/EWExtWYie3lREA9jfuEQXsJeHNwgX7HeFFI=;
	b=RCfTIjuQod8QKme9YLz+zyeTZKW6xm0R3iHwudAVpaCvhM9o7hiEtm39WajYRZeMlzE0rQ
	KA+BQHssH0JFfhuBtyP7siT6aoOezEQdgIP5+w4RNuVhsbFd6We+xIphgI7q+JtlIBkzNF
	fRvbD/m/I9QsdoKBgmVQhU2K+spODlo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=pa6in4xs;
	spf=pass (imf16.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.162 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru;
	dmarc=pass (policy=none) header.from=yandex.ru
Received: from mail-nwsmtp-smtp-production-main-85 (mail-nwsmtp-smtp-production-main-85.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id EB7E9C01AB;
	Wed, 16 Dec 2026 15:47:50 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-85 with ESMTPSA id clYVRWRcGKo0-DK6Kf3Al;
	Wed, 16 Dec 2026 15:47:50 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797425270; bh=zyl0pFX/EWExtWYie3lREA9jfuEQXsJeHNwgX7HeFFI=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=pa6in4xsdQLfF0q9bak38/8LzpXAzNEsy2ErpbCzxqH5owHZbq/LB8+uF50pEMFWt
	 nd3Q4PC/8i5wc4zAnL0ijqcLOAxiXqmBQgoo6QdCLQPEeiDFV3MO541/y7mxkkwKnQ
	 qaUc4/EIgpd8emMws6XNyakvJ1LezSNBnMc+7wSk=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Breno Leitao <leitao@debian.org>,
	linux-mm@kvack.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v3 1/2] mm: kmemleak: pluralize messages in dedup_flush() and kmemleak_scan()
Date: Wed, 16 Dec 2026 15:47:01 +0300
Message-ID: <20261216124702.213160-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 91ED2180004
X-Rspam-User:
X-Stat-Signature: mhqxqoaa3ttgokjeniwbk4dyxfkhcfue
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797425273-177176
X-HE-Meta: U2FsdGVkX19OKcn140gtpjxa8uirVq50asoB/CntQL4s01rZFEzMwCHEpFMYHcwndsmWdV3XcRqG9ybk2M70BRR0FLFgSYmsvSbwQ7rEEMfV6WtL2Raw72Nwe6Fc/ZDxuvM0qjHEYqfqDeZlMYgo6/2HvfCCXnTiDXhJ2pTnID6/CIiesS41Yf/xgQyQrSGhrZqJjpEMYRvGDHqgC1oOeaHl5r1/Or3eNNpiFI4g/P9lPV9SBB2Iyf9dV6Cv9QOl3SvAfe4q51J+C/WOYGwoL4oU4PLxVcG7eSj+247PcE8nRoZT7hfSIzuGmZ8QlziFPbGZzqDcwn/IPuvcPJ+qoThLbYjV3rKLa7qwwbeJI6P8oxN5LE+qR9rcv0+W0Kn6QdyE2x8+LSbLFfsTjVnC6XHKASzELXwKjPLgf9i8ZaEkYNCu5b9pd4xs2g25ET40R9eu7sszpVNVNVRs99axJu240DL65aFy4Dk7HZOs5uwxmz7hvL4adl6kZ22iefD+NwFsskScvIvBB2VTqOujPUMmUj89r/t9bcRSS0A/J6aJWqfhYtyQ8KVKWbUhywRfD/nOtscQhj8vPuJ+yf0EER3tlViyUmpI+inC8wRrC9kMLIv1vs0H0lBHJGIFjB/PrkY7ZWrzkin4dVwA7TgQ/1ZSqII6wgfwMm8walaJGHqzemNMMmVNnB73DoWJzf60DxetonxOSe/ITA/6HxRfVMaFGxLIgjBECLjV4GdGOYes0mcN7gU9Z1V/eiaybA/nVkgAyyT7l+4lGUg1zrKYcIxZjA2lj5tJ7wwLHWSl5VHphCPTpFWZLtXDkjogA00DAdneVAO8Hoi/IOOvscb5L+5NlRAUAyOrGR8Dgy4LbUbBhx/6Zc4E9WXzEgGg3IVuw7ld4anIypTmSHnDkbjfuHGIsc8AObdUaNsZVzVzsX2m1K454fH4YCEylKVyeGoFFEc7+Yjddv2QNprOPsc
 tkFjv39E
 zfAkvKv9QerEesTdZF9Uxr/lCbuHs4PxOsKHkl3XKOcBT1exMlzp32dBSUC09IJSMsmUvparZwdTpPVh+2wCRHMYehepFGIXBwuyHsDDjD25SbdB1IFnrfX7WQ1ue0DFhtPqBhk9jKJEa50zvQE89IC/zRcetFqoqnl8C83yQTdYby/jFpWdzrMJHRKG5d1jKgQ8FkICLugM81AZfjr1lVVq+vS6256Us9UKZFpdZWdwlCEYMIzuCUeTbecqxWRzq8aQ9YN7JEwPi6m+Zna8PjVuJXZntmk1xZ6BgRf4660bHylF5MYnirR3S7l3TAHx+LAn+mDXzWylYBmNeiUsUS7llUbPjMH15D8KE/cZsCNHDp55JPat1BS0kvlT2wP5ewG4knQ0ntQffgfdgqucTZKf9vAFEeVosSnjflW+PF+yksUcUUeVl0odar1kSKE2ITBaEYkaR8pT8ol5tuLyTX8oWT0NrHz5qyp68GnUjTb79PFg0WYAQGLJGORWH3h8oWCx+nJlp4Tx97Tkw+RCOvsCeqCtULZ4rV90aS+ur+8slqkv1Th0YpcJARsYKWQomWOvmQRlJst5thyhxANcaiUEghI7KvOkHkoNmIFxvuDhoeA3I49/ybQ7V2UEts7kVdQ6/QaohQK20RK9Wo+Oc2CKaYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the convenient str_plural() to pluralize messages in
dedup_flush() and kmemleak_scan().

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v3: unchanged since v2
v2: pluralize kmemleak_scan() as well
---
 mm/kmemleak.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..d73c922854af 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -89,6 +89,7 @@
 #include <linux/err.h>
 #include <linux/uaccess.h>
 #include <linux/string.h>
+#include <linux/string_choices.h>
 #include <linux/nodemask.h>
 #include <linux/mm.h>
 #include <linux/workqueue.h>
@@ -1848,8 +1849,8 @@ static void dedup_flush(struct xarray *dedup)
 
 		print_leak_locked(object, !coalesced);
 		if (coalesced)
-			pr_warn("  ... and %u more object(s) with the same backtrace\n",
-				dup - 1);
+			pr_warn("  ... and %u more object%s with the same backtrace\n",
+				dup - 1, str_plural(dup - 1));
 		put_object(object);
 		xa_erase(dedup, idx);
 	}
@@ -2146,8 +2147,8 @@ static void kmemleak_scan(void)
 	if (new_leaks) {
 		kmemleak_found_leaks = true;
 
-		pr_info("%d new suspected memory leaks (see /sys/kernel/debug/kmemleak)\n",
-			new_leaks);
+		pr_info("%d new suspected memory leak%s (see /sys/kernel/debug/kmemleak)\n",
+			new_leaks, str_plural(new_leaks));
 	}
 
 }
-- 
2.56.1


