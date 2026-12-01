Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 131CA606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtd+G2U0
Received: by kanga.kvack.org (Postfix)
	id 2FD806B0697; Tue,  1 Dec 2026 14:17:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D4196B06A2; Tue,  1 Dec 2026 14:17:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19B826B06A3; Tue,  1 Dec 2026 14:17:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E559A6B0697
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:16:59 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 70F53120FF1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:59 +0000 (UTC)
X-FDA: 85496371758.23.AF057F8
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf31.hostedemail.com (Postfix) with ESMTP id A2DD720002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:57 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vtd+G2U0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796152617;
	b=3OlDdhL9y4xnerUmJTqC5fM9wngCoDGKVMDbIxBWPQtp5lNTmFtqZnzAF8OAoPv8yQtj0A
	87Z4fHL1EqQw3UkNc05iba+jPJ9NqMWCRtNJGTHfyKWK6Y70JPkdyt2TVZ5EgYPGMAmQHL
	2uCubHHfmrW+lBfVsmXraCcnp1gbhEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796152617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
	b=stwqq+HODRIDUw2TncDaRWjyO+ahz0H9c8VnUhIDzhjyN5Tzi11qTox97lTXayxXeW3Mlg
	zkC0Vi9v3nVdwVZcbu02I5qjKZjYOATuBJp5++7yRCR5rhYTESs1HZJz6br2ixss71W8hT
	iGsFfZQA/kLlu51byOaBs2iCet1UG78=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vtd+G2U0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db8985419so2251981d50.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152617; x=1796757417; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
        b=vtd+G2U0riwclCPoQeZRcunE6jTFYXKyRJoCGZ9t68Yrqm/uwCmaBDQW2Cv6dXAmxK
         31i7o0uCchZ8sUUIKswmBwfylRRBrX9EcKdN+fbrV06Z6Ya6mgpwkJCkeZ8ht2Ro5cI1
         CN1RsdwIFUcPvCjyICYeCGTyVxQZjcOx9vNSiVZHlvMkYiQJx0RlXeb1ks10ba0Ocdmz
         d6vqEYbls3h3T95txdmuoun0SZ3B1jclExU1udEIAcETshprjDzHgEe4ydHy84c1PkMj
         bu5Z1CB7xRLOoCExrgUPBb6g7w9Tj5ymr+GAtD3+82d/sJhc1URfY2vKxhqurmitSDPT
         6wLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152617; x=1796757417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
        b=nkDz8ZhiDqfImMQh7RADJQJK9e/baNHNGIcdnDHBbpBVGSjjodSCawF1AaqPBqJR1O
         FD452L48qoHy6Mcdq7YdBjJFeYuuiOUIEN6H1QYFJ21NcgXJFThnwwuJQ2uq8nqc3iAT
         7M+X5ZbPvjH6HZ+AfvkmGpTVgvVmYN1Y+BumjxHpzkF0dyJVpHPPFz2woyuLO/Fjq8so
         DtIittNWso17MHCPdlw+uSRc9Ibq1a7Jl+ONIUKJJR5BUWVKTBtPSFDSeyvw7CU4QXU/
         fgFDEk6h5V+JLUNakDnM+NciyxTiI17+NaJ/iMSwTscAlzJCDeGu5/z4nWxXcPphevf/
         xljw==
X-Forwarded-Encrypted: i=1; AL+hErGhUDSsP80K/s+0Uwhfm6y4PDqAUBapPkudGpOf9EpsXnsF7XQPm3CTbxCkFBFtxuWwqyMZAPpH/A==@kvack.org
X-Gm-Message-State: APuU4Z//mkJ6YSYS82CN1E5iKaazMQE3IUeTQOzGtsTx5HHVSp1qDji1
	pp2BmmE99ghRmD/fZoy3PshVf9HwfDDk9OlfBFZGrF5HWfsMM54YbxSZ
X-Gm-Gg: AZFdTZdXe510QquxTLOlFIVJBiYX1EJBZbIm2rAgAe7JKVn0sxDtJAjo6FhiX8PjAOP
	hYphKdme8C/Tn+w8W1RFI0K0q/HF0t39XeK1DCDMrMu4Ehl4AjShzRflrZQrrnCcuY5I5dRgGDM
	UjKSQI7TVN26UMpjCnAJ+Ue4IhjKoYkfq9DYX8hjj++b6gbmFl/jPwKtETFx8fz2zuf8gZ2WjgK
	544GXZlRQQAUHUwe7ZfVU0eX9y5BvO3vOMTFiS2T9IBTi1n4zc9Eu0YsAQcfI5HrqQTmTlX5GtX
	7WsPKrDJ8DS4BnVCi1WOqIcVkSZ7TdfQKY3vEMucKoIsNMucPYhwTnYBWLMRApcniETBl3jHO0i
	My2cHd8t5p0om0IhRbme1xlQ4NJSWGW1RDayoc17i3hc51NI1g+viStaLE9fWBsx5D9jxhxXDGb
	KyB5Dgm8e5cbMdf6oLuCF5MvxPXATpJFzBhgxuSWP7LumuUTfZVmm1NC6WAnNXvXYVO/pSJ4CXZ
	kvLkyAW5tjU+iRYFGLw8/8c4LqpfJ7AX/uwjlRixWKc1YSBQPAMtVyaor6rmX463PPPxUnL/5mb
	8ed7YCFc7JBmSLvVJHjj7MgcWAM8A9WiAMP/xhugYVJKenCqxQ+YaRt0khmxOJjtJVer/3r4AyW
	PlQ/JVaVIrqR8BtLkeIPZy552VA==
X-Received: by 2002:a53:ac90:0:b0:67d:c14c:9f8e with SMTP id 956f58d0204a3-67df4410ca0mr17055238d50.32.1796152616610;
        Tue, 01 Dec 2026 11:16:56 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b3a0csm329728736d6.14.2026.12.01.11.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:56 -0800 (PST)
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
Subject: [PATCH v5 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 22:16:43 +0300
Message-ID: <20261201191644.44219-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j7u66fbhsacmz67fjpgkfr8kkmw9zc6c
X-Rspamd-Queue-Id: A2DD720002
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796152617-578085
X-HE-Meta: U2FsdGVkX18DPHrfrShFnNr+pITVdr639n2NKo8kkk46LBbDwmIqOXVn9VowMc25/rEDa/XFxwyiMfjZYRUjVtp9nvYPSg9wOVhN2u5PW72J9QNvHHF+imfufn3cRK5DB/kUQ+gFTkD6dwjfYWWIR5EpHuwxL4zNAWYa+6LRvOv8ILP8vtYSefblNxtYmrvVtufOa5yGt6/UlkeVbgFRQcoX4FiUM/OU3Ei6aC5+C8BDQecgED2dd2VVGOEYl8lnMz30SQSbzTIevaHHuWCJPhViE4W81z/QI8MZkpkcQG1SwLkjyxjTJ6lGK/I0raTCdU/izYHauJZKmfbe83ma42qp0TKffRkyyE5l6sKxVfGrseL1fT5PdOINVOl84I7wi1ecnxUjmS8gtEgX+66GL0DCCXhq3j0dJkLBupnRZScRlWC/ov70iU3ypQHU8hM0Wpn3bDUj79XRzRJxYLlXxqv0/Ka30IwoWt2WL3IHmqWJGDpg2WgC2VTWY+KXL6xad3hUSJ0ikxU9eRVEt3lnAjT5pH2hKTzLPfoHlrVk63i6UJVLIuIcGh7lXdXDNdbqi8nADjJ9kVZWL53GylS5dJLxjqQ5SCIy1rthKLlEk2hibh0l7t/JBZaNJDL+sjyZouhHIgq9IfZC+7GZBPPns49xBGs+q/HWSFDR7N+bmaaMOlj+c1t4QllicIxaqDwPE5ZLmG1OXtHztXx0pkQRFJ4r3Zxm20p7DjwuHC22+reGcqP1/TOTGcQzFcdkk4eu1SHXQDuW2amUxxBFHNxgYqK0+cROWrn5W9mCvGbRHYRvWmrs2FLR7jxYm3oQQPn+OG2GuMwbQffFb0I2bpjQ9oxbfBaBzfC0NR5RNRxT4TVi7jYdWU/Z/7LkaPE0Lp/6yiryck6wab7GlM9BWVOuVPE8EU5dodyCNlx1lXHPzwihcHYV+OoZ7tmjeW2NGpYxNPE6k/QNztsfcG5WbFE
 QgQ5KGhO
 d7OfHZGt56L7gumbBoWszNp1JGrlu6fiiOp2KEtfnhapyRa4XJTFN3AyQCqyrPO17YW/vOzVkQd+9F0I2F+MyV6VShRRyBWUKJL8hP3cXUB1H5A1/wxeJSR3S4nfvhMPmT9TZ2knsv3HzRUd67OC0/bZpkV1N49qkC1haj24V4E6TmtD2aC+X4ObiuOdYThKaOa47D42feE9WKOIdY8zqCTal8DjWQ/S4Rzq6EwgqsgKnla2yReCb3mej8OD1G9DkHyBt4WKZgo0zT7pm3j1Xu34MjlTAJ61H2oUV4c4srtswR10Fof5rClssvb43FuTAij0KbzZafNureFgiBgQJRxjMx7NRrxT+th21FNxfDyDgampDn7ehyvITtLpCnS7qaqu0Qfhw63t4/XcEAhYfuxZCAW99g6k0FhZ75jlpSkXDdgyEUzgM8dTRfVPKHSD27L3gg9NVWd/wcDspBeJ7/G+JRk9McbiWolKv+6UCUVTNgW3oeZinZyPr5MeGLxJZX8jXajaXI6XCEzmhpJlSQ8alzJKikoe5+tiYuKHuUKhCKcfFOiKo4drAVJ6Tw/4rjQw0dBuDcqWPY0b3LWVOZzKL5LR1Cn6ANUxXryEpMeQ0hiqtUaBUBPtXdwNlv+VGb3yF/heBk89JSV0vk2uwqbS1exUMtvrfCMjhs4EMt6M/U+DkTmdV0A8XyD7UvGZxLQGqJMeIWSvldG3z1hk9aQVGbZViHyUZPATx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_prot_none() fails when the kernel does not allow forced writes:

    not ok 5 ptrace write failed

Check the permission at the start of the test and skip instead.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..e21037c9bf24 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0


