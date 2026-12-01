Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B389E606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDBxUiFs
Received: by kanga.kvack.org (Postfix)
	id B39906B0696; Tue,  1 Dec 2026 14:16:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEAD76B06A1; Tue,  1 Dec 2026 14:16:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D9006B06A2; Tue,  1 Dec 2026 14:16:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7297F6B0696
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:16:54 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 03D1D1A0B43
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:53 +0000 (UTC)
X-FDA: 85496371548.22.CC41FC6
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3128F20008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:50 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oDBxUiFs;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.50 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796152611;
	b=eQMZjWGjfPStUJwlQBDWTztx2LnqF/NuMKFSLjPbQSOO1DrAqWMAiMJfPQCf6TbmlRd3tf
	VRK4JdxOv6Afz5ytBEih9FjfnxTgsP3WmSAfTRIn937un3vGLkWUYnb71Z1IE4qfHMDGu2
	6UCGe6n/EA+h1xjFcShAxEdK/+1JxNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796152611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
	b=HXk08U+6tME4IuXh934l181GpFFkTe8+qaGTlz2wpOL3lNC6SbJtTgu6upXRTsjZ4uwIrx
	GVwhfuTSPv5JN7Q+PsQwwzdov4M50twpQt2/4odvCe1LXGk3hANnthP/zeDBFzmc9I16R/
	tmB82cf0JoxTTsSZdDbSMM4jU84ulAI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oDBxUiFs;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.50 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db8985419so2251745d50.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152610; x=1796757410; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
        b=oDBxUiFsgiFccIMgnk6A7rCjdyLSK21qZVCPEixAsqb3tV08Ov1S7fN1NTjQathYLc
         mcEfVl+jOTYQI179HPgYd5H7dPnthK+HHnowPZ/7Yo6A0Bd/CYkUb5OFQhMEJaq9BnT8
         EoVSl1n0c03B0FVblJ5HmFnBFbvDpJmfkmkj9x0C+cFWyJogYBkWSdA58CrANZvXnqhZ
         HzXHZB/ajlO1FLGU6ZoAfCj6vnr3NS+w7BKwXfgXo6ERYNPvpNjYKaL+ua9ElcfXIWyg
         RNpupmXrZ6CoKjlT02Uks6EsSVFxZyPTbsWWELz+OXAQem214qU/VgSWOqHTPvqYMqkI
         ueLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152610; x=1796757410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
        b=Ntst9QeSI+glH8hTVwd6CY5o3W4++pw70FzD04vNzT/TZUMwqIfttCjpMDUAl1fapk
         LcpFutANAM2J18hlROoWmedSrMzI1yLt6xj7w4sgsWMRusLX2NU0+z5sCb995wG7b3IE
         b1N2vmhA2OTTewqydFnJxe1PhkUrAUVwWEGe8KmIvnVnsMQlzKHCdBCKcDLkA719ww92
         QPXgLLk6vk7JQUmMdy8K6RBjkk5kDO5O0dokteOWQzOW3Y576u3q1Z1jmbrRIsIBUOE0
         ieH00ndPBEAogdPS7oXWA9Hms9+Imqjh7E1O0v6t96Odg+0kSkeg45Q/5k7I5Xs1+BVP
         IC5A==
X-Forwarded-Encrypted: i=1; AL+hErFFPvRkOscYTeK0Ckto5tUHvYifFNx+NOqJTPDL2mnK2UaNMJ+88e46ELclncPCZNf/wHX0Yq+MrA==@kvack.org
X-Gm-Message-State: APuU4Z/SNa/g+5HpbU6jCJ+tIOWfzt9ucPoDUQHt7PGfPluFvbp05Ht4
	iHjrYZYN9F04t5GygRu5/okgKYR91EF2uFUmvzbs4beF0qdBJ3XxWEP2
X-Gm-Gg: AZFdTZf2Yk46oy/Z5XGCAwTMT3vTRx00IqwpANVhQsr+qY56r7HmIMqXqO/og9HQlID
	JgqDiujO5WP1mrTcEl7c6n5tvA3g78fnZ2afh7tB4xF+oQX+mn/WSEGZXxViJu1tl4e5LMtnRDP
	nShQ7TDp/XTf8zqLo0z4cKeX7liNHtlHzEX/Cg6+sLjuIJJuMz1eltORCw8EoYvPGtXQ4Kc0U36
	ZUIqTbMG2Qs0JvVPIliFAMyIDcSqHnFPO/TumjJk7Xucc7Zuf+O08+OWh2l2YUSgf/30MyGT2mS
	MUQYZAhD8VWuNG5N9vjobTb6DJtCzSbK2sDCxYY9uz+CFO6AaigKg8IsdYCDu5+zN4ujLNnYQLi
	7zyTeOfLf0zCFHc7TeEQfCNHBZGwlUKPuHSdO7vbYOyIAHcmN8S4lCu/BHT8ngR/5Ozybm6+nSs
	0bVwi0zHgX9bYkK4POlKE+MP7f/SmlgjX533OvMjvSMbCofTiG/CoMs0PmzT0Tp7PI/VHyViEOv
	khHRyg0z+jFukqqTyZO9UMOm0OJ6x6FbeLrb+mcOfulNvqvCFDVtTwAgihcYo0bcV37QNWzwShq
	NtWNQmqKXfo545ZfDdAEHtEZwd6YSJwhX68r4436aeJPnm8zcQDhY2Gd8PcKSR5wSsSJvj4FygF
	kqFr93AEFcoNUm/YcaF+Hl3j/ng==
X-Received: by 2002:a05:690e:479f:10b0:67d:c0d2:d1b1 with SMTP id 956f58d0204a3-67df4410894mr13133175d50.23.1796152609932;
        Tue, 01 Dec 2026 11:16:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm330086676d6.38.2026.12.01.11.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Tue,  1 Dec 2026 22:16:41 +0300
Message-ID: <20261201191644.44219-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3128F20008
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: onexpog6gqut9bpkgtztn317cc7n34a6
X-HE-Tag: 1796152610-874221
X-HE-Meta: U2FsdGVkX1+ksDLQotVWRTh2D6IK0sobSiUFtXEvUpTBXHB5foQp8+TKn/BEpaN5/SQHTHs8DImvmsr8uOj22Az9AumJFixGLWIiPbb3NU06xrSCgp69cOdzLzm8n2XDfQcmyhV8gYh6rMgikvTSr+L5Sx5+sw66RcZffC9sGyDkeTAWGkzBaJRLtoktESdwwKsSsR0LeKkqLWetipyzDBNj8dsS6MAOedo/2GMxAN70wrCrBILWTYZz+a5LEfk4C2WkWU1dtm3qZcSWmdc80YLJwjxctOxWK8EpiQLesApHcZgcPlOlXQE3q3iQsiTvw1KNVTrAWaSNT8NQOUmNjWIX6TXD/wwyacbN1QLcPyFbk0/sby1O512HEtxupamklF4NuGgX0EpbWXkVd9IpCPPlAuDSa+cdofGuTTW8nHz74BokZcsHZ/zrgDFo4Zqb40aUvKZC7VTDWANvFyqYD62lARIrYGRoOh3F/0Qxa5s4F0YrrZo4Rh9mTjdfUCVcVMJKOA7M7tdF91/wSyVWC08PIW1V2/ENBXXUVhxDNbGc6AXAI53h/TU4CELk0lKLCkWwoJt3ec3oJfV6+G6EIJkNxpC1OOkW5idFKRxF6chPFpnVl9Cfi0QLvRIdNBPpYPAiBo2G7pZ4QI9kzoCITTBZHk8hwdTmA+Sr+zi7Y+YWeFblhkD2XjHqY7fdgDj7NlIajmf+QSacAk4LaR8bVZ20ejn3BAI+0gWmnp2KQnh29sr0gICpcwqLLFL1zhALe+318SjOLeO3RprOuk9fuaGoBOXUBq3+/O4em0MTcKhPJdSjnPJIzfmlAS94m5fCISQW/LL0SicfYPWRlM3qNugtOWgBlooIV0go3mcqohHkOoJuHERN38njLDl0kFxQnLej/q5sgUvzWJIcPccOJNeFT3jrgrpLc5xy3QMoLjLtxv/0JVtVLZKipEV5Clo2oTD1scGn0wQPDywsHLX
 9wreDW6c
 jU6P2f1LBxtmwAXwwT1xwAk0rsTPVe/DAa9f/jGhV4TnDVuqiq0aKCnX5cxDh/3mFaCEDm//JQ5EphmFQGgUC63BQC7HY1tS/RTrE/e1AIonYVxkZfj45lDl5mHvrsKwIPT2y398CZlMamjf3h3oT3gf/WA84JSl33WNNgW7tGwN6FFNXcVVZOXXzwvbtyjYdCOwWTSVsP/gcH4LRVFeUW54s6s8i0SFsUoXr2/uxDp4Y4OKV0MoRVGMWPTWYix6pPRwwJPG3GNTPvztxY90r4SZ9bE+j3ZpBHJ5oQOpLiCgNX8pGuGk1XX1C61Sa5Cj4+YbvOWwZIVGWJc/ew++m/1tY/FktBYbJP0h2y2J35oKchIb6+rOI1wsDxZA7OTMawTKZGw+3/uRNcKgCdFTEoD165OE9ZdVzWPGQkqEBDcKj3CcMPZ7Mk9RbQIhvmpQ72D1BKB6/aDE20UGbfZAlk5ddYYWTfA04O/spLT1K/1U0JytnxBnluOneX4mNDrspAy5aW62nrEfmm2H9cAfvDFsS4dtPpyCj2AYqrVZldc9ns3AAwCQvgwQlJPBmPaO3+y4ak/ostrHC4RTCFz1EjFTE9kEhouO09idbnIFxmiv7U+VBNHwqjp4jeNdxnhYaoZ8f8JSXujb3Utp4xoBSd4oOJKVsBAZSA8d3tXgs5zqaDrLQ0lXwBZMsI7Egt3eC8oVjwuctNCS4Y4GjnKyOHiqAap2PpottWYyN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkdirty and the ksm PROT_NONE test write through /proc/self/mem into a
mapping that is not writable.  With CONFIG_PROC_MEM_FORCE_PTRACE such a
write is only allowed for a caller that traces the target, so both tests
fail instead of skipping on a distribution kernel.

Add a helper that performs that write on a scratch mapping and caches the
result.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 29 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h |  8 ++++++++
 2 files changed, 37 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..c933e6c575a4 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,32 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+bool proc_mem_force_write_allowed(void)
+{
+	static int allowed = -1;
+	const size_t pagesize = getpagesize();
+	char data = 1;
+	char *mem;
+	int fd;
+
+	if (allowed >= 0)
+		return allowed;
+
+	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return false;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return false;
+	}
+
+	allowed = lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) != (off_t)-1 &&
+		  write(fd, &data, 1) == 1;
+
+	close(fd);
+	munmap(mem, pagesize);
+	return allowed;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..52acf1a6b725 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,14 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Whether a write through /proc/self/mem into a mapping that is not writable
+ * is permitted.  Probed once and cached; the permission depends on the kernel
+ * configuration and on whether the caller traces the target, not on the
+ * mapping.
+ */
+bool proc_mem_force_write_allowed(void);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0


