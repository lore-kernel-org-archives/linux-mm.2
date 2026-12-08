Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F31B8606A696
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=qDlOieZ8
Received: by kanga.kvack.org (Postfix)
	id 1DF9B6B05B3; Tue,  8 Dec 2026 01:04:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B73E6B05B5; Tue,  8 Dec 2026 01:04:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F4646B05B7; Tue,  8 Dec 2026 01:04:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DA73A6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:04:08 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 46298A0ACF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:04:07 +0000 (UTC)
X-FDA: 85519775334.12.060515F
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6FB01A0011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:04:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=qDlOieZ8;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf25.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796709845;
	b=prNwb3m5j/RelPIfH3jTvZUTC6ufFiujWJ67LFvFgD0m0v9V+MkBByPdA847fKydzDqPGO
	ktbtb0bpBxkRPhkwE7J6D1K9rtFGh47LTyi3QhtbdaEYUoTWnYUcQ036v6Kh+EHr1CHaL/
	TWhqxo/E2ZTSl14iLVF/6Z0l3yZkx1k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796709845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ibPRVgKuYY5S/HTy3W/nvi0G0S3bnj0HYdbZYanASNk=;
	b=D5IaAuzoe6TqCRHU8Ywt2MLYux2i3JHAn1D13m9/Ftu+EDpqhV/0Qr+Z8JffBtMLKgNJSF
	Iwc8CThPT39fe9l9NbFyscnHOPlKH+9hhu0zM7RCYBnkCdyuyE2OLFLm77EtWyWQ9UD3l+
	zi7PZIxu2tOcS3TyiBpBgcfzNwA8h0k=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=qDlOieZ8;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf25.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 33E4D638;
	Tue,  8 Dec 2026 07:04:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796709840;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From;
	bh=ibPRVgKuYY5S/HTy3W/nvi0G0S3bnj0HYdbZYanASNk=;
	b=qDlOieZ8Lwsllz7/Z2JHa/NPyXEq5WRh8nNLdNYmLEjihL+KK0ysOa3gD2pEu2HD
	51SxLKQ87cRea36YSTVPtC35ZkovPN5+2iuswVhEAhcof6ziRo4SUFTIFQJWdDs4LAb
	bBri8k7ZM5tLZJIa+ZP4e1/IQk/nAWWdkvxOCoErqz7nPgZTdtNHSovwGnLnFjwfjm0
	NRvrbWQ9X1pF+D3J3P7bkrF38KHdEYgtUrm3OaguVGASKxHqCwAKs4pv2ONsx9TiYDj
	tDdGXNpW9nPp/tyusmoAr6eg/2BkeRcj6A4/Vg+7CtDsKNXCWan1qOt7U6oZxlJG24Q
	slje7Xn4uQ==
Received: by smtp.mailfence.com with ESMTPSA ; Tue, 8 Dec 2026 07:03:58 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Kees Cook <kees@kernel.org>
Cc: Rik van Riel <riel@surriel.com>,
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
Subject: [PATCH v2 0/3] exec: randomize the argument block's in-page offset
Date: Tue, 8 Dec 2026 07:04:00 +0100 (CET)
Message-ID: <20261208060257.644536-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: AxRWCo1vQvaW6peSwW/Kx5cepYuOjJQefLi6pQP4vkI=
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ptweq9ynmpja581nr8e5xt5rx1khf14z
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6FB01A0011
X-HE-Tag: 1796709845-345958
X-HE-Meta: U2FsdGVkX1/vzezbNvwPm4H60485CQphd+mZTN7pDQyqHDJ28An/HwRpwMguGWdCuEpgbxki+NiWohExdtnygTx8oJfhKl6WA5uZ0jywl2Lpm2a+nym68cB3eg8BXiA0FU+O5sDghu1vb9gtBvjyg+isdjL1zujlUi/6X6eIV/6dFtpPLXHepZEAZ1w/hkIbbJuQkCVsciw9OJKlHvCvLFQ0bvzXAlrI1esmMGBn5fB3/9x+OM7D86MvV94b+RjniZKWZvgPW1dbc22BA9IcO53qpc+ELMhtZsgYNZwvjO6ZS5G6tREe8oNtPQYkkI6Vwi+v6itOfRXjgunsvgeWXOmrwroeCS6KXD/9u4I+lkia3Pi+82uJozc9gly9GvVnTSX0QHP7K6TkPw0mgZSBK3xDqHo8NEqdHTkoSstZcmm//gnuXieMoBiuVUy3gPOwZzIpkXDOoDcZFSzBwQ3sisTID+L3MrC2idLauz5p08eU2kJIgw8A3Kqaw/nLEarK2TII7ArgpECTXiut7betbwwJr3cNXgx2IyPLBbVFWnQRpqsi6OeHJUfnQZRVavEQlff7UvOsxUJEbi9R1MUP06nKBe8Bk85on7GUfRfjPc15lrTgLxWnCihpCYAMBU2PzMx0buyURvSEIDGsTLWk5MgYYwMgzh3mJ3fShjAux+NCDBpUKIJlhqwwb/caE8ZbPRglrkvYQDBTsIa7mfe+TxkqYNWTi1FB8uaEIyMWCIeHxtT/DYqMBNINptLBO0sMh1vctbuivUX4mUyWQCrV/hqev94r3r+goJODDIcXQWlzFixAsmFo+oJpeYWL8Oa9ObTU/U7Z4C64f+kx5FrK3vTlagflMnDwIfQrGnfhyqAr9qGejo79eyPRkaWhvCZWY6esqdWuhRo6YDXiH+ptE8ECIpnZpXljEKemLe5U8x7nImPw34mpMzATKc+7ef4Cpdy3w/8quRHPphqxUes
 Y4wih9wb
 3fF6Eb7GyGcttpD2MDGQ7IfwKzOqmMF2cGssDad1sniSkVzqop7GnrgjPWYUj5ljpTbY7/W6658sjS0GXGakwFTL35ExtwEGYBOe6oot7Xw9lR06EyGm/hQSfcMl7IUyoBbCOfa1eODHqFP4IN1QnLolRAwAk86HnOoolka2awYgIBGw0vn+QbwHMybDf60gbunn7fMkGM9MFfRANt7LDCvxiH6CAdDXe14E2K8fWOqOTtUfQc0Vmh7bfNLkiJBw+z8XdEuDrvHRAsCNe8FR71QWOvIGTX4EdSZlxOWUDhV+w3Ak5k2A3qelXFYha18ByvBtegeoaAN/d6kVlphbFCDkCkOs5/s0elDzUumHc8MpBnqr0Eb3nR1Yzwgzn8kkJaGTCC/UoXqgKmYX4xbPE3BEQNJBgld907wZYwNVSJ1CRVb34AS1f00J6oR9TKZ803Zy2EfT8u6MftlVF3SbEX/y5I3eKn97Q7K60Pzy7D7Fv8WVnZohULG6GG0n9X3odQBb3jro13SDk4HZF/Ke43kPoExs+7k1uVsSt/N3DVyblqcZI1mMNLpNiIScc8vos7xeckW57pYx4y90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 2 randomizes where the argv, envp and execfn strings sit within
their stack page, as KSPP issue 283 asks; today their low address bits
never change.

As Rik suggested, v2 replaces the argument-block selftest with a general
address randomization test. Patch 1 adds it: on each exec, the
executable, ld.so, the heap and the argument block's page must move, and
stay fixed under ADDR_NO_RANDOMIZE unless the exec is set-id. Patch 3
adds the argument block's in-page offset to it.

Changes since v1:
 - New patch 1, the general test. It counts distinct placements over 64
   execs, skips what randomize_va_space or the architecture does not
   randomize, clears an inherited ADDR_NO_RANDOMIZE, and runs the nosuid
   case as root on a private tmpfs.
 - Patch 2: the code is unchanged apart from a comment on why setgid
   only counts with group-exec. The changelog now notes set-id scripts.
   Rik's Reviewed-by is kept.
 - Patch 3 replaces v1's patch 2.
 - Rebased onto v7.4-rc6.

Tested in QEMU on x86_64 (KVM) and arm64 (TCG), Debian 13 userspace:
 - Patch 1's test passes (24/24) on the kernel at patch 1 and at
   patch 2 on x86_64.
 - Patch 3's test fails argv_offset.random_by_default and
   argv_offset.setid_ignores_addr_no_randomize at patch 1 and passes
   (30/30) with the series, on x86_64, arm64 with 4K and with 64K
   pages, and for AArch32 binaries on arm64 with 4K pages.
 - With the series, the test passes as root at randomize_va_space 0, 1
   and 2 (the cases that expect randomization skip where it is off),
   unprivileged, under setarch -R, and from a nosuid directory, on
   x86_64 and arm64 with 64K pages; AArch32 at 1 and 2, unprivileged
   and under setarch -R.
 - All 20 exec selftests pass on x86_64 and arm64, and on an x86_64
   KASAN, UBSAN, PROVE_LOCKING and DEBUG_VM build with no reports in
   the kernel log.
 - Three runs of 10000 execs give 3733-3741 distinct in-page offsets
   with 4K pages (x86_64) and 9226-9272 with 64K (arm64); a uniform
   draw predicts 3734 and 9274.
 - fs/exec.c builds without W=1 warnings with GCC 14 on x86_64 and
   arm64.

Not rerun for v2: ia32 on x86_64, parisc, clang W=1, the page-fault
cost measurement, the exec and chmod race test, LTP execve and
execveat, CRIU, and programs that rewrite argv[0]. v1 ran them on
864c07de0c7d with the same patch 2 code; the only exec change between
the two bases, adc7fb9955e2, is in an error path.

v1: https://lore.kernel.org/linux-hardening/20261023015345.1594514-1-brianwitte@mailfence.com/

Brian Witte (3):
  selftests/exec: add an address randomization test
  exec: randomize the argument block's offset within its page
  selftests/exec: test the argument block's in-page offset

 fs/exec.c                                  |  36 +++
 tools/testing/selftests/exec/.gitignore    |   3 +
 tools/testing/selftests/exec/Makefile      |   7 +
 tools/testing/selftests/exec/aslr-report.c |  27 ++
 tools/testing/selftests/exec/aslr.c        | 336 +++++++++++++++++++++
 5 files changed, 409 insertions(+)
 create mode 100644 tools/testing/selftests/exec/aslr-report.c
 create mode 100644 tools/testing/selftests/exec/aslr.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3


