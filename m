Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 971EC606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lDnjxmvd
Received: by kanga.kvack.org (Postfix)
	id BA5526B05E4; Wed,  2 Dec 2026 07:38:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7CBF6B05F2; Wed,  2 Dec 2026 07:38:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A441A6B05EF; Wed,  2 Dec 2026 07:38:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 865316B062B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:38:47 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 22CA7802D0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:38:47 +0000 (UTC)
X-FDA: 85498997094.30.FC297F0
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	by imf12.hostedemail.com (Postfix) with ESMTP id D21A34000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:38:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lDnjxmvd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.2 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796215125;
	b=fB9yG3Wv4//1CjlERhhd1/sjT+TzlFYOTlVTQbxP4uSyPd0YWHQGYBg35CRqyMH7STkPsh
	Y/ZL4Naw6Xp++ksNLuePFWeUyTBYnOm4qbT9df8Y91NcijBvB8ckLss5gcH3GLEWq56DNd
	I6MG5PO+F8eYEsbQBsm4rxaC7bdfxmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796215125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=VAS9ZG9YHcUPgNEDJywxblnbdwuvMm2dqFUYayH99hQ=;
	b=biIOJ6e9QldoaRCJqxL2mMwOUozU0WDSH7EE+ziarsFfJjHpZP0O0cyz+5whodqL+Zrgnn
	KxHRq5bIfedi0bUR/zpcl3jfBcmWMGnFGGFYmMgInk0uzsYB/6zoFv/bAVllLxs2pZSt31
	sJqmHIGTy6gFRMrKBHue5wNsMbPqWjA=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lDnjxmvd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.2 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=UsOo+MSNupAV3P3f1HTSIvtnWY0qmrdFCarYZ3U3OJM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796215123; v=1; x=1796819923;
 b=lDnjxmvdVn5ShLZWu476NSyqD6lsQLFnAdQYp8wKz3Pkgi0FS9mLHv8N1NQShSrzj95DicYx
 svYaKDqGvJdZSv7iiB2EyoFNLtM4Lo2yFk94detwCalRdJFrrIbmlsLmfbha/r9SPwgUAmej2Eq
 aA3CngrCYRRn0JlAiHi0Dfp8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e8bfbc4efb33a328;
	Wed, 02 Dec 2026 12:38:42 +0000
X-Mizu-Trace-ID: e8bfbc4efb33a328
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: brauner@kernel.org
Cc: hughd@google.com,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	baolin.wang@linux.alibaba.com,
	andrealmeid@igalia.com,
	krisman@suse.de,
	linux-fsdevel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v2 0/2] tmpfs: fix casefold flag inheritance and document mount constraints
Date: Wed,  2 Dec 2026 20:38:32 +0800
Message-ID: <20261202123834.2439906-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: D21A34000C
X-Stat-Signature: jt7dakcneemmk71o3csrzbumyhut83b6
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796215124-478491
X-HE-Meta: U2FsdGVkX19kGeooEAct+gim0+AY8ra2XxJdwyWdzGESrJz+Lo2gp2Z5O+2gq54D4YpmCcNsLcF1cQUq+y848wXbwR8OaNRCs+tvQE3Fp3ukUnYdBlk6zLeOkPrT32dMUOCPTVlZPdmgZEGVEx2uSWhMPPiAK+3Q723w0vwTBZ9EKYqHexnamQLZb6IQYHQbjQismS3qa9YoMV44sG9t4tbRWC/7nV3BPBIj1r1E8b0QVyCiYLOm003sFT4TdPd3GNi6LWqViAGudUIYSgwk3kkvla/wuwx0w7DARPpXyyVbx7q9uLXvCU6PLVtDHpTe0bLi/29UBYa21qYM8wkOFH5nCEVXYUqreQUjHd0RLJsXmZsoUNj80ljYkmsCfrS39J35oQ/ttSrRgM5Lu0ovcsoZkKIce+4a0RfQDpDf23EoQuFXiu9KCGBk3/NkFhaJhmKRx4JH5+oidIahF1ZUcJtrnVRH+2zjWcUCFHfY3JyHFKHH37KkZK8mAjXo/j0HwXwlIuyA1qUJHVchKSQ+7ijor9WzX+kDsrkO/V3jKsUv2qnYgK9ywXFKlpiNltkIyE+eknCxwMCwnd6pSGUN4IEN0byZcmgtpQYkbh4W96dr22Or3feI3ge4Vzm5+4IOMeDI7U8J5lMMsHirgf9SyhBhzdXVgdiFmqJMJvjFX0fMu5/0+i4h3HcOomSEGx5xg4AlBaNpwD62CCcwve/WnH/luQ3Ew9F0vL3m0K6DrN7EEbfun1K8ppWOJMJCFmyOABPV7WL8tMTGCckIOJLv+tRQikO4Uo3ULVjLP12+aV4bbrkv4E33hZ89K/LLiVBdltZSpjGzTf3912CqKT8c29kVC8xjN5AyuKbU56xD/3qvYzh/TWhG7bQjy2fCZoCTjoTt6fhtAq206JQR7I4kVC0QbPSfRjNQIxe7PsiW03cDcRNQ6lV2zxPuzFcWwHWZDv+ymLp6GZQs9KB8dFU
 vK6PfoSk
 lzfWI4yxMESjm9VXIaQFupdaPvBI1mjT2IbqVjWT4tjRklsd/8ZaBjoF4n94wMxtwucHWT8AEhOtft9Gx//NBCY3RY2rUU5a5Mt1VRgOXsorpGo3WUkwKixKmaH9S8+LfCvrdczK90CQVNYbX7d9YBEcgG4Cg4ED20tLChJMDgIa99F53WFcKjuNePBh7FhhAJS0JCfi85ZM0lxwlqCW/xtBHFJnKUudVl6GzVtFaGk1wG6ehYTVPHPanq4fNJdTlen0aQykWebM1Lo+3VUTcS+93/DVYHwVJzw5QVARUPEYCFGoRfDU24Pk5j56E3SolyrRBtBi7pRPBlM2FMD/8FPyJFYpFtcwd5BPg6Y0eW2EPAikRKe1JLgUiAtQUL1r+xAwsqKK5B3/MCKCbuQC6jhqofdv/qFLyJfwtGGN09mXeEUpSuUREEvH8kJJVGEd3zWD5sLd8FvjM2xb23P04uX23zU0I0w0O3dy3dxOgwts7KhTddrdrImOGnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Cui <cuitao@kylinos.cn>

Files created in a casefold tmpfs directory inherit the
directory-only FS_CASEFOLD_FL flag, which shmem_set_inode_flags()
then rejects with -ENOTDIR on non-directories: the inode records a
phantom F flag, so the value FS_IOC_GETFLAGS reports can never be
written back and attribute changes via chattr fail, dropping
NOATIME/NODUMP from the same request.  The casefold mount option
constraints that commit 5cd9aecbc72c ("tmpfs: Add flag
FS_CASEFOLD_FL support for tmpfs dirs") landed with are also
undocumented.

  - P1: mask FS_CASEFOLD_FL for non-directory inodes the way
    ext4_mask_flags()/f2fs_mask_flags() do.
  - P2: document the CONFIG_UNICODE prerequisite, the
    strict_encoding pairing and that both options are ignored on
    remount.

Testing: on a VM with CONFIG_UNICODE=y, before the patch a file
created in a +F directory advertises the F flag via
FS_IOC_GETFLAGS and chattr +i on it fails with ENOTDIR; after,
the flag is not recorded and chattr works as usual.

Changes in v2:
- Shorten the casefold inheritance comment per review
  (Baolin Wang, André Almeida).
- Collect review tags from v1 (Gabriel Krisman Bertazi,
  Baolin Wang, André Almeida).

Link to v1: https://lore.kernel.org/r/20261123051629.2547645-1-cui.tao@linux.dev

Tao Cui (2):
  shmem: do not inherit FS_CASEFOLD_FL onto non-directories
  Documentation: tmpfs: document casefold option constraints

 Documentation/filesystems/tmpfs.rst | 9 +++++++++
 mm/shmem.c                          | 3 +++
 2 files changed, 12 insertions(+)

-- 
2.43.0


