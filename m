Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9B7C606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=u08d6oLG
Received: by kanga.kvack.org (Postfix)
	id 89B396B00EF; Thu, 17 Dec 2026 06:41:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 873516B05B2; Thu, 17 Dec 2026 06:41:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7898C6B05B5; Thu, 17 Dec 2026 06:41:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 57E2A6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:41:31 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E969E802AB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:41:30 +0000 (UTC)
X-FDA: 85553284740.18.C2ECC76
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0A2E68000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:41:26 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=u08d6oLG;
	spf=pass (imf02.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797507689;
	b=Thvg6fCoEqeKUXF2GXDgBkXbAFQIy6dRbY33CzVEVvq686ARxxBlOeqMZlN1WrQ1OislMT
	fwzJ8idkoIAdL97NDri+dm+Q5lSRgejVGy/5eCPjOpg/y0cYGh3I8Or7/ozcah2AW3msf1
	bD21bvU3QclBNRQW9EABqA9Zg/LHkoo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797507689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ivmYuf9YJbSSg8UdYX8h3WpHn9TAcywxSFKrXMjaItU=;
	b=aZpxSebuPcV5/aLPVZyql/Oa5pOJK8Lz9xLdffuu629BElwTUGXDBTmISam7P26CggckPG
	DjCzrvUyVzJ7HJDYPiD43uNVVC8mG/KdVq5vVYrMWvEnBNv0HcVSGFTxRhsrfDJnv5eMT0
	GKwlONCTIU69FmS3F5fx2qJrHVYR7lA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=u08d6oLG;
	spf=pass (imf02.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ivmYuf9YJbSSg8UdYX8h3WpHn9TAcywxSFKrXMjaItU=;
	b=u08d6oLGFF3vqWvRFcQgcQRQZmk9iuHQKd4YhBzPwNeNQoy83Uh3IHBqIm0Q7s4fFPfEeHQ0d
	64/Lf+u4g5gJqACzJjq4sTGXB/uXZ27ZJ2hSTP5szvP7uWRCB0k4obqkEMiyZ9apYFPwYcyvbNm
	Kp7BtxOgRQbWFp4QdnioemM=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjk6wzlz1T4Fl;
	Thu, 17 Dec 2026 19:39:54 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 60D5140579;
	Thu, 17 Dec 2026 19:41:16 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:13 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Thu, 17 Dec 2026 19:38:18 +0800
Message-ID: <20261217113820.220143-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Stat-Signature: ggdcuiaqpsi4c47oxugtwrtsd4gcboz5
X-Rspam-User:
X-Rspamd-Queue-Id: 0A2E68000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797507686-541534
X-HE-Meta: U2FsdGVkX18kckfatafhGj3wgPSrnvs4xLjwaRs/NfDcEQQy6Aoi7UW8Kx5phbjDBYQ1YEFDYd5LEJE8WOurx8Nz7qonh7zyxjSJJQQ6vQdATylHIo0WudQjcVMKKU08w/Uk6xnB1kNzmYTcXLX6MLEE9qxa+jL1Vi8hEkCrV9CUwOpnYMmp+bmefQ6KWRpoyGr38jvCHVGCXH9ITLZQ/HCPXXqdIuj21O16uwo0CRx/nT+SVxZPGPRnfK6ynI+BYXCDoOcL2cVu5HLHXTkqMH/0bb0J/Oep3lxe3nUsCneVQuKmo++0DLkwI3ScNqavZe7IRqgjQp1U79vIbdt6J7/ffrSm9KQMsjWVEHpYqGL0VCr7WdUbxlYjqzyz7a5bWhQGcpG+Du9p7PJyU9D/hj1KmuLVU1y59AKBeF2L7c9NlNOZKEYYO/210WIPqfwR4JA44EiNmmjE9HsRxXuwwxHleOw8oOlpDLK7LHwRkr2Bl8JnPEENV2XUUTNxjmV1duEfnZZc/fzJgjXrmzJMYdgWlMOMyqaczB0A32d6vEDjd2GnutOVEFCgC++dbLCl82JYTvqa6W/M/VdcyQn7CAUkqxnWiZtZf3Jgr/Raura0V5KniRD6t1zyZEkF/JAQG+XRgg7q5hOoQ+idm9JIOptKA+c5weFtRY6tu1uvpQ8Im7wyOkW6MurWiWCrU/Tcsp4qfdZzbOw7fRmiFakgk2ey3FDx8mcJREtzpxyIsecetgEK0gDHyOww+Ce2PO6B34GDBsl3u3Abve2MgPSkcL7kTpNwwBsiwR2znT8Lm2dJYgmb5QDL+P330oHXMEsmXRIJdyaJcWjSd6FMnA/4FRQwAYool0zuwN5Ko3yMqEFz+hp8lDn1MDzdOMsf69XW3JBuBDB4LRWSTPtCfxWHYwPVsgYqCZIfvanN+tpvWheVAhe8fLXno5FjsXHa98jOS/vIrmtNLN2citcmREa
 786itiZt
 waFWuAJjE0J+6TB7U2uRp+cXWLPMlcMYGT4Q2uOyRjM5XpUKTrWkiNJXJmCBk1TkAGoUy2aYc1ZxZFsQhWZPYobmbUP8g5CMldTOIlGDd68VsWE/TlJ/1mbbV6eqxXG7CbEch+QVIK/12k9x5VFfPKPKDKmAAGu51xxeIg7CivZDzQjwgsYGhgvEWgdpFifUYs/uw8RONZhuDCh7V+5kbE9oJQ9rMewzSvTCyb0q0xMwIeeLUf9iUC2Ws9yyVpk5tyLjLPcnFGnCu2k50iQ7s5aejqMW0+hMKX25rCbz1MuipI/0rouRO61OVEEiIRgoyylGESsrSNUD6n4VHOXrXDrvPt22HaXqetS3g8DZbq6Lwqg9voSY949fGdFrOeFe4v5yFPnnOxV2Urj3e7sOPBB2UpNf4FmwCCLO2RTwm8FUFPL3KjGOSNKuYh5yNMCIF8gfbQNEEsxHQPwmC5MLDPQwcOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 tried to paper over the loss by resampling the seals at freeze time.
Following Pasha's suggestion, v3 drops that approach and instead makes
the preserved state consistent: memfd_add_seals() now rejects seal
additions with -EBUSY whenever the shmem mapping is frozen, the same
mechanism that already rejects ftruncate, fallocate and past-EOF writes
while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish(). In-range content
writes remain allowed: the folios are preserved in place, so writes to
them carry over naturally up to the kexec.

Patch 2 replaces the v2 kexec round-trip selftest binary with a
non-kexec case in liveupdate.c, per Pasha's suggestion: while a memfd
is preserved F_ADD_SEALS must fail with -EBUSY, and sealing must work
again once the session is closed and the memfd unpreserved.

This applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

Changes in v3:
- Rework the fix per Pasha's direction: reject seal additions in
  memfd_add_seals() via the shmem frozen flag instead of resampling
  the seals at freeze time. The -EBUSY errno keeps the condition
  reversible, as it goes away when the live update completes, is
  cancelled, or the session finishes (Pasha Tatashin).
- Drop the kexec round-trip selftest binary and the syscall fallback
  macros Mike reviewed; add a non-kexec case directly to the
  liveupdate.c test suite, built on the existing liveupdate test
  framework and helpers (Pasha Tatashin, Mike Rapoport).

Changes in v2:
- Add an __NR_fcntl64 fallback to LUO_FCNTL_NR in the selftest so it also
  builds on 32-bit architectures using the generic syscall table (riscv32,
  csky, nios2), where __NR_fcntl does not exist.


Long Wei (2):
  mm/memfd: reject seal additions while the mapping is frozen
  selftests/liveupdate: verify seals cannot be added while preserved

 include/linux/shmem_fs.h                      |  6 +++
 mm/memfd.c                                    | 13 +++++++
 mm/memfd_luo.c                                |  5 +--
 .../testing/selftests/liveupdate/liveupdate.c | 38 +++++++++++++++++++
 4 files changed, 58 insertions(+), 4 deletions(-)

-- 
2.43.0


