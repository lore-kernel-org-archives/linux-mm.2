Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 151FF606A696
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn3FIuLM
Received: by kanga.kvack.org (Postfix)
	id 229356B05B5; Wed, 23 Dec 2026 12:14:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D9A06B05B8; Wed, 23 Dec 2026 12:14:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C82B6B05B9; Wed, 23 Dec 2026 12:14:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DE65B6B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:14:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9B71F1207A1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:20 +0000 (UTC)
X-FDA: 85575896280.17.D81181D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 13D4A40015
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:18 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rn3FIuLM;
	spf=pass (imf11.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798046059;
	b=wfZSHVaZyz6YAXC3kjAUlVROrRfWoZoeLTLQB+x9NjvfadrMSVti8nOtef93DwAnATWVqK
	BIhN30xteG4u4N2LupjyPHkJVN/9S6wKagDwxJo4UitTkvzIGdGbf3JupE10xuLJ0KZX2z
	Z2jbrQeRS4TuafHQsuYMtW1rAriyIro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798046059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=61JtZi2NoanzeoBPqAMhAAdw59ycLK0Q3+F1oEaEe48=;
	b=sEW2gHHUbXwEtUpNE7Np/qGUn1iVUqFlKNVYSzJ9yRCMw6Q9iozf9hRcvxTIrGrAu5Irsy
	JL69lBODVGG9qLA3cG3clvLC83VtRf0cMotjZGV+Mn8D3/K0Y06dziyt7qhvnWfBOXcxvZ
	IeqSRE30D85/O6dHpSJ5GuZxffPxpyI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rn3FIuLM;
	spf=pass (imf11.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A1394423E;
	Wed, 23 Dec 2026 17:14:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AEE1F000D9;
	Wed, 23 Dec 2026 17:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046057;
	bh=61JtZi2NoanzeoBPqAMhAAdw59ycLK0Q3+F1oEaEe48=;
	h=From:To:Cc:Subject:Date;
	b=Rn3FIuLMs/bHx82lYHbxAIOxrFmWMKeDlimOQ+J5MR+Fl0yrawBz423aaHPY1XAbA
	 U2CeUbcPQNyFySyYURatvMvIrUgcZqgoha73PICsEAgITuh2rK9rLfHMeuY8oCuTOg
	 5N4XOiKX29TIumPILcVqG/0OymJJ3ms33389b36bLuxysBhnHioefmAWbDJljK7C6T
	 LwDRaQ4ltvfYKD2bXkw/rRYH08DA3/WEgL7qYWkfYQqN9IhQo5Sza43LPzPBJqj/nB
	 qZWTdq9Fg6ygUGdwSo+vzE4X3/xXNCx0X7ZpzTmyekKFH9HYX5RXJQOr1boksZtUpX
	 M6g/w3nGw7X7A==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 0/6] liveupdate: Add LIVEUPDATE_SESSION_FREEZE ioctl
Date: Wed, 23 Dec 2026 12:13:54 -0500
Message-ID: <20261223171414.2923988-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 13D4A40015
X-Stat-Signature: fe94jxj7yn3f6cfm8s3p53k3mbbafrf5
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798046058-848403
X-HE-Meta: U2FsdGVkX18RlpJRaAneoa8x7I/tj4W7Xyu6qS+Le4k017beuF/blvkAP+pKz8L+rPHwUtlxEZ0qwMAp9tqQUY3bwS0BGos/amLkp745g0uAGrjL+NR73xie4TZiQsPoBGjmDaqP9lk8O7HSCYooOiFFKYTw/dLoIWjh+Ovzx2vFaFU54g1Ripl9S8cZz3YQjjEEWoqicaBJLMg2M83t3zULFIGogLPrpLFXCU2IR1S/a0TaAlBJoAy4P5FOir36Fyc3gzol5Zicj03whQV2iaBkPWsWoA7k3xMAmI4/9f6sZAv6icoFn06PGwaAGKdgbSRw/Z1QNFRbUUDif9/creDyvev+SWod1FN4uHSZ6+6AbqFabjUWl+QVWKKIgXx/qqO7dPps0nIGkNd9z5IWXxxDM1nHpwecBI6szQDNrHaDBKV2p10h1Zjx/AWT9Tgg4CzoFKmsmfGcRW+x7He2khsa5z0afnbEhvlFeTgQ2VCIQuY1NZmzpDfKn9sPo5S1z/HvHOnTmr1v6alt8C1y11ajnVsbfnL8dLH3prD6ij/fBOX7PK9UpwnJYBkuDt6GRx74uP1vsE4Dy1diTsOZuEtgkakXk7odZfu5Ka6tHUMaiNF5ag+4XClZhlbD7A0oUYtbdye8Fa3JEySau3VxBaxtzmKK3e48aymyrWvjmqFJusmHAV8B6TunkXME7+RcA731GF9RiUm14zXha6dAZwhfeP2Nzh9DqqtSLds7CjsNrg+FA8FjB6SZzxvscQobT0Lz3qxeCq0hsJmXwAXJ0XHjHNUEJQveIHEJ6sdtsylh/whIvzgoahLI+8CR3H3wEnv1ssf3FFzKWzZyZR5hREg7YZZbtvCRf5LNvnKt7TcA/J/+kfHwCenB/QQZFaoncLCdZmqYYVyqJaABsvEe8wsBKQiE2dxl/ICMlm2rJNfBxdBccNlp5aOYKuZ9GD95hdQ6/z4AvOpcfU/Vgq3
 S/ABrOYp
 3tedni/mMf2tMl8vf84PuW0UEjUQ0sjGGUV3I14VfHqDRwWp5W0HkiwesSApHPQaFt3eVFAHRzi2rbctKZf7DSdQldxo9fqoQcChQTCHAmKalbpmsd38W7/giFYK3JjyGPpzdm9z35KWfPetKYzhvdyooz3jtMuwPvk/1Gr9LClLomyQKV1/i3S2yGdHF+w51Z0O8103VMeQ+DHBwBkhrJoS5tBqKBo1oqwRQHYQC1OYDMh8aStb4ZdYBeCw83JZfFIPCVKKOrKB/YLVVBpDr2va+v69iJrwk1WN5nbLOxg8n55GfDWbWxjmO77fQqhNBqkNLeeg63YUxdB2c1BiVHjUpg6bvEAH8FjgdzLpj1z6vCfUx+YL+jOxszdzUDptFjLOnsOcuCa/6sANgKRqCTsdmqi0hartqvgGlrBSVCe5HXdJg7g29/rSxPUELCkOESMZDKG1j7mrNcABEd53IZY55t/n3ZSezT22Qtht++6bBKdcPqYvEJYyr1dw/UZLeoYEa7k7y0MuaE5QUTE1VhFWZSFjTYTYMMpS5SAGTFFmtP75EQp8KCfSqRBHY6FbdCPtO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LUO freezes sessions serially during kexec. This series adds
LIVEUPDATE_SESSION_FREEZE so workloads can freeze their sessions in
parallel as they pause before reboot, reducing blackout time.

By default, a frozen session remains tied to its FD. Closing the last
FD rolls back the freeze and releases the preserved files. Keeping it
open lets LUO skip the freeze callbacks at kexec.

Userspace can set LIVEUPDATE_SESSION_FREEZE_COMMIT on the initial freeze
or on a later call. LUO then serializes the session and its FLB
dependencies immediately, allowing the owner to close the FD and exit.

Commit is irreversible. If the update is aborted, LUO retains committed
sessions for the next KHO-enabled kexec. To allow rollback, freeze all
sessions before committing any of them.

Changelog:
v7:
- Defer lazy kho_block linking to kho-ro (Mike).
- Reuse the outgoing session rwsem for FLB serialization (Mike).
  Cache each FLB slot and take the registration lock once per session.
- Allow COMMIT after freeze and propagate serialization errors (Mike).
- Drop the unnecessary copyout to avoid -EFAULT after commit.
- At kexec, reserve slots and freeze files before committing any more
  sessions. Restore the iterator and block counts on failure.
- Clarify commit lifetime, rollback and concurrent file access (Mike).
- Test both COMMIT paths only in VMs and report actual return values.
- Verify that COMMIT preserves the memfd position captured by FREEZE.

Link: https://lore.kernel.org/all/20261118212845.2855249-1-pasha.tatashin@soleen.com/ # v6

Pasha Tatashin (6):
  liveupdate: Move file_set_ser handling to luo_session_serialize()
  liveupdate: luo_session: support incremental session serialization
  liveupdate: luo_flb: serialize outgoing FLBs incrementally
  liveupdate: Add LIVEUPDATE_SESSION_FREEZE ioctl to freeze sessions
    early
  selftests: liveupdate: Add unit tests for LIVEUPDATE_SESSION_FREEZE
  selftests: liveupdate: Test LIVEUPDATE_SESSION_FREEZE across kexec

 Documentation/userspace-api/liveupdate.rst    |   9 +
 include/linux/kho/block.h                     |   2 +-
 include/linux/liveupdate.h                    |   6 +-
 include/uapi/linux/liveupdate.h               |  47 +++-
 kernel/liveupdate/kho_block.c                 |  27 +--
 kernel/liveupdate/luo_core.c                  |  21 +-
 kernel/liveupdate/luo_file.c                  | 121 +++++-----
 kernel/liveupdate/luo_flb.c                   |  91 ++++----
 kernel/liveupdate/luo_internal.h              |  21 +-
 kernel/liveupdate/luo_session.c               | 207 ++++++++++++++----
 mm/memfd_luo.c                                |   5 +-
 .../liveupdate/lib/include/libliveupdate.h    |   1 +
 .../selftests/liveupdate/lib/lu_utils.c       |  13 ++
 .../testing/selftests/liveupdate/liveupdate.c |  48 ++++
 .../selftests/liveupdate/luo_multi_session.c  | 150 ++++++++++++-
 15 files changed, 571 insertions(+), 198 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0.rc2.307.g244b56dba8-goog


