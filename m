Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21869606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDpeuxkg
Received: by kanga.kvack.org (Postfix)
	id EBB916B05C6; Sat, 19 Dec 2026 08:34:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6B366B05C7; Sat, 19 Dec 2026 08:34:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D81F76B05C8; Sat, 19 Dec 2026 08:34:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B64AA6B05C6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:34:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1D3EDC0D7B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:34:09 +0000 (UTC)
X-FDA: 85560826218.10.B699882
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4594A10000D
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:34:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MDpeuxkg;
	spf=pass (imf05.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797687247;
	b=gI9pxSm4/4DYXTYhC2kKVbx2SIufDJ9izvg1r/fHJ675IROLFaDNpj9sgIMN0OmGbO7LOw
	rCBpTKTLLAx40EkIXuSwYYGb6uqS18AsCsYOLdAGaqsO40A9CgQw2ASHSQotH3XhCKkJAz
	eq6IoDbTt8oKVdlcdZmz7vTuF6rK0qk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797687247;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eNmzj1d2qC3Ja0Z8iuheUxQ1yiQSgk7If87fzhRfReo=;
	b=lMXK+dLq2HF5rClTDbN2N+LAZb0rXbwI8DJRGxzrAUXNzxAhyo1go04xMW4ctU0bAP46T+
	oTYyR/KIRIrE124xIYLJk84+UDuf1cE0EOfxLcyCYXdDCt7DtrctXVuGnulpuJvrStwTfj
	iTq1Ahmgrbc2qAAtXxh81Z9yIgeJZWU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MDpeuxkg;
	spf=pass (imf05.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1470711a91.2
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687246; x=1798292046; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNmzj1d2qC3Ja0Z8iuheUxQ1yiQSgk7If87fzhRfReo=;
        b=MDpeuxkgtZ8BYxsMIGSEG0yPX1heQ/bJkEVZEb1WofRLoVPHbhw4BAKoHH+HNZFj+u
         BNzqLVcMSzTp0y4SXQotFvYmn9v5RWhij/U9iMAGHnWFk4pwdEyQDj3KCdytGKn/+fGr
         gIXFlyPvUpI0UdmG6HPC04YFzo5Tot+t49i6PIN6v9loMSUWIlqeT+t+z2iMi5DVO0Bi
         lUiZUlSKBXvhwJUxP5RastQIV5B6Y/jfGxKG/WZqVYmnGyFx+Ki0xEYAocOKlklS2PWa
         8bSeqAT2hiKv4lhBNqdXZB7VRLUokCi8/ICZg8Ukg8/U6gSCIwOmSNT4ZjcKgkOLdZhM
         CggA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687246; x=1798292046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNmzj1d2qC3Ja0Z8iuheUxQ1yiQSgk7If87fzhRfReo=;
        b=lieBWdISqyO0RgXPRni+VoyAtuMRSvf3amTomUwdSkyI4ZR6fwSwXdB7u934rdRFws
         KkrJv5K3clZ5KryDU4N6yBaKtSvQV6hii9yop2PiKZ9Ae/W1IWOI3/zbxhlYLiUwTiTm
         c2ZTX83cjB3xDmLXeMLcwcq/5Sy6WwlMhnZubUUTkaJzbniZGBbvYjWzakxureVyJG2r
         Ut7ZNdf0zO59fpBi6PHtLFxbO7SNWGMslyrO1mefbIWVRTdWg8S23lzIElB4SgGv09Og
         9EGeTk+kR2URKgAv4K0eQurmMnz5SDX4oFoHqTLw2b3GiHLi2iCHMpsBxqapkglbIEtV
         /C4Q==
X-Forwarded-Encrypted: i=1; AL+hErFFGmqf194EoW+Z2mGJS4Oj9MpA32t8fQwnxf7YkQZZgnZR0WryB8HvUmihC2/JpSDzUBxx4PC3gw==@kvack.org
X-Gm-Message-State: AB4q+uH+MDsqMvUW66xKcga/hvWtI5sK4k3Yhj4V0zQEgpkW7ZaPv2JF
	dDZ23o3pb3SLYS6gUEVtPDGoh9VCVMYFNBNjp0lAWZGGw8s4+2WGIDZe
X-Gm-Gg: AZFdTZfHElb8ozgOPrFa493b2re1q96c0b3045k/EYvwBhVdXvyupxebvAs/YYVvyrR
	evZ4DqqkIOeMhEe8XylDG787HCygZskCX0OTF7Rn+4IRPhraDv5v3GszhJVFOJ83lTbirtbOUji
	9gSA2xS9kEP5C0mCgLnDXK3jtsq6H481FqNeJqeMUQn16jqNGc4oipXOvJ/NFWyY5Tqx1dvvMI0
	6z0ZjATE7Rb2MSAh6FxwnPFKT2kaD1gqhvT+mUn4RcZQg1rFTgjb4hIDRfgG3sxKYfTO2+BegC4
	1NRjD49Yy0iX1KWT5s+On4FPw0ieVPRGjtN5O778cAnm3WAcuggOogY7IFohGn+UQ6NYNBGevpK
	Rk44oba87szTtKEIC0AJ7pg124ZcmtHnDQ1XQ5Xfn+jRCcMjmo3rL9sit86j7Tlw00VOoOWqjlx
	GQ2A/B3Tbw9P6FHDfPuAZLifNtPMoCzx9BC1IyJNJsww01JHpEydz0xPwSMFUL+4Z6ilg/l82yt
	Se2x42iOao9te27YUXcgzMMdBBFlU78hP1pdyVN31oqNWJ+zTBKkf0NlsiX3h75kifj4k2kKbST
	VlLNd0PLecsC5NKoAsG39b/VAF/ixEKZxcrV4a+q9oo7GHso5g==
X-Received: by 2002:a17:90b:4fd1:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b9b418645fmr1271407a91.38.1797687245851;
        Sat, 19 Dec 2026 05:34:05 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25af::3c1:10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087401bsm3013041a91.8.2026.12.19.05.34.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 05:34:05 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Lorenzo Stoakes <ljs@kernel.org>,
	Wandun Chen <chenwandun1@gmail.com>
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	vbabka@kernel.org,
	jannh@google.com,
	pfalcato@suse.de
Subject: Re: [PATCH] mm/mlock: skip __mm_populate() for MLOCK_ONFAULT
Date: Sat, 19 Dec 2026 21:33:52 +0800
Message-ID: <20261219133352.42019-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <amC9AO3YoSnKewkp@lucifer>
References: <20260722125133.543441-1-chenwandun1@gmail.com> <amC9AO3YoSnKewkp@lucifer>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4594A10000D
X-Rspamd-Server: rspam03
X-Stat-Signature: 1c8b86qxzgccfqwix6oqeb6qbpc6r6fw
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797687247-256746
X-HE-Meta: U2FsdGVkX18r2NW2rbm1ZQ0LOrEdRvpbY9hC8B/Xz1z1f5F/AqeoFvOPP5A/GgYgGvjTphqO9PittzuQBVydICBAjkQIzSteXW4dxa5aiBUljb9aZvrB0DFFNc/QaXnKjWk8guAT4WHkudxm/YbM8RmYXJwXld8xhuSkVQVRRc/1FB+oNSCcB4C6sEmZ3+pj+W+cnMJ+gLxdpTz5uvfRBPYT5gmepFhXrqFbD256904WuMrmaWGeWxYvG+bIFLJFx9LSqEv3iUrUxUNqdOKZoc5Kj4lzh5pSUXfarLQt7bLOpcMkPDQprtx/CSXBOw/ST4XK4dWCTd9ciV76asbd5gHlFA2HxMEXlGejqReumaY3ppyJBreRKejoUUDaHMBgDpBdsMXYgWV3mju+kWDLU6cGT9vk8+FM3ZNj/QmQqb4Dz2Zzzzho4KbqCBNm3S7b6N92E/ThLyscvAERHK0ATlwUXaLjrkS8iKE/D15lKWVxNwsizHEB94pkNtF6q8MCdHUrurAErvS+ucRUue27/JC/NL/aH7JpTjxG/LIVD8ogi//kzKLRYfs65Nqk4n67wrDBKZqb+FyMG1fniW+9ay0or1ghpTX9mdITl+Y3O5/PS7zfuQaJWRCJp7cjZ+oZ6l1Pv/Ov6vHTm+E7Tj1MDFdGXOE/SVhU7jPUlztnUU4hmeDykg8Bsswj2T5qo7vPFyq+T50TWZgFVNcWadERQkroBhab4L0IkWfCSyHUuDzobCTfQ2O77pZbtq61kLpQ2ShjRKA0VDMrO+WJAfGUCtIB6cSkLps7mKTcPzkza0ULtjWrO8f1MU0facSujDfwfg+PgNhj+O24/Qh3fjpWTY877xfI6oi9HTI33DhGV6u1PFkItfC7iE5KkX24s8rFf8QlW7EG2vw1oQv3xfVBntnM20E9ftrMbChA+KEZ8e4y+Udh+8QsaGkQdsP7rCMn0Fzc7X7T0qPVE0zWvgf
 9HFC6ZUs
 6Mpf/uH9MNeRbesLpEbY6VhcgGjgWnIaHngONsxhkIADdYhkSLOEO/WOsFrRoR6HPyCTSfhVynDp/EfqNL8XZ5kAn5IEi4RDLWW2KSdnB2FGnToSWVdl2RAPU+ciYW/FNJTlo5Vf8a8LkvM4g+mDtYn866WBAQOPiNE964E7QUMdfUhYAV9yj4GRMb97bzPuDN/EzOC6n20f37ZRNCApruF5GLk02iqldwZh7K5vjgA9PjPFZH8wLus6EoBqfROPazkufi45ikcittEiqkMKS9/G4VTjJBKsXD3+DG6tGn3Jdph1g2TiuDyAQwvZJF+A3wVEgkL52NWs3+50+x+HDF0H/AZbUTE6CaJTS7QXqWDa7flxphrgsqpD0xT7iEkRu3fRe0Gy1f9beDY+UvZXAMEZqFd5MhYxJehQmLaDn12GGrcUYhPLTY9HSH66fik8gDc9c17U0TaM+37AiZHRuKrYktsBUBocc23ncza9MaYDbiBduUiLEXxDW33ytz38JpvnLxT9yBeuFxCp0ay+Yo3/C5v99VNazLjs+YeUkWwXZN5+ss8p5TZXcm9w3WaRBOuWJCP/87UT42XcpYZ7zgW/3UeXFj+CyViyb03GAAdVp3JL95nj0rt7ZC93LHUa1KMivoVoaU3Jtk7M83UjdM580r7QRBfbbVHoDsdSOfpA7FoeFwbhEYnx9VkVvVpQ8nDUL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This patch also fixes a user-visible bug, which may answer Lorenzo's
question of why we should care. We found it with a verification tool we
are building, which checks a syscall's code against its man page, and
then confirmed it on a running kernel.

populate_vma_page_range() returns early only when the VMA has
VM_LOCKONFAULT. mlock_fixup() sets neither VM_LOCKED nor VM_LOCKONFAULT
on a VMA that vma_supports_mlock() rejects (hugetlb, DAX, droppable, the
gate VMA). On those VMAs __mm_populate() faults in the whole range,
although the caller asked for MLOCK_ONFAULT.

On a 2 MiB MAP_HUGETLB mapping, the same on v7.4-rc7 and on 6.12:

- mlock2(MLOCK_ONFAULT) with one free huge page returns 0 and faults the
  page in: HugePages_Free goes from 1 to 0, and mincore() reports all
  512 base pages resident. On an anonymous mapping the same call leaves
  every page non-resident.

- With an empty pool (the mapping made with MAP_NORESERVE),
  mlock2(MLOCK_ONFAULT) fails with ENOMEM, though it has nothing to
  fault in.

- mlockall(MCL_CURRENT | MCL_ONFAULT) also faults the huge page in.

The patch tests the flags of the call rather than those of the VMA, so
it skips __mm_populate() on these VMAs as well. I have not tested the
patch itself.

The reproducer, run as root:

---8<---
// MLOCK_ONFAULT and MCL_ONFAULT on a hugetlb mapping
#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <unistd.h>

#define HPAGE (2UL << 20)
#define PG 4096UL

static void set_pool(const char *n)
{
	FILE *f = fopen("/proc/sys/vm/nr_hugepages", "w");
	fputs(n, f);
	fclose(f);
}

static long field(const char *file, const char *key)
{
	char line[256];
	long v = -1;
	FILE *f = fopen(file, "r");
	while (fgets(line, sizeof line, f))
		if (!strncmp(line, key, strlen(key)))
			v = atol(line + strlen(key) + 1);
	fclose(f);
	return v;
}

static int resident(void *p, size_t n)
{
	unsigned char v[512];
	int r = 0;
	mincore(p, n, v);
	for (size_t i = 0; i < n / PG; i++)
		r += v[i] & 1;
	return r;
}

static void *map(int hugetlb, int noreserve)
{
	int fl = MAP_PRIVATE | MAP_ANONYMOUS | (hugetlb ? MAP_HUGETLB : 0) |
		 (noreserve ? MAP_NORESERVE : 0);
	void *p = mmap(NULL, hugetlb ? HPAGE : 4 * PG, PROT_READ | PROT_WRITE,
		       fl, -1, 0);
	if (p == MAP_FAILED) {
		printf("  mmap: %s\n", strerror(errno));
		exit(1);
	}
	return p;
}

static void report(const char *what, long ret, void *p, size_t n)
{
	printf("%s = %ld %s\n", what, ret, ret ? strerror(errno) : "");
	printf("  resident: %d of %zu, HugePages_Free: %ld\n", resident(p, n), n / PG,
	       field("/proc/meminfo", "HugePages_Free:"));
}

static void anon_onfault(void)
{
	void *p = map(0, 0);
	report("anon 16K: mlock2(MLOCK_ONFAULT)",
	       syscall(SYS_mlock2, p, 4 * PG, MLOCK_ONFAULT), p, 4 * PG);
}

static void hugetlb_onfault(void)
{
	set_pool("1");
	void *p = map(1, 0);
	report("hugetlb, pool of 1: mlock2(MLOCK_ONFAULT)",
	       syscall(SYS_mlock2, p, HPAGE, MLOCK_ONFAULT), p, HPAGE);
}

static void hugetlb_onfault_empty(void)
{
	set_pool("0");
	void *p = map(1, 1);
	report("hugetlb, empty pool: mlock2(MLOCK_ONFAULT)",
	       syscall(SYS_mlock2, p, HPAGE, MLOCK_ONFAULT), p, HPAGE);
}

static void hugetlb_mlockall(void)
{
	set_pool("1");
	void *p = map(1, 0);
	report("hugetlb, pool of 1: mlockall(MCL_CURRENT | MCL_ONFAULT)",
	       mlockall(MCL_CURRENT | MCL_ONFAULT), p, HPAGE);
}

static void in_child(void (*test)(void))
{
	pid_t pid = fork();
	if (!pid) {
		test();
		exit(0);
	}
	waitpid(pid, NULL, 0);
}

int main(void)
{
	in_child(anon_onfault);
	in_child(hugetlb_onfault);
	in_child(hugetlb_onfault_empty);
	in_child(hugetlb_mlockall);
	return 0;
}
---8<---

Output on v7.4-rc7 (x86_64 defconfig, 6.12 is the same):

anon 16K: mlock2(MLOCK_ONFAULT) = 0
  resident: 0 of 4, HugePages_Free: 0
hugetlb, pool of 1: mlock2(MLOCK_ONFAULT) = 0
  resident: 512 of 512, HugePages_Free: 0
hugetlb, empty pool: mlock2(MLOCK_ONFAULT) = -1 Cannot allocate memory
  resident: 0 of 512, HugePages_Free: 0
hugetlb, pool of 1: mlockall(MCL_CURRENT | MCL_ONFAULT) = 0
  resident: 512 of 512, HugePages_Free: 0

Thanks,
Ding Feng

