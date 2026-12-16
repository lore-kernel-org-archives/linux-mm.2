Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52222606A337
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=H3HzvMUA
Received: by kanga.kvack.org (Postfix)
	id C5BB26B05B2; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE78A6B05B3; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAF1A6B05B4; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8E7A26B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:47:56 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2B03A12049B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:47:56 +0000 (UTC)
X-FDA: 85549823352.30.BC29241
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1EF63180005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:47:53 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=H3HzvMUA;
	spf=pass (imf16.hostedemail.com: domain of dmantipov@yandex.ru designates 93.77.172.69 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru;
	dmarc=pass (policy=none) header.from=yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797425274;
	b=G/5cdsieoQGbFYLgay16IKokwi1rGPgBNY5epNVhj4fl4fQfR/nrJ4tiWEL+0u4zkz+JOz
	GKEQe414Xxts7oYrUNP0UESglzbXhCpqqt9qkoT5sqVLN4XAZDw8Qr0ZI/D8Uggc3+EyuB
	WmJc+gJ/QlHFw8e59iiZsqYdNMf/g28=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797425274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=otetC2dGAGSD89xlXTfY4k2x0NxW1OIFZEFIEFV4hFs=;
	b=dAJMg4BkOWlGuVppq/S0+Kos2i0WBwpZlwNNPnkiRJ7WYvXMqQGLRwLIWKhUwvI9nJKksh
	qdwCQ1oO26vpiWfaTaMwP/0f/UaOE2fDlRKsqDaoFsTJ4rmVI6/yw/zcLqIF0BEGTpQc4n
	yG9xx+CF+XHl4DbY3rpyOZ1eRP5t9Yc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=H3HzvMUA;
	spf=pass (imf16.hostedemail.com: domain of dmantipov@yandex.ru designates 93.77.172.69 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru;
	dmarc=pass (policy=none) header.from=yandex.ru
Received: from mail-nwsmtp-smtp-production-main-85 (mail-nwsmtp-smtp-production-main-85.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id EA1BBC0866;
	Wed, 16 Dec 2026 15:47:51 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-85 with ESMTPSA id clYVRWRcGKo0-oWX8zuk8;
	Wed, 16 Dec 2026 15:47:51 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797425271; bh=otetC2dGAGSD89xlXTfY4k2x0NxW1OIFZEFIEFV4hFs=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=H3HzvMUAhNXOxc/CkHRnBetWwD3rphCGh6Q5hU9INL2o1vzhC7hjT96Ucy5nLPiuu
	 WXfZhKodoTLFVstqVm7Pz5KD+3rrYsDAD6qxTTnUnLhfILpk+d5BKnr6YyS8xyfyec
	 xtHKq1QIYmA21UohjqAnef4qUiH2JFJCkF1DGk0I=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Breno Leitao <leitao@debian.org>,
	linux-mm@kvack.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v3 2/2] selftests/mm: adjust kmemleak verbose dedup test to match expected output
Date: Wed, 16 Dec 2026 15:47:02 +0300
Message-ID: <20261216124702.213160-2-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216124702.213160-1-dmantipov@yandex.ru>
References: <20261216124702.213160-1-dmantipov@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1EF63180005
X-Stat-Signature: x5f4qb59eg9owrrkm7c9zxp4y7kmhrh6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797425273-790011
X-HE-Meta: U2FsdGVkX18EPw+ZAFdoWQPwc+SRg5YPP/ibi+gaBdnPLK2SgL9KNKK23Nqpgi1jfEF4PymBOVyzqIiiHm7AaGaEErrcijNqA8IAt85vpzihQ8TmfWeoP0hX4hi8W88eHuiVptkjQgfXz9JBuzrZdnGWJnmnTBg3aNirlm+YSVje9NUPtNncXCkC8UcTI/opbgxmpnH9xunUiKPzVsx+wjYbjqOk2SOkIaCU3c+z1CneD90RrtpZXQjp4RHvKfpdBz08eh3oy+kxwCzatCyMD63ArAFMLAnQWj1Nwruk+8d1rPhORFLj7NMDIoga0ASf9MqX+F6hVD7pRynLVvnhQoAiZYBvMpzH0ASk5s8nB7k1bsnWtPNA8lJm35KiOMezNWXIxSt4JjCe3mqsJkx49sSiXiCvSaaWGUZsfCr15Og4yDndRpgdrl/HmIEwzpdLWmqSOnXksQjkzh2zISk475icvD/kYsGn4K0K+0jFI1zmIlnHc3u0UOjx2adstT8tW1eBynsG11KoJqbp7IQ2D5gt+CN9BqawCh/gairnJadW/kobnW3XnSUG17wlROrOpCJv7BR0iCHAxYo65JhQFXzkbSWVtWdIODeJCJmd87RdntQyvRMsRVCJJMUvZnhOSN6xAM4xM61fii9GBZcAzPcY9iRVW+dnU19AW1/A/JBO6z6loFN+WXU9vnPrEAQrInKiH0uLwdYyUmCNaTfFbTlzVC+Zy9Rv2PHAwVSHyXe2hzvT6UPpOf4C0C/G09+1GN2qgcFIKZZkVOckKmVJHnlpcdL4fvF3RXDtq6XFFc3MuhCvzYUQ7DkbjiL/k6tpu4RhVGJL+Hk4JV2nMlAfzBwI16HEZphXm93mlclHuM8xCXRwJzDRZ+WHEWZ1Np0UfPtvWZulo+RgjS4uJV3ZtgabIl1TnDQvvc+sAn52xMWe8oh/pQ047gX27n1ZNyv9fWf23pr291miPlXHpoL
 AAivMqEO
 rOM+KaOS8theS1Kff95WqqZ3JpcUTApgcRUTxS5sRUvpezx+weRSqdrrqICErWh1kwZU/EIxUYFwx4xZ8GcknBen6Fn94TQGl2ofnjSSsFDL+C+2f1LbLu/jm1xIjR2wPHZPMB12PCnJ9kX35SsddL15sieYYT6eeXkrF78FQh2ApNEYj3IqRz00GSG4Q3+2en8KmYj61zL8ZP/ck5q+eMnLnwVAw0oJYwJAwYmL7JCurlNgV1k6TDCB5pZvvtaqrKQCTpvgpYEVpIt1q36O5bUooho8eUH49X6WHBv+PdELEt874orHSrqGmeOHAqG70rY2ShSq+WAv9rer+I1L1V+HQtv3OCTlBO7GNRI7hgbDySLF92kGZQ8AyYg26EeYi/X8uOVYYNZKBw24VjFZqIz1qBUzg/3K/IJJD3lGn4JWPAinu9bl9GYZR9eCq5bepPRN2FbSQESsuqQaRlqZGrYcrAwpAXOFk5iHGFmzFf0X1j8eSgaduunwjRIXxRHA8BzGrP2A+AnTIeM7Smt7N0j2pK65ntHOU7EuJ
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
v3: initial version to join the series (Sashiko)
---
 tools/testing/selftests/mm/ksft_kmemleak_dedup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh b/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
index d01950244490..256f92a0d59a 100755
--- a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
+++ b/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
@@ -213,7 +213,7 @@ fi
 
 # Count the dedup summary lines so the report distinguishes "dedup
 # actually fired" from "no same-backtrace leaks turned up to dedup".
-dedup_lines=$(echo "$log" | grep -c 'more object(s) with the same backtrace')
+dedup_lines=$(echo "$log" | grep -cE 'more objects? with the same backtrace')
 
 if [ "$dedup_lines" -gt 0 ]; then
 	pass "no dedup violations across $SCAN_COUNT scans; dedup fired ($dedup_lines summary line(s) observed)"
-- 
2.56.1


