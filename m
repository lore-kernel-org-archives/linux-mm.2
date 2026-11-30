Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCC85606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2d6tfYW
Received: by kanga.kvack.org (Postfix)
	id 1CF2B6B05D7; Mon, 30 Nov 2026 12:40:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17FE16B05D9; Mon, 30 Nov 2026 12:40:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 097686B05DB; Mon, 30 Nov 2026 12:40:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC5926B05D7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:40:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9C9AA80B36
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:05 +0000 (UTC)
X-FDA: 85492498770.17.B9098BD
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	by imf31.hostedemail.com (Postfix) with ESMTP id C0D902000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:03 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C2d6tfYW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.179 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060403;
	b=kfGZmmhQCIKcaa4CFnrRDQ+Js7H2WRlHTEjDcLVBJBN45Ts0BsImn5n2P1u5TI2vbF4qQG
	Bg45/j07+ww3u35NH0vEJ3f5eIhS4Wz65tMU4W8yEhziFlheh0SRq2bYvri+A4Su7bsC1Y
	Tb0o3PXe036wU73Q5CQwUwJb4bTXcAM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
	b=K8xKuNQOJkOU0dKtzKhUXwsFO/7HxXsAR3IRMezn05Byk6JLYcDNDAtwXaX/7DmzeED8lX
	Wr1apIPfc4wLa+9nL+tPzncxAAgWCnfAMF3AAu031D47PrIEooyAkBO4GQrOlVMfUlBVuW
	uZLrUN5v4CeDTJfzwBQw9cENZ4AYESQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C2d6tfYW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.179 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9496577d4c4so1226188785a.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060403; x=1796665203; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
        b=C2d6tfYWwvPC/Zo4bkmxs9TJDzdSYVqGDA89/DpVoCuVl2zEBBGUvy1h9Id5S5jl4f
         htWPlrP0ftP5gxbWJYPio9G4secLWCSJvM16wMZfJOKsgq206iSiRBU5nmmcGLmM++se
         8fTfIdbxy2iS1uUpYcQFl4g4upTc+bxny6q+4zzvPZhLDJwYCC0ClmFM5dI4BmLD+rEc
         uz3GGW8AVpTMfQCrntz4VgMchofHbjfFPQCLGWXxpMKVUgrjmzpDat0+Ijfkp9DUsBN2
         zg+18F0cxWvNWlO5jeZv9jfXACiC8ZqWVZ/zsaZvsanYoLZbhfizN6j0koFAgy1K1WJw
         601w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060403; x=1796665203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
        b=Ab/h97mDQvJCH1hBl4fXBLiQbWpDVmTctEej8uSEdI6G+IXMEaYN79Zf6/Fp4p8Lii
         vwqDT4EK+669AaHJlh3JMYv8QRE7N/Yi2GXlgM9F5tEiHgzR5IIOb+S2otbQARBVAeg/
         8mV/PEpo4Z9SPrOPcSe8+4v2w8IgbPrTYr8skIHZpaB2itprjwuidWyCGNrxanCSNbfk
         wdxRU+xjG9qu5qmzgr2eRsmn6Tt6EQSEZYmHHKZxcCND76WBwUAv8yNaXcvr43sZGvAy
         Mt3JWwpY/eTajtgvCsRJhUZnro2OAUHJzcPgwxAgFEqPM2C8Zhy1mkXib+WjhysyjX/h
         LFsg==
X-Forwarded-Encrypted: i=1; AL+hErEnnuB+QQ/mppczI9+zkA4Ct1ZZNY361ibHAXgZdV8GBxsyxx8lCo/OWO2gAYH5jy+dUknUxyPE8Q==@kvack.org
X-Gm-Message-State: APuU4Z97+V0F9AwB/583nAzjyGom/Tf85iDT08Ph55tEIRV0Vb4Ys9dJ
	vH4MwW7FzbBcJeWbo5p4XuSmvQsxMuJmRxv0ac4xr2f8S//hyDI9qd5i
X-Gm-Gg: AZFdTZeSSCO/vGJ/HSf/IUVpUSliEBAyGyl4EaCOiFVg87qIMF67eTnFY839phxXOmg
	ZeCN5iAx2ouhKqCtQrp7O5eQW4VGqmCcqaryN0asKYmCAgVgXe3JNdnkIIp4e12Eo57kw7/zl/n
	wXsPz9ZBS6Krd81v/URsdYZ/Rg8g4jq4b4NxkaFXfUQtkSI2GxDbA9omVTw8UqL8YTrdLtntiGn
	ofV/guooOVmAVLfAS9wRJ8tcUIEif9V58UBl5ViU9lYIbuEyV3TH4dsulTF9fk+2kCKSZyHK1HM
	5PYUOpgcx12goH07ywWmz0xLF+QnKTyALDgJFdDW08SiST1bbQUbDjxT/ySuSOVkF+F6bEMlAW4
	xkzEC5ZQwAy3zZ4OqM8acp/jkEcR/HJw8k62Iu1+DUj6cKGRTn0YhWvoRwQqoKHPAiuENaUO65q
	APG42+AilT567m1r4nx2cw3W+vwrkcYKEJZFsUF7IgN98rfb3/jx45nPCsenuD/Zbf7nhxkyqQ+
	e9OInHRTehT7op/VxDXoPq8ftXZeZBrWGIxCuk3+jiGftTjcokcQTvIr1oEcUKMLYScNkrqmD0p
	mOwEOQ4uKIi0b/pzyqLkHwQUQ2pksL9Vhf7FxePvNpRc+L8qqyBBh9P2s6oZRgqhu8q7W9W0BAg
	3cAtl
X-Received: by 2002:a05:620a:199d:b0:93e:7ddb:4ee1 with SMTP id af79cd13be357-949baa03cf9mr5857862085a.31.1796060402934;
        Mon, 30 Nov 2026 09:40:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1551811485a.13.2026.11.30.09.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:02 -0800 (PST)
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
Subject: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Mon, 30 Nov 2026 20:39:50 +0300
Message-ID: <20261130173950.41003-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130173950.41003-1-ndokutovich@gmail.com>
References: <20261130173950.41003-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: 3izgjzqg4zko8bo91wcco8iz9adm9s51
X-Rspamd-Queue-Id: C0D902000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796060403-943467
X-HE-Meta: U2FsdGVkX18ptGi5RjhZR1HHXobN7X/s7vIEp4v/6jHUTM0HB+ypxjruysmIZfWiIyrJojIUrmoOOHNkZZhsaRZTFPHoBMlT0rOVDxvg3kQ1Ial6uBcOTLoOkxlQQYFQvUaLJq18DRRvUp0b+Sfcvx5pOWD+jtCeAojU6gcN+GDJIb6XGDqp93jtiLNnEk+6xbavvN1ojpqgaGpUyglOkQQgFT+Frs+E8jlydfhHMN/ucy810KKD1529kocHMVWp0Uwv0r24dEiQ5Tr38egEm0F9HNdxs2SHWrel9//k62CYbqifXDHdqF9yAW5kUhE0O4UQsy4/qdhymAuLPjwdjU2S/enPs3WuNF7Rm09R3al3Dd9FLH0FG4cPxdsiGanebi0syevFzsIDlXQBcdR/n9+tQB967PjmY95JynpYFq1SDyBjHcQ+KwO+WAFTQlD9V62f96PJwpIpsZAnAoIx+8WxDXw4Kv8vf6/URegB/TJuAHRwdH6HDLQym0Y2qocqPdhrBlt+ACEX+/KP9E0ViLnzGVvdhmbwwNh6PSGC2ZMADxBDxycwoiHi9hbt4qcFBJQcMZgcVd6eyq+Galq6bluCEoOngOTa+2IzNiUy+4X10TDps4FLaAgxSPJ1R67m4WyXIKk/vnrZkcxHfGD/YuyWZ06ax2mihvtsrA3pxOGX/XJFiAFhjQGqbG3xgibOLcBp22kL0upLD0aitEs7oEPavpfydzXZVJqpuHDB4Gxnc7ysYTrZcBJ9d21jeYwHNFD7eV+2p+dePmP1JqPcECtSKavO6LX5PVYijM6xYeKhjFaIbROb32PO4rbqZpMj4JqunC2R77K276JtOxL0ndq2MDwJBsaj5+/OXdUyTuBJNUwuF0HgMcG9XbnvelAiGEkGKP+LFN0pJVcIXIZCuwJTR9JfXdxRw0YMG7VRC36ltOBnEv3hFYwEA7hiW0boboVk4vg/eW/5B+kDg9Z
 vAhAvO0c
 vfsJQ2j5YE7oztUvopP2zDlG87AIUWZfo+z80x1OVOSqJlwdzdVVXZkKknfMW/wjD2Sd4TzR2p5lv+6jm0bu1KIMnSw8o1QqVj4TSPeZM6vYn4iE2QLzEc/SbkAw3P3h+pSAAX9c+1SHHCin9gVMsDXe1ApUc65RsPnDrarZ3w6lv32GQLs8d0pOVaUK9+B7XO/i8/1hMyUEMyt9bmbhxuPNy8guw2p6sXQS2ATRanObmQr8UkIXjRBHJOpQbpXsJigJZtTC0HZA6qtLXtVV4wz8R5ocT4o4ijSJxgzULsvYQf3Xfzr9LI30UaF2+K0B8PSkoQkRNb0jHFxsSdSbfVhR0mrQfX+TcqkuueAbKvfESORDLo7CqP9I2i3oldSXHuenLINtRT0qIaFA3pXlDmRcnLiuwO5q3pqMDUxNBnNEkFfwI098h2JkMKs0Sf3l/kYVzQ/zaDlpUKA8Y9bULW7/koD7EIOrvBQj/a6xcr1ZqSeHkcOqMCe9ypY2LgZmQM9vhe6NIA6yxWrk1umpoeuawxrQ1egfg3kaCz1M92p1rb+zR0niZrizTBZKzgiqVa2+/QuQISN2N8kMz+vohYkb5F62Qkiy7/8t49XgrWo1sYyQkTyofvIFgrxmwf+BUPQ3z4g5/zUpr2eCv9+0vscjaYlYhgv6ORHVRtux5dlraDiBkqKSLbWmhlTiUehBPOuiyvLi8JdQOoMqfNOpeEEO0Q0htss4z8aZg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Check the permission at the start of the test and
skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..ffb25b250d2f 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0


