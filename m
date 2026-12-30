Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8ACC606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHrC8pJC
Received: by kanga.kvack.org (Postfix)
	id 89BDB6B05B5; Wed, 30 Dec 2026 13:53:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84C266B05B6; Wed, 30 Dec 2026 13:53:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 762106B05B7; Wed, 30 Dec 2026 13:53:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 552BE6B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:53:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B547F40181
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
X-FDA: 85601547780.10.A04459A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 375A410000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MHrC8pJC;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798656809;
	b=dQZfuOTgcKSpdW6yc827Ug8ulEwewsWbMok7QRADkN8rnvKgwanekSZjiiFAlZYJKTLeW/
	KQA0JoH69YR1hcaMG/zmu3wkiKFM32pvYJatzeIjH+4QdIb8Xi6DJjWEuGjLGBuTYTJutP
	PpAQl0y59u7JsgJoBYCm2Wv+EP+DyhM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798656809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=KuV2CJ36B36gF6YsKiz2gwotlpuBaJqVTexupjMCfWQ=;
	b=yqv/lKYcL8NOvOQsACV5yTTess9rhcZOyRICqRmu9HcJgrWaXcfnOg703zxUdtvyeMFzCx
	L50LOzoijcfWyRdnl6RDfK1EWW1sdpwKIRnJKtm8+6aFR5Vdgt8NYpakWB7NTo5aZCaZLC
	uHTvJbrpiMqLzzmSRjQsJqKrxYMamWI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MHrC8pJC;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89BF860D5D;
	Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589861F000DA;
	Wed, 30 Dec 2026 18:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656808;
	bh=KuV2CJ36B36gF6YsKiz2gwotlpuBaJqVTexupjMCfWQ=;
	h=From:To:Cc:Subject:Date;
	b=MHrC8pJCoLILQszR/CAYEx//j4E9pkTWMloEB1tnoft/T/yXKEh8niWSXbrpmZeNZ
	 WzWvqE5KHZtB2nZPctPJYT+ADCjdqrzp7p24GbFmSYYemEoaYsIKjUCppGkFNrTunL
	 xx35MgG2oeH3ZbAmJ6HcarVBQRjn5A5SUVRpWDtjpXh9+zrGm2iIk249K11M3VSWuN
	 kcR/J131m8cQy3achzYc98oVFqXh9pwzaxqjbHRKxNdR+FALhVjUjsCQlFFsjUM9F5
	 gZiVXxqGQlZRPSjwEN0F+m1LoJOanrdM1mTUb0U5oO+RPMMCIlp0y7JpN7ms1hG8o/
	 XwTezDJHmg2cA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 0/3] kho: fix FDT property access and stale handover data
Date: Wed, 30 Dec 2026 13:53:22 -0500
Message-ID: <20261230185325.3308678-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 375A410000E
X-Rspam-User:
X-Stat-Signature: o1n1zgqzbtqt9xas1jpbxzg3twdyopey
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798656809-1892
X-HE-Meta: U2FsdGVkX1/ItrEwYaGOoOPlLPl6W+BiijDZYqeugSqKzkG+d0J79Bf81rSvgBfiWBtcuphhwUQSkwyrSVaBpRF82qrwqTZR8qT3cNKNjTfmcQKJEuY5w/4jyt450Bf9oHfw4B4GoBG9Q5f9Kb8/0PK7F//1iRl/Qly2EtJfstVa9aL95CnCMUPOp21yD4tIYQuQ7rXDSSV90wzCAE7RGeobKvEsgZmmInAYlPVZfviqjwXPB6Bc/pdtxnWoitxgTyV500IoyV1+AD7HiNGatN9KfxarjdCxMgBlRb6njHd+O37sKZ7h0qgoh4gkadJnO8yqyt1hvUpCSq7pRaxjyZQlwkwvMC87egCzn3mXbj1K14xC4N+/GJOYCN376iD0IL4JKvz8wG1SpjR+ItFhwsS6qJ4mRS8aM2IOh2bkcUJPeLwuINYhXR/Zpt/HVasLPIBMilFCbonbYUdQJEdLIvXkBLo3tFaiorpxVWykKME1ON2nHcTJWbGNi1nY1JlOY96ktNTEBzZ5wjTbMFqqXZoDJNJ4BDAbNI0NP4FzGuqh8b7ugn+uL/T8PG7XmAuqYkw4YXTsHJyzbFsqDYozR81ncCnJoOpeQQiXfIKYNzeWzFCsnWj/R6Cnns0wfYobzIVmgpe1bX9RQ7z10fyq73FU9oj21djjNiaIa3NOSzPJc70iNm6dFyWTO3pR0bljZ7LvL4vl8bPWuX5X5Q7TM97Y2083Nc3U9fcqv1/8uj4PGjlzFma0/AzdYE9Uv0jucrqC4S+erzk9k1o9UU1zK2Ysy1LEEdzA+k3BbICiIY122t/nNVdddvE8cZOKhDKOyqvTD/b6qYhcfW77Cvb5QfeCh2uJ79sTP78vrqEf0byK15ZAnTVSN7StegmVbDtS8KK6P/S8af/UNgT25rysqd5UyiomTvGvh3C1cdcnEyzs9xfAqYZSURUV+GNPQV7roeqbJxS+xBnLrfaV9Bf
 hipJTYsE
 YArU392FoNAxBdosQB1PXDrm6IZhCUiZcGo49gDgVi1ueoJwzpG+HWN9ZAa8hfKtXBB2rcIlq2MQnYCC5XUPMSzL9wCu1RZx7VdLADMvPY1ttwdgor0kyD1R/7Tl7590HjvsjzZxn7SQosusFNxXf7fqCl+KGDI6e+rocofIY3/k/ZU/jk1FLgBt4nszn3PyH35ods17a7mLdr2Qcg+RchovYbDXNpRO7WkNpISws2p7JHBj5IorTtIQWX2KU1bqEcmSoYTbOuEdWKz5T9Tac2PoLhOO9J1yVtWBVP6Ti4kFb8uZsg90XJzPf3rL65SeJH4TAp1oU9rOEGhe3rWZXlf/YS1ygb0UTtwTzQTiityhkQpjB4WlDlhGsa7L2/zhIT721i9uyNcB/cv1+Acf8Hl/0uWdWUmLXBCvoSlWwr5d3Lu2fZbcn2jhTuA/cjqzF/pT6XNuuuXXMuGk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A couple more fixes from working on kho-ro series...

FDT properties need only be four-byte aligned. With
CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
showed up in memblock. The first two patches use get_unaligned() for
these reads.

The last patch fixes a separate issue with successive kexecs. A
kernel built without kho support can reuse the memory described by
inherited /chosen properties, then pass those properties to the next
kernel. Remove the stale properties when copying the device tree,
even when the current kernel cannot provide a new handover.

The x86-64 QEMU tests covered kexec with and without reserve_mem=.
Host tests using libfdt also checked that the outgoing device tree
drops stale properties with kho both enabled and disabled.

No need to backport these to stable, so no Fixes.

Changes in v2:
- Patch 3: check IS_ENABLED(CONFIG_KEXEC_HANDOVER) in a separate if
  statement before checking the handover fields (Mike Rapoport).
- Collect Chris Down's Reviewed-by and Tested-by tags on all three
  patches (kept on patch 3 since splitting the if does not change
  behavior).

v1: https://lore.kernel.org/all/20261224222938.811248-1-tatashin@kernel.org

Pasha Tatashin (3):
  kho: read 64-bit subtree properties with get_unaligned()
  mm/memblock: use get_unaligned() for kho memory reservations
  of: kexec: remove stale kho properties even without kho support

 drivers/of/kexec.c           |  5 +++--
 kernel/liveupdate/kho_core.c |  6 +++---
 mm/memblock.c                | 16 ++++++++++------
 3 files changed, 16 insertions(+), 11 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d

