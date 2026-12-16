Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13790606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=YPuKtXel
Received: by kanga.kvack.org (Postfix)
	id 5BD036B05B1; Wed, 16 Dec 2026 08:32:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D1936B05B3; Wed, 16 Dec 2026 08:32:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36F926B05B1; Wed, 16 Dec 2026 08:32:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B36FA6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:32:02 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 88BA71609C7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:32:01 +0000 (UTC)
X-FDA: 85549934442.22.17EF90C
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9BD8D180018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:31:59 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=YPuKtXel;
	spf=pass (imf16.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.162 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru;
	dmarc=pass (policy=none) header.from=yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797427920;
	b=Q5luSTHwxaZtGQ7eWOK4QvZ9JWc1LPMBtan+tYmEYnSWSnfLe5djKuREyZfwmV9dQ8q0jo
	oq8mptsaTfIY22GYap7xn3rG9gLNFyaQX45Nfki64VX4pccPANZaQocEX+9WH+O845xNbN
	sCBs+/nGeV+2HSGBYc6E2pEQ/zvDZJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797427920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=oeDTJAVBsZprE3m72lLBGEv1e18HHDKPPC+O7gEbp18=;
	b=QrRh32wplKVZ4ubOUrBg7ye6ix+FzcADswLiDlZuD3ZyQgh94qVT4kFV3d+PrObrunKAOL
	vdPY7c0V684B+eaS0XVyn9LZIXSOwQJH3rl4xYB+/POzBEeeHV8WURmYXWM4rh9YVTJLX8
	GbMtxlZXGwcNLLv6m3uNH4WDNDa+hPM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=YPuKtXel;
	spf=pass (imf16.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.162 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru;
	dmarc=pass (policy=none) header.from=yandex.ru
Received: from mail-nwsmtp-smtp-production-main-16 (mail-nwsmtp-smtp-production-main-16.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id 92FEBC019B;
	Wed, 16 Dec 2026 16:31:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-16 with ESMTPSA id nVZne2WfqqM0-whakRbQK;
	Wed, 16 Dec 2026 16:31:57 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797427917; bh=oeDTJAVBsZprE3m72lLBGEv1e18HHDKPPC+O7gEbp18=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=YPuKtXelZWBVrQ6869tkSc0d6Wgk103a4ASyiT1rUf7ibO45b+bMt55hQsELfZg+2
	 jmg1q89leGWXqlTvC2loQYWog2Wm5fgvHmX89gIU+vn+RAX/tgNYxf3WvQjmotfPGq
	 ASep+H+IXZXIF81qktx9WRzObRYMRIGLyciRaQT0=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Breno Leitao <leitao@debian.org>,
	linux-mm@kvack.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v4 1/2] mm: kmemleak: pluralize messages in dedup_flush() and kmemleak_scan()
Date: Wed, 16 Dec 2026 16:31:47 +0300
Message-ID: <20261216133148.213897-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 73hwwcre5q8xoutf6p5xdsruiakscemh
X-Rspam-User:
X-Rspamd-Queue-Id: 9BD8D180018
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797427919-163346
X-HE-Meta: U2FsdGVkX1/Qyh7ywrOxqXXJxKf4x87KkYpfF+kiEfvxKKudU0aa5AZ2meWn7tAqyXuIZM913YT0rDFQ6bf6MVz9Uctv1iZCRiFh4rViJkwMef0kO9rdLox6AGT4EQXAEEjtmOpnom6HAXlsC8JPHpHJHi0vBQM6MkceOUyDJn8y+CLaQ8+0Mkc+uh6LS3UsHncq7qTFg7pyzSB7gYDdimtrqlrC3mrpYnVIZLykrA3wHbttNKKxQxgpKttrBKFyAK8EwAwpO4rZBiqK/Ns2tMONRisRW4paSlpEtuig0Dh6relzArq07LE2UFAros/q8DXImsT3D6D+xftMU4JDDyAMce3mTtjYKbRYrv7eRZpFno+f/cr5UMek0XttwqW1VnaQ/D7qUPvbLsaVBBjjtCLhvdBzyEaxC7phXeRjeaq3LDL/4PdBdhwuRKVIkMiGIQMSvDX7Dlj9aSAHdrCr0/VRZlryVG2NiYvs7lKFrQW+CiDj5Y1XRBN5KJIH835H6hGM2Dln1U/5MlW+kXofbvaBVFZLTc5POborhrKoDTjEi3QQFT11/PmWj1O6UzRCXaLhSZIhsfjsTmLJ0fDLJdqn0pzxNgTX6oH6ORbk2nvu4V6Y6hiE1rv/oyfjfs4Y1uSw9QnOwIaG1F8GDSTmo9V1+X6ZyU0Re9ih7219AJeyvh6mLiBWKFQU5P2PJN4JvfRnixtY20tPLIlcpmrWAmX9SeR4qJotDeR71FgHBaVSxBjxLxJ5M7CLfZ1leIxi5UO7K1nEnHSV4e/YOn3ysqirzFE7vK3vpYYPgQJBwbW3N9QEPrEEsRVhEQ/LFplEhjtGfrvZdMjfrQgGMD7OJ9ETGbKhkTZgnRq4/27JwcakjSEdMhqBILWgDW60MU4eUymPz6SXpoMtt3jyArg1wpljUUhP2CBSkwTmCAzIz8UFkypNa0lTMlBC5A+wqnXxUrk9yiBo1v++uRI0rqf
 y99D4fEb
 XcjEg7b3T8pIYCNsI2OXawNSjnXFhYXZ+PoPGjG9TRThQ3m8Wmd0VURoooM3PSG/p8a7Eezri/Ycs34npJ4qMlxVwPyd1oiNJqb4TuDIvssG1827OmTojbWc0jg9eqVdtBdrEwr7uXTwFppPC9ImNgoHmtpV4WfzqHGZwZk6glqb5Y+bLRtYBmmAwxwBiLJGNAAlmTwrwzzOUZPo6XSkuy/rGmyeppuFtz2V+lgidx9EOyOvDNrhUx0SEcv0Ax0MmiWKKSFFo0HPr9cme1DJByzZbNKv5S6vWkbrLy/X745sUXUUZnxWIbdLfbKePzukaKbHyEhrFOs675gE8rqz0c8ZSIJCH6uYpsZnWxa32JcDbJsh0rFjSeVSRTNNORdZzgyZAW3i9znQ1/zRDt84TBvcI8GEWaqPhcfFLtcTc/XvA6+kNeFe+B6Ho+zG6OnJUjjw6p7HRwwEBgANg72VbyDCP9YmXuWbUtnm0aLo3ABI8ytc2DV64Rs6sSfzbfhnvy8XIXXQtGmutnc/oDBwCmKj8NrNEO0uv1BaXfmCACDYxOZKVw9HXkhwpHVXD/4xcHCQ/+ExzU3MS9v42HoiYnngD9G2zQ2o+eTMCaw0dEp06ZIfLFiJ/C3K7T7bFTETcxP9vzjDX/QWJjaW6s233QK0GMA==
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
v4: likewise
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


