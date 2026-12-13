Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AED73606A338
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=bc8NiSYg
Received: by kanga.kvack.org (Postfix)
	id CDD066B05B9; Sun, 13 Dec 2026 15:16:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C67CE6B05BA; Sun, 13 Dec 2026 15:16:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2EA86B05BB; Sun, 13 Dec 2026 15:16:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8F2656B05B9
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:16:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9570C0155
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:36 +0000 (UTC)
X-FDA: 85540067592.02.E3623A3
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	by imf18.hostedemail.com (Postfix) with ESMTP id DFD551C000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:34 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=bc8NiSYg;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf18.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192995;
	b=GDbyiVKmUg5HE7sRIipN5DNGyVfJLBjXKK+NxaYc9HmgcH8iy3kczGezV1FaowyHCmkK4R
	3SeWoZOsLpHtNnzfMM4ZdwPH2H7dGhEf5oNwlfNTl6AMJHXltsyWWuopzAhEpYKpszoFgD
	SMEQ0do8ww3WHueRijsF9fa3lNJ0PzM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192995;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KFJk3XMLf4d44U0/jOHxr6Si+vX8zmmjiUXwh97g6A0=;
	b=EoKWOcvPP+JTL1sD/aZAFiDUjCFZOqODWPvExRkWog0Ctj6ve6Vs4+pFrMx3r4bDjs0K40
	ghDPzVq+lNFYR3ynu9lhfW55FUjl4H73dZl3jH2mOm5qH+EQcuOe5b9fFlVncLTvXuhGLV
	+2IvJ0uahj0PAgDzjCjbhzkjEez27cc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=bc8NiSYg;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf18.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 3A51029BF;
	Sun, 13 Dec 2026 21:16:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797192991;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=KFJk3XMLf4d44U0/jOHxr6Si+vX8zmmjiUXwh97g6A0=;
	b=bc8NiSYgyt5KSntFqmfWgjolTipSmShkrdpelJjQ8nnsjPhUvioPn6Ohe79KyfRh
	epUOwFnnS4fJpK35mKW0RbbLC/jBwqZ1BI9vCokj+91iOlzI/xxsQkNzAPGhh7i4mJc
	qVW+d5XHC+rUqplcuBXj+FIb1AK+WpAAv/7QeHY9xDKlKDQdJOSavi5DteGKPsD/+QU
	IHD7Ql8QYaDFvzj+egWiVVwk9IMVoqYcMjgsHJFS6vOk9ObjtFY0j7TbKUMmlgE/B1Q
	KZXTedbLY4vR5/ExNuMB0db6CwDUov7o3H16JPAcmNu9H8CQKPuPJLt5EkfV+i41caS
	eIvn+kYCkA==
Received: by smtp.mailfence.com with ESMTPSA ; Sun, 13 Dec 2026 21:16:30 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kees Cook <kees@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>,
	Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] selftests/exec: add an address randomization test
Date: Sun, 13 Dec 2026 21:16:31 +0100 (CET)
Message-ID: <20261213201612.113812-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-258087@kernel.org>
References: <20261208060257.644536-1-brianwitte@mailfence.com> <20261208060257.644536-2-brianwitte@mailfence.com> <sashiko-outbox-258087@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: iuisH7UHdKxY6azihV8HfAkbXxEpPSNabXWeu/j8XHA=
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DFD551C000F
X-Stat-Signature: fuhn9tuss6geksmqc7dnmd4q6fgachj4
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DIET_1,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797192994-673738
X-HE-Meta: U2FsdGVkX1/riJbKWrG0IUS9U1R3Owh97YGJsR0qMUV/gCD6fYuoweA8ClcSsas8kUueTurU3NCpgO9nsZ7EJOPmqKH4VAAy6GDif6txen95UvpkL1Vy544Jyc8a/6e9rkj+V8CyrN0Kf4oUmbsFKSSJB6rF9Ibkv7u4NN/hff/USyJp4o4OFOjfARJ6YefzwvupsVkxN4a0e/MFo6a4AjxmPBYop6Eu/eC7x5Pwa1IKD3v6jWBoClkmvkAm+JbbIOs29GlaKqQ+YNywWcOC61AJL/WAW4bKFEOEtObl7O+o9nD+LlXNYl2f04z+06ImdsACphUpeY1GjdCTaL3Kwv9P8a0XWJQitzEoIbJdOjXgfaCBXm1zUAr+73dDkNhxadPITnAMJPV95IXv+0J5CPWH6asS0IiZOiQRP2cCm0y5Zt79qtBif/wIMTPcCIxIVG4GiPipeRhSd2YqyCT28J2KPAfDKmIQ3Rmr6+nH6veTdMxUnNgLdoGOAPsNfIFxXkjw7a55pwvL6mRWdOuZZ+aCNLj2usBE+bQKWqAnWEaXjtaKDNXMuDQtzpEaWvyBgtN3kbsjv3xj9zuozjtB7nYPXM4w4Qrk6vJl/EPxgRx671PdyVTCsD5kWs8Y2Y9cFqH41mce8hnBMDdKM3eu/p/sBC4dN1k5wdAJl5Jug+/WdweVwGt+Db5sKkmnsW2fCQogn9cUIBxxfXUxLWZ7GGsw3Rwl5mUiZdJVyY+GS626xU5kYPen0aQRJJ0S7rJlU5MdR2r3zxxlRTnBYN8j5q78oV1V9+H0zL6R1KbGEx3c970/Blbz/FFubDCUOSkOcPElKuH6ewtPQhFrgT8mbHnZqqyVRNorY31xTVgpONKEo3papguNzTpFVaVqCu1qK42R1gYsRWzVica/Rqlvl0nWJnchilKm+BoWF+pacLzs8+SWK3RkA69M1/G14UFNhILxKJnBy5Ci7cMp0R6
 iEYE8+yF
 KjccTVpZ2c2oBziBDcYCA0RM5grP+EN3vM0fHTI28qhvrjUtGwY+mb9LkIe7BPfhT8DiH6pZzIvOJxl0TrbiDJrcY8xnbmDZRT2LTiKb1MjPB3clGqzpvni//DYCYHpLcQoqmzyIBWal8LGXpsCR15aGG8Gd65wPhbEjswV5HWSGXoppIi4JPx2GBCBV6ppds/3GSILjwVf4nXsU7KhqqlK85Ra85wAuyCcPI9ARlvuWGMNQIj55k6RtxyFzyBuSwdSVmaBGOxl8TDgekYUMGBDkJjuC0qz7zAhh1wj2okIbwAhlRtBNEiWr29/EQ1k6YXUWg29SOXHaAXyTc2XlWGuwUXtowGP8rAxjfy2dFeRHCthTP9v/e00Ood6co+qiWW4l5xNQ6XIJp79mugFQSdbbVqisc6iOLy39mrMeTin3jeVc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v3 will fix six of the seven; the timeout one depends on the target.

> Does RANDOM_MIN account for PT_LOAD alignment masking on 32-bit ARM and
> MIPS?

It does not. With 8 bits of mmap_rnd_bits, 4K pages and a 64K p_align,
load_bias has 16 possible values. Chance of a false failure in 64
samples:

  RANDOM_MIN   false failure
  16 (v2)      23.5%
   8 (for v3)  1e-19

v3 will lower RANDOM_MIN to 8 and fix the comment, which only counts
mmap_rnd_bits. In QEMU (multi_v7), 1000 execs gave exactly 16
placements; the v2 check failed 7 of 40 runs, RANDOM_MIN 8 none.

> Can this compile-time check distinguish native x86 from User Mode Linux
> (ARCH=um)?

No. arch/um does not select ARCH_HAS_ELF_RANDOMIZE, and the test is the
same x86 binary on both. Under UML the executable never moved in 1000
execs and v2 fails 6 cases; v3 will look for "User Mode Linux" in
/proc/cpuinfo and skip them.

> Can waitpid() fail here and leave status uninitialized?

Yes, v3 will check the return value as have_userns() does.

> Could this fork+execve fan-out hit runner.sh's 45-second timeout on
> slower targets?

On a debug kernel under emulation, yes. Whole binary, worst of 5 or 10
runs:

  Cortex-A720                                 1.1 s
  Cortex-A520                                 1.8 s
  arm64, QEMU TCG                             9.9 s
  arm32, QEMU TCG                             9.0 s
  arm64, QEMU TCG, KASAN + UBSAN + lockdep     65 s

(Cortex: a phone's 7.3 distribution kernel; QEMU: 7.4-rc6 with this
series; all with the test as changed above.)

runner.sh kills the last at 45 s; that is what --override-timeout is
for, or exec/settings with timeout=180 if the default should cover it.

Teardown still runs after that kill: each case has its own process
group, so the case in flight finishes, and no aslr-tmp.* remained. Only
the harness's 30 s per-case kill would skip it; the slowest case there
took 2.2 s.

I would keep one region per case: skips are per region (the heap at
randomize_va_space=1, the ELF regions on UML), and shared samples would
fold them into one result.

> Will this skip message blame randomize_va_space when the architecture
> lacks ARCH_HAS_ELF_RANDOMIZE?

Yes, v3 will say which of the two is missing.

> Should setid_ignores_addr_no_randomize also skip when no_new_privs is
> already set in the test environment?

Yes, v3 will skip it when PR_GET_NO_NEW_PRIVS returns 1.

> Can these two tests silently pass on a nosuid mount without exercising
> no_new_privs or user-namespace mapping checks?

Yes: bprm_fill_uid() returns at mnt_may_suid() first, so from a nosuid
/tmp both pass. v3 will skip them on a nosuid mount, and skip the
fixed-placement tests when the region is not randomized at all.

Brian

