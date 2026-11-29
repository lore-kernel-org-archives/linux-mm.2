Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99D0C606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmGtf9CR
Received: by kanga.kvack.org (Postfix)
	id 5443B6B05BA; Sat, 28 Nov 2026 23:00:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F41D6B05BB; Sat, 28 Nov 2026 23:00:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BC686B05BC; Sat, 28 Nov 2026 23:00:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EDDCC6B05BA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:54 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5E25B1A0774
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:54 +0000 (UTC)
X-FDA: 85486805628.10.12A9289
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf18.hostedemail.com (Postfix) with ESMTP id 841231C0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:52 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WmGtf9CR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.44 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924852;
	b=w+HwEcqzc4bovla3tz30OvnLn9XFELUvQomoQ2p1TqHJrW0/ZzadykH5EFWvAvl4NJ2FUl
	aJryiqTXB59jBdfybFcYOPOoz/+6T8O4TOnzbuj2s0S01jxx4+1ozoEf2jo9ftRsnzBUfu
	R8PEePZvnqDpoZVdWjIIGp++yyurjSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
	b=XcQKOAo0PdFd765C5yh88HlwhCDfpQAXc5WpaBoKObQ8FL7G2iqjdP33NywnI5EbXtcCAW
	3PSlvHbv2+0qn63nEIHnI5bIu52SvCT/4oFGfBEAZBiow7NAX5NfscjaRUuZED7Lx3T41W
	kMcNPX5xvw7kC9Y2qtzyNS4XLwtZNoc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WmGtf9CR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.44 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9217fbf97fbso37133306d6.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924852; x=1796529652; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=WmGtf9CR1uyHiSWX8+uZPDyJffVqdhAPnhB6frAZfXqLRkkerL30iLYxqC+MvXG37x
         TBknt2tEMTNEizghy0XDl6b9vz/68PAewTKk+7sNHCfeuksUMFvVpujp73ITpe8+L14S
         rsXzST2AllmjcqWx0utCvLZmbDXtObu3Qdm4TMm2ppYF73dlKDK8W6p41LAHuv8N7y3j
         n/tqWhdjBx+CAYIVG14slbT/zgj759zCpwJ4qurYfxV1fgtOeyHX1q/ecBbUtX88tdq4
         ghaRpGXRC65qloxi2zIxSCgW4swYbhHlfZRAmk77ecei1KiCPMQTZkzc7QvHjoiCadAh
         7dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924852; x=1796529652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=SO2xW5mbsa+Mk1YRwbIUw1WhCO37TRiy2J1WoKDryIDkKvNBNt2R5QYHn/acEHRBp6
         Fo7PBpnpyu0CjUohaqUNuBsSxJY7tA9fJ1HQFap3yq4tX6+CcaWoKxYGbKmgK9a1Nk1c
         wGNHxGddm2vJGvk+wuY7IISnn3pxEynvlAp6sVhTAyTeR7i7kGsrDOYjWbHV/NGF13ui
         YuI8653nLq9PV9JFPx1EM04dwmwYfx1FU/ysSiQ5AKYCmQmJ2gUkt3mGoHjITsCjl8/5
         TKnlamfvBTiouimC30858cG3dx7WuVkK8NOkTg/ul+Tbe8qOCfg1E6mE4hgon/Koe1re
         YmDA==
X-Forwarded-Encrypted: i=1; AL+hErFF1/pm8EGaEWI9JgrMFozVUHhgEgdmgT7Z+C4xLSUBGuub4KUs1Lmx/nvZxznI+2olxwMHJ4bTmg==@kvack.org
X-Gm-Message-State: APuU4Z/+yb3Usp6XPkku/IbkgGbzMHriPMWIYZgtB4wwzKU3xZg6c+dR
	riN9wwp3nhoUY3O/4EWsDIWccpxqCP4zesTtEPUdB1KwnnkrKiJFF1rB
X-Gm-Gg: AZFdTZe8UkxkaqztBdr+jLluLNpL2VGemFqa+fSnxIiLMKMqNGu1JlbkwMED+S0krb4
	8SDnDa+DGPmgFJPNtWAgczEBdbHYiA7lNuB0L2QU/NxZt3npUhF9oik1nlbVIEEAetRee6Gyj/4
	f4U0ydXlVxKwUo+wLtf1hhEFuUgpn9868m5ND2V7IY0sogPT7KNjm1yPHrs225rruELfk1qNbT8
	485pf+vEeslXBMTRnzriBAL4/wULznHu15de9WBli7ZqnGM+fuNKdjAvMpsG445jRhr0dReO1mX
	nE8qtQkuCXumGo9iVWTrunhEgtJXBaDYvEUgYl4rzkJccpdpdquK/9Vj086evleLrndmCX2m6bg
	N8Fqfwfv8Rtlz7N1s8NAtto9ujGsUBcKY5dunoGi2Au2YG7Xz8n6ekwUlmsogEZAgob7Ho23EmO
	k+UkGm25fX2ZXAPi8NsHH6FVqm0P/xYDnLKYTuyxN0acJZQElwDYvxhsuQxZXRxFB26ddSjFpLy
	JFUQSjma+cVHOFfrpOl2CWvCm8Exo6QRyAvAj+XX+ff8NvMRxMJ31UtwZ0yUx9Lu2ad2w3eOXJr
	jr2iW/RA1BEne81KKVFcRl/RW/jbmQnjqokAs/VJz9iKlVdEqwRASvgBY9xGZxLFjQazS9SDz4g
	1qLoT
X-Received: by 2002:a05:6214:5701:b0:921:7c1a:5953 with SMTP id 6a1803df08f44-9217c1a5a29mr248977306d6.14.1795924851679;
        Sat, 28 Nov 2026 20:00:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a058aasm255473836d6.33.2026.11.28.20.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:51 -0800 (PST)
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
Subject: [PATCH 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:41 +0300
Message-ID: <20261129040041.37139-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 841231C0009
X-Stat-Signature: rphmqxskz36grpu5zzhoqqiia4dyi1g4
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795924852-819719
X-HE-Meta: U2FsdGVkX19NROtzyHyCkkbio0nNtLKuhxG+j+TaZArCjduCWqNfQAtqV/eEEK4NnFYRiho1Q0hDqDjQEaQy+e0CGEstlKZLs6Z08qYedckRdSOr922Ad8S1F9mFl6Qn+C3HTWuYvU28c4U+oj2fP4yE78xzH/CksH6b4N83LDHUfe7GL27re2DBAKVGNArvT8x2v1WdwFdHxx3HWe5zz9RMPDadenKY3OWklrT98qnO6/XkaMCWvNKnpF4xGhEvYJLVgPAu5ngucSfkWHADqKdE3azWZLSh/9TJAnnL7bglCoWiYYsuYdisM486aZ4g/0s1DBUXoWpxx3saBIzmdBPcnAzJ1A1wHmLhTu7DSIPDEZE/gGiM9AhHxev8vaa6EzBk2PF+mOiBDxOgck6oITgr9lPaTj/2ognME+OJMALYHGfW2Fa72/Yg8ZMfhjZmrvHTRrDpEMdrEyGTpYKpE+RRghQtuBladIBHTerx8/g2dfG1Xm5HX7wPyVeGdw2OX6TLtR3/0C+VkoWo2bx8tN96Dc649sg6X7SDM0Y8XCX63Wf+EtkrU5u+N4tKh6EUCz4fi3C6/6SnGd1T72AX6Q2pk5YqywGNxfKBi7cjwQpCOEd203XckyfTWQiUBF0cpaIu0nNS7P28zwT1E9wL9wiI+n+g197GYi3g1HUDqkro2unlH/pWxR0mTAJT3wh5OC5oZZpELdw+0EiCLdwXNMZih+gZBNyT85VO0l6IvpTYMBmiR3zjxsOEeBKrNFZ6evpPR/4jeMTDH35PPZE/WRv46NgdV0jll0qEasXIZWCJTEmSIuXhGej3TvdEtBZbOmX08uNBLlhoGccKURmrSCJvVbFY+jGbcEBxnD+CxzuS/Jy7G5DnDselvDIL6AVOIuoJ7AVfrFM+T1xKF3ylkqsH+seMW3lZPz5A7Ftc/ApYV4IgciCAd/8eFBCXEpR97SFjYa8eJ2o6WLyWab/
 RXjcYhNK
 84p3eNJABe6Ejo4TA+jOSa1KjdpOzpQqOv2t/2dLdWPgjGajCpdkqDQbiokex1n1AzmvtSxJEc9/zwxFH2fylE8UuvUkFTFy9kDU6jv9r1JAV16Ae/zLtnvTv+Kcv8kp/PLrkNumcCq5VE4Tuh31rDR25q4952FlvZJtlNEO1ZcKeEI/Hyim+LMAbsmaELOfIjHibeB6oqy9HLkt51UyKWLwycKAjtTgWaAlDvUu/esJHc1Fyhztq2XMV1mk1QOymwHXN9WxSjvWgUV2vWM81E7fXeHBuPTfqfIPGXDcqhxr3n8SwzGMiqYBVTBpBONcD7EBYdOBTOgDewrN3apvf15blfU560zKXql3g0xsyt0Ns5damMj9ieaOUqv7tGF1ih1zJMcPcwuqpzcrSGHYAbVaCUwgdy2iPaezOsbPOLeJp9NDEDwHZWifZzM5hYWPZL6fDc0LzK7WoaQLWibnNMAKeLUOoL6r1qIQ2uw2OsG41kjlAq/zCcLg3+Sb28sUNWAQEvqAu8sw40RSrRzL1a8+iinJ8Puf+W9QmtjqTxDDBa71fr8kje7BXGg2vs1Tk77lBDRF35kSo+lAyNPWGJjtkqj3ZYI94vg4hkp9X8fp4RGasrm/twpTi8pms0q9ea2vPvGRp+QNVnUQvR89iPkfKhCNNikch4/HJ4XaZlAh7vIT7VeayJERS5llQ89C34Fntf+OoIks+8zRikgL5qNzszvcgzy0HK6u9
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

instead of skipping.  Probe the permission for a PROT_NONE mapping at the
start of the test and skip when it is denied.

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
index 31c06c72203f..5d9dd533a575 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (proc_mem_force_write_probe(PROT_NONE) == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a PROT_NONE mapping returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0


