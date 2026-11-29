Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21328606A324
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMFy8+0t
Received: by kanga.kvack.org (Postfix)
	id 914AA6B05B6; Sat, 28 Nov 2026 23:00:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C4C96B05B7; Sat, 28 Nov 2026 23:00:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73F416B05B8; Sat, 28 Nov 2026 23:00:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D254C6B05B6
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E652540511
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:46 +0000 (UTC)
X-FDA: 85486805292.08.8A3E418
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	by imf28.hostedemail.com (Postfix) with ESMTP id 301EAC000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:45 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zMFy8+0t;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.49 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924845;
	b=bgqbkxlhpfxLKQdy+jlzr9P1qAb2PoC/fEJ4VV0WzPSCGC+1FXZx4UHdIfzzK4yqKX1CgQ
	p1bTeeAEaUjGeQISpwtvRyn0jSw0/9NhQCTeozt6JPW+bD9uE9rjNyTeRag2UtCEGc2fWC
	J3Srjs9Hyna9beeSjxXra0psEOxLV8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
	b=uZnt3Jwl+MeAh7MbZw5NO+k/butMrEVyBiMkTI70zjX1QTuNbKLKbS6L1RYeceuJ5ByY4p
	ZIuDMl/fdWfwDlkJC/lS/Jx45mQp6vLNurZJRgHyF0/PwGyo2F91IrCTIEOihIJMCUUuc+
	XvIAmABO04L+amMnoydEmWj/QHvUrDI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zMFy8+0t;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.49 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921318b2eb8so116300096d6.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924844; x=1796529644; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=zMFy8+0tU6PVbK5uhmLVjunelb+yXQzNdTGuMvB07w7j71nmHkBO87dvIcTYYKT1Ed
         7PjnuX6UnpmrXT21Q1Biu5/7s8ZQbvJH6L5JF+/suvOMYP0wBtm3o+ChxsD6EaNNYGqf
         s3QS4tDQQdF81F+hzSjT6Ry37ohsankmirPkVfG3NfsaA7ZJLjoDNMHDlVRW2qAk10t+
         KH2wNdQfXO61yyhKjvP41C1eVBGaxXyKvSzrN6u8ID/UboJ3D9TozPi2sis5u22QKTm5
         WkoQyATzzsIQuhipAffp9As1zpppJ/GklWPNLiIiPLIABcgss1Z0kgghhZc40p882ZnF
         wxBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924844; x=1796529644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=XpGAnBFxJ/lu+HO/YS3E1bPdTt9FbZDkzIQJFu/cb/yLiXGfxahKXoTaCABySUhWR5
         ZA/yZFDv8qbDVFYMdHy5Agp70Kh61F6Wb1RrZE5t0f1HJlOLCdqD41w3/SdcZY823DX+
         e2tD2tz/zNLC/yLifEYkPoFaness5ZqlIxVJusOw/miJdJfNMGwe3G+XrOGv6NzUUCGh
         32HBFsVAibmiuMSkPdqtVUXqN6FjKwSZmUSr5A51f/UXIAkqHGdPguQuarasN+algKlo
         D4qXJGYXf/Erfzhr2dMgl8UICsWmDyDp7O+1SaMzm9DrZ1rBavbR8nK6JRYJYVQPuKCa
         IF7g==
X-Forwarded-Encrypted: i=1; AL+hErGrJaXLGTY/T91vG6l0a8eW/HU1zyYKnBqbDBWsKjaQvsO6ff2JHJ3py5+MQ+vquPATez0+JDPoWQ==@kvack.org
X-Gm-Message-State: APuU4Z+0/ZeUN5aAQXCwmPwmadvqfWEMk3vMhq6IMBAkfJwP07eBhcOE
	khMkEC/3s1kz5RMmvPDvDjODY1RlgBfFp2HXJJXrDVAicZ0MMPGZ8Rd5
X-Gm-Gg: AZFdTZf7MeBbHCmGU5ACe5p7RFHMJTTE+R30XDZZ5IaU6Kz01AB2kCwfneHuYeKm1dC
	y/F6sxfMrVWuW6rMOsGFkkO3PGHZSEKdqggJed9Wmt837huDx6AIUdWxvB8115wCf+ow4GDZj9e
	G4MDkUsuI6HNWyKPd48XT0XkhzqkdDL835DX02gHIrIrlyugkWgrazrNhyG12cOMnX42Uy47YdB
	KspUMCEFjl63VOxIaCAFTpCmjLpjJSACWP10HlD3tO+3B/ivZLaPRjFlL7wlY2c0fSNr/ok5Coa
	gvECRk7AyRXd3DVS2Fk7d0JMqNzuqSdwlcoC/prIO+TJYr5JDgm+JWP6BWfUVUBB3ndArnAdDzX
	JAAwe1Xd6xLz+GrlwTavdkeFqQz05K4fSHIE9b5W9roQ86C65SfWVkrjNvstqVVToRgpDaBKOCN
	X6yLWuXCZy5IYHP1/JFE4tHsEk3H6s4aeXfCI19dKlXRqr1sw7vxYK56mjyEh76yhFBm1ew89cZ
	MkJMajbJatg4MEns0yzCujf3OXtMH5NMUcvyY5dXaU/btekegugXkeCYBwh67Z8oZvw1OEd2UIQ
	oepIx0XQbo93bjpVyWQoYlYViou/YrEp468+rKh7QvpHFgz6njdAdCBFMB9VpJDbeq4gQ3Ira3x
	mgeya1jKuN0CnEHxki7fzg4Zo9Q==
X-Received: by 2002:a05:622a:a946:10b0:55d:846e:5b43 with SMTP id d75a77b69052e-55d846e83b4mr402376861cf.42.1795924844248;
        Sat, 28 Nov 2026 20:00:44 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm255511266d6.0.2026.11.28.20.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:43 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
Date: Sun, 29 Nov 2026 07:00:38 +0300
Message-ID: <20261129040041.37139-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: rftf6pro145twj4r9smucheaskbr1exb
X-Rspamd-Queue-Id: 301EAC000B
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795924845-18040
X-HE-Meta: U2FsdGVkX19ogsjEmunGFcShWkUFv6PnHdwBOdDMaD6ZlNLqeNq+tIDAgjiLRd1R9IwyHrgaIVUKBRxMzkQWVOgCwTE90YzTT0sG/grp1bu7bZflCJDfwN4cUjWcqVY4Y0ZnJrBayK5UuKCvgw802ffKp7cGjzuL2sgc6NNnBHSnEyF3XesyNg7ZK2hSeVcaXceQgrWbXIYnhRqu4LCbUWk3Jero0qm1oTtyghaT4p/HLoOwDcyN3pC7NCZzc6DK/JFcOkysnwYZy4hXvvgjX/JiccynMjQAQjatbF9JOPfdJs+bgjXH1ZUKiF/c2Ftpf8HTSgF4GhgbBirIp3xImq0lja8BM6vSrFyausg76JIkzmkSdiU1qGptDR9+oL//pEh9nFnMOQ2ysR9je3DBEr3/ydrlC5HGfOmAMAvoMYRfoUHnVCo8OIKYI+yWuaEP8hCPk0WV774OlG72OVF3rYmuT/NXA+O4atSAZx2eZR1lAYWj4Nq7sT6nvUgIckX47SoK1FH4i73aqUQyu/LvVKqYYrGHBx4F7FXqiVGuL/qMagIH6/sWhH3xNzB2bKMltxs/mB4cXktnuqHN+d1ZscE2XVjJDXxwr3jiSHeJEyUKujQ0GP/0AG0jRaL6019fFAN9+zUENv9XyacCVl30o2NxXzKiR4/cw9RUnm8JRdrTBZDESMlKTk0cRzlLUJjYzeJT7dh/g+9GZ0RFPh0k297Gq3CPzLKZyNXiDvxpp5NQYN+4QrITz25OT9XCVzKp62Cg9GSUr/KKFMbatqBxCqUdMenTZ8BN15DebQmA378/Mit1e2WXdQuT2Dg7f/wlE6Rvx0Bw1oOibcDWEsauf6/6effJYR0yEcAvBsL4asgdXwTaYYM8NszqXFw928exer07kgjr8bqa++tUGmSA7taH+Cn/48bUgZOWtwkP3pbytexPMyklhSNKJRaPxmGzKFg34Vq813GXT/FN49x
 YoU2oBhq
 2M+34pJVf6bCW4ACMNB+bON9kYNE+xSq6o3RBjcNpSx8NYY9gKJ3ld1IoJh22GxC+R3w9KFqBZlPoGIl0rdMmWGjMPtdZvYHERBSUTYtmeVy30CN+NQouEiYamhqMfbclDhUneRByFl4RtQ1AtLgZ/Eu6lD1Z6EDUKNzU6LZ96M69lOUSviVEG/XWsm+IroIUPx9I0KEKJriqNPXK/hRMs77Gwl6wiNtL2vOBGZhLS/BXvPu4dkwegMO3q0nfMvZLVeT0bFqD1d3ZAEfdKPlY2E0i3P4gYbK1zzn8g1b8OZMTzYQoojYe+eUHqYqPubUAFqsm0pqRJUnGxkBerGgdmDuT/z9br5wcwclxR5U1rB/tEv3CmCQxKMwsTvWrYx0ctNuVuH/YECAGLqp+xJhMX1KP15hgzqCfuHmg2N0cEDj3FYYUHKBGhVX/hfwOsQScKHnIqZfDfY3XmGyt+axutTfqN7Tti2C78M6VMsockaVguRv6OX61QNHtfQLAPewG8p311ikU03zwfWFMmIsumoowr+wqOczeSinPfDTx9kuuJhh9nKxZohesdFM0SUDxOA4LdLevXImS2/f/ngUDJIkjih68RsV1yeSe4eEfecLHmhv86HN+yes8QGhQt512Cy2c3oHsb8GPXdZaRIbtBL+SKj6PQwJd7lyu5suGUb/n6cjoWQgsqO3M3DqNDuCRGqtdlobNToByznA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write through /proc/self/mem into a mapping that is not writable is
performed by the kernel as a forced write.  Since commit
41e8149c8892 ("proc: add config & param to block forcing mem writes")
such a write is refused unless the writing task is tracing the target
task, the kernel was built with CONFIG_PROC_MEM_ALWAYS_FORCE, or it was
booted with proc_mem.force_override=always.  Commit
599bbba5a36f ("proc: make PROC_MEM_FORCE_PTRACE the Kconfig default") made
the refusal the default.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config.
That fragment is merged into the kernel configuration only when it is
requested, so a test binary run against a distribution kernel is not
covered, and mkdirty and the ksm PROT_NONE test then report failures
instead of skipping:

    not ok 1 write() failed
    not ok 5 ptrace write failed

The first patch adds a probe to vm_util that reports whether such a write
is permitted.  The kernel reports a refused forced write as -EIO, because
the transfer copies zero bytes and mem_rw() maps that to -EIO.  The same
error also covers any other zero-byte remote access, so the probe treats
-EIO as a refusal but returns a distinct value for every other outcome:
the tests skip only on -EIO, and once the probe is allowed a real fault in
the test below still fails.

This is deliberately not a check of errno on the tests' own write: that
was raised in the April discussion of the mm/config fix, and checking the
result of the operation under test cannot tell a policy refusal from a
failure of the operation itself.  The probe isolates the question, and
the test then either runs unchanged or is skipped at its entry.

Tested on x86_64 with a kernel built from this base whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot
    mkdirty              pass:3 skip:3 (2 EIO from the probe, 1 no uffd)
    ksm_functional_tests pass:8 skip:2 (test_prot_none, 1 no uffd)

  boot with proc_mem.force_override=always
    mkdirty              pass:5 skip:1 (no uffd)
    ksm_functional_tests pass:9 skip:1 (no uffd)

When the probe causes a skip, it is reported as "FOLL_FORCE write into
a ... mapping returned EIO", and no other test changes its result.


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 +++
 tools/testing/selftests/mm/mkdirty.c          | 13 ++++++
 tools/testing/selftests/mm/vm_util.c          | 42 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          | 16 +++++++
 4 files changed, 76 insertions(+)

-- 
2.43.0


