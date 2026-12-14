Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE6C7606B67A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkWtRrGd
Received: by kanga.kvack.org (Postfix)
	id 9116A6B05B4; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 899336B05B8; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 739E06B05B6; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3C7F46B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B01E9C0200
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:52 +0000 (UTC)
X-FDA: 85540824264.29.7E7D773
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id CFDA440009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jkWtRrGd;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211011;
	b=njWAJVStdOGMm3GeroP6TV6Ex+U2WYSFO8HOi7/wPdnMQ8d7c7Vt4F5f1+r54o+5dKsPjI
	koiXaMc4JSwuBr5TF67XR8xxgB66ZbmUnhdK6ECLslqDU+tO1LUB6baFd30B97Cjj9PXeY
	BrD9AsVZ2f10aH4glFIv5Lga0ip2RtM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OZKkDl9REmZ1GWYZjc/WJAgPQIdvkMKQ+mzfaJ3qau0=;
	b=JQvy+9t45TLc1tfGLQo2cA3vEMr2I7HwAU7Hcehr1Nq15ORTfdzo+afvmh1rnrOl0FJDqY
	1vgQxTjvTJfO/xiCkbmgyJiSov7u2gZlB494IFW6SeiozKarJsH+ZgvTXE+KNap/k7qIjA
	W8jOJL0sr7DdWo3y8Xqu9etYzES1ADY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jkWtRrGd;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2384A44D92;
	Mon, 14 Dec 2026 01:16:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3C61F01563;
	Mon, 14 Dec 2026 01:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211010;
	bh=OZKkDl9REmZ1GWYZjc/WJAgPQIdvkMKQ+mzfaJ3qau0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=jkWtRrGdh+GGPH8ZnIxl6Jp5ndsKsM3qPzd/iqbwas/taPNF+OdNwtJ0Qw62HdR25
	 p8e8PCXkm7pEO1FtyvK2Qv1bROoZ9x2mq3oUxAOl7RQLgHCqvBwUEKKK/WNIUNH1hP
	 AIz/yUGgOW5QXWxkNpPqL/2V8YlOKy9s5LfnElBFCfCJEWR+0h91LUw3J222LnkAcS
	 V7ejaEmnV1OOjgIdAF4p5cx+hSf0Y5soygv+9NCiYCuufmR8KYKWjdmJH400vnSrN2
	 AyRWTk0WJ4bVO9dP2hTx1O1bS4cqz/qf8Bzj+KH8AvGCShpMARqcBzD3XAmvoqUXLp
	 3oi3njqyjojvw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 14/18] selftests/liveupdate: Add a test for
 retrieving tmpfs files
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-15-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-15-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099445.2127881.15941747526836803915.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=20104; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=+3MoJC5mX3YDTN8iL/yrKQDbPOKbgfvb1riHMjgc6W0=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N2uszSSVYsPt5F/d4KRb4A+9o6Vrd5OD0AH
 JVkpvK3tlqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdgAKCRC7dyhM23N6
 3ohjD/wO+WQKHrXNWOjqRxidqwE9ZTHaNaD9dNa/uSHeG3P84HZhFgbPIMz8XrbDzFqT5mt493N
 v/tcLBLWSDEh0mhxVMqzmWzzSlFUGQNReGWS/Y/ROFYVi8rEP1eLdx4KW0/OT3UAJ4Dn+13tQR+
 vUx9bhQlr6GbkFgqdjbYmP3rj3FF95ueLiH9tP/v1BxlsV5g3O8+zjwg7HZhiXQNe1rbY3zqYsX
 yhSgxgIEHNhzI6COIeE2/V4Vh8nPcVqVqnO0x7F+5sErHK2NCaAqL/oRC/9xiOfZdl4eYZOgFi6
 Z1BW+0zq/T48syz434oSHcCOuqGjTP8xAPGGoSYkp+FirIX/M0NgzxSaX7/Cjsr/a6hvHjuwoyu
 wkMGYABYLRDMufFrHWPKkxNaBh0L6F/FZseNYCNwHmAAYxkSJMkbpEBMcvPcDtUl28VK3Y6EGYG
 +l4SLMtiCKfdKTKYK2cdXRKuc/AfR9HxKZ34R+5gKgGK5m6whugyTkkUQEp6s31r3f6K13R21m+
 HmoGDqiyVQ7tEqo2A9OnQoibOjxCrBPmhe4SMbh3T4IXS24wFSXO57P+SGE2ORVB7kFBB0DtiYs
 ccWvT3p1Ai2wjE3O11ubbr2gtvecz+sdhw2seDTLO8YEBVMujB6Iq+8+PAmUyJXMKDlghGIYEmg
 PkTZdrb0QpiuDLQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CFDA440009
X-Stat-Signature: 4qa88es3yebahooeboqcmptgrrsfyjfn
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797211010-156246
X-HE-Meta: U2FsdGVkX19Dmk5P3zBnnxfgfss39AFP/rLVEmkBRxLEk5BVj9EfAVKQ10hpXWrnPyRLaH/QGTO3/8M7VPJMRkydkmJYs+zasiT4ZQSPmpHldTDnM9koWjIMJ7ls7PyYOPb9oLU2je7oj0+oOfuDIbiUmPUHBkgK45w62DsTnuWwqM37Cf92ZAMKC4Ms1VvbJ95UmzuzVe07EdtenbqYt0PU3ApHN9S1nNUGRZLTtGG5T3j+sqBnIGZu/sTTxTxnPsXbreXB7GRRaP87oUiD3fe+jRG53cXR/z0N25ulXXIpUHqPa0DGOpSMENM6hmda6Z7qwZ/0Dgd5lsDK5OrfT+MoM+w9Xd5hYEoEoRqkl5PJhLLbQR36ZiCV2r26CTZfTCLjFCJpgboOOvsyXnHyOSc5hFIy1mNPezukM7Eebrlu2KkbuMYDX38YOYyZ/b+WIZJ2RFx2HZlVMw34pL6MQexPPTkU5BmlLO2nzENgtvHnBvctOM5w7wZ3VUjM5quhw/q3xEu2/AWI/vEW9mlPHytZoU/3v16+A4tzRmvVpD/Ruber+c1Kk8Cd5ZqqspIHm9X6zWDOsCSRupoaR3PPkqZPX+op2x3iB6OnfbimXe6D7FqjYEYqMfRSMfkO1Sz7oHdWqZHwnIqgVl/qk+t2zHzeE3DzzJ5yiSiZxIj18vz6VTWlOWgKOgPYwq/4lmu0Dh9XLMfzxJopm4BzLzpohz9nLjHwLNMLR9OBW6TZbvt8EeEuluJtGQjIUmfrl5Xhft2drhJ34IrkO+Hsblm5WaGhCMdvMJbxPqvs/kpm/qmB1PmSEVlzk6aQHMz/DtqTQQ8s5JePIRAlFFPr+3uhai2Vru5OmXP9kaSTpn8X8wDcjoV1wxkA/4hAU8x5hhpKQ3Ycsc9NpCICHLE6IeZjZBxW/vs+AweOh04geN0mvRwntRIQ0c0uLDCKSEKxybp3loZxpL/dQ5PyL8LmEM2
 FGBwaFaY
 FMRFgK3U06RrvaP8jyvtFgyBxJD/WW43i40yb4H5y9fIoVMdYlAV2ftZYpG+fUzKM5uR+j/kbYJExHhtNS0m7qCkfDigieZLEm6dVuD5kXLunUOfZRn5+P9sF3cC6WqvqQ7X4VozEqVkdFKDEBZmfzYyHMR63PM9cD88kLkcRFdiGC1vip+ijZtLxXHUCwT7B8OPN5hArtbewUXIdxuMwCWwQ6nQmQoCFOgmtghAHpInI5faVxGKuhUJhNKmpE79TjglfDm9g1yUx6w2kNbnoNbTKdS4tB5GzoLoc8+IWGZBGGRPM1Qp0bXuWq1q2KdSvuaU3T6zeMLqtwOxkzdXQDD+AI9Xyo5nkQdrpfQCqqT1zaVUin2nFY9KZ+ro2lRYGqY26OCxSDSLwpES+YENgVpHdHl/T0wPtzTAcu5tH7BMvnO2gwjjVCQgQ5P+R5jS2R2b8eh92qCVOKMMuiWFWVAVkm55FMSI7xh8YWZy79p2yRBktETWKSlYWxmmUAkajBSHaFuLsUGgUuUiM6au/WrQWtpVXgVtONmnNQ6ZYzEzlWjY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add luo_tmpfs, a kexec test for preserving tmpfs files and retrieving
> them into a file on a tmpfs mount with struct
> liveupdate_shmem_retrieve_arg.
> 
> Stage 1 preserves the source files of each test case. Stage 2 runs each
> test case in its own directory, with its own tmpfs mounts, so that block
> usage can be checked exactly with statfs() and st_blocks. Following
> commits add more test cases.
> 
> The first test cases check the contents, size and holes of the retrieved
> file, for linked source files and for files created with O_TMPFILE,
> retrieved into files created with O_TMPFILE or with a path. They also
> check that only the contents and size of the target change: It keeps its
> owner, mode, flags and file position, and the retrieve returns a new fd
> for the same open file. Also check that the test doesn't trigger kernel
> warnings.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  .../testing/selftests/liveupdate/luo_tmpfs.c  | 752 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  3 files changed, 754 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/luo_tmpfs.c
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 634211c66652..e217008db3a7 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
>  TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
>  TEST_GEN_PROGS_EXTENDED += luo_stress_files
> +TEST_GEN_PROGS_EXTENDED += luo_tmpfs
>  
>  TEST_FILES += do_kexec.sh
>  
> diff --git a/tools/testing/selftests/liveupdate/luo_tmpfs.c b/tools/testing/selftests/liveupdate/luo_tmpfs.c
> new file mode 100644
> index 000000000000..4a50b26d509e
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_tmpfs.c
> @@ -0,0 +1,752 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (c) 2026, Google LLC.
> + * David Matlack <dmatlack@google.com>
> + *
> + * Test the preservation of tmpfs files across a kexec, and retrieving them into
> + * a file on a tmpfs mount with struct liveupdate_shmem_retrieve_arg.
> + *
> + * Each test case preserves its source files in stage 1 and checks how they can
> + * be retrieved in stage 2. The cases use separate tokens, so that a failed case
> + * doesn't affect the others. In stage 2, each case mounts the tmpfs instances
> + * it needs, so that their block usage can be checked exactly.
> + */
> +
> +#ifndef _GNU_SOURCE
> +#define _GNU_SOURCE
> +#endif
> +
> +/*
> + * Include this before sys/mman.h, which only defines the MFD_* flags that
> + * aren't defined yet.
> + */
> +#include <linux/memfd.h>
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdbool.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ioctl.h>
> +#include <sys/mman.h>
> +#include <sys/stat.h>
> +#include <sys/syscall.h>
> +#include <sys/wait.h>
> +#include <unistd.h>
> +
> +#include <linux/falloc.h>
> +#include <linux/fs.h>
> +
> +#ifdef NOLIBC
> +#include <asm/statfs.h>
> +#else
> +#include <sys/statfs.h>
> +#endif
> +
> +#include <libliveupdate.h>
> +
> +#ifndef MNT_DETACH
> +#define MNT_DETACH		2
> +#endif
> +#ifndef O_TMPFILE
> +#define O_TMPFILE		(020000000 | O_DIRECTORY)
> +#endif
> +
> +#define STATE_SESSION_NAME	"tmpfs_state"
> +#define STATE_TOKEN		999
> +#define SESSION_NAME		"tmpfs"
> +
> +/*
> + * Everything happens on a tmpfs mounted at TEST_DIR. In stage 1, the source
> + * files are created on the tmpfs mounted at TEST_DIR/src. In stage 2, each
> + * case runs in the directory TEST_DIR/<name of the case>.
> + */
> +#define TEST_DIR		"/luo_tmpfs"
> +
> +#define SMALL_SIZE		8192
> +#define SPARSE_PAGES		8
> +#define TEST_UMASK		022
> +
> +/* TAINT_BAD_PAGE, TAINT_DIE and TAINT_WARN. */
> +#define BAD_TAINT		((1L << 5) | (1L << 7) | (1L << 9))
> +
> +/*
> + * Checks for the test cases. On failure, they print the failed check and
> + * return KSFT_FAIL from the calling function.
> + */
> +#define CHECK(cond) do {						\
> +	if (!(cond)) {							\
> +		ksft_print_msg("%s:%d: Check failed: %s (errno %d)\n",	\
> +			       __func__, __LINE__, #cond, errno);	\
> +		return KSFT_FAIL;					\
> +	}								\
> +} while (0)
> +
> +#define CHECK_EQ(expr, expected) do {					\
> +	long long __val = (expr), __exp = (expected);			\
> +									\
> +	if (__val != __exp) {						\
> +		ksft_print_msg("%s:%d: %s is %lld, expected %lld\n",	\
> +			       __func__, __LINE__, #expr, __val, __exp); \
> +		return KSFT_FAIL;					\
> +	}								\
> +} while (0)
> +
> +/* Call a function that returns a KSFT_* code, and return if it fails. */
> +#define TRY(expr) do {							\
> +	int __ret = (expr);						\
> +									\
> +	if (__ret != KSFT_PASS) {					\
> +		ksft_print_msg("%s:%d: %s failed\n",			\
> +			       __func__, __LINE__, #expr);		\
> +		return __ret;						\
> +	}								\
> +} while (0)
> +
> +struct test_case {
> +	const char *name;
> +	/* Size and file position of the source file. */
> +	size_t size;
> +	off_t pos;
> +	/* Stage 1: Preserve the source files. Defaults to preserve_file(). */
> +	int (*preserve)(struct test_case *tc);
> +	/* Stage 2: Retrieve the files and check them. */
> +	int (*verify)(struct test_case *tc);
> +	/* The tokens of the case are token to token + 0xff. */
> +	__u64 token;
> +};
> +
> +static unsigned long page_size;
> +static int session_fd;
> +
> +/* nolibc doesn't have these, so use syscall() where needed. */
> +static int do_fcntl(int fd, int cmd, long arg)
> +{
> +#ifdef NOLIBC
> +	return syscall(__NR_fcntl, fd, cmd, arg);
> +#else
> +	return fcntl(fd, cmd, arg);
> +#endif
> +}
> +
> +static int do_mount(const char *source, const char *target, const char *type,
> +		    unsigned long flags, const char *data)
> +{
> +	return syscall(__NR_mount, source, target, type, flags, data);
> +}
> +
> +static int do_statfs(const char *path, struct statfs *buf)
> +{
> +#ifdef NOLIBC
> +	return syscall(__NR_statfs, path, buf);
> +#else
> +	return statfs(path, buf);
> +#endif
> +}
> +
> +static unsigned long nr_pages(size_t size)
> +{
> +	return (size + page_size - 1) / page_size;
> +}
> +
> +static long long file_size(int fd)
> +{
> +	struct stat st;
> +
> +	if (fstat(fd, &st))
> +		return -1;
> +
> +	return st.st_size;
> +}
> +
> +/* Return the number of pages charged to the file. */
> +static long file_pages(int fd)
> +{
> +	struct stat st;
> +
> +	if (fstat(fd, &st))
> +		return -1;
> +
> +	return st.st_blocks * 512 / page_size;

nit:
May be add: #ifndef S_BLKSIZE / #define S_BLKSIZE 512

> +}
> +
> +/* Return the number of pages used on the tmpfs mounted at @path. */
> +static long mnt_used(const char *path)
> +{
> +	struct statfs buf;
> +
> +	if (do_statfs(path, &buf))
> +		return -1;
> +
> +	return buf.f_blocks - buf.f_bfree;
> +}
> +
> +/* Mount a tmpfs with room for @pages pages at @dir. */
> +static int mount_tmpfs(const char *dir, unsigned long pages, const char *opts)
> +{
> +	char data[64];
> +
> +	if (mkdir(dir, 0755) && errno != EEXIST)
> +		return -errno;
> +
> +	snprintf(data, sizeof(data), "size=%lu%s%s", pages * page_size,
> +		 opts ? "," : "", opts ? opts : "");
> +	if (do_mount("tmpfs", dir, "tmpfs", 0, data))
> +		return -errno;
> +
> +	return 0;
> +}
> +
> +/* Read a number from the file at @path. Return -1 on failure. */
> +static long read_long(const char *path)
> +{
> +	char buf[32] = {};
> +	ssize_t len;
> +	int fd;
> +
> +	fd = open(path, O_RDONLY);
> +	if (fd < 0)
> +		return -1;
> +
> +	len = read(fd, buf, sizeof(buf) - 1);
> +	close(fd);
> +	if (len <= 0)
> +		return -1;
> +
> +	return strtol(buf, NULL, 10);
> +}
> +
> +/* Retrieve with the argument @arg. Return the new fd or -errno. */
> +static int retrieve_arg(__u64 token, struct liveupdate_shmem_retrieve_arg *arg)
> +{
> +	return luo_session_retrieve_fd_arg(session_fd, token,
> +					   (__u64)(uintptr_t)arg);
> +}
> +
> +/*
> + * Retrieve the file preserved with @token into the file @target. Return @target
> + * or -errno. The retrieve returns a new fd for the same open file as @target,
> + * which the callers don't need, so close it.
> + */
> +static int retrieve_into(__u64 token, int target)
> +{
> +	struct liveupdate_shmem_retrieve_arg arg = {
> +		.size = sizeof(arg),
> +		.fd = target,
> +	};
> +	int fd;
> +
> +	fd = retrieve_arg(token, &arg);
> +	if (fd < 0)
> +		return fd;
> +
> +	close(fd);
> +	return target;
> +}
> +
> +/* Create an empty, unlinked file on the tmpfs mount of the directory @dir. */
> +static int new_target(const char *dir)
> +{
> +	return open(dir, O_TMPFILE | O_RDWR, 0644);
> +}
> +
> +/*
> + * Retrieve the file preserved with @token into a new file created with
> + * new_target(@dir). Return the fd of the new file or -errno.
> + */
> +static int retrieve_new(__u64 token, const char *dir)
> +{
> +	int target, ret;
> +
> +	target = new_target(dir);
> +	if (target < 0)
> +		return -errno;
> +
> +	ret = retrieve_into(token, target);
> +	if (ret < 0)
> +		close(target);
> +	return ret;
> +}
> +
> +/* Link the unlinked file @fd at @path. */
> +static int link_fd(int fd, const char *path)
> +{
> +	char fd_path[64];
> +
> +	snprintf(fd_path, sizeof(fd_path), "/proc/self/fd/%d", fd);
> +	return syscall(__NR_linkat, AT_FDCWD, fd_path, AT_FDCWD, path,
> +		       AT_SYMLINK_FOLLOW);
> +}
> +
> +/* The contents of the files depend on their token. */
> +static unsigned char pattern(__u64 token, size_t offset)
> +{
> +	unsigned int word;
> +
> +	word = (offset / 4 + 1) * 2654435761u ^ token * 2246822519u;
> +	return word >> (offset % 4 * 8);
> +}
> +
> +static int write_pattern(int fd, size_t offset, size_t len, __u64 token)
> +{
> +	static unsigned char buf[65536];
> +	size_t i, n;
> +
> +	if (lseek(fd, offset, SEEK_SET) != (off_t)offset)
> +		return -1;
> +
> +	for (; len; offset += n, len -= n) {
> +		n = len < sizeof(buf) ? len : sizeof(buf);
> +		for (i = 0; i < n; i++)
> +			buf[i] = pattern(token, offset + i);
> +		if (write(fd, buf, n) != (ssize_t)n)
> +			return -1;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Check that [start, end) of @p has the contents of the file preserved with
> + * @token, or zeroes if @token is 0.
> + */
> +static int check_range(const unsigned char *p, size_t start, size_t end,
> +		       __u64 token)
> +{
> +	unsigned char expected;
> +	size_t i;
> +
> +	for (i = start; i < end; i++) {
> +		expected = token ? pattern(token, i) : 0;
> +		if (p[i] != expected) {
> +			ksft_print_msg("Byte %zu is %#x, expected %#x\n",
> +				       i, p[i], expected);
> +			return KSFT_FAIL;
> +		}
> +	}
> +
> +	return KSFT_PASS;
> +}
> +
> +/* Check that the file has the first @size bytes of the pattern for @token. */
> +static int check_contents(int fd, size_t size, __u64 token)
> +{
> +	size_t len = nr_pages(size) * page_size;
> +	unsigned char *p;
> +	int ret;
> +
> +	if (!size)
> +		return KSFT_PASS;
> +
> +	p = mmap(NULL, len, PROT_READ, MAP_SHARED, fd, 0);
> +	CHECK(p != MAP_FAILED);
> +
> +	ret = check_range(p, 0, size, token);
> +	/* The rest of the last page must be zero. */
> +	if (ret == KSFT_PASS)
> +		ret = check_range(p, size, len, 0);
> +
> +	munmap(p, len);
> +	return ret;
> +}
> +
> +/* Check that @fd has the size and contents of the source of @tc. */
> +static int check_restored(struct test_case *tc, int fd)
> +{
> +	CHECK_EQ(file_size(fd), tc->size);
> +	CHECK_EQ(file_pages(fd), nr_pages(tc->size));
> +	return check_contents(fd, tc->size, tc->token);
> +}
> +
> +/* Create a file with the first @size bytes of the pattern for @token. */
> +static int create_source(const char *path, size_t size, __u64 token)
> +{
> +	int fd;
> +
> +	fd = open(path, O_CREAT | O_EXCL | O_RDWR, 0644);
> +	if (fd < 0)
> +		return -1;
> +
> +	if (write_pattern(fd, 0, size, token)) {
> +		close(fd);
> +		return -1;
> +	}
> +
> +	return fd;
> +}
> +
> +static int preserve_fd(int fd, off_t pos, __u64 token)
> +{
> +	CHECK_EQ(lseek(fd, pos, SEEK_SET), pos);
> +	CHECK_EQ(luo_session_preserve_fd(session_fd, fd, token), 0);
> +	return KSFT_PASS;
> +}
> +
> +static int preserve_source(const char *path, size_t size, off_t pos,
> +			   __u64 token)
> +{
> +	int fd, ret;
> +
> +	fd = create_source(path, size, token);
> +	CHECK(fd >= 0);
> +	ret = preserve_fd(fd, pos, token);
> +	close(fd);
> +
> +	return ret;
> +}
> +
> +/* The default for test_case.preserve(). */
> +static int preserve_file(struct test_case *tc)
> +{
> +	char path[128];

nit:
PATH_MAX ?

> +
> +	snprintf(path, sizeof(path), "src/%s", tc->name);
> +	return preserve_source(path, tc->size, tc->pos, tc->token);
> +}
> +
> +/* Retrieve the file of @tc into a new file on a new mount at dst. */
> +static int restore_verify(struct test_case *tc)
> +{
> +	int fd;
> +
> +	CHECK_EQ(mount_tmpfs("dst", 16, NULL), 0);
> +	fd = retrieve_new(tc->token, "dst");
> +	CHECK(fd >= 0);
> +	TRY(check_restored(tc, fd));
> +
> +	close(fd);
> +	return KSFT_PASS;
> +}
> +
> +static int basic_verify(struct test_case *tc)
> +{
> +	struct liveupdate_shmem_retrieve_arg arg = {
> +		.size = sizeof(arg),
> +	};
> +	struct stat target_st, st, path_st;
> +	int target, fd, path_fd;
> +
> +	CHECK_EQ(mount_tmpfs("dst", 16, NULL), 0);
> +	target = open("dst", O_TMPFILE | O_RDWR, 0640);
> +	CHECK(target >= 0);
> +	CHECK(!fstat(target, &target_st));
> +	CHECK_EQ(lseek(target, 77, SEEK_SET), 77);
> +
> +	arg.fd = target;
> +	fd = retrieve_arg(tc->token, &arg);
> +	CHECK(fd >= 0);
> +	CHECK(fd != target);
> +	TRY(check_restored(tc, fd));
> +	CHECK_EQ(mnt_used("dst"), nr_pages(tc->size));
> +
> +	/*
> +	 * Only the contents and size are restored. Everything else is like
> +	 * userspace created the file.
> +	 */
> +	CHECK(!fstat(fd, &st));
> +	CHECK_EQ(st.st_ino, target_st.st_ino);
> +	CHECK_EQ(st.st_mode & 07777, 0640);
> +	CHECK(S_ISREG(st.st_mode));
> +	CHECK_EQ(st.st_nlink, 0);
> +	CHECK_EQ(st.st_uid, 0);
> +	CHECK_EQ(st.st_gid, 0);
> +	CHECK_EQ(do_fcntl(fd, F_GETFL, 0) & (O_ACCMODE | O_TMPFILE),
> +		 O_RDWR | O_TMPFILE);
> +	CHECK_EQ(do_fcntl(fd, F_GETFD, 0), FD_CLOEXEC);
> +
> +	/* Like all tmpfs files, the file only has F_SEAL_SEAL. */
> +	CHECK_EQ(do_fcntl(fd, F_GET_SEALS, 0), F_SEAL_SEAL);
> +
> +	/*
> +	 * The new fd is for the same open file as the target, whose position
> +	 * is not changed.
> +	 */
> +	CHECK_EQ(lseek(fd, 0, SEEK_CUR), 77);
> +	CHECK_EQ(lseek(target, 5, SEEK_SET), 5);
> +	CHECK_EQ(lseek(fd, 0, SEEK_CUR), 5);
> +	close(target);
> +
> +	/* The file can be linked into place, and opened by its path. */
> +	CHECK_EQ(link_fd(fd, "dst/f"), 0);
> +	CHECK(!stat("dst/f", &path_st));
> +	CHECK_EQ(path_st.st_ino, st.st_ino);
> +	CHECK_EQ(path_st.st_nlink, 1);
> +	path_fd = open("dst/f", O_RDONLY);
> +	CHECK(path_fd >= 0);
> +	TRY(check_contents(path_fd, tc->size, tc->token));
> +	CHECK_EQ(mnt_used("dst"), nr_pages(tc->size));
> +
> +	close(path_fd);
> +	close(fd);
> +	return KSFT_PASS;
> +}
> +
> +static int empty_verify(struct test_case *tc)
> +{
> +	int fd;
> +
> +	CHECK_EQ(mount_tmpfs("dst", 1, NULL), 0);
> +	fd = retrieve_new(tc->token, "dst");
> +	CHECK(fd >= 0);
> +	TRY(check_restored(tc, fd));
> +	CHECK_EQ(mnt_used("dst"), 0);
> +
> +	close(fd);
> +	return KSFT_PASS;
> +}
> +
> +static int sparse_preserve(struct test_case *tc)
> +{
> +	size_t size = SPARSE_PAGES * page_size;
> +	int fd;
> +
> +	/* Only the first and the last page have data. */
> +	fd = open("src/sparse", O_CREAT | O_EXCL | O_RDWR, 0644);
> +	CHECK(fd >= 0);
> +	CHECK_EQ(ftruncate(fd, size), 0);
> +	CHECK_EQ(write_pattern(fd, 0, page_size, tc->token), 0);
> +	CHECK_EQ(write_pattern(fd, size - page_size, page_size, tc->token), 0);
> +	CHECK_EQ(file_pages(fd), 2);
> +
> +	CHECK_EQ(lseek(fd, 0, SEEK_SET), 0);
> +	CHECK_EQ(luo_session_preserve_fd(session_fd, fd, tc->token), 0);
> +
> +	/* Preserving the file fills the holes. */
> +	CHECK_EQ(file_pages(fd), SPARSE_PAGES);
> +
> +	close(fd);
> +	return KSFT_PASS;
> +}
> +
> +static int sparse_verify(struct test_case *tc)
> +{
> +	size_t size = SPARSE_PAGES * page_size;
> +	unsigned char *p;
> +	bool data;
> +	int fd, i;
> +
> +	CHECK_EQ(mount_tmpfs("dst", SPARSE_PAGES, NULL), 0);
> +	fd = retrieve_new(tc->token, "dst");
> +	CHECK(fd >= 0);
> +	CHECK_EQ(file_size(fd), size);
> +	CHECK_EQ(file_pages(fd), SPARSE_PAGES);
> +	CHECK_EQ(mnt_used("dst"), SPARSE_PAGES);
> +
> +	/* The holes read as zeroes. */
> +	p = mmap(NULL, size, PROT_READ, MAP_SHARED, fd, 0);
> +	CHECK(p != MAP_FAILED);
> +	for (i = 0; i < SPARSE_PAGES; i++) {
> +		data = i == 0 || i == SPARSE_PAGES - 1;
> +		TRY(check_range(p, i * page_size, (i + 1) * page_size,
> +				data ? tc->token : 0));
> +	}
> +
> +	munmap(p, size);
> +	close(fd);
> +	return KSFT_PASS;
> +}
> +
> +static int tmpfile_source_preserve(struct test_case *tc)
> +{
> +	int fd, ret;
> +
> +	/* An unlinked tmpfs file is still a tmpfs file. */
> +	fd = open("src", O_TMPFILE | O_RDWR, 0644);
> +	CHECK(fd >= 0);
> +	CHECK_EQ(write_pattern(fd, 0, tc->size, tc->token), 0);
> +	ret = preserve_fd(fd, tc->pos, tc->token);
> +	close(fd);
> +
> +	return ret;
> +}
> +
> +static int linked_target_verify(struct test_case *tc)
> +{
> +	int target, path_fd;
> +
> +	/* The target can also be created with a path. */
> +	CHECK_EQ(mount_tmpfs("dst", 16, NULL), 0);
> +	target = open("dst/f", O_CREAT | O_EXCL | O_RDWR, 0644);
> +	CHECK(target >= 0);
> +	CHECK_EQ(retrieve_into(tc->token, target), target);
> +	TRY(check_restored(tc, target));
> +
> +	path_fd = open("dst/f", O_RDONLY);
> +	CHECK(path_fd >= 0);
> +	TRY(check_contents(path_fd, tc->size, tc->token));
> +
> +	close(path_fd);
> +	close(target);
> +	return KSFT_PASS;
> +}
> +
> +static struct test_case test_cases[] = {
> +	/* The restored file. */
> +	{
> +		.name = "basic",
> +		.size = 10000,
> +		.pos = 1234,
> +		.verify = basic_verify,
> +	},
> +	{
> +		.name = "empty",
> +		.verify = empty_verify,
> +	},
> +	{
> +		.name = "sparse",
> +		.preserve = sparse_preserve,
> +		.verify = sparse_verify,
> +	},
> +	{
> +		.name = "tmpfile_source",
> +		.size = SMALL_SIZE,
> +		.preserve = tmpfile_source_preserve,
> +		.verify = restore_verify,
> +	},
> +	{
> +		.name = "linked_target",
> +		.size = SMALL_SIZE,
> +		.verify = linked_target_verify,
> +	},
> +};
> +
> +static long read_taint(void)
> +{
> +	return read_long("/proc/sys/kernel/tainted");
> +}
> +
> +static int check_taint(long old_taint)
> +{
> +	long taint = read_taint();
> +
> +	if (old_taint < 0 || taint < 0) {
> +		ksft_print_msg("Failed to read the taint flags\n");
> +		return KSFT_SKIP;
> +	}
> +
> +	if (old_taint & BAD_TAINT) {
> +		ksft_print_msg("The kernel was already tainted\n");
> +		return KSFT_SKIP;
> +	}
> +
> +	CHECK_EQ(taint & BAD_TAINT, 0);
> +	return KSFT_PASS;
> +}
> +
> +static void setup(int luo_fd)
> +{
> +	unsigned int i;
> +
> +	page_size = getpagesize();
> +	umask(TEST_UMASK);
> +
> +	for (i = 0; i < ARRAY_SIZE(test_cases); i++)
> +		test_cases[i].token = (i + 1) * 0x100;
> +
> +	if (mount_tmpfs(TEST_DIR, 16, "mode=0755"))
> +		fail_exit("Failed to mount %s", TEST_DIR);
> +}
> +
> +static void enter_case_dir(struct test_case *tc)
> +{
> +	char dir[128];

nit:
PATH_MAX ?

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


