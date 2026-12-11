Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B943A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knt0tLhY
Received: by kanga.kvack.org (Postfix)
	id C881C6B05B2; Thu, 10 Dec 2026 23:23:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C391C6B05B3; Thu, 10 Dec 2026 23:23:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4E376B05B4; Thu, 10 Dec 2026 23:23:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 919106B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:23:57 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1B9711208F7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:23:57 +0000 (UTC)
X-FDA: 85530409314.15.7DBA0ED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 947EB40005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:23:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Knt0tLhY;
	spf=pass (imf01.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796963035;
	b=uc4VtSWUN11X7ddzXfa9CdAzO+gfSYdh0edyHt/rQSdRnbrb8dS2MovwZR2jKdeewntoHA
	yl7Msyl8K5RkMLRfPAmcFnsUAV1ua8ai480OHA1gSa9aQHgg/RLCCsUifXWhHCLH0wZVW4
	Rru1rJuOi6AyGTiseqO0hwGnLWP/fD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796963035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=5W1Pkj7FUcsbsdNJ6abmlAn3SLBWEL8lYGiOySpWFMw=;
	b=XsbYoWdIpWjRoiMO0XvvPbxyPsmtR7OynI/Xaj+NXvC4GObCRS9G+H0+0E7IN/Lyqyknbc
	14zGMsoe2nEbnrhvT55krb0Fazm5xcYai8SSaveDKvZexhrlmpZzEDwbCIGPOB7sRyAImd
	qJmfFd0lrJTWnxtH5Me5Uj0R3QlZofk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Knt0tLhY;
	spf=pass (imf01.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B49C342E6E;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D6A1F0092B;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963034;
	bh=5W1Pkj7FUcsbsdNJ6abmlAn3SLBWEL8lYGiOySpWFMw=;
	h=From:To:Subject:Date;
	b=Knt0tLhYQcqtQoHVDWjBFIsOH97DqW0nt/ph4mO/TvZtYazIYrnz2TpMf0Rk20pkS
	 SWZf+IkQ+Ie5D0S3qWjeDQO7rklD3IWsy8XBHTa13kbLB8bqop1dwcpcaqr98estyj
	 QCI0oARvwcKppUYT74wb+EUSYTNwFJilABZ8wnfJTklAZghbvhB+RqBwPfrvGQQJ8S
	 G+lE0QxxhBD/QrbJVnNARMRrfAWOknfQgUTGMK8SpQkjLMgIlN7YRuIeXboR1p9HCS
	 Ixof27B0DQHGH88WwGuXNBsqCKkLw/mvK/LW/Fn6YJOfJ5dD0eZ+jRKFvQON6Bwe+5
	 2IIuhqQbvBi0A==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	tatashin@kernel.org,
	liveupdate@lists.linux.dev
Subject: [PATCH] MAINTAINERS: update mailing list for live update
Date: Thu, 10 Dec 2026 23:23:51 -0500
Message-ID: <20261211042352.276765-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ctdar98c73cep46p5hkawseqtf9uts38
X-Rspam-User:
X-Rspamd-Queue-Id: 947EB40005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796963035-622878
X-HE-Meta: U2FsdGVkX1/v8OpN2ZgQHSAkZzVOfFt9zRQnoRzc6yUGlLTc6GCCyjNCGQyXDPTqzbLIIGPwrScmhUpSQ6fvSdR6N1XLRf4wYCpyMuXCsXXfuhNCXPO/SthDGJfBP5dth1g2uU4acxdfDS//XBqy8BlKkApiymsxBaIV6qWaLMip1zPKG44VT+uLeNx7Vh57DtcebcnvY8ooP3MBEt0WNQh9hDUZ1emtgVkS3OcOOIu7Yj0bnDYRrljqzX95bO5zPddUlw/BTwbarkwIoBeU4xFDfWfewW30JM8PF8CCKakJBnYV/NaRimd34HITIGFoYGcWukEBOMDPTjC5ZgG+pMvMoNqoBzSRPkVxpAEPLn9mID2SJSLdQedD4/TM7BnBTEsy2LK2ITwURziUGezcYDzNjnewVk5ugiaFwxxJ93xVl2LM5cFjTlLxs40gIlLyHnarGBUvDhHRsZR4bIieBOX0nC52P8xqVrzo3DO190O14CzbuOptA2eUO4x5jkG0eZuwcnc8y2BUvtPLett/JDwBwQWUf7CJe5rh3Jj7vtgTmw29nOlVXyAiI7XzM85kI14kkiqVWs6cqPqhjdicthD/IsXqaDt5BKnDY63s/7juxbQiD0dsQcfYr4PgVU+yUBGMxtHBSMXiBGbxiuLnIVHnAs1cPQpfBpNw9z12iVDNBbhInt7bM1J418NPaYYJPnHFazHgrrYDH8bAT1bvbh4s7ViJb1IoJ5j65nZYhNZ2afAFMSJ2KdW+GNieN3yvn8SqotTVINi9JKEDV/Iz6O4ddvOLT7m1uB1ZTDk59L9mx6bF2QrKhxNAel2Desfg3DcF0WJycG8Rw1K55aS8uMownoiP9JxKMxHqRXdus0WPFKtM0eysPoivHVuaFnxc/czrW20M3rfXphGVgGJFImXMkdBu6pU0Me0pMVoGedXs0ktMmnrO0C5dPGbqFtZtRpfy2ZQPWTlRzwlYVi5
 kEjSG9d/
 gLrmE436Q0Fy55fm+rpC6IaW0Ga0sbTdlv6lkqYJVF6QBGfhNjDIY55pepITmYsba5FZVvgezqReir+V9cKh0570xNw7Qr4I1U8ROZunP8b3Qnaf9SqVS6a/gi8t6jEQ/P8Ivo29xwtzP67aPw7mqkovaABBhb6EfSBEql6aKJYksWyC9HGoC554lwgey34xl5NYqycIl8+OD/lMwUxjLAgmEP+lGRTpHGNOvTIyLWpXflUlAxFqqKg5uJggltenEm49iABCl4dQ2yQghGgEnXq9M2WlAZImt1DIhm7PTWAxnp0NrNVjK7JWLyf4jIpe9DX1dq23IupINsuNvVmHBECsCmsSd4sFjbL7tdv8kTlhWAKon+vpenWbglovukvOiywZZpzHTGbOunt8oY8rGyXP+W1O1kYrLwMlF6l0JY0yo6jJea0AtuH6NKqIt5CmpF6yeYZE+JfXrecmgV9ZpDidne9CZhx128Chup2twq2x7peEePYBfK4TbGJaAMARN+T38glTNZqln5agx6dOvjvwz2rGsUNJlcrCl8rQEtrfv4PEwWWArROoFLgQLZRrQR+ye7+Ozz+vl3ET3jhAe8aa0NS19zoLeF34XvG9OXLZeIPqORpcvLyJnHQwKyiwDm16fKioMd+8uBI4gLlzAtx8wAmH5zcl0uUvHmrBCE7psuN0PkFbbWPygaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Live Update has a new mailing list at liveupdate@lists.linux.dev.

Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
UPDATE.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 34e5276802c7..c2a9b165a4cd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14791,7 +14791,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
@@ -15537,7 +15537,7 @@ LIVE UPDATE
 M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
@@ -21647,7 +21647,7 @@ M:	David Matlack <dmatlack@google.com>
 R:	Pasha Tatashin <tatashin@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Pratyush Yadav <pratyush@kernel.org>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-pci@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
-- 
2.56.1.987.g2ec0ab4260-goog


