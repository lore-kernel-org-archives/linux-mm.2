Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E581B606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cs9vvDUG
Received: by kanga.kvack.org (Postfix)
	id 00D416B05DB; Mon,  7 Dec 2026 12:04:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFF8C6B05F2; Mon,  7 Dec 2026 12:03:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E155E6B05F4; Mon,  7 Dec 2026 12:03:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BBED36B05DB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:03:59 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3E15C120A57
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:03:59 +0000 (UTC)
X-FDA: 85517809398.14.811D51B
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf29.hostedemail.com (Postfix) with ESMTP id 70FA9120005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:03:57 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cs9vvDUG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663037;
	b=13PFp5Yvq2vXxNuNXJ/klbOXbrVcnw/N7kF/4VCJD9W9fSY4LdXCJV4NnkFG70F5Zyd+th
	KTjWfhIEE/BBKmAHHeMxCD1Yw6rRoV7JPHBrg+a9E1tUN1R3bmWiCABdo1d8UL26+beZU/
	viqZCkf9d2vV8cF1lYoAc+aIldthLts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=iwoDpTyTRcVtKK+K4HN2GZ8/+4cW8o3obUzYzl5782w=;
	b=Byxro6PRO8PwsbYlHgvhC8lYNURKj6lMJYAjcFA6iwdqlsM2Qc+uZIgO/lMrnQNx6WiOpU
	cKIqfCSblBGgse1UlEulDD6Dk3KD9bB44Xe/zlqQs0S389w8SVzjQRLIw5Mj/kbTOCyt2V
	NyDj7T4ZczUdct3wtWLCEccwliN3lr0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cs9vvDUG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so3866563eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663036; x=1797267836; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iwoDpTyTRcVtKK+K4HN2GZ8/+4cW8o3obUzYzl5782w=;
        b=cs9vvDUGrB/GwW34Q2LQUBjcM2RPi+zw7vPinkosgRzMq115A++lUQ+U/YQeGOFN4D
         xlVdYmajYVYousOjs8/t8EfOngPZzterqZ0xjUZR+ewEX6hHKXktMZkawcz7ZlSczkFU
         uYix5x99hnGVqVa01txGiXVYrFs9jcEoTvpOnmkAwZDb7xj2/i7aHuhUpz46vlabbhNw
         XVDGvHorl4VBJkkarzreGyc71ods+7lnR8hi3J5J1+MAJbGkB3qjgCiSu0cnmqFMyz34
         KjhmnEAbUKE+zhlJPsCYRQZp9tEXx4FmDykKbGVni57cymxOQdNRNueLFMieps9CyGog
         Sizw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663036; x=1797267836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwoDpTyTRcVtKK+K4HN2GZ8/+4cW8o3obUzYzl5782w=;
        b=DZZSWOhqS51wur3StDJDXBR2uB102ZOZmeLm+ieIi8LBkwvo1aOOmHbHMPRCldwY/p
         UWHvr8Fcsu6jNcF2FS8vQSzyUAVd2cTvkZFbyEe3eaUA5eZo4Uwz0Es09a6e72cFTXn+
         xklkCCFJ5BsXgJQ3eDFVqxvXajPNjOl+trxfWki7mCcGPuQI5T3rBZSmuJBNMB44nxT3
         QuLafOzp2XLV5RA6+qEjDQBV2+Bgb0hyDTiJVz9R+tF74tpZlyKECIFTSY4f+KZWK3YM
         iibogaPChxyYXsRJ37DaotGbxKwGqx+F77BOPqn4VMa3n9wvJPmroS7yu/aO4ky2kMC2
         ftDQ==
X-Forwarded-Encrypted: i=1; AL+hErHVl9Hxs54AqvBbflES4dsuq5MwmPEREW8Vkoh9QpXik0dx0z3qjlUO/n1tXVOpm8fqzfBjCTokoA==@kvack.org
X-Gm-Message-State: AB4q+uGH9WNlhZdI0HyT+Ua8X7FNkH52E7sAQyP2G79+MF6+MtsFWb/y
	QMgx/lM+qBHfz+0Xb5ttAcOSMg5unD19Mi8tbyt2wWBjmARo+gOdmxKt
X-Gm-Gg: AZFdTZdjKo7feLK2ugMG4vqKJ887P2kMhgPkUpeRV4jG91TG4fsSpMNanB8XQ87lUvo
	rdPQMRy1/Wh1vI3/Nz9wn2mheF4ufjx2LLCQTJnn4RJ0/iimrywOllUPWp5C8Pf5nS8fEnbPp3I
	NmQ6TQNh8dhOV8wIjaGAh8kovMWhPrMl8hcWawf5hV4WgHDLINJHcoZfblkP+I5Ke3JRtIAZoIj
	3f/U19CSiKNsV0GBeF3zYb5XvUddfUwU8szSJP1+hkUMDf8+V/RfSH8tzJKYGft/qeH/TViTWoa
	ori7zrfr03YLDf2+xC2hcNHGgC2M17ndPIV5hQZJVkV56Q0+0Pb31mjy/zOwFt8ScbAhedB/Hdx
	uBGgKwwxYT3RFOynEx3yiGzk4MlRcaySQpmVLaFUJbOKqR5ipCBKrMo9TYgW0HBLkI5xmnpRkOm
	Vdg/YdDloPLuEO8rFqa+k8ckyPXFHv6m0oOiJ6Y2qAzVQIvi10hnDqf+C66o5RYrRhksHjJ/xj4
	369iLJGlTat8UhP1mxOHt6MXVFVCw4yGruy+wf+ulgtbHtISXrFAlyQYOFvXtsfFWYPkorlWtws
	6NbWK5oUhnmGf/uwSHRGk7g8r+zmYZuj+8LXEHJJMyqbjllPXmpT
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-3875219f397mr11220595eec.38.1796663035773;
        Mon, 07 Dec 2026 09:03:55 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:03:55 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 0/4] mm/slub: two small cleanups and a small fix
Date: Tue,  8 Dec 2026 02:03:01 +0900
Message-ID: <20261207170310.2766044-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 70FA9120005
X-Stat-Signature: 6mudqtwqmjdhhxa919z7boww3t1bp94n
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796663037-257541
X-HE-Meta: U2FsdGVkX1//kJpT8ua4tqecXG6MGSzaBcUb1mByhfaxO7AmpUBMV1E6vRezNiz8emhQivdKfCmEZJeWDu5Zt7fObmwUaDlvQd3zDV+K8gxxlJnrruuMn5lQRYwmS6crXvqHe8yhMAMXzvtZOXFS7HFgkxoLQ9zL4XlYTt0CUdnwCuUwQSkYWAkwNDlcIMf2kOopn0naTeHCkkW7sUk2wV/+/etQZUX4uYZldkr/SbmecJCCCYdOXj2BDfxbAO1TCapNcGY6sxyxSGiT+m6skmGyUPkVEfYv8mlFau8W6m43knuUCg1aZ+k8I/mXbkxv8xDfrJ3L0ujbRXn3JdyGKDt9WCjJc6sQV8z8cDp41O/WXiAaraDxVkrzkZrcswOnhfNqSDS/4NWf6lhMOG5YSQGj5wAgpt2E8GSqwQZHXo/QKbmpsE39zY5uoAZh1G5qSLO7bhRaKSOnWA21GBFe827DSp/X3LCpjp5Lw0UE7LtQNtvZNd6FSL8yv0eGTNMmGo2k2Ox893ZtOLgasV2uXhf6NLvBssHSx7meOC3bBLEM2nuqjhX2uhso4JpQRms5fFw/v64IXoq8CVdrvaDrY9nZJ1snW4nXoQYp2WRfYmzKo46krHkeWAcFgjcf8hCsXzyarB6Bnuwm9VMcLzQC3hPqI4RUuR3gMRLygdw64t0cWKgkTZan8pvZ67OQYmhxDnyJPtT67haNc34yFo5GU3U+y5dSYxnO7tUGvv3JBUz0oiNtjFIfsIjWlBYjewRpCytgYTsF/VZhs4Rqa+GJ+xeTSst+vFdTk81PKLkJ0MGw7tUrLcPYSAPwKUggnGEi6es/KOdg2f1HsxdZYif+wGOMFCIMt6XqSw5TTTwFnMW/Iynt+TyT1NHbvvpAEEUXxOX2LkGW8pYsAM6agCtCkfoiGYdm0bfHotgnnuIRanFmRWDmtQvMOzL6qfIZ01crwgs23coZe3LFtgsNKZd
 A5THfLib
 bad+SEdVRWApW3En2W69K0ovcXGj3KeNDv619K/cFRSRMlgxK0aIRCZJvUEziimQBhVWJc7mwdnOAYjjx1aHXlJsMHhiP78brmQ3WE5DnhUARjW/ytK4yxns0gXdoGs8Q9HlJwcHdtcwXBoiOnPlYWC52ohlgkvpKCpz+iqLRRI2+BbaH2V2hotx5eStZDtH1JT6wTiCmDgIcJ/rk5l5rZjMuwjXpemWzyDjdqHUqlk7g6XrwQ/xdMWoupfULp+cpZPjNCt7+G7MnaVrwCOYKRpu2OWSZKiaK5bPkhyC2T6XyfEMyxtORd4mnASproe3Et1ASl7gj2mKS2wacNM2JknkWnesbTvH12kS5zKP1eA0Uy0/+mqLIMQudf1XDsOE7ckP5QsF9JEoMAYdvXj3BtKv1xXCqP2407QsIXuSkWK90RLmamtqyJIKv8WDSWCRvwRRByjv/KSQ8BlDjcOQ7qiWGDTGeYVCisMYhFsoZkSM9jiG2kEMFNSGDaQAT8hn6DkzLfWOoYEYjBP4rTkkfi0Ae8s0R1fQzIWlFox+KfSVLBhNSRs1ueCCImdH3M82uNiN+ry03BgUMI+PAR7D4VpThjsHDHLrk6njyzEINKLspUxnwONKFcgZgmkbvx64G2FegQfpR7jG61YBoTiiYDdKbIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

While reading the slab code, I found two small cleanups and a small fix.

Patch 1 removes the always-true check in calculate_sizes().

Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
kmem_cache_zalloc().

Patch 3 copies only the requested size in kvrealloc() instead of
ksize(p) bytes.

Patch 4 adds a test case for patch 3.

These are *really* not urgent, so it is totally okay to respond after
the firefighting is over.

---
Changes from v1 [1]
- factor out realloc_orig_size() from __do_krealloc() and use it in
  kvrealloc() (patch 3)
- add unit test (patch 4) 
- add reviewed-by tag by Jose to patch 1 and 2

[1] https://lore.kernel.org/all/20261201165256.1286791-1-ekffu200098@gmail.com/

Sang-Heon Jeon (4):
  mm/slub: remove always-true check in calculate_sizes()
  mm/slub: use kmem_cache_alloc() in bootstrap()
  mm/slub: copy only the requested size in kvrealloc()
  lib/tests/slub_kunit: add a test case for kvrealloc()

 lib/tests/slub_kunit.c | 27 ++++++++++++++++++
 mm/slub.c              | 64 +++++++++++++++++++++++++-----------------
 2 files changed, 65 insertions(+), 26 deletions(-)


base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
-- 
2.53.0


