Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 508AF606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lneadQnB
Received: by kanga.kvack.org (Postfix)
	id 96D666B0650; Wed,  9 Dec 2026 21:49:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F65F6B0652; Wed,  9 Dec 2026 21:49:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80D1B6B0654; Wed,  9 Dec 2026 21:49:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 40B576B0650
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:49:50 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 698121405E2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:50 +0000 (UTC)
X-FDA: 85526543340.30.48A8484
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9F1851C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=lneadQnB;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf18.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870988;
	b=0DCtKO5tkIbIjnheZ+0EwAhIx2HmYzegUOLqsdPpvDgCImuBaKKQSOPZTjQRJbOINSDgfa
	EFDoDl2qCVkbnGVp961lqc3qgVrzAE6xTNaBl+xBVmfaZmX6P+EXopyZYM0RG0Qvr0fNzj
	nMQu/PvDjZHqhpQZREAy3jEceqmojqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6kscYHA/tVpeMPKWOvvUnoZaMAE8ZkeSxfKtmKv9xDY=;
	b=6rlrrDWN3ifWfdRQ7Q2NpBmaSynVocm5K3mf7glnvdbxFHxi7jwqjYe3+3FNwOuLujLDER
	i6FQdV+sav5wzgpMinintXoeVEcXjbJKaE4SCnUrYhUWG7CXBaB0IfSMD+fSeK5y1z2SB5
	ekjOP0q174U8EmwkpRdsJohNRbNb1Sw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=lneadQnB;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf18.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6k
	scYHA/tVpeMPKWOvvUnoZaMAE8ZkeSxfKtmKv9xDY=; b=lneadQnBR6/iCPXpIZ
	jWV/uueZU2Gylp+qj6L/oaxrCdA6hLQSEv5D58PpVazLp1Uj0/FhhCTUg0d2H/rn
	G+lPHDe7r1ApPezx4Er6DV81ZvuwuVZXYsh/TCpkG2nqok8G7RvXY0nx1Ox9yzWi
	luJohJJYF9jpWgBf5JWX3p6BQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXoJ4+ExpraLOfKw--.59516S2;
	Thu, 10 Dec 2026 10:49:35 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Thu, 10 Dec 2026 10:49:32 +0800
Message-Id: <20261210024934.1501204-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgAXoJ4+ExpraLOfKw--.59516S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw4fGr1ktr1rKw43Gr48WFg_yoWkArb_ua
	ykta45K3WkZFyYgFW7uF17Jry8ZFWUZr1ru348WwsrZ3sFy3ZI9w4kArWIvFyxWF4DAF15
	JF1UZFyfZwnagjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ha0PUUUUU==
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6B81SGsaEz9U0AAA3T
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9F1851C0004
X-Stat-Signature: nqkpmsn5iixm6msx41hfxh5dqkf5qzus
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796870986-465129
X-HE-Meta: U2FsdGVkX1/wLpwjovp0myKfylv8EJRW22UFGCdU4YpRa4JI4BkG2Id4p/UVlqVwnMGDgRiw/me6Hqts5e3I8ey3IkIcjZU48D5qzQNbYp0lSx42ID9Kfgfxn5hlYp/joztjYqkRveEyIV6yjZCxlX3d449/BOAKBF0ej8s4L0G5uq8Qn3eEpRMWjDddnBiao2Isd3uy7c8yV5jifyVXV/5sb8gR3Jdr90abtJLb/F4ibjINF5Bvx4r4pMOU9WmxLYzVUbp1FGy+keapB4mCKJtTjlWMe88ZJ/rSHRBaxV9FsShoRKhjTUYCAARw5vXI7ej9BjhqFzyvggNF7WOL1/30IogdOkMOW3TmV9fUxocxmWa6zRmGPIA0dgRgjdbbm2mbNA38qwcp1zisSyLmpGxjwH30NmdQd8B/e72TSpPBvbLkTmiA6deScVArWDMJBSRoxfw6EqYUczgHjYfxGgfqnbgbkoT1RZ60Xs54T4PYaZ2keSykvg5kERWaVhX5BVJ3jurcHozqmIvKGNKeLSQYLrEQoJNCUs0z5ZRn+wCgqMmmYGRt4WzXlk6DLyKb7aRERfjAKbS8XPG7Y/9Fx1hu0gSwEqwz8SZYiCfMzTKHg75sRNKCL+vtAnerW7kBjD2XIZTcCgPqySt1DOodPXn8hSU7v7APj30vKXlXF4rUyBDHuCnJHC+rhI7r86gVP+ewBApkgm1Z9yxoCGGtMTmS1i8fmqyjLd1IS8MnxX2PpvkBrsfgMDjKOywt4UIDFjp54I3qRpPa0VVSbtyQd/U++fPwJkB9OuFJkbqf1TwbzmsxTYy/9DqluqqXWyKn501L0dUF8lzaNNBHIWrA7uAjql/ValiOeaAIAmYTbV/RuhEXNbgzz83G2i9WE4TGRaXL3e8RwvFI/CGXl4q4IapT0h8l5LD8T1+UigghjZZwkJR0vKJRtazR7y22Mi9Hz0ueeww4I3OjZH9SOxR
 5tb/LviL
 VMtKTx8lrHBOVV4yakBbhigitVLy6NSgpe9c383Og/DaCOWzNxcZWzYTEgd6D9E8Vgplbv5WjUHZYdc20LSkzJpvoHwPFCa9647Z+MxkqmHGBMJZ6XJOhyMzhFBgqxbp8NOVimZFlJG4ff08OXizu2YW9jxIq12Pe+3hN3+vXs31b3a9BwvniAKQ/7T7Xic5Tk396fq8ghZL+UoslSg1F8+dZHe7nBkLdp4bXQrGIfuv7B0bDBfk3MLkPxtD6PLUhxjq1B03sLzdKZ+1+vq+GRm+iwKSG4hpBHJGlgF/KxnZb59ARkRR3y7gXKqlDwnvYFUQtlOOIuqw5Mj0X7zAI/HQiaTt3zAOjCOjIAutIC9R6uJeoGqZH75zg5CxIX+LS3oIB0MTsbmHWkl3B7mYnOG/16Dt+j/Gb8fyB7wsO6aKxKy5IvImH900zgfINBUVu6GSs5R+JWljWTHw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values
in unsigned long, which is 32 bits on 32-bit architectures.  The
products overflow under normal operating conditions with default
parameters, producing incorrect results for region age tracking,
interval auto-tuning, and region merge weighted averages.

Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
Patch 2 fixes damon_merge_two_regions().

These are independent fixes but address the same class of 32-bit
overflow.  The fixes follow the same div64_u64 pattern used in earlier
DAMON 32-bit overflow fixes.

Changes in v2:
- Use div_u64 and mul_u64_u64_div_u64 in damon_get_intervals_score()
  instead of raw division and mult_frac to avoid 32-bit linking errors.
- Add missing Fixes tag for the age calculation in patch 2.

liujinlong (2):
  damon/core: fix 32-bit overflow in age and intervals score
  damon/core: fix 32-bit overflow in region merge

 mm/damon/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

-- 
2.25.1


