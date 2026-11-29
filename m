Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 814BA606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdcSOUp+
Received: by kanga.kvack.org (Postfix)
	id 8173D6B05B0; Sun, 29 Nov 2026 14:08:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CD2D6B05B1; Sun, 29 Nov 2026 14:08:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DE156B05B2; Sun, 29 Nov 2026 14:08:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F12F6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:08:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8E3211408D5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:08:31 +0000 (UTC)
X-FDA: 85489092822.21.BFFB2F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 03B0E100007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OdcSOUp+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979310;
	b=yxvox18XkBCC1ouaguiWs+w6GcPNccl6SVDFzeslmCVwRPURTWdl7tpyJhrGI1uNqOKDxj
	RVnkQqYy4hxEurkmzloaC6jb1KscQvYgWoYhaHl96mnbmN9uC6EvEqnfnRPyWra87kFK2E
	wrJGRGolCdFJIBrGG2dZxGIcmHX0xho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=oh6Ilx9xsAu2ipGboV71grCrNvNdR5HeSw+DvJd9QrM=;
	b=hdBak59gDT4uDz1mwac18NwXlGbaYU6WbygiyTDfnK3gEcF3lRD3HKigxHyCKfmtECYDGx
	71QRsCPYYXbsj+TcWo06/srU0MaoG2BzN0RfOIfC1A/UEoLrH8tkaFJY6sN5KIMiNKoVL5
	cSckWACt0WxMEN8UtJLw0aaUfUhpH08=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OdcSOUp+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36DD941362;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10501F00896;
	Sun, 29 Nov 2026 19:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979309;
	bh=oh6Ilx9xsAu2ipGboV71grCrNvNdR5HeSw+DvJd9QrM=;
	h=From:To:Cc:Subject:Date;
	b=OdcSOUp+4K5jtamx3DAaOGiNe/ovtQZBq7hPUCsZSxzd4YN0Opo6hbvptybG/lTjS
	 g7jYQWwLekTxK8t9XM33DdNiy5/lVmpeViXhCouySay/3fEdDExFDCQclS11iqdPRW
	 sxiLKysPSmJw7BFPgdqy842CS2PTDx8FRAExfe7bI7b1vISFQ4fbkyUBp6H9kL37Rj
	 b0ADldCkjboteIBDv5h+zf07IMILrsHaN0/idGKZNUGXQdx9I6Ky13WOYTgb2FpHin
	 NHy+PEe1vyZCaQfqaBOcFP0Pd03ON9HFrUbqE5dSpK/rqHlG/Ufzjcul/lxwpPtMSh
	 8lKkUL6x0/ZwA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/2] mm/damon/Kconfig: update documentation for features and kunit scopes
Date: Sun, 29 Nov 2026 11:08:14 -0800
Message-ID: <20261129190821.91390-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 03B0E100007
X-Stat-Signature: 1xdia1qbwrnuabhmbm7ru3ukerdp6hzx
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795979309-940621
X-HE-Meta: U2FsdGVkX1/QW1FQVnENcczk7XePXcTAWXPXBt1gRkuZWdS6go3ihAWsrZGzUcS7pK9VhhZvf/uJpmAbzmgMXfMcZRtwMiVl/vSNqgt9DjumJsKv+E5Gok93xJkS4Uc4OWKyGnCkK182WzH/8v1YMSZIex0IQesd60VSyCpOCMw8hN6LKBWrzj4P1fr2nNRaXTpWvIrJzFNoxLKgqUSfEgjHwhAxdO5gaM2MnJhZ0brhO2umkmD9OA9EK6mQkkhfDPyw94ZlkKmRTkqjwharKe+wWBR9hoR/aVQRBdRCKlS/3fUTJN84k5p8rhyy0wri6LUcntcATwTacTwg7wveHWm+16N0KXkiKgsyPoYjCnxZyUz1vtaMkAdlyB8ySSmx4wHSvRy+9I/lfhHxxKOjqAXVyYZBZhER4UkJ/KZWNBg1dEPxr14ntCTL2L/EhvekN+/P/sde0dd3m3NAWKrHw5KSwOw7fdnXZCqfIUTjejViE7SLFPrwLSGKqx+V5ZqILJ/5zaxjZ8OwtscXCmBbcVvtAiuQjVQOCws285AR4kDebKufe7MYUzbIdZT8Cfq0YeshICF2C7p9s2sbbD88kWE2p3E+fSBa+TSndy7KMSfNbi30Op1H0uER1jTcrbIShcDzG/lDZriyYSe5x81IG0F3db8iab+ZlvMD88yfBtMIWwRRrFMXh4ZVgwpTRmYXb8udoLEcQcP/u+jdclQsXS4hzYVpBk4jVjC6l19pFwlP8vP4IZwuuhbkRGSqsbg3z8oEPl4d3Iv84q9dAvAbhSp5uhhSSGSxqcbiARC68m69xh8kN1EedDLmYIMd+BX/fGR/CHsAH97MLUTvuHU+yDeSCjniWztgHN43gHqWyEgzdYXvVmOBVxU6OuoJcjk0HlQBW9/hGTW+TCgt3CkCU9fucHwEQmTZNKMlSqXJLUDsUWArLeKQhGab/nVohYncDO5F6LcFzskfS+NUBe4
 /8UksmIC
 oFZ4Kchf+usOd+dI/gp3R05/wOxwwiEFy2MKLZM0mUypd0IzDzGlpb1Gt7GDFt6C0wgeilJ+nuWPBCf7XZlhNKdwYnDL9n0gT5HwFbs/s6obZXNjE3tzw80BBPFMXRpcZnTX3uaqSHNbD2qgdcXOLjCbaxFcA+ypgKsKWB/nHWO7KcZjF+7RFfWvx1YIFkez6yoXXq1ePlGB2OKWVER4OrBNX0cnx+2iws9ilhRf/sKbMmkisaMALjzjJrHs6eRXio83TadPMg6Wssb1RovMbhSDVIDVSRKbdY0H6+YLAkadipcZYaecOUZ/m78/gHEyXYy0ZfVp7RdVfbOXT5FcJXYEY6+PbKALW6G8mornFD/tBM6OZN+1ks3jYylpujsSbGc1OLJrXbsj3z1qz6PEy2FHIppbB+Ue+wZZBE0y14qyWrCwAeiVfzq0B6rRSLbn+sEv4+IK11rAmc9rAoiaYiZT46575YteatQHzYNM/svVDQeY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the beginning, DAMON was doing only data access monitoring.  DAMON
evolved a lot to do many more works in addition to the access
monitoring.  Kconfig documentation is not updated for the fact.  It also
does not clearly explain the kunit test scopes.

Update the documentation for all features via patch 1.  Clarify the
kunit test scope via patch 2.

Changes from RFC
- RFC: https://lore.kernel.org/20261128230153.590355-1-sj@kernel.org
- Fix inconsistent prompt: s/Kunit/KUnit/
- Collect R-b: from Enze Li.
- Rebase to the latest mm-new.
- Drop RFC tag.

SJ Park (2):
  mm/damon/Kconfig: update for features other than access monitoring
  mm/damon/Kconfig: clarify kunit scope of kunit configs

 mm/damon/Kconfig | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3

