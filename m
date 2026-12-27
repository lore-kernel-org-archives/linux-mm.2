Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13671606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgJawGGp
Received: by kanga.kvack.org (Postfix)
	id 048A16B00EF; Sat, 26 Dec 2026 20:37:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3B6D6B05B0; Sat, 26 Dec 2026 20:37:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2AC46B05B2; Sat, 26 Dec 2026 20:37:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6888F6B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:37:44 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D2F7A1403B8
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:37:43 +0000 (UTC)
X-FDA: 85588051206.01.1A884A9
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0CD22120004
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:37:41 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DgJawGGp;
	spf=pass (imf29.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335462;
	b=w1tcF7NiIt1x+XFD6YfYOwU59WqwjkDvDUmA0F9BZ4wZpXcBbzR44XKU+0DTowoo50PSei
	Nj1i0+Ka9ooilYKMWsKLeH5DC+JNsixDOH5oaau3vJEt5EVjg8miSb7hk4fYrXCiLfwBCa
	5VDdnvr38cgiSUH46f+caEkIyIZEpKQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
	b=O3p65oNvdqxm9WHP1UBSenXMTogXt4gIcI6Kx/GoGkW/29td8QWBTRTLY2yb70hCcPqMdv
	hsxcFQ6A3uqJUJEyg73iU1FyNjtmFdJQNBHsu1Li7/d4VAD01AYaxABAFkzaZt5BvkNM+W
	ysjGRHxK/pxfrVGHm7Pglw+aARQKLiI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DgJawGGp;
	spf=pass (imf29.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so4227684b3a.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798335461; x=1798940261; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
        b=DgJawGGpcq5yYjW17zZjyWOTxMB0LSDkNN+dmzUFlsksdrNIp9/kZto9MRtocZuD/H
         v6mtINayFHBsYOgdoAF1k1j6m7UQcHdCDUA4ldlG8u+3E3yf1VVvTILgsRfPQxa/nHmy
         ivCFrjhCfxyi6nZdPR4fqUo4AtNhAkHQRaoFcEV52D76HlFGZi5GcntLc+SI/GxMf/Fp
         wr2IXf7vhmmmHdod9FleGwKhUCYPodAAdO0qHWbvSuSP5EL/3kNf5ebgBEOZkQBkjqLu
         i6Kf9r1GTR/1Ij00dJLJmIq8rdY7O31DJTAdrfmDU0jLl4nTDUPP0R6m2+hhSn8VdkQm
         fwAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335461; x=1798940261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WebQPFKPSMjk+aHiOcr3nZH9hBUlisusN7Cve8iVD54=;
        b=rj9HV7I8LDp5H61zg/0JXbGZ3L6aa1hQPp+4fi77os71Yo2k2Kp34vK+WQEQn4exMV
         h0iZ6i7mEa3MdJnPzfONFnFmcIKkspwZiepNb+/6ez3gkZsu1raI81TCo/CVKTCgMU2L
         fjWPGlx0MsrAyTI5o7Dlhz9a+S3D5tGwMPu/gSoQ7KH3p6x3psb1mZ5dY4aByY6Ixu/y
         0WrmsEDHwvlCrGqug46YhffpMH73IjOWwdHN/KBkrx7ZVgkhIl7SHgy0ntOvV0WejKA0
         abz7mP9HArHHbU4uOU93lOcEnNR0hhAZm3AC2riLw8jsznigOM5ZOmS6+lB/BOK2pNbU
         iECw==
X-Forwarded-Encrypted: i=1; AL+hErFrYYgStpPBKam9hynGLcUFfPDTffZq2U7wbzaZnCPrz+RDwKMY7sulnqSxdCHWsIFsCm1jP8+fRg==@kvack.org
X-Gm-Message-State: AB4q+uFW4Dzmmqtp5Y3VnU9JsE8tHhWuNM48jsdEbA78+K07u7wE5Mme
	Xg4SJFdEFMixRpKOcUOzciCKc+vqtkx8ugJ31wtnLVh/Z2TkB4INQDDs
X-Gm-Gg: AZFdTZfdIktHAp0tRrv1FFutZ8JZuAhxlqe1vomnnX1Ae5Y6yPmuLjwJXoY1wEs8SiL
	ukRF/KtUow6DCvsdCY5ZIa8oSEqGnQL8fLH3MP50eJHX7U2uslxADZPMoYaXKB/+1rj+XlFsh83
	YtP0IEZfFAlJPfidqug3R58s8uCOlh2GDRNAlOpff9dM6bpI6PT5YEnDEiFu3Ax6xhSo2mAaBIH
	PGMky4dWjlBNR0ScDgDQx/as1OeV/usesDp7Xbcbr22tB1LATISgr6NiQiCPIWlMQwJyz0yZVsy
	GaV6dxSbjeZHh5nJV6OCGkeBWW9MSkbdRmgeXHB3uBdVnDtvdo7uKJkKX58bB6s0rWL9Vmu4nE/
	+l8a+UPHOa4F9FOf277nUjewZ/2eVqLbSK2qn7OOjgDfUhZFmH72aFdliSrSATyv+YA4/5GmEp8
	W19XCb2PCN3ubfDaPk+G6JgCT+znW8dpguqu3oURFHVNO8Qv6EGq8YCVKoTb4N+3t1DhxX3EQ7Z
	pm8Ib3606L3Jp5azP0brd1WtZSsrSWPJ+b/SYeVN6KAwtE/6jZmaXj3T9QcadLr2PrlB1TtdxXF
	TYnc3/Mkuu7iAJgfl6uazk9bLsYTT6N2NojzqdbfTgdVzwbNxIRAExOHYbmVQrQWQdlAMHo=
X-Received: by 2002:a05:6a00:3cc6:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f274c099f9mr12130228b3a.6.1798335460717;
        Sat, 26 Dec 2026 17:37:40 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm17204222b3a.1.2026.12.26.17.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:37:40 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Li <chrisl@google.com>,
	Kairui Song <kasong@tencent.com>,
	Lian Wang <lianux.mm@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Sun, 27 Dec 2026 09:37:25 +0800
Message-ID: <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0CD22120004
X-Rspam-User:
X-Stat-Signature: gtaz443z6qz4isboo9dhhxzd4i9kqrw3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798335461-189488
X-HE-Meta: U2FsdGVkX1+DrbZpF1/JVKGOQIZH5P0hmDyDN9EKG0xVnVDFdfdy2S/vW/7fvzV7I6/HPJRjHCmgswZwyHygNuBr2jlV9lqI+v3yw/rGe9RvDvqxT1YNUzBSGEZEJDdJxIeUEW4gU5T6AJVXUne56TGQ59B+D1Wzuqd19fS6eqiQvbYdW14iiaSwWGSOs9L8PazWokN4HVevm8gYW2QIEOQkpwUR+XJ9VhGcpmxiUOKztjGCleeQf+Hj8mkb3/+YT1oOl0OrmqJGqDU8PEc1ARSFXRiNxiqz6S7TtZx0HiaS6Ayg1iPzu4j0SD7BaXO2Si3/wlBaj/peWzLA928YJsb8KCwE5GCKapGMY+/PGlIw1m+GCNHTcu510lOFR9UiQf8wxTJ+N6DDIDZJw7cpBfE3k9xwMlZaofjKvAD2C16qsCkJm2g1DHqa0aVWcycBauP6506dGT6veW+ixJ4g38Q8+Ttjo/ILyP1aeey0Vthlg/dn5/xfklUTTsPnrhDTH86B2/bueicF4FPQf/gD2cAwr6B0ODQctVNSXA+4QsXBAQOavsIDvEC27nkGzZsBTZubFaTtyvUYYRD+XWdNn9ThhD9nWasJYUx6iApdUqt/sJoYbPtoo7XInYwTX2anw+narOMYoqw/EYKatFkiPPFEChnn8IpdT7FEjKaeyVHqE5yYeWAXvQ/HQZXbKksGlKA11NOX2BRva45A+kR0KG9fg1p5qpdYp0UGJGxJo2yBIzfhz7QxaMZZoye0kD0ySDe+9OKExoh4/oP7IMW2OVTfxBh+JkePLQFqr7E1d/bo749nWPYTCRzBiOQOp1x1AcK9XyB8HuF89XmpCggn4WlxEAdlGhDkMN6YX019tPtNISmxn7jf8DcbkkL2pKP+AhoYCv2XkrhZD3LSmQnPxivzro5t6dPlc819prvcwObs7QgVS3hJfrIwdolSNNbzo6eEp0j3m3Te6kaiS+U
 9854nt3y
 e2W0gIGoAhx25dNdLWtumPEF71goro0o9WqtYczYRYX/RTiP05MjmvrMT7b+1ELY2xc9XSw9CLJZtlzrIqLp9xnr1xqvzH0N86PW0PJhyxxSrpAbLfTK9l5zJqzbnB0QaVOj0XXc/2vphpAYU/Txa+MKT/OcGdlqlGUNRELFK5LXc1PJ2G3z+leV82xKXs4tbvuFTFsFyPoBfkDUkRQSpKdN7l2l2WoG4lV5JcyViw4dmhJE7r+KkueHbz5h8KzqBv3+5Pd3Tk5AafJ69HZYlPIJ41ibdbAEsPaJWqVbQMPNHWw7MRB5goiyEbD9R1H4Y2E+YcNfV79ed2pZjDN4bil13G4NPcPnIsPbZJ9wV0eCPzQCpeh8rI7BeLkCAiQ5Q5Q/AIVZ8wpVlNTtFPUyrUAwtNexN4hP1llcTO03dOi2sqAv7s/TS+8zOzJMJz/eadJc6YylR/vujAqc6LVo00A+se55No0OzNlGbXTw65dkW4v4hz41YQ5BneztDTi0okQz3FZ5CYeDBvd1RvuSjPq2PVA3m9ZsJNZJETzOuVAqceH78je/na7ITecBSCDEtp0Ugqv894IxQY8Xr3EefoZvDOW5Jji7Se7NegBeWNZtqIyninWSThEP/bi6K0VU94CiC1xsmqdZEAp52oN90eBFlyFUq3xNarrbn6AHYouSJ65/MHLUODPgbJYVthMBRYS7j
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry, Barry, Sergey, Lian,

Sorry for the late reply.

The test uses 662.35 MiB of anonymous pages captured from Douyin (the
Chinese version of TikTok, a real-world workload). It copies them into a
fresh anonymous mapping, calls MADV_PAGEOUT, and measures munmap(). The test
program is:

  // SPDX-License-Identifier: GPL-2.0
  #include <fcntl.h>
  #include <signal.h>
  #include <stdio.h>
  #include <stdlib.h>
  #include <sys/mman.h>
  #include <sys/stat.h>
  #include <time.h>
  #include <unistd.h>

  #ifndef MADV_PAGEOUT
  #define MADV_PAGEOUT 21
  #endif

  static void die(const char *what)
  {
  	perror(what);
  	exit(1);
  }

  static double now_ms(clockid_t clock)
  {
  	struct timespec ts;

  	clock_gettime(clock, &ts);
  	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
  }

  static void read_full(int fd, char *p, size_t bytes)
  {
  	while (bytes) {
  		ssize_t n = read(fd, p, bytes);

  		if (n < 0)
  			die("read");
  		if (!n) {
  			fprintf(stderr, "short input\n");
  			exit(1);
  		}
  		p += n;
  		bytes -= n;
  	}
  }

  int main(int argc, char **argv)
  {
  	struct stat st;
  	char *p;
  	unsigned char *vec;
  	size_t bytes, resident = 0, i;
  	int fd;
  	double t0, t1, c0, c1;

  	if (argc != 2) {
  		fprintf(stderr, "usage: %s <pages-file>\n", argv[0]);
  		return 1;
  	}

  	fd = open(argv[1], O_RDONLY | O_CLOEXEC);
  	if (fd < 0)
  		die("open");
  	if (fstat(fd, &st))
  		die("fstat");
  	if (st.st_size <= 0 || st.st_size % 4096) {
  		fprintf(stderr, "input is not a 4 KiB page corpus\n");
  		return 1;
  	}
  	bytes = st.st_size;

  	p = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
  		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  	if (p == MAP_FAILED)
  		die("mmap");
  	read_full(fd, p, bytes);
  	posix_fadvise(fd, 0, bytes, POSIX_FADV_DONTNEED);
  	close(fd);

  	if (madvise(p, bytes, MADV_PAGEOUT))
  		die("madvise(MADV_PAGEOUT)");

  	raise(SIGSTOP);
  	t0 = now_ms(CLOCK_MONOTONIC);
  	c0 = now_ms(CLOCK_THREAD_CPUTIME_ID);
  	munmap(p, bytes);
  	c1 = now_ms(CLOCK_THREAD_CPUTIME_ID);
  	t1 = now_ms(CLOCK_MONOTONIC);
  	printf("%.6f %.6f %.6f %zu\n", t0, t1, c1 - c0, resident);
  	return 0;
  }


The kernel patch combines these two series:

  [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
  https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@gmail.com/

  [RFC PATCH 00/10] mm: zswap: batch entry freeing
  https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/

Only after combining the two series can zram call zs_free() with multiple
handles.

The baseline reverts Yosry patch 9. The comparison retains patch 9. Tests
run on RK3588 with 16 KiB, 64 KiB, or 2 MiB mTHP.

Test results:

  16 KiB mTHP, A55

  process     base      with-patch9  speed-up
     1     132.563 ms   144.425 ms    0.918x
     2     166.806 ms   178.430 ms    0.935x
     3     201.675 ms   210.344 ms    0.959x
     4     230.460 ms   244.270 ms    0.943x

  16 KiB mTHP, A76

  process     base      with-patch9  speed-up
     1      51.749 ms    56.273 ms    0.920x
     2      67.671 ms    71.372 ms    0.948x
     3      76.370 ms    77.853 ms    0.981x
     4      86.570 ms    89.550 ms    0.967x

  64 KiB mTHP, A55

  process     base      with-patch9  speed-up
     1      93.516 ms   108.696 ms    0.860x
     2     128.179 ms   143.041 ms    0.896x
     3     162.247 ms   177.160 ms    0.916x
     4     193.361 ms   204.946 ms    0.943x

  64 KiB mTHP, A76

  process     base      with-patch9  speed-up
     1      39.240 ms    45.066 ms    0.871x
     2      52.877 ms    58.139 ms    0.909x
     3      61.929 ms    66.584 ms    0.930x
     4      75.471 ms    81.044 ms    0.931x

  2 MiB mTHP, A55

  process     base      with-patch9  speed-up
     1      79.622 ms    97.110 ms    0.820x
     2     108.788 ms   124.620 ms    0.873x
     3     142.355 ms   158.969 ms    0.895x
     4     169.331 ms   186.760 ms    0.907x

  2 MiB mTHP, A76

  process     base      with-patch9  speed-up
     1      34.751 ms    41.953 ms    0.828x
     2      46.205 ms    51.839 ms    0.891x
     3      55.735 ms    62.377 ms    0.894x
     4      66.787 ms    73.708 ms    0.906x


Class group distribution before and after sorting:

  16 KiB mTHP

  objects/class  before sort  after sort
        1          88.66%       83.62%
        2           7.33%       10.91%
       3-4          4.00%        5.46%
       5-8          0.00%        0.00%
      9-16          0.00%        0.00%
      17-32         0.00%        0.00%

  64 KiB mTHP

  objects/class  before sort  after sort
        1          88.51%       70.43%
        2           8.05%       16.63%
       3-4          2.13%        8.48%
       5-8          0.76%        2.98%
      9-16          0.56%        1.48%
      17-32         0.00%        0.00%

  2 MiB mTHP

  objects/class  before sort  after sort
        1          88.50%       63.14%
        2           8.14%       18.48%
       3-4          2.14%       11.01%
       5-8          0.70%        4.88%
      9-16          0.35%        1.70%
      17-32         0.17%        0.79%

After sorting, over 81% of class groups contain only one or two objects.
The results above show that the sorting cost exceeds the class lock reduction
for this workload.

Leaving patch 9 out of the combined series for now may therefore be
preferable.

Hongfeng

