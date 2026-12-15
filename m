Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80037606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=G+oOXxLR
Received: by kanga.kvack.org (Postfix)
	id A32AC6B05B5; Tue, 15 Dec 2026 07:46:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0B876B05B6; Tue, 15 Dec 2026 07:46:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 921C96B05B7; Tue, 15 Dec 2026 07:46:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3D3176B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:46:11 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B2570406D0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:46:10 +0000 (UTC)
X-FDA: 85546190100.24.CBE8D4C
Received: from forward105d.mail.yandex.net (forward105d.mail.yandex.net [51.250.60.165])
	by imf31.hostedemail.com (Postfix) with ESMTP id C0E3F2000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:46:08 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=G+oOXxLR;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf31.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.165 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797338769;
	b=WCfulD6mvnypd1gLR7UGogkWeAjsAP/Dnp9fkcbGbRSRAE+85XXvROvZ2OVkiOlumAmTdz
	vrO4XAZv+ueKQniAGIiaPHOdX6T+xax3zQWb7lGccjOk4xmrDgfZ92E7wh3hNbsyRfk7XM
	GGUmXDv4RRRzFjVSlsf3dgqOV0gaE34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797338769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=S8hiRW7IItm+7Zz44KqrVV1lOgZ7bgaQoGCQINkWCuk=;
	b=L7tlQFtSXjrYqKNhO6J6DnQU6UaZGNXAARpjGgFbahVuSs8p5LzgYN/g0rNACYuJOF+iH4
	erxvEQfTfr8XsZh9GH5Cwt6NYTY9tx5x9J46xiYW3uzWZ7oLvOQWafh3UZDiftBX41uUYU
	rnonhR10ajxx6b3mxX6KG2Ie/BJzMag=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=G+oOXxLR;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf31.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.165 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
Received: from mail-nwsmtp-smtp-production-main-63 (mail-nwsmtp-smtp-production-main-63.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id 41C4F100048;
	Tue, 15 Dec 2026 15:46:06 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-63 with ESMTPSA id sjXGZ9GXIqM0-rOhPSDS7;
	Tue, 15 Dec 2026 15:46:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797338765; bh=S8hiRW7IItm+7Zz44KqrVV1lOgZ7bgaQoGCQINkWCuk=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=G+oOXxLR6rsxKLdEfrwym/9KrV9AO92UkMz4SlGY8jZ7DAKnquk/1z16Ptv4JEXUp
	 rNwcEoM5+ZSrXMXmODJK5zgVilLUc+yDqA1KoUG7Rh5pmQzA2yjOB7w/ggchjyX9vc
	 qYB4kPDumMMKRNZLjDzLs57yy7L9fR/PkYuOsGkw=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: linux-mm@kvack.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v2] mm: kmemleak: pluralize messages in dedup_flush() and kmemleak_scan()
Date: Tue, 15 Dec 2026 15:45:53 +0300
Message-ID: <20261215124553.166290-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: u53jw119tpy7nimey7qawwjhzowbzn8d
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C0E3F2000A
X-HE-Tag: 1797338768-474073
X-HE-Meta: U2FsdGVkX18jwJGKESiqF4FrzedLlzrE4HxEd+PZaDbVFd2Mj89+UttkrM6eL7TMDpfGDqQu85yPjMmMbNefn2pWe4DqW4z7RsDD7aeWD3NjW7TpYTH5g8U7Rhs4l6WK9CUtYnF4JLO0b+ZlOzCAee/HDoqm2LoCqMd49w+iwKGWxb0pDiRf/ufJsw8n9alsXL18/WpK9ANk6yi4bEGyRCAvbeSnMwkuOXZgBP0n+rKml8pJPW45GPRTmylR5edoKpJakyD0mKROktVlCBizYAtvGy5rFV4ddnI71AGZdTOosMElTW8+MmmVyQHSDI3xAqjmkYBeDumMGG5gHXVWXFTKMXqtDIMe4HwthFKZh5IIxzrqp0t2/ilH+twxezGGsCjO1+ey3UlgGsKKQuDvtDzoEiw4zIdXEnDCKikdws54ZTrv6UPKnkTgRoSUQkfMd8T3DfAu5cMlOg3+69xC3tcqMuNEyHnNtUHWxKoqUaV1gLhaFkKOQWpatuXpLtQ9OE7A8p4Uy9BrBjQ6UBp3lWyhjs+JgAIqy4LZ712XQRtMX1iXwsv0vRIhS0beT9B96gWrtARWioH7yhrfn3OBRhMoiSaIfVxF0+010OwACrIMd0lUv30/ppZP+C2KJdj77Qvu2LpvoRGObhIiCFLJ8r5LDYC9vLbEWprqifgtQZG5CjtmAtDR/R8p95BcD9bEufi6RQ5dKeH1izUgprRwx7Qr4qC76sICyaHmwiZvvOgcEDudvVa6ibl1fCE4n3RNqSp34L7HI+GKpOtohO/5Stw6Qr0mCmoCalFGRNRIvCzYz+UufLo+kFRM6Pp0qUSEZm79qa7pZXmGp4FdfOZVqo6W1XWQhCkT3rLHB1sKd7/1vMBTThJAS4rhOpFtvBwB03N19K/9qsFrtf5LUyqcRIOBUyDrG2owepLYQNhCIDC59Vj+ROms5Uf+cqI6dL95wju83D18n9K1VF9BagD
 SSnTDeH2
 KPKyyO6ReqsEZPdXND1ZqK7e60SAViuqsUco6tFjLsnriG7nnFSFzqCSwyx/ZTab5HxFCOtza6+TzGebq1Os2w8nVf3a83/IqgVgRa6nyLk1h9Ct1RrQPSYcCj71YH9WMujzcImauo8Gscz1YhOSEYa4WDH3Rbn+374CMITK6IyR9yM7vfsmeL4+IOLOLRIy2M9UbDDD7ZX3k0WYWaBSCeGIyf4wv/xOdPG0G5ZiRnEal7bChLaDP7TV817r2dYsDCMrz3Trhxkao5MARck7TTH9MI27b+zrUMoA9qBXZPr/h9eDS6eRF9oXd1XKcFAx0wFKxeKYTHlj+5wmDhH6AIa+SZlTNt3iopf8bkhgsrgwT0dxubEX5mNWsTZYjWH0VlJVMUp87LhnxYTrkihIH/p4paAIkuBs25UZbTxVxRMM21Uq4TjNgyPggqHV1oNZ+u9HOzXwkhXzVPLaSND0yF68QgxyirKvEd1mmTOj6AYJJLFNhcpPn6b4HPsn5TRx04bWasvyqaSAcf5ubkHXRM9M/DToL4+XbPuZiaEmkVKFMMXVT1EXbiRSU793qq6KIucKzLPGOZqpsbLehim3rI3V5JEttcACy8OVD+h8XqQ6XDtnVzK5GS1VUYgHYMsazznG08vLTYH+TKneR5UvdJDD77w==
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


