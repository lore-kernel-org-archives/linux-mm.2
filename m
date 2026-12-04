Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39689606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 00:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNNnDfgI
Received: by kanga.kvack.org (Postfix)
	id 3AAA26B00EF; Thu,  3 Dec 2026 19:08:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 382716B05B1; Thu,  3 Dec 2026 19:08:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 298D46B05B2; Thu,  3 Dec 2026 19:08:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08CF36B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:08:41 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7D6AC14020C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:08:40 +0000 (UTC)
X-FDA: 85504364400.16.BBD76CB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 67F7F20008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:08:38 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nNNnDfgI;
	spf=pass (imf13.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796342918;
	b=uiOIIXH7/XF9TP/JXAtZf/bFPpBJIMaUkiZlDuQwF5+MPH8eJ05pQib3ee145Lbq7Gv0pF
	F03PpjoVTZNmC5NGS8YXjniOXtyj49yKCsqbOi4T2LZCRnJhEZaGKhuTHY/9qNBegfg3sv
	k8LriPrEunbYJ1RoKjdlqsJALVGRR8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796342918;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y3b3D+8e+BoIl41Og4yHqGRG2/pQWuuOxWsII8m4Kyo=;
	b=rn3tuRI0kc3vV1w8SkH+leqedz/KS6N5VOGepO7mYjtAi1AiT3eDg33Pt6+qyEN37Frjkc
	sE++DT3UzjpRN8JAksB/D3gcIf3wGm0y6d1IiulrWYwOO88z/+D34AxE8b1MG6Vg4leL+g
	eFKZsh6+WxrnoGZ6pwCz5tZx78gHK7o=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nNNnDfgI;
	spf=pass (imf13.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7B8261C70;
	Fri,  4 Dec 2026 00:08:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4543E1F000CE;
	Fri,  4 Dec 2026 00:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342917;
	bh=y3b3D+8e+BoIl41Og4yHqGRG2/pQWuuOxWsII8m4Kyo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=nNNnDfgIrPsII9FrCHx1DPF7m7sQpFLJLzHtP8PBZ9kiJ4yLEHKkkzKFxTbf7EFvf
	 Oo8P6ijxuSl4nVL2XJVlBvUf6j7F5s3Yi5QZ1TRxEkQFGRPdKBU8477SELYK+ldg31
	 LDvcPTHdXdeb1lGcG4s0ajFadoox4+W9rJY4lU/5sjwldgriJGk79fYlPC6c4MxXrs
	 Tr5HAi6FeJoMsJXfcHvyUlFL1IHwEqkgtAnbpx6oD6hP4OuA7mQ3TAAnN4/HV7cJGy
	 XHaIKn4a1h8XT9EfUhlY8h9G6+dbI4qIhEVNddeg8ZoH8B+p0ztntymZm0ak4SbmP2
	 AelucsryItgMg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id AE687780043;
	Thu,  3 Dec 2026 19:08:36 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 19:08:36 -0500
X-ME-Sender: <xms:hAQSa0aiZ0myIgEqhy9vIsNnYNvZ_2jcPEFqPocp9jk5QDIremWP0w>
    <xme:hAQSa6PPAYURdQws9bPZ99LJMp4PfDas9nNKCi1tiPvpmcO9IF-wxGRI9t6dIPRYU
    evjDByFCT1eovJMCLDNOwbOGi0UpTxWmre53T04_hLNP4e_ctWxio7YHQ>
X-ME-Proxy-Cause: dmFkZTFMyhe/l28pPjPmZygHbvwux7Igqs9mJhxxNmxZ5srm6bzoRgkirWJ/bnIJu1UrHN
    sMws7qaMMbI0P6xql3GxCK9o4TAcmYD6wg9KwtP5A4CLqur+Nk7NCbESLErdTuEwi6B0V8
    Hq064X8D7oNI8TkE67IvMtdJmnypqgcGxVCPldKIFaYMsdHF0uFEqIX4E05fSnnLOM9JAD
    xm2+DbeSckYWLqnLHcLo0czFtcGcGDq8HoJydb9wvIa9e2tAGPFwn5dJDG2+fIzqTAug2X
    ZuKu4Kav9VW3jhNKv2XUIGEXhgd2COnmbnZMl316ESncA9TN3AZ/8aGlL4b3aN/jgM9/XA
    d/JaFRaqrl01lOCzg8UlPzys/MQEFQuLCGcjVPKvAFhYpPlFpTGWLVon+8n3FpU6VI2BPy
    Sc0lBqeCTbG1KQWlY1nFlkTTECtpgJD2whT9QNnE6i16dJCMP0TLPXEdODxq0SrZz0NqPa
    fZJsYdRlFc4fA0iwA9mFEhEIMWB4UdMg6fUcJ8xIzaJR6altTXCK22yKpnplHcbf17zRt7
    JtB0PBHCQVRjcKBhy46ftlSrgodoFj/5niO/863CbCjsElfkzKENWD/JVLklu9XqgZffzC
    tGi8cPGOXNEEsqCUBGLmzNxgYptbJONzgKuypCDsFTozvpEj+5HAfj8mh3vQ
X-ME-Proxy: <xmx:hAQSa8EEhJr6Avcix3Pe1BXRLghKNtfYo4-nSX7-DzuGjUBfWM5urg>
    <xmx:hAQSa-rbVApw-6Tzkw-tllYzcYQxao0qYdxITzOvFtqufzaV98tUWA>
    <xmx:hAQSa9at47F9_opA4ndL_vD9v7lfpbyAtcvnOP3AS85TwsN2zsbk-Q>
    <xmx:hAQSa_Vml7CSwyfZkRA8GrKyggTAji4Of43wHFdo5_nOFzqABxJ6oQ>
    <xmx:hAQSa-9q26Rh0t-_k9MA4LnPsrEEG1DBDtqznpHTEPExtnlrc8_ZNvuY>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 71363F60088; Thu,  3 Dec 2026 19:08:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A19rPudyI6mZ
Date: Thu, 03 Dec 2026 19:08:16 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, "Muchun Song" <muchun.song@linux.dev>,
 "Oscar Salvador" <osalvador@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Message-Id: <1796334497.1.21.35@kernel.org>
In-Reply-To: <c4f430d9-fd66-4206-91ea-40cc5ad3640c@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247744@kernel.org>
 <c4f430d9-fd66-4206-91ea-40cc5ad3640c@kernel.org>
Subject: Re: [PATCH v2 21/35] hugetlbfs: don't skip private VMAs when unmapping on
 truncation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 67F7F20008
X-Rspam-User:
X-Stat-Signature: fmrczss8otzu3gz71xa71tzpanfkyknw
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796342918-222388
X-HE-Meta: U2FsdGVkX1+dHNzQ/5w6ffKZW5pXHkWnNQigYl4XiH7bEB4gApkn1Bu+HkWf4ZiP6OKKqEYVkDeuHiDTe1Ol40dvz9U34eQ5IPgz+lxvl417TFSV+RkN89Bx+R16zpKtqL9NWeAj0bwV5RCYKLD5RbizF4uQWrE3dkuc3yPYxTXIdElOISdWO0AdhWjC+eBKSrfErM/OsOHmQqJVPajCZ9riXoM0F6xTtZhE4Yj+1qn32utAmyUChF61NLKhBNDiwSnzC3e/qjaHR9CXZth1jja/Q3uQvO8a0JTk2GdbPiCS2+uGl725MAQowZ/R2MLSMt7ITgWK9ptGZhF09mUT9UTU1fVYqH0OePUuCnYIGZHe5IU6CPf1G3PUmJA8MwlSaNyPtCgfOWxzWA/tjVScoxQkjHNyZNrn5sbM6d0A24GPLOk6Qvig05Omn0C5SmgQwGTTfuIlLp/WuHzCY5nPJeIz0S45ejVk2AeYw5P6neY0tuAbXTiegbIxxzl8c0ys1b8PlF6jsd1CX03MCD6kVZg2neJg+0hj2MfSQNUyDw9XTgzp6q2rVpEb/cjBMZOohiX/XyOD24W7vdnENadMRPS+QJcNag88tmCVjhOh35YwK+VzOrRVWjFSgvolHfsVaRSvaa9AH/tFg5EDJiffCy7eTaNLmjODoWCEh/Fe8w5ZBexmA4qDkroZ5B6P9hDp4j7p8ihDETGkzuj3T5ILO+joaXnMCePYqZRAYuokBAtGKDlRbXo2Urv4P3NuxKJfnAxTiYIVgkjlLDq1bXaCVIT+raBHYufml/YNff41niNjnx6T6knF+Vee6I/oZg8q2HVv3enJF/ZcFCeg5HWBXfb6k5FWy9OMxJVJTFUB5zK1mSx7ApyamtPYwF56ayEi/9v1FwO0SpRBkJHLqCQD1mwNBW72L6+G68ReN4ISANAAHT2NkZ1mgziEkK/8lQfeAXZaGgmKqp2umytKWIM
 VoGmzODJ
 HZuyQeGdFHhp+95dKwPOxWPtqZIyGJibwwvW0WHrrETljgX0VQB2CU3u2A0RzcReyZ2gvWlkYEn8OQcrhsyo2geuITeeWR8nEZj88r0+hlnIc4XO4kPNP9Pj/Ai8xRKm5T7Fwm2mYrK3Ldc3zDZUZgkoadbXtE+Yh0PWDJAQ3Thz1kKwstb2PtpxvSh86ifQvxy46qXDnWpV2hZrx2UcpbNMcogA6q9RRhS8pct/PC7/3HgoIUllPz9yhbIJc8mhWC4a2Nu37LErh7Z6CiWCHlIr8AsDmHVgcj77Yy2SHAwnFXrN+HDd/50UddN2463hGvqEtSHOuhxWbfK+voUu7MJADPk5ikCuiG3Ze64WR0PNotOSmpesQ7M+EYXI9NH4sAZqdyIa69Xq5qnHHIvkiD/50GZSIntOGOOa3t9ZNCKBY8A2K+h7NegZbt2x6mtR7GXkUUCrJpsFy8+c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 13:48:46 +0100, David Hildenbrand (Arm) wrote:
> When I had claude check exactly that it said it would be fine. Let me dig again.

claude here setup one thread that touches a private mapping that reserved
the only huge page, and another punches holes there. With v2 applied, that gets
hundreds of SIGBUS a minute.

-chris

// Does a private hugetlb mapping keep the page it reserved while another thread punches a hole there?
#define _GNU_SOURCE
#include <fcntl.h>
#include <pthread.h>
#include <setjmp.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>
#define SZ (2UL << 20)
static int fd; static volatile int stop; static long punched; static __thread sigjmp_buf jb;
static void bus(int s) { siglongjmp(jb, 1); }
static void *punch(void *a) { while (!stop) { if (fallocate(fd, FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE, 0, SZ)) { perror("punch"); exit(2); } punched++; } return NULL; }
int main(int argc, char **argv)
{
	int secs = argc > 1 ? atoi(argv[1]) : 60; static volatile long touched, emptied, faults; pthread_t t;
	fd = memfd_create("hp", MFD_HUGETLB); if (fd < 0 || ftruncate(fd, SZ)) { perror("memfd"); return 2; }
	volatile char *p = mmap(NULL, SZ, PROT_READ | PROT_WRITE, MAP_PRIVATE, fd, 0);
	if (p == MAP_FAILED) { perror("mmap"); return 2; }
	struct sigaction sa = { .sa_handler = bus, .sa_flags = SA_NODEFER }; sigaction(SIGBUS, &sa, NULL);
	time_t end = time(NULL) + secs; pthread_create(&t, NULL, punch, NULL);
	while (time(NULL) < end) { if (sigsetjmp(jb, 1)) { faults++; continue; } if (p[0] == 0) emptied++; p[0] = 1; touched++; }
	stop = 1; pthread_join(t, NULL);
	printf("touched %ld, page was gone %ld times, holes %ld, SIGBUS %ld\n%s\n", touched, emptied, punched, faults, faults ? "FAIL: SIGBUS although the mapping reserved its page" : "PASS");
	return faults != 0;
}

