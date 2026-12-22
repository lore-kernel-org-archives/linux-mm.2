Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3AF9606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qwH5swjE
Received: by kanga.kvack.org (Postfix)
	id 8CBB96B05B5; Mon, 21 Dec 2026 23:52:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87BE56B05B6; Mon, 21 Dec 2026 23:52:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B9646B05B7; Mon, 21 Dec 2026 23:52:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5E2826B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:52:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CF78F120155
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:52:25 +0000 (UTC)
X-FDA: 85570397850.22.D9B2494
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf28.hostedemail.com (Postfix) with ESMTP id AB573C000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:52:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=qwH5swjE;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf28.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797915142;
	b=fc9lk0+wvfIees6bS5TKCNSUVYqg/L4iCNEfGI5GOocgNK75dsluNH1SUT6CvSoIIyUZuo
	41H7JYzxzv1MbnNUavUeXl0ptZcsJDbG2So73mlSyX8F1Pgk/lyULuFcLgXyDbYWo2kFRN
	hdDK/FzjVdhoWAYOEJ8rFkveQu0dqZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797915142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=WHL8chAmNMenLga/cic9B1jdvODBfBwxNKuuZKKUKUo=;
	b=uR7HlvbXQ92UkfbA2XlYN8pDTe+qh5YJepVg6Irbl6Ak7LZdTkSUg4FbEGZItiTk/DPIdX
	0+zaCGo6IIBwUaUQ9nS/K559SJfVwXW4e6G+nzbkeS7LrnAUwcKzSFqoZRRmRMi93RFIFM
	JvkDAE6HLX2scnlTUU/dALijWudOFlk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=qwH5swjE;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf28.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WHL8chAmNMenLga/cic9B1jdvODBfBwxNKuuZKKUKUo=;
	b=qwH5swjE0IT8vbjULCvlM0oJuIr3A+cXoOY5PqfDJWFZDAVhn1EV6AdFXSTU4chmmAsgoqra4
	RuDw6UUoBpZ1d4wrdT58bMxr4n3u3NzaTM40lgCVeBp0OLgRvhJREuTFOpo1Gh6btuX+25XB24E
	pkB5Eu5qiDoDvJamIolqGMw=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPL6GFdz1T4Fx;
	Tue, 22 Dec 2026 12:50:46 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 10F464057F;
	Tue, 22 Dec 2026 12:52:15 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:14 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Tue, 22 Dec 2026 12:50:03 +0800
Message-ID: <20261222045005.1049317-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AB573C000B
X-Stat-Signature: 5rqxacoxgrnpqjhty7w18f6n63jy4zrc
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797915140-393348
X-HE-Meta: U2FsdGVkX19hmTf3PhIvo7zM/xP6Fkh5QuQ9ev2IcHM8f03L/nXNHBZzQkWYEN80+AFB7Qx189bLkMuPBXYK5pMy8JV0hyJcGCGsthvUuiiFY0Ftr1zheF26gR+Ig2JHOTrBMr8NS5Ycekkj06vgV323kx6ZTd7/heV9fED0BGcUYE4L+SXrA6hkFKgtZpoavWwmi1YJ72rHfjnY0n+uxoWuWGK/U+uHewQhgRUeSYMmVwhWXh0fYc7/dJMeGwqwf7ad+3/WuijfPCfPP/LbVXjOHfCCa9Et56d2Tkt3ZPRHtDi5KkfGQlaIUO3atSyInkcN1NL+HMJHFtMPBjrxphznFv/rW8SgnHEV3d2zDDtuUeKXrlDqPo3ucRQgev7maUcRMNbJpuEeUWuJy26T+I7Hvgb5H69wsWBhbUcIntSlaFNMqFAC3BdcU6qj3JXvRFOyPfmNJhBLgpYw63xQzX9vV5+K3q7jYFFDWAIUDhJvrg6PnigHjRxNNtemKiqSON0OkTnyrSFGCUMJdwvddXxNI+TjzhNpBaqmrlZbbwY+3jzvkKwn8lA4r3QfcUGTJSMpc0KBeDWUmKJns0gkXWC3gZuUL2ThB3jypwKlUGjYOrDYBSFKpsH7nqTXVL+QCKEcsBg2vqPTK4oAn6CBs6Pld/2uMOaIDCNAaDyRz6FZA60XnsgWrMaEL+E908DZjO1lca6sqED1+m1Yt2h4bSoRbihVcy8Xn8i5+aeGDVs1zhMG44y6uGLcv53UQynBbHe/E0j2v4q1s1ZjbRcAnVPAus6YLzy8FxYmiC8nl2lnWocg6ot/+A4N70yLB8lDfV00qe41yDO3dl71XsGolXVeojES8Rbwmyd/9LeAZCWEGfKI9p8WsO+yADOAjFLlJM4FGMjDUf9h42nfxPAsBMVr+FwTbHwR4r4/BuSfOFiAA7sYRwlrP9w35xzoPYJc89IqHxXhG5zvF+0A7T0
 RBxBtJf8
 NFmo2/OLIRtKKfg5au8IVRzglEUNUFohvrZeaTaS0NFmlB8qp9QIcvO/g4Bh1XZJUqKdjnWAXMs5qP3R/wTdaKxCrIswkUers6C+d0DOHZp7F0+3vm33otZvrT5Lheq+SPOWnDO6BMTqP8diWuXT1byrwi+MrOlpzfZONfIZFWjuKmmVhSKQP6dRl7SlqNSvDz6ytonV+3W8XK3WV2FdWjdKLMD1yzpxQ+qhBktJLbMWn3kBiTWNI8HxSGAF7MWwEnFZH6uULAAYW5FuDny8+IT4zgYGhad30Gkp7hB1Ys6ojpzIjZVkVh3LR+bDWPQb7S3BZkALSIgdenxp4hxnFb0198ZSv+lCwmI9H9zHcg1DSQzQPgqqEkMH3zxFHXcGo8Rabn4wID4J4VG+aBag3bsqjrMehCaAmfNfKStcC1EtfhjJW1ib9oqceawru7jIkxtp6fxBVhH4Bz9E6q06HGF6s3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_add_seals() now rejects seal additions with -EBUSY whenever the
shmem mapping is frozen and the call would add new seal bits, the same
mechanism that already rejects ftruncate, fallocate and past-EOF writes
while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish().  Seals that are
already present stay addable as a no-op; in-range content writes remain
allowed too, as the folios are preserved in place, so writes to them
carry over naturally up to the kexec.

Patch 2 adds a non-kexec case to liveupdate.c: while a memfd is
preserved, adding a new seal must fail with -EBUSY, re-adding an
existing seal must succeed, a memfd that already has F_SEAL_SEAL must
fail with -EPERM, and sealing must work again once the session is closed
and the memfd unpreserved.

This series applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

Changes in v5:
- Trim both commit messages per Pasha's review and collect his
  Reviewed-by.

Changes in v4:
- Only reject seal additions that would add new seal bits: re-adding
  a seal the memfd already has stays a successful no-op, consistent
  with memfd_add_seals()'s idempotency and with shmem_setattr(),
  which allows the same-size no-op truncate while the mapping is
  frozen.
- Reject in the right order: the permanent F_SEAL_SEAL -EPERM takes
  precedence over the temporary frozen -EBUSY.
- Extend the selftest to cover the idempotent no-op and the
  F_SEAL_SEAL precedence.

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

 include/linux/shmem_fs.h                      |  6 ++
 mm/memfd.c                                    | 13 ++++
 mm/memfd_luo.c                                |  5 +-
 .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
 4 files changed, 82 insertions(+), 4 deletions(-)

-- 
2.43.0


