Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4B2A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT66Ux8x
Received: by kanga.kvack.org (Postfix)
	id E33E36B05DE; Tue,  8 Dec 2026 10:16:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE3EA6B05E4; Tue,  8 Dec 2026 10:16:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFA736B05E8; Tue,  8 Dec 2026 10:16:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 767CE6B05DE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:16:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 09067120C9B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:16:10 +0000 (UTC)
X-FDA: 85521166500.25.5B48E13
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 79E0B140016
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CT66Ux8x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742968;
	b=HvH//6Yqq32UCENw8O8iJdfcTNTahF3RRss9xpdZp2Q3IofJ2MsKRoOqlBL0T4z3xIC9X1
	mqeE6g/heH42mE1hm3FgKJ8Croya6BnUjOBeTiDloFJWqOGV3JDvlzkjBV+aaLa42nDldw
	m2semsm2tepZ35zYXbO/c64WH8z+ZfM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=qDjKzmUDakkYTAVINIXqP58A8hLpCtffoc0IsgI0y7o=;
	b=40nNRWCwn1Qm4BzI2nk32UBrjdE6Itfq2DjqMxnesdghXfUi5q1/yPjf314IHU6+BrWYyc
	16ca44qOw/1s9a+yKtISIGLvfwNgPJy4r7P037lWqnsgUlPgN0507UlolI6S8dUqV6UBwE
	iuhQ/NgpszyMexjbaEidf2mTtTN77IU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CT66Ux8x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21F7E625F5;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B4D1F00936;
	Tue,  8 Dec 2026 15:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742967;
	bh=qDjKzmUDakkYTAVINIXqP58A8hLpCtffoc0IsgI0y7o=;
	h=From:To:Cc:Subject:Date;
	b=CT66Ux8xiK9PGEfUvsTe7yst//eRxMt13fIjR3g4Ps8Yee1flmW2qCXrJr69mBYSv
	 LccLyDnqcJhl4AYEi90n0yjDdl0oZaXWfpOHaFCOShWstzw4GAfww6rh4V5fsbJOSU
	 NLHc58b6aajdbmug3VbmeC+/efcYDbAmJuADKD9kasvq18YFtDlYbzl3+REhepn/ev
	 z+Yh1jNGtIPvaigQj4R8ZDe+98fT0C5/eLpQ4IRROSlVu5NuhaxY0KhGJkWOIlPHsb
	 y5tkmWmKHPA/zYDWGgJ7CtGwOHzJVf82PWv5aTbiIlV3CUOD21pKbYyr2iFCHF5c16
	 4Oyx9OyNtNVPQ==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v3 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Tue,  8 Dec 2026 07:15:50 -0800
Message-ID: <20261208151554.96430-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 79E0B140016
X-Stat-Signature: qy4gnao949otb3dpi657yfrh9b4h6bcd
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796742968-368580
X-HE-Meta: U2FsdGVkX19DxcuHl2dUcrBsc83RHRAY32FCeG2wvIDYPdZT43nbLjoDWPgeLcvoQyiAdB3jnu+gQZII5zL3udMZegjd8xoXovGNpH/Bp2C9s0ky4Pr+qKa3e54uhepolYLmD4mQRFgedfCN/bekiJE3PM6Y21n8DDNr2th4vOQSPtyvqW3mwikGZJ2rS9M4R8Dc7H8z1n4lkrozIlccJqAAVEqxWzzrYHXUQA5jgXT0vkFoTFMwuhoqfDCY5vUNGsBCbFXGAbOmgpLZ32eO9TPIF+o6c7lsG6AY1LBZgE8rsNIn7UHcOWfTbf1Qzd9Kg3ydmGWcyh9XGepRwGJRwVoVk4oNDnleX7bixLlblYlT2Sa+OFoyhZRbqlZpTeQngeme5r5m+8dWick4tXSoXimeYGTbtjxI928AIKoOXJxdP9XvR026vCFtXobrfCunX6wH/s+2KilpoxCM61jaElcwnVCVrS/TfOnxvaVph4VaSlwV1uyuHwFnan4h8d5iLG6R79yTWU6uuzVxslT5lnLbDcQ73GU2OWy9bJBsQvCBhMeIrJJV+Z/QyYOvXITXJzzQ1zLk3R4uAbRCvSmlUxkB8+N/0398INVPtDIjtX7sp7PILI0F8a3K84i+trklp3QMZSKL19oB5CYqFLOyHgz1nOxMur0XIN8VitfOBga4Hw7tZHLuUuyx4uyZio/I7ZBMJSwXjjYfJy/ALZ19ybY42ZTRqal1bMzcgSnw721PISmVTmdRel78BfcnQIgyVeYGk0yLU9fjj+JO00w8hnMAVJi9LdK/Y6VzuAP50Ep2lDLh/O/nHFLmasFGZ0f3ts25yVuivg4vRMQklUzu/1QFROYSzxQLjTOXraoH/nWz/rTJ050gmN1T8qIfBMQHcN4vMDF6PGWUOtVhrPZhFVX+YABgnVxvC93WHZG6rWzUhUaTPvnTyDrxvHoMEggznHr9BXOR49yo7knSa9e
 q48cGADE
 Ym6ZhSXGPXl0beR4JTRW/QtLQSyb++63rcPxd+AqHC+k/aNWuoxLb81ztTXkfNuCdF+nVlDhvLSjWcGIYfphm604f2udGEytfA9jKoFW0I2b0JOzMowemQbHMU0ocEIz7czewExFiSu8s/VPSN2BJfAmKuV+PfXcy7vUhYzbu7Ko6sk0aNcww568K26bBHMDEXnMpvouKbRXBFQ9JH9R/9y8cW7o9AdGqEeY+wsataP475YlfiPbb5LO/NCuSNf9UMLYVP3JmuEsraVI1MwtBfQKpwvy7a3XiTYgYFxkcUiuR2mpFFibSubNloMIF6b8fTuDEUVLDOl0SfUMOnCtJlwLcOvA/BNmOL5z2Dm4GKN+61bizGIGTkVvPt0WYLYi4wnmVN2RbElK0Ba1sI9qIeZQCKwVIg6NxIUOBk6wJnSOhNCmnWCEyK7F/+gDlzquu1gqEGxK69Ai5oITSwUsoL50Lm1/IwGj2Z04c74xg0zm64SiNyVGyOaloCsolkzfefLA5XIxTd0eWgs5YbXTsWP3T81nld0T/gDQ8P1mNchdxTSj2pZtNPVOK3tVAOW9woJQGqxLLCsQvtkk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DAMON physical address space operation set and the core layer could
have infinite loops under certain theoretical setups.  It requires the
system to have different types for physical addresses and pfns.  For
example, Physical Address Extension enabled 32-bit systems. Users should
also use DAMON with regions that have very high addresses that cannot be
covered by pfns.

The issue should be only rare as sane users ain't set such DAMON
regions.  But the consequences, infinite loops, are bad.  Fix the
problem by limiting DAMON code to use only pfns-covered addresses.

Fix the issue in the core layer and the physical address space operation
set, via patches 1 and 2, respectively.

Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261207153830.92070-1-sj@kernel.org
- Fix wrong node_eligible_mem_bp type name in commit message.
- Add one more Fixes: for paddr fix.
- Remove unintended memblock.h inclusion and kunit change.
- Rebase to the latest mm-new.
Changes from RFC
- RFC: https://lore.kernel.org/20261206214519.85869-1-sj@kernel.org
- Increase the limit to any pfns-covered address, instead of max_pfn.
- Fix the issue in the core layer eligible_mem handling.
- Fix wrong Fixes:.
- Wordsmith commit messages.
- Rebase to the latest mm-new.

SJ Park (2):
  mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
  mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()

 mm/damon/core.c  | 15 +++++++++++++--
 mm/damon/paddr.c |  7 ++++++-
 2 files changed, 19 insertions(+), 3 deletions(-)


base-commit: e5c9999bfe5331f468ac88b01dc7519575b46d05
-- 
2.47.3

