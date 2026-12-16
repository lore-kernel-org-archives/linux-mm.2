Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EAA7606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=xGleggjY
Received: by kanga.kvack.org (Postfix)
	id 6F4F76B00EF; Wed, 16 Dec 2026 08:32:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67F016B05B1; Wed, 16 Dec 2026 08:32:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56DE76B05B2; Wed, 16 Dec 2026 08:32:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 34D5E6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:32:02 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C25C31609CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:32:01 +0000 (UTC)
X-FDA: 85549934442.22.A7796BB
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	by imf24.hostedemail.com (Postfix) with ESMTP id EF051180011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:31:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=xGleggjY;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf24.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.162 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797427920;
	b=y/mGmBCrKZVWxDbw2gVr+S5XAin3n8xYPnhiiGifBsw729ENQqRtUtmqRzPaJGpt91wvCa
	G6czzt1SuZW+t/kxU1Pg2/vRBX7k+ZTe3bsmWvwdwIfxfl5OrbjSizVRr6hs03OLeBtqDE
	SsIqVPwgV8EOgBY0/GoMWVNnL1caVkA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797427920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+zOPSVyiX9LfhMlgQFs4ii8tNN737LdRMsY/bwpFOzU=;
	b=4rEUDsfNMyBUGg0lmIEli7lXY7lsHSi7HKt12YvxZV8RNDpGj6if3yUpN4Bsls/Rh8mRFJ
	Y/9WK5MXJEKdeG3etg0JnEyxAFj/isNnqRznNLiDEixoSkn0szf1Xt1eEJMAs2BA4i0/zC
	FZfOJZdV4rZhN2PuG5VhzByGOoler+A=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=xGleggjY;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf24.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.60.162 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
Received: from mail-nwsmtp-smtp-production-main-16 (mail-nwsmtp-smtp-production-main-16.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id 96021C00C6;
	Wed, 16 Dec 2026 16:31:58 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-16 with ESMTPSA id nVZne2WfqqM0-0A6ZydhF;
	Wed, 16 Dec 2026 16:31:58 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797427918; bh=+zOPSVyiX9LfhMlgQFs4ii8tNN737LdRMsY/bwpFOzU=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=xGleggjYwXneFsLaoKFMo6bCXdyJM8U9J+xPgJ9d3knBaP3GFxYZp78MP8vV56XDL
	 iM+ROeVJKN+VSIS0JKhN4Be2qsD1w4gtHWRXth2CQlk84MRDI5aW3d591Pyua8zKoK
	 IdSHz9M25vrtODOqz8KEme8p8bEcQ3iqheRxrgF0=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Breno Leitao <leitao@debian.org>,
	linux-mm@kvack.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v4 2/2] selftests/mm: adjust kmemleak verbose dedup test to match expected output
Date: Wed, 16 Dec 2026 16:31:48 +0300
Message-ID: <20261216133148.213897-2-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216133148.213897-1-dmantipov@yandex.ru>
References: <20261216133148.213897-1-dmantipov@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eku9ibzhtbt8ya1pyniegichih4mrkya
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EF051180011
X-HE-Tag: 1797427919-895116
X-HE-Meta: U2FsdGVkX1+znkisTZvZebUiHsYfIlndMXWrx4HUZyelKB8QRLUJnnVWQpBLXn8dEu4gXbs/oxHj3eukjUGX0gyA9d9bY/mBEmr4NZ9CCMVI5cyM3A2iuupXPn8KAISPhpjOHt6ju6LTVLHnXViPfolvf3u9hIGDnzcghqBCk/pCACAjzHKYQ6dpoREahGx16stEzTzcAKjo+4i/AnPYB9ESSVl1ol/gLtOXGyPJ8Zu0VNbJXfU0knZJGdcNb0UIow9Q0lm7lZ6AfV04jnggJlMlTSYM71qwvhQz2fBZPruUDA3eQrbHK9Z9QyakzFOdD43drwEevbgut6GS3cp2lQ3B0bEc0IJ6Yd9nYpkg7L+QFJTY7t90CxSpljN9RmfkpAcnD7+6HzOy45uS4S/lTqAEzeg9HnHYBK/kwJ59eDtNS+YkL0lcKeMCvcEuWnotSC8DH+uw4Lw675tZKWDNA4wbJJugke7q/oXHUE9Q1jeqqSIxL1ujKIGFsUGz8KlLQDdjbyqNCNFiuv7IrLVGJ1tfS8T1TUDqNuM/D0VKFybdTzlY7CAGmXdH/EHM2L3DhCueX5BvL5KxifBGtpTHMwL9GDIxjw0UH9Lfg9VrK4IJghfRuXrWam0GjuyRp4e28auJw/MI4SjdOTopX6y3hVTNTD+fuBMFQ8q6QCbWq5X4Iz/AdkTPd+OLGSRakWq6zAUbqANtFIgEA3LfyYQemMdL9T1mRKWlmyeyPlfEFIqsUOKKjBjddKyVvruxSHJY6nWZq43JDNLaGujWj7vYcJmAcZtfakbqbJDNXQCG0eWVeVbG1oMZTWR1mDHjZ9DYoJ+bz9EvdCxYKL9+i90W8gM8lp/dTQyMHfjUFEoGTE703A2P1+DBYfapLFsqnZBKpxHqvmsi1ep251BnCWMSHMibIQmTUxBfm9m9XFx1kxCqtpit4YypSWr2xmEaAefwIQRUgG5mjme9WTRB3ak
 RCxfcdM1
 2LkW5h4vj3BcUYDyf4/zLLVRRQRMPGKeL5Uveg6IsIE4ahkJjr08HxsgDLKWslzsR5bsfsQk6VBaSJSe8aVY6mS/yFjWZAfVgOewmOMOZ7sFUKljiRmwQqzy8KKBCICNhVmK5lu0py560PjOM3/wCexRfrbqSqaB3tngo5Ag1LK2yShY+4w4xiX87PEK/5DmBKW/pS2LR1u59u9tBdmXDtPYZlANMfygzmhY1qfdH4CdGCACfwPQaGu6AKGKzUMnqKhAzNT2rf0LVNz9JCI+t66dmooNn5LjQEWLumcZBqNkAZuRDxxsX6WVRe2/mhW/sakkEUBoFGhU4DnnsOoWg4fqaYSYoZ3OU+jwQFH/4lOgTScR7SaYBjYgkrQOwievuDj3vlEm6R6MeBzhK0mBryTC6ThYidc4YPh0tyqTO5EzaE+8Q0FV21t+CS04U1OlPnfU6p42oPtbTUZjlwJDLsDLiDz4WbVuus7TxT8QkpjPCiTw7d2xl03WdPFt/C8jhrgjvp0K2sH+wnAWcFwvBOoXYnB6G1km4dA+LYqUi2oWSNIn8P8GOdTag3iPOiRIrVxIWmzYgJ/kdM+4nc2apXYFkIQK72veQPvsL8r5fmPWeU2A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adjust per-scan verbose dedup regression test to match
pluralized output.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v4: adjust violations scan as well (Sashiko)
v3: initial version to join the series (Sashiko)
---
 tools/testing/selftests/mm/ksft_kmemleak_dedup.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh b/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
index d01950244490..a7d9f4d3ef43 100755
--- a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
+++ b/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
@@ -174,7 +174,7 @@ violations=$(echo "$log" | awk '
 		delete seen
 	}
 	# Scan boundary: the per-scan summary line.
-	/kmemleak: [0-9]+ new suspected memory leaks/ {
+	/kmemleak: [0-9]+ new suspected memory leaks?/ {
 		flush_block()
 		check_and_reset()
 		next
@@ -213,7 +213,7 @@ fi
 
 # Count the dedup summary lines so the report distinguishes "dedup
 # actually fired" from "no same-backtrace leaks turned up to dedup".
-dedup_lines=$(echo "$log" | grep -c 'more object(s) with the same backtrace')
+dedup_lines=$(echo "$log" | grep -cE 'more objects? with the same backtrace')
 
 if [ "$dedup_lines" -gt 0 ]; then
 	pass "no dedup violations across $SCAN_COUNT scans; dedup fired ($dedup_lines summary line(s) observed)"
-- 
2.56.1


