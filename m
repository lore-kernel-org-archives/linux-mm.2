Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61677606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1kZmfrmZ
Received: by kanga.kvack.org (Postfix)
	id 0690D6B05BE; Sat, 19 Dec 2026 05:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 041C66B05BF; Sat, 19 Dec 2026 05:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E995F6B05C0; Sat, 19 Dec 2026 05:43:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7EF7F6B05BE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:43:52 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C3683160BBF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:43:48 +0000 (UTC)
X-FDA: 85560396936.02.3EF0A34
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf26.hostedemail.com (Postfix) with ESMTP id 61EA6140006
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=1kZmfrmZ;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf26.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797677027;
	b=M0eYorGU1vlhKVWyRu4UpVTVdrEiQqg9/kfgPo+ALn/FYnQjkumijKixPMjqcdRXhynxhG
	lMfl+5tUrWdgwR2AkEVSMDIugEHJl7H+PNRS8oymMKuDVyr2io2tq/GVDBAQr7HNBIUAeR
	P6En1btXp+OHO5t+vhe788qNI08vk1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797677027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=QoE/vZk34DItOCmuWAH9FCiGT5C0dDbKrzh7hPsZU8E=;
	b=UIYwoWnuNOLRhOUNwgWXJUjZpEE2jIQAiY9oLeJ3Z9tTxTgPY4aAwtO1K1x7ho34RqJ7Dz
	m5OA5UecHRUbQIYok7IG4cZB+6xkQcPRNWdG9Q8781tzVhrUWCIBVw/X22X00mGNMaa2Jr
	nxANPvZ4aweA6/tNEYpWiDhHDAkFSSU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=1kZmfrmZ;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf26.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QoE/vZk34DItOCmuWAH9FCiGT5C0dDbKrzh7hPsZU8E=;
	b=1kZmfrmZhB5UaMuMNBk3bW2+r296aYRcINrUjPv+ub49Uwy3AWXWjOoNhqRvARSLz2Gxf5S/r
	TlMKGh3KEo2WJbclZgMxLQBm3Ry629qxx+p3TUTT9smw4CDQORZrBSH9J++155hrtM9dt7YOsTJ
	39zbm8EHXh/yWzGs0MnX+oI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4js1Kn66qDzcb16;
	Sat, 19 Dec 2026 18:41:49 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id BAFA6203C1;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:31 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Sat, 19 Dec 2026 18:40:37 +0800
Message-ID: <20261219104039.40070-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Stat-Signature: bo5nmy7euczq396tbkdgnz6gnykoexsb
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 61EA6140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797677026-989122
X-HE-Meta: U2FsdGVkX1/TYcdmcxoMVxA/xG3HHnAUdg2mBgq4NaPMAMRuq0I6l1ip57hLtaXNaKHssBu3NDnuVXByygDU58akuXg//xTQG+ilacr8c9sn9L2lVrlE+8sUvuhJHBDZCM1pwF5USiMIi0TKXLZF89ET1LxAQ3KJP/szv1CRdYOSdYuH+LjLiJovozNOiYP6p3js7teWq8XcmA3FhRJcfgsZaz+8nI5mH5wczWmkpYHeqa7ovH6vL1J8bkEHFWgkSdoTlu0hVyZKUxbAudKOuTGyOCY6XJglG/jgIBeygSsTuTTapgH80rugkmbTi25l2UM4gmNWDOMxXpEOewEh8x9VfzLIaE5+3YdXBrvg8NkZV0FHVfB0eYaI79MjrNcOp5Z2+8BOM6nkYfCkyY/GHe+mLzXlnDLpcFnWhkW242Zom4oCFsmqg7poCT9aeU7baeqmjkFE/t4rIWD6Mhkd8s1qnixIr0xm+1DgfJqpXZ8YI5RB0CH8Qkr78uxSMo9I3uALn7MNwo5RTxA235JxpoZ2XFF6cXGDkmwTah2hs38HkH8B5EdFvMiGldqJzodNGOlZx1SOmIL8qavYaJahzbcMxSN1JF9L5qtRX5KXOz4RJWfLTa2+mEBUoihLDe/uiaUhBj/2ZdHzKmEz0yUk050H/OT887G8i6BYulZBeUxzE19ffmkiIKM2gFm8stzb+PjQtMx934VIiSCGfOwMOdUlNMxYk1whgHBnkj+Intd859IufUMqwAPkLQrVNUZJxE3cRryFzW5fcxnA5+qNgN8LuP7sG14nTLICE/K61t/71uJpKLGaZI8nrqL7I7PKJ6d9s5fXlxr4RonV4rgSeOqy7iwfLNRxx8jcjBxBHV1hjx6N7wb85GTFuosBflLO03McJdMCnwqFuoXI10e3p4g/uoZ1EDSFh628vUjEwc8jSmGpqa+AJgwD5+BNptR+pbCm06XT1cjxtWcgeY/
 18z2+7OF
 znF6nHveRLgVjdC2r6UNdmgRcEcJx46p3Jwmx5iW6aTPBMEsYSxZAQvoLf7O2wchlM7vtdFrfZ43+c56zd6HF8wqPI1ToTfLGqRlME5sO1wP7GFzuHzALVBVayQmFHdNjasyt3I08cpmrzUKbgAlQEZNhnhghU2D/t6I0Rtaaa3Fdg0jEx92E0uyIlSe5X1A0sGa19suG0YahDNsuft4RWd2h7cHKOPknwkeoI5AmCGVVqX8Aaqshz7l/TG5wm/ClTBat0M3f6xr0VAVKz9c7azjQ29cSdP51I6LQEacR35seHLscbHBerv5CEyYiyJUwxJ/wvlnUXHr5ZxKmafxhcULbHDq9zoZE8HCehKgiJNc9luK/iGpPIPvQHH2bNPWKOLNryXCXvfXcAxXWr90yxpaLFLEWbHKu+5uhH/WxIgEXKWBYNmJsEBukUZxFrQZdmsO88cX6O5Bh5+cYwN9b+Dkfcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 tried to paper over the loss by resampling the seals at freeze time.
Following Pasha's suggestion, the fix drops that approach and instead
makes the preserved state consistent: memfd_add_seals() now rejects seal
additions with -EBUSY whenever the shmem mapping is frozen and the call
would add new seal bits, the same mechanism that already rejects
ftruncate, fallocate and past-EOF writes while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish().  Seals that are
already present stay addable as a no-op; in-range content writes remain
allowed too, as the folios are preserved in place, so writes to them
carry over naturally up to the kexec.

Patch 2 replaces the v2 kexec round-trip selftest binary with a
non-kexec case in liveupdate.c, per Pasha's suggestion: while a memfd is
preserved, adding a new seal must fail with -EBUSY, re-adding an
existing seal must succeed, a memfd that already has F_SEAL_SEAL must
fail with -EPERM, and sealing must work again once the session is closed
and the memfd unpreserved.

This series applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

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


